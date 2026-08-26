local menuOpen = false
local currentWeather = Config.DefaultWeather
local currentHour = Config.DefaultHour
local currentMinute = Config.DefaultMinute
local timeSyncedAt = GetGameTimer()
local weatherFrozen = Config.DefaultWeatherFrozen
local timeFrozen = Config.DefaultTimeFrozen

local function closeMenu()
    menuOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
end

RegisterCommand(Config.Command, function()
    TriggerServerEvent('esx_weathertime:requestOpen')
end, false)

RegisterNetEvent('esx_weathertime:openMenu', function(data)
    menuOpen = true
    SetNuiFocus(true, true)
    SendNUIMessage({ action = 'open', data = data })
end)

RegisterNetEvent('esx_weathertime:sync', function(weather, hour, minute, syncedWeatherFrozen, syncedTimeFrozen)
    currentWeather = weather
    currentHour = hour
    currentMinute = minute
    timeSyncedAt = GetGameTimer()
    weatherFrozen = syncedWeatherFrozen
    timeFrozen = syncedTimeFrozen
end)

local function applyClock()
    local elapsedMinutes = timeFrozen and 0 or math.floor(((GetGameTimer() - timeSyncedAt) / 1000) * Config.TimeProgressMultiplier)
    local totalMinutes = (currentHour * 60 + currentMinute + elapsedMinutes) % 1440
    local hour = math.floor(totalMinutes / 60)
    local minute = totalMinutes % 60

    NetworkOverrideClockTime(hour, minute, 0)
end

RegisterNUICallback('save', function(data, cb)
    TriggerServerEvent('esx_weathertime:update', data)
    closeMenu()
    cb({ ok = true })
end)

RegisterNUICallback('close', function(_, cb)
    closeMenu()
    cb({ ok = true })
end)

CreateThread(function()
    Wait(1500)
    TriggerServerEvent('esx_weathertime:requestSync')
end)

-- Weather is periodically re-applied because other resources frequently override it.
CreateThread(function()
    while true do
        if weatherFrozen then
            ClearOverrideWeather()
            ClearWeatherTypePersist()
            SetWeatherTypeNowPersist(currentWeather)
            SetWeatherTypeNow(currentWeather)
        end
        Wait(Config.EnforceInterval)
    end
end)

-- Time continuously progresses from the start time received from the server.
CreateThread(function()
    while true do
        applyClock()
        Wait(1000)
    end
end)

CreateThread(function()
    while true do
        if menuOpen and IsControlJustReleased(0, 200) then
            closeMenu()
        end
        Wait(menuOpen and 0 or 300)
    end
end)
