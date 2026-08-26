local ESX = exports['es_extended']:getSharedObject()

local currentWeather = Config.DefaultWeather
local currentHour = Config.DefaultHour
local currentMinute = Config.DefaultMinute
local timeSetAt = os.time()
local weatherFrozen = Config.DefaultWeatherFrozen
local timeFrozen = Config.DefaultTimeFrozen

local function getCurrentTime()
    if timeFrozen then
        return currentHour, currentMinute
    end
    local elapsedMinutes = math.floor((os.time() - timeSetAt) * Config.TimeProgressMultiplier)
    local totalMinutes = (currentHour * 60 + currentMinute + elapsedMinutes) % 1440
    return math.floor(totalMinutes / 60), totalMinutes % 60
end

local function isAllowed(source)
    return IsPlayerAceAllowed(source, Config.AcePermission)
end

local function isValidWeather(weather)
    for _, entry in ipairs(Config.Weathers) do
        if entry.value == weather then
            return true
        end
    end
    return false
end

local function notify(source, message)
    TriggerClientEvent('esx:showNotification', source, message)
end

RegisterNetEvent('esx_weathertime:requestOpen', function()
    local src = source

    if not isAllowed(src) then
        return notify(src, 'You do not have permission to use this menu.')
    end

    local hour, minute = getCurrentTime()
    TriggerClientEvent('esx_weathertime:openMenu', src, {
        weather = currentWeather,
        hour = hour,
        minute = minute,
        weatherFrozen = weatherFrozen,
        timeFrozen = timeFrozen,
        locale = Config.DefaultLocale,
        theme = Config.DefaultTheme,
        weathers = Config.Weathers
    })
end)

RegisterNetEvent('esx_weathertime:update', function(data)
    local src = source
    if not isAllowed(src) then
        return notify(src, 'You do not have permission to perform this action.')
    end

    local weather = tostring(data.weather or ''):upper()
    local hour = tonumber(data.hour)
    local minute = tonumber(data.minute)
    local requestedWeatherFrozen = data.weatherFrozen == true
    local requestedTimeFrozen = data.timeFrozen == true

    if not isValidWeather(weather) then
        return notify(src, 'Invalid weather selection.')
    end
    if not hour or hour < 0 or hour > 23 or hour % 1 ~= 0 then
        return notify(src, 'The hour must be between 0 and 23.')
    end
    if not minute or minute < 0 or minute > 59 or minute % 1 ~= 0 then
        return notify(src, 'The minute must be between 0 and 59.')
    end

    currentWeather = weather
    currentHour = hour
    currentMinute = minute
    timeSetAt = os.time()
    weatherFrozen = requestedWeatherFrozen
    timeFrozen = requestedTimeFrozen

    TriggerClientEvent('esx_weathertime:sync', -1, currentWeather, currentHour, currentMinute, weatherFrozen, timeFrozen)
    notify(src, ('Weather set to ~b~%s~s~ and time set to ~b~%02d:%02d~s~.'):format(weather, hour, minute))
end)

RegisterNetEvent('esx_weathertime:requestSync', function()
    local hour, minute = getCurrentTime()
    TriggerClientEvent('esx_weathertime:sync', source, currentWeather, hour, minute, weatherFrozen, timeFrozen)
end)
