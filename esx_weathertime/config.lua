Config = {}

-- Command used to open the menu.
Config.Command = 'weather'

-- ACE permission required to access the menu. Assign it to an ACE group in server.cfg.
Config.AcePermission = 'esx_weathertime.manage'

-- GTA V weather types available in the menu.
Config.Weathers = {
    { value = 'EXTRASUNNY', key = 'extraSunny' }, { value = 'CLEAR', key = 'clear' },
    { value = 'NEUTRAL', key = 'neutral' }, { value = 'SMOG', key = 'smog' },
    { value = 'FOGGY', key = 'foggy' }, { value = 'OVERCAST', key = 'overcast' },
    { value = 'CLOUDS', key = 'clouds' }, { value = 'CLEARING', key = 'clearing' },
    { value = 'RAIN', key = 'rain' }, { value = 'THUNDER', key = 'thunder' },
    { value = 'SNOW', key = 'snow' }, { value = 'BLIZZARD', key = 'blizzard' },
    { value = 'XMAS', key = 'xmas' }, { value = 'HALLOWEEN', key = 'halloween' }
}

Config.DefaultWeather = 'CLEAR'
Config.DefaultHour = 12
Config.DefaultMinute = 0
Config.DefaultLocale = 'en' -- 'de' or 'en'
Config.DefaultTheme = 'dark' -- 'dark' or 'light'
Config.DefaultWeatherFrozen = true
Config.DefaultTimeFrozen = false

-- Re-applies selected values if another resource overrides them.
-- For severe conflicts, reduce this to 1000 (one second).
Config.EnforceInterval = 3000

-- Game minutes per real second. 1.0 is the standard GTA pace.
Config.TimeProgressMultiplier = 1.0
