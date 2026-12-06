# AWTrix-NG-TimeTiles
# TimeTiles

A clock app for the **Ulanzi TC002** (52×16 pixels) running **AWTRIX NG** (Berry).
The time is always on screen. A 16-pixel sidebar next to it takes turns showing the calendar, live weather and more.

![TimeTiles overview](https://tweakers.net/i/aTIoaVQJ70XDqyyx4PtgSCJmXLk=/fit-in/4000x4000/filters:no_upscale():gifsicle():strip_exif()/f/image/rrK4fb9MogL4oeXDEjB8KPOH.gif?f=user_large)

## Features

**16 clock faces**
- **Classic:** Standard, Flip clock, Big clock, Rolling, Word clock (English or Dutch), Analog and Binary.
- **Animated:** Morph (7-segment), Particles, Pixel Rain and Blocks.
- **Games:** Pong, Breakout, Snake, Runner and Space Defender. In each one the game itself changes the time: a point scored, a digit shot away, a new digit drawn.

![All clock faces](https://tweakers.net/i/meoD9fJ64Cga6k_PyVhEuWOVy5A=/fit-in/4000x4000/filters:no_upscale():gifsicle():strip_exif()/f/image/WLluw9MUtbiPohA8LY6kgJzH.gif?f=user_large)

Sidebar tiles

Calendar: five styles (Sheet, Rings, Pad, Minimal, Seasonal) and a tear-off animation at midnight.
Weather: animated symbols with sun, clouds, rain, snow and thunder, based on Open-Meteo (no API key needed).
Temperature: coloured by temperature, with a trend arrow.
Rain: rain for the next 2 hours, per quarter of an hour, with the time it starts or stops. When rain starts within 30 minutes, this tile comes first.
Sun: the next sunrise or sunset.
Black ice warning: shown only when frost meets rain, snow, a wet road or hoar frost.
Low battery warning: a battery tile, a dot in the clock's corner, and a single beep when the battery runs low.
Special days: public holidays (NL/BE) with their own icons, and birthdays with fireworks and the name.

![Sidebar tiles](https://tweakers.net/i/wAhONhEZQS41yECT89M2M9pzZes=/fit-in/4000x4000/filters:no_upscale():gifsicle():strip_exif()/f/image/6aYIKO3dQwYjyK8QqcQ56edM.gif?f=user_large)

**Extras:**
- An hourly chime, with built-in tunes or your own sound per hour.
- Night mode: a dimmed clock only.
- Swap the sides to put the clock on the left.
- Intro animations.
- A demo mode.

Knob and buttons (only while TimeTiles is on screen)

Timer: turn the knob to set it (5 s to 3 h), press to start, press again to pause or resume, long press to cancel. A draining bar shows the time left. At zero a little alarm clock rings with your sound (ALARM, BEEP, DINGDONG and others, or a saved sound file).

Stopwatch: long press while nothing runs. It counts in from 5, then runs; press to pause, long press to stop.

Buttons: left picks the next clock face, right the next calendar style (saved; can be switched off).

## Installation

1. Copy `timetiles.be` to your AWTRIX NG clock as a Berry app.
2. Open the app settings and enter your **latitude/longitude**. The weather and sun times need these.
3. Pick a clock face and the sidebar tiles you want.

## Settings (main ones)

Group	Settings
Location & language	Latitude, longitude, English/Dutch
Clock	Face, clock on the left, 24h, leading zero, seconds, colon style, intro, colours
Sidebar	Time per tile, switch animation, which tiles to show, rain first, black ice warning
Calendar	Style, weekday, tear-off animation, colours
Weather	°C/°F, colour mode, trend arrow, wind/cloud thresholds
Battery	Low battery warning, warning level, beep
App	Display time, buttons, demo mode
Timer	Knob timer on/off, alarm sound, alarm length (10 s to until stopped), keep on screen
Night	Night mode, from/until, brightness
Hourly chime	Sound, sound per hour, quiet hours
Special days	Public holidays (Netherlands/Belgium), New Year fireworks, birthdays (14-03 Anna, 02-07 Piet)

## Credits

- Made by **benniebeun**, with Claude.
- Weather data from [Open-Meteo](https://open-meteo.com).
- All graphics are drawn in code. There are no image files.

