# ESX Weather & Time

A server-wide FiveM weather and time control menu for ESX. Open it in game with `/weather`.

## Installation

1. Copy the `esx_weathertime` folder into your server's `resources` directory.
2. Add the following line to `server.cfg` after `ensure es_extended`:

   ```cfg
   ensure esx_weathertime
   ```

3. Restart your server or run `ensure esx_weathertime` in the server console.

## ACE Permissions

The menu requires the ACE permission `esx_weathertime.manage`. For example, add this to `server.cfg`:

```cfg
add_ace group.admin esx_weathertime.manage allow
add_principal identifier.license:YOUR_LICENSE_HERE group.admin
```

You can also assign the ACE permission to an existing group. Change its name through `Config.AcePermission` in `config.lua`.

The server validates both the ACE permission and all submitted values; the NUI alone cannot make unauthorised changes.

## Other Weather Resources

The resource reapplies frozen weather every three seconds. If another weather resource overrides it more often, lower `Config.EnforceInterval` to `1000`.

The cleanest solution is to disable competing weather/time resources or remove them from `server.cfg`. Common examples are `vSync`, `esx_weathersync`, `qb-weathersync`, `cd_easytime`, and admin tools with weather controls. If another resource remains active, start `esx_weathertime` after it.

## Configuration

- Command: `Config.Command`
- ACE permission: `Config.AcePermission`
- Default values: `Config.DefaultWeather`, `Config.DefaultHour`, `Config.DefaultMinute`
- Default UI language: `Config.DefaultLocale` (`en` or `de`)
- Default UI theme: `Config.DefaultTheme` (`dark` or `light`)
- Default toggle states: `Config.DefaultWeatherFrozen`, `Config.DefaultTimeFrozen`
- Time speed: `Config.TimeProgressMultiplier` (`1.0` = normal GTA pace)

## Menu Features

- **English / German:** Players can switch the UI language in-game; their selection is stored locally.
- **Weather icons:** Every weather type includes a small preview icon in the selection list.
- **Freeze weather:** Continues enforcing the chosen weather against other weather resources.
- **Stop time:** Keeps the selected time fixed; when disabled, time continues to progress.
- **Dark / light theme:** Each player can choose a theme, and the preference is stored locally.
