const weather = document.getElementById('weather');
const hour = document.getElementById('hour');
const minute = document.getElementById('minute');
const timeDisplay = document.getElementById('time-display');
const locale = document.getElementById('locale');
const theme = document.getElementById('theme');
const weatherFrozen = document.getElementById('weather-frozen');
const timeFrozen = document.getElementById('time-frozen');
const translations = {
  de: { eyebrow: 'SERVER-VERWALTUNG', title: 'Wetter & Zeit', subtitle: 'Änderungen werden an alle Spieler übertragen.', language: 'Sprache', theme: 'Design', weather: 'Wetter', freezeWeather: 'Wetter einfrieren', stopTime: 'Zeit anhalten', time: 'Uhrzeit', hour: 'Stunde', minute: 'Minute', apply: 'Änderungen anwenden', hint: 'ESC zum Schließen', extraSunny: 'Sonnig', clear: 'Klar', neutral: 'Neutral', smog: 'Smog', foggy: 'Neblig', overcast: 'Bedeckt', clouds: 'Wolkig', clearing: 'Aufklarend', rain: 'Regen', thunder: 'Gewitter', snow: 'Schnee', blizzard: 'Schneesturm', xmas: 'Weihnachten', halloween: 'Halloween' },
  en: { eyebrow: 'SERVER MANAGEMENT', title: 'Weather & Time', subtitle: 'Changes are synced to all players.', language: 'Language', theme: 'Theme', weather: 'Weather', freezeWeather: 'Freeze weather', stopTime: 'Stop time', time: 'Time', hour: 'Hour', minute: 'Minute', apply: 'Apply changes', hint: 'ESC to close', extraSunny: 'Extra sunny', clear: 'Clear', neutral: 'Neutral', smog: 'Smog', foggy: 'Foggy', overcast: 'Overcast', clouds: 'Cloudy', clearing: 'Clearing', rain: 'Rain', thunder: 'Thunder', snow: 'Snow', blizzard: 'Blizzard', xmas: 'Christmas', halloween: 'Halloween' }
};
const icons = { EXTRASUNNY: '☀️', CLEAR: '🌤️', NEUTRAL: '⛅', SMOG: '🌫️', FOGGY: '🌁', OVERCAST: '☁️', CLOUDS: '☁️', CLEARING: '🌤️', RAIN: '🌧️', THUNDER: '⛈️', SNOW: '❄️', BLIZZARD: '🌨️', XMAS: '🎄', HALLOWEEN: '🎃' };
let weatherOptions = [];

function updateTime() { timeDisplay.textContent = `${String(hour.value).padStart(2, '0')}:${String(minute.value).padStart(2, '0')}`; }
function translate() {
  const text = translations[locale.value];
  document.querySelectorAll('[data-i18n]').forEach(el => { el.textContent = text[el.dataset.i18n]; });
  const selected = weather.value;
  weather.replaceChildren(...weatherOptions.map(({ value, key }) => new Option(`${icons[value]} ${text[key]}`, value, false, value === selected)));
}
function applyTheme() { document.body.dataset.theme = theme.value; }
function close() { fetch(`https://${GetParentResourceName()}/close`, { method: 'POST', body: '{}' }); }

window.addEventListener('message', ({ data }) => {
  if (data.action === 'close') return document.body.classList.remove('visible');
  if (data.action !== 'open') return;
  const state = data.data;
  weatherOptions = state.weathers;
  locale.value = localStorage.getItem('esx_weathertime_locale') || state.locale || 'en';
  theme.value = localStorage.getItem('esx_weathertime_theme') || state.theme || 'dark';
  weather.value = state.weather;
  weatherFrozen.checked = state.weatherFrozen;
  timeFrozen.checked = state.timeFrozen;
  translate();
  applyTheme();
  hour.value = state.hour;
  minute.value = state.minute;
  updateTime();
  document.body.classList.add('visible');
});

hour.addEventListener('input', updateTime);
minute.addEventListener('input', updateTime);
locale.addEventListener('change', () => { localStorage.setItem('esx_weathertime_locale', locale.value); translate(); });
theme.addEventListener('change', () => { localStorage.setItem('esx_weathertime_theme', theme.value); applyTheme(); });
document.getElementById('close').addEventListener('click', close);
document.getElementById('save').addEventListener('click', () => {
  fetch(`https://${GetParentResourceName()}/save`, {
    method: 'POST', headers: { 'Content-Type': 'application/json; charset=UTF-8' },
    body: JSON.stringify({ weather: weather.value, hour: Number(hour.value), minute: Number(minute.value), weatherFrozen: weatherFrozen.checked, timeFrozen: timeFrozen.checked })
  });
});
document.addEventListener('keyup', event => { if (event.key === 'Escape') close(); });
