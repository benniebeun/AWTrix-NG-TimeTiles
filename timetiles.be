# @name    TimeTiles
# @desc    Time always on screen in 16 clock faces, from flip clock to Pong; a sidebar where the calendar, animated weather, temperature, rain, sunrise/sunset, black ice and low battery warnings, holidays and birthdays take turns; a knob timer with alarm clock and a stopwatch (52x16, Ulanzi TC002)
# @author  benniebeun / Claude
# @version 1.1
# @display 52x16
# @config  lat   number "Latitude"             default=52.51 min=-90 max=90 step=0.0001 group="Location & language"
# @config  lon   number "Longitude"            default=6.09 min=-180 max=180 step=0.0001 group="Location & language"
# @config  dlang select "Language"             default=English options=English,Dutch help="Day names and the word clock: English (MON, QUARTER PAST) or Dutch (MA, KWART OVER)." group="Location & language"
# @config  face  select "Clock face"           default=Standard options=Standard,Flip-clock,Big-clock,Rolling,Word-clock,Analog,Morph,Particles,Pong,Breakout,Snake,Runner,Space-Defender,Pixel-Rain,Blocks,Binary help="How the time is drawn." group="Clock"
# @config  swap  bool   "Clock on the left"    default=false help="Swap the sides: the clock on the left, sidebar on the right." group="Clock"
# @config  h24   bool   "24-hour clock"        default=true help="Off = 12-hour clock." group="Clock"
# @config  lz    bool   "Leading zero"         default=true help="Show 07:05 instead of 7:05." group="Clock"
# @config  secs  bool   "Show seconds"         default=false help="Standard clock face: small seconds digits. Analog: a red second hand." group="Clock"
# @config  colon select "Colon between hours and minutes" default=Blinking options=Steady,Blinking,Pulsing help="Steady on, blinking every second, or pulsing (soft fade)." group="Clock"
# @config  intro bool   "Intro animation"      default=true help="Rolling, Flip-clock, Morph, Particles and the games: the digits animate in when the app appears." group="Clock"
# @config  tcol  color  "Time color"           default=#FFFFFF group="Clock"
# @config  tgrad bool   "Time gradient"        default=false help="Shade the digits lighter at the top and darker at the bottom. Off = one flat colour." group="Clock"
# @config  fcol  color  "Flip clock tiles"     default=#2E2E2E help="Background colour of the flip clock blocks." group="Clock"
# @config  slot  number "Time per part"        default=5 min=2 max=60 unit=s help="How long the calendar, weather symbol and temperature each stay on screen." group="Sidebar"
# @config  anim  select "Switch animation"     default=Slide-up options=Slide-up,Slide-down,Slide-left,Slide-right,Flip,Fade,None help="How the next part (calendar, weather, temperature, sun) comes in." group="Sidebar"
# @config  cal   bool   "Calendar"             default=true group="Sidebar"
# @config  sym   bool   "Weather symbol"       default=true group="Sidebar"
# @config  rain  select "Rain next 2 hours"    default=When-rain options=Always,When-rain,Off help="Rain per quarter hour as bars, with the time it starts or stops." group="Sidebar"
# @config  rprio bool   "Rain first"           default=true help="When rain starts within 30 minutes, the rain tile comes first and stays twice as long." group="Sidebar"
# @config  tmp   bool   "Temperature"          default=true group="Sidebar"
# @config  sunp  bool   "Sunrise & sunset"     default=true help="A rising or setting sun with the time of the next sunrise or sunset." group="Sidebar"
# @config  ice   bool   "Black ice warning"    default=true help="Only when frost meets rain, snow, a wet road or hoar frost within 2 hours." group="Sidebar"
# @config  bat   bool   "Low battery warning"  default=true help="A battery tile in the sidebar and a dot in the clock's corner when the battery runs low." group="Battery"
# @config  batl  number "Warn below"           default=20 min=5 max=50 unit=% group="Battery"
# @config  bats  bool   "Low battery sound"    default=true help="A short beep once when the battery drops below the level." group="Battery"
# @config  cstyl select "Calendar style"       default=Sheet options=Sheet,Rings,Pad,Minimal,Seasonal help="Sheet, binder Rings, a Pad (stack), Minimal (no frame) or Seasonal (colour, snow, leaves)." group="Calendar"
# @config  cday  bool   "Weekday in calendar"  default=true help="Day name in the calendar header, with a slightly smaller day number below it." group="Calendar"
# @config  canim bool   "Calendar animation"   default=true help="Tears the sheet off when the clock appears and at midnight." group="Calendar"
# @config  chdr  color  "Calendar header"      default=#2B00FF help="Top of the calendar." group="Calendar"
# @config  cbod  color  "Calendar body"        default=#FFFFFF help="Calendar background." group="Calendar"
# @config  ctxt  color  "Calendar text"        default=#000000 help="Day number." group="Calendar"
# @config  date  bool   "Show date"            default=false help="Month and year under the time. Only with the Standard clock face." group="Date under the time"
# @config  dord  select "Date order"           default=Month-year options=Month-year,Year-month help="Month-year (11.25) or year-month (25.11)." group="Date under the time"
# @config  dsep  select "Date separator"       default=Dot options=Dot,Slash,Dash help="Character between month and year: Dot (11.25), Slash (11/25), Dash (11-25)." group="Date under the time"
# @config  dyr   select "Year in the date"     default=2-digits options=2-digits,4-digits,Hidden help="Hidden shows only the month (best with Month as name)." group="Date under the time"
# @config  mname bool   "Month as name"        default=false help="Show Nov 25 instead of 11.25" group="Date under the time"
# @config  dcol  color  "Date color"           default=#FFFFFF group="Date under the time"
# @config  wday  select "Weekday bar"          default=Off options=Off,Marks help="Off, or seven marks under the time, one per weekday. Today is lit." group="Weekday bar"
# @config  mon   bool   "Week starts Monday"   default=true help="Display order only." group="Weekday bar"
# @config  wknd  text   "Weekend days"         default="SAT,SUN" maxlen=30 help="Days in the weekend colours, e.g. SAT,SUN or FRI,SAT. Dutch ZA,ZO works too." group="Weekday bar"
# @config  wtod  color  "Today"                default=#FFFFFF help="Mark of the current day." group="Weekday bar"
# @config  wwrk  color  "Other workdays"       default=#666666 help="Marks of the remaining days." group="Weekday bar"
# @config  wtwe  color  "Today on a weekend"   default=#FFFFFF help="Used when today is a weekend day." group="Weekday bar"
# @config  wwe   color  "Other weekend days"   default=#666666 help="The rest of the weekend list." group="Weekday bar"
# @config  unit  select "Temperature unit"     default=C options=C,F group="Weather"
# @config  tcm   select "Temperature color"    default=By-temperature options=By-temperature,Fixed help="By-temperature: purple (frost) to red (hot). Fixed: the colour below." group="Weather"
# @config  tfc   color  "Fixed temperature color" default=#FFFFFF group="Weather"
# @config  tgr   bool   "Temperature gradient" default=false help="Shade the digits lighter at the top and darker at the bottom." group="Weather"
# @config  trend bool   "Temperature trend arrow" default=true help="Arrow under the degree sign: warmer (orange) or colder (blue) within 45 min." group="Weather"
# @config  wind  number "Windy from"           default=30 min=10 max=100 unit=km/h help="Dry weather with at least this wind speed shows the windy symbol." group="Weather"
# @config  cloud number "Cloudy from"          default=70 min=30 max=100 unit=% help="Dry weather: cloudy from this cloud cover, partly cloudy from half of it." group="Weather"
# @config  night bool   "Night mode"           default=false help="Only a dimmed clock in the middle, no calendar or weather." group="Night"
# @config  nfrom number "Night from"           default=23 min=0 max=23 unit=h group="Night"
# @config  nto   number "Night until"          default=7 min=0 max=23 unit=h group="Night"
# @config  nbri  number "Night brightness"     default=30 min=5 max=100 unit=% group="Night"
# @config  chime bool   "Hourly chime"         default=false help="Every full hour a burst of light over the clock and a sound." group="Hourly chime"
# @config  chsnd text   "Chime sound"          default="HAPPY" maxlen=24 help="HAPPY, DINGDONG, CUCKOO (counts the hour), WESTMINSTER, BEEP or a saved sound." group="Hourly chime"
# @config  chper text   "Sound per hour"       default="" maxlen=120 help="Other sounds at set hours, e.g. 7=WESTMINSTER, 12=CUCKOO, 13=- (- is silent)." group="Hourly chime"
# @config  chfrm number "Chime from"           default=8 min=0 max=23 unit=h help="No chime outside these hours, nor in night mode." group="Hourly chime"
# @config  chto  number "Chime until"          default=22 min=0 max=23 unit=h group="Hourly chime"
# @config  chtst bool   "Test the chime"       default=false help="Plays the chime once, a few seconds after saving. Switch off again afterwards." group="Hourly chime"
# @config  hol   select "Public holidays"      default=Netherlands options=Off,Netherlands,Belgium help="On a holiday: an icon with its name, e.g. King's Day, Easter, Christmas." group="Special days"
# @config  bdays text   "Birthdays"            default="" maxlen=600 help="DD-MM Name, comma separated: 14-03 Anna, 02-07 Piet. Fireworks, then the name scrolls by." group="Special days"
# @config  nyfw  bool   "Fireworks on New Year" default=true help="Fireworks over the calendar on 1 January." group="Special days"
# @config  dur   number "Display time"         default=15 min=3 max=600 unit=s help="How long the app stays in the rotation." group="App"
# @config  btns  bool   "Buttons pick face & calendar" default=true help="Left: next clock face, right: next calendar style. Off: left/right switch apps as usual." group="App"
# @config  tmr   bool   "Timer (knob)"         default=true help="Turn the knob to set a timer, press it to start. Press again to pause or resume, long press to cancel. Long press while nothing runs: a stopwatch (press: pause, long press: stop). The select button also confirms." group="Timer"
# @config  tsnd  text   "Timer sound"          default="ALARM" maxlen=24 help="ALARM, HAPPY, DINGDONG, CUCKOO, WESTMINSTER, BEEP or the name of a saved sound." group="Timer"
# @config  tlen  select "Alarm length"         default=1-min options=10-s,30-s,1-min,2-min,5-min,Until-stopped help="How long the alarm clock rings: the sound repeats every 4 seconds until you press the knob or a button, at most this long." group="Timer"
# @config  tkeep bool   "Keep timer on screen" default=true help="While the timer runs, the app stays on screen. Off: the rotation goes on and the alarm still sounds." group="Timer"
# @config  demo  bool   "Demo mode"            default=false help="Runs through every part, clock face, calendar style and animation quickly. For testing." group="App"
#
# Weather data from Open-Meteo (open-meteo.com). All weather symbols are drawn in code: soft discs,
# shaded clouds and particles, no pixel images.
import math
import string

class TimeTiles
  var url, unit, wind, cloud, dur, slot, h24, lz, colon, tcol, fcol, wday, mon, wknd, wcol, cday, dnam, chdr, cbod   # settings
  var face, cstyle, secs, canim, date, dord, dsep, dyr, mname, dcol, ctxt            # more settings
  var heatmap, f35, f3, buf, rnd, ddx, cs, lc, pal, suns, moons, sky   # temperature colours, digit and letter fonts,
                                                   # symbol buffer, random table, cloud drift, clouds and their colour
                                                   # cache, suns, moons, stars
  var wk, wh, traw, qi, sl, wsv                    # weather symbol, shower hint, temperature, amount, slant, wind
  var tg, tring, tnar, tc5, ttx                    # temperature digits, degree sign (0 none, 1 ring, 2 small), font,
                                                   # row colours, start column (or the text when the digits don't fit)
  var tg5                                          # time row colours
  var ticks, age, busy, t0                         # weather requests: countdown, age of the data, request open, start
  var ph, pi, pp, ps, tp                           # left slot: enabled parts, current, previous, start times
  var dom, wdn, dmin, mo, yr, pdom                 # local date: day, weekday (0 = Monday), minute computed, month, year,
                                                   # day on the sheet being torn off
  var cap, pa, pb, pk                              # page capture buffer, old/new page pictures, their tear
  var ox, swap                                    # side offset of what is being drawn, clock on the left?
  var gx, gs, gf, gx0, gx1                         # drawing transform: x shift, vertical squash, brightness, x clip
  var anim, trend, tdir, tpk, tpg, night, nfrom, nto, nbri, sr, su, bdays, nyfw, fws   # extras
  var chime, chsnd, chper, chfrm, chto, chtst, lasth, chat   # hourly chime: settings, last hour seen, burst start
  var demo, dcyc, dtk                              # demo mode: on, round number, temperature step
  var rshow                                        # when the app appeared (rolling and flip clock intro)
  var wkey, wat                                    # word clock: phrase shown, when it changed
  var rq, rt, rmode                                # rain per quarter hour, quarter start times, setting
  var tst, tpend, dstr, fold, fpre, fat            # tear-off start (ms) and pending flag; date text; flip clock digits
  var d7, sg, flk, rsp, rbw                         # fixed tables (see init)
  var pq, pin, pg                                   # morph/particle plans per digit, intro shown, pong state
  var rprio                                        # rain first when it is about to rain
  var faces, cstyles, btns, lbl                    # all faces, all calendar styles, buttons on, label [text, shown at]
  var tmr, tsnd, trep, tkeep, tm, tdur, tend, trem, tact, tbeg, tlr, tpz, tpr   # timer: settings; mode (0 off,
                                                   # 1 setting, 2 running, 3 ringing, 4 paused, 5 stopwatch, 6 stopwatch
                                                   # paused), length (s), end (stopwatch: start), left (stopwatch: time)
                                                   # when paused, last input, ringing since, last sound, rotation paused,
                                                   # idle press (a long press may follow)
  var bat, batl, bats, batv, batw                  # battery: warning on, level, sound; reading (nil: none), warned
  var nl, icew, ice, hol, hd, ico                  # Dutch texts; black ice: setting, level (0 none, 1 risk, 2 icy);
                                                   # holidays: country, today's [name, icon], the icons

  def init()
    # Temperature colours: from this °C on, this colour (blended in between)
    self.heatmap = [[-15, 0xB46CFF], [-5, 0x6C70FF], [0, 0xA8DCFF], [5, 0x3CC4E8], [10, 0x38D69A],
                    [15, 0x8CDC3C], [20, 0xFFE040], [25, 0xFFAA2C], [30, 0xFF6624], [35, 0xF0302A], [40, 0xB81E3C]]
    # Block digits 0-9 and a minus, 3 columns x 5 rows, each row a 3-bit mask (4 = left column)
    self.f35 = [[7,5,5,5,7], [2,6,2,2,7], [7,1,7,4,7], [7,1,7,1,7], [5,5,7,1,1], [7,4,7,1,7],
                [7,4,7,5,7], [7,1,1,1,1], [7,5,7,5,7], [7,5,7,1,7], [0,0,7,0,0]]
    self.unit = store.get("unit", "C")
    self.wind = store.get("wind", 30)
    self.cloud = store.get("cloud", 70)
    self.dur = store.get("dur", 15)
    self.slot = int(store.get("slot", 5)) * 1000
    self.h24 = store.get("h24", true)
    self.lz = store.get("lz", true)
    self.colon = store.get("colon", "Blinking")
    self.tcol = store.get("tcol", 0xFFFFFF)
    self.fcol = store.get("fcol", 0x2E2E2E)
    self.wday = store.get("wday", "Off")
    self.mon = store.get("mon", true)
    self.wcol = [store.get("wtod", 0xFFFFFF), store.get("wwrk", 0x666666), store.get("wtwe", 0xFFFFFF), store.get("wwe", 0x666666)]
    self.cday = store.get("cday", true)
    self.nl = store.get("dlang", "English") == "Dutch"
    self.dnam = self.nl ? ["MA", "DI", "WO", "DO", "VR", "ZA", "ZO"] : ["MON", "TUE", "WED", "THU", "FRI", "SAT", "SUN"]
    # Weekend days, index 0 = Monday
    self.wknd = [false, false, false, false, false, false, false]
    var WD = {"MO": 0, "MA": 0, "TU": 1, "DI": 1, "WE": 2, "WO": 2, "TH": 3, "DO": 3, "FR": 4, "VR": 4,
              "SA": 5, "ZA": 5, "SU": 6, "ZO": 6}
    for p : string.split(string.toupper(str(store.get("wknd", "SAT,SUN"))), ",")
      var q = ""
      for j : 0 .. size(p) - 1 if p[j] != " " && size(q) < 2 q += p[j] end end
      if WD.contains(q) self.wknd[WD[q]] = true end
    end
    self.chdr = store.get("chdr", 0x2B00FF)
    self.cbod = store.get("cbod", 0xFFFFFF)
    self.face = store.get("face", "Standard")
    self.cstyle = store.get("cstyl", "Sheet")
    self.secs = store.get("secs", false)
    self.canim = store.get("canim", true)
    self.date = store.get("date", false)
    self.dord = store.get("dord", "Month-year")
    self.dsep = store.get("dsep", "Dot")
    self.dyr = store.get("dyr", "2-digits")
    self.mname = store.get("mname", false)
    self.dcol = store.get("dcol", 0xFFFFFF)
    self.ctxt = store.get("ctxt", 0x000000)
    var lat = store.get("lat", 52.51)
    var lon = store.get("lon", 6.09)
    self.url = "http://api.open-meteo.com/v1/forecast" +
               "?latitude=" + str(lat) + "&longitude=" + str(lon) +
               "&current=temperature_2m,is_day,weather_code,wind_speed_10m,wind_direction_10m,cloud_cover,precipitation" +
               "&minutely_15=sunshine_duration,temperature_2m,precipitation,dew_point_2m,weather_code&forecast_minutely_15=9" +
               "&hourly=precipitation&past_hours=3&forecast_hours=1" +
               "&daily=sunrise,sunset&forecast_days=2&timeformat=unixtime&timezone=auto"

    self.ddx = 0
    self.buf = []
    for i : 0 .. 255 self.buf.push(0) end
    # Random values 0..1 for the particles (a sine hash, so the same on every clock)
    self.rnd = []
    for i : 0 .. 95
      var v = math.sin(i * 78.233 + 1.7) * 437.585
      self.rnd.push(v - math.floor(v))
    end
    # Clouds: x0, y0, w, h, then per pixel two bytes - coverage and lighting (lit from the top left)
    var D = {
      "top": [1, 1, 14, 9, "00000000000000000000000030FBBFF2FFE4FFD2BFBE30AB0000000000000000000030F340DE20DFDFEBFFDBFFC9FFB7FFA5DF93107D0000000000009FF0FFE0FFC8FFC5FFD2FFC0FFAEFF9CFF8AFF7860690000000060E1FFD4FFBCFFA5FFACFFB7FFA5FF93FF81FF6EFF5C804F000010ABBFB9FFB0FF9CFF90FF92FF9DFF93FF8AFF81FF78FF6FAF761076CF98FF8BFF8DFF7AFF78FF78FF7DFF78FF78FF78FF78FF78FF6ECF53FF76FF5CFF5CFF55FF51FF51FF52FF52FF51FF51FF51FF51FF47FF2D8F4EFF35FF2AFF2AFF2AFF2AFF2AFF2AFF2AFF2AFF2AFF2AFF208F0F000030194012401240124012401240124012401240124012300B0000"],
      "shower": [0, 3, 13, 8, "00000000000000000000000010FD70F2BFE370CA10B800000000000000000000000000000000CFEDFFDCFFC7FFB1CF9B000000000000000030F2DFE8FFCFEFC8FFD1FFBCFFA7FF91FF7C606A000000000000AFD7FFC1FFA6FFA9FFB1FF9CFF86FF71FF5C804C0000000070A4EFABFF99FF8EFF8CFF94FF8DFF87FF82FF7DCF7E3066208BFF84FF74FF6FFF66FF66FF69FF66FF66FF66FF66FF5BAF400000EF56FF3CFF3AFF38FF38FF38FF38FF38FF38FF38FF2D8F1900002032701980168016801680168016801680168016600F0000"],
      "low": [1, 5, 13, 9, "00000000000000000000000010FD60F270E120CE0000000000000000000000000000000020F7DFF0FFDEFFCBFFB780A2000000000000000050F3BFE4AFCBCFDDFFD4FFC1FFADFF9AFF8630760000000050E8FFDCFFC3FFA9FFCAFFB7FFA3FF90FF7CFF68805A00000000BFC8FFB6FFA0FF8DFFA8FF9DFF8EFF7FFF71FF6280610000BF9EFF96FF8FFF82FF82FF86FF82FF82FF82FF82FF82FF768F5BFF79FF60FF64FF58FF57FF57FF59FF57FF57FF57FF57FF4CBF339F51FF34FF2DFF2DFF2DFF2DFF2DFF2DFF2DFF2DFF2DFF21701200003016401240124012401240124012401240124012200E0000"],
      "back": [6, 1, 10, 6, "0000000000000000000080F1BFDD9FC310AA00000000000060F080D49FE2FFD5FFBBFFA1BF880000000070E5FFCFFFAEFFBAFFAEFF94FF7BFF61000030A9DFB4FF9FFF92FF99FF94FF8EFF87FF805077AF85FF71FF6AFF63FF64FF63FF63FF63FF62FF485054FF32FF2BFF2BFF2BFF2BFF2BFF2BFF2ABF18"],
      "part": [0, 6, 11, 7, "00000000000000000000000010F020E7000000000000000000000000000000008FF1FFE2FFCABFAF109400000000000080F0BFD8AFD3FFD6FFBDFFA5FF8D70790000000060E0FFCEFFAEFFADFFB1FF98FF80FF68BF52000030A8CFA9FF9EFF8DFF8FFF91FF8AFF84FF7DDF7C40678084FF6CFF69FF5EFF5EFF60FF5EFF5EFF5EFF58BF3B4057EF36FF2AFF2AFF2AFF2AFF2AFF2AFF2AFF236014"]
    }
    self.cs = {}
    for k : D.keys()
      var e = D[k]
      var b = bytes(e[4])
      var M = []
      var S = []
      for i : 0 .. e[2] * e[3] - 1
        M.push(b[i * 2] / 255.0)
        S.push(b[i * 2 + 1] / 255.0)
      end
      self.cs[k] = [e[0], e[1], e[2], e[3], M, S]
    end
    self.lc = {}
    # Cloud palettes: lit side, shadow side
    self.pal = {"white": [0xFFFFFF, 0x8F9AAA], "rain": [0xDDE2EA, 0x5C6676], "storm": [0x9AA0B0, 0x30364A],
                "flash": [0xFFFFFF, 0xC8D0DC], "back": [0xB4BCC8, 0x4C5666]}
    # Suns and moons: centre, radius (moon: plus the offset of the circle that cuts the crescent)
    self.suns = []
    for s : [[7.5, 7.5, 3.4], [10.5, 5.0, 2.4], [11.0, 3.6, 2.0]]
      self.suns.push([s[0], s[1], s[2], self.layer(s[0], s[1], s[2] + 1.6, 0xFFB030, 0xFF8000, nil),
                      self.layer(s[0], s[1], s[2], 0xFFFBD8, 0xFFA81C, nil)])
    end
    self.moons = []
    for m : [[8.0, 8.0, 5.0, 2.6, -2.2], [10.0, 4.6, 3.6, -2.0, -1.0], [11.5, 3.4, 3.0, -1.7, -0.8]]
      var cx = m[0] + m[3]
      var cy = m[1] + m[4]
      var cr = m[2] * 0.92
      self.moons.push([self.layer(m[0], m[1], m[2] + 1.2, 0xC0B890, 0x605838, [cx, cy, cr + 1.2]),
                       self.layer(m[0], m[1], m[2], 0xFFF6D0, 0xD9C98C, [cx, cy, cr])])
    end
    # Star positions (x, y pairs): clear night, partly cloudy night, showers at night
    self.sky = [[2,2, 13,12, 4,12, 12,1, 1,8, 14,6], [2,2, 6,1, 14,13], [2,1, 6,2]]

    self.traw = store.get("temp")
    self.wk = store.get("wk", -1)
    self.wh = store.get("wh", 0)
    self.qi = store.get("qi", 1.0)
    self.sl = clamp(store.get("sl", 0.0), -0.4, 0.4)
    self.wsv = store.get("wsv", 0)
    self.ticks = 0
    self.age = 9999
    self.busy = false
    self.t0 = now_ms()
    var tc = self.tcol
    self.tg5 = store.get("tgrad", false) ? self.shade5(tc) : [tc, tc, tc, tc, tc]
    self.dom = -1
    self.wdn = -1
    self.dmin = -1
    self.mo = 1
    self.yr = 2000
    self.pdom = -1
    self.tst = nil
    self.tpend = false
    self.cap = nil
    self.gx = 0
    self.gs = 1.0
    self.gf = 1.0
    self.gx0 = 0
    self.gx1 = 51
    self.ox = 0
    self.swap = store.get("swap", false)
    self.anim = store.get("anim", "Slide-up")
    self.trend = store.get("trend", true)
    self.tdir = store.get("tdir", 0)
    self.tpk = nil
    self.tpg = nil
    self.night = store.get("night", false)
    self.nfrom = int(store.get("nfrom", 23))
    self.nto = int(store.get("nto", 7))
    self.nbri = int(store.get("nbri", 30)) / 100.0
    self.rq = store.get("rq")
    self.rt = store.get("rt")
    self.rmode = store.get("rain", "When-rain")
    self.sr = store.get("sr")
    self.su = store.get("su")
    self.nyfw = store.get("nyfw", true)
    self.chime = store.get("chime", false)
    self.chsnd = string.toupper(str(store.get("chsnd", "HAPPY")))
    self.chfrm = int(store.get("chfrm", 8))
    self.chto = int(store.get("chto", 22))
    self.chtst = store.get("chtst", false) ? 3 : -1   # seconds until the test chime
    self.lasth = -1
    self.chat = nil
    self.chper = {}                               # hour -> sound name, from "7=WESTMINSTER, 12=CUCKOO"
    for part : string.split(str(store.get("chper", "")), ",")
      var kv = string.split(part, "=")
      if size(kv) == 2
        var hs = ""
        for j : 0 .. size(kv[0]) - 1 if kv[0][j] >= "0" && kv[0][j] <= "9" hs += kv[0][j] end end
        var nm = ""
        for j : 0 .. size(kv[1]) - 1 if kv[1][j] != " " nm += kv[1][j] end end
        if hs != "" && int(hs) <= 23 && nm != "" self.chper[int(hs)] = string.toupper(nm) end
      end
    end
    self.fws = nil
    self.faces = ["Standard", "Flip-clock", "Big-clock", "Rolling", "Word-clock", "Analog", "Morph", "Particles", "Pong",
                  "Breakout", "Snake", "Runner", "Space-Defender", "Pixel-Rain", "Blocks", "Binary"]
    self.cstyles = ["Sheet", "Rings", "Pad", "Minimal", "Seasonal"]
    self.btns = store.get("btns", true)
    self.rprio = store.get("rprio", true)
    self.lbl = nil
    self.icew = store.get("ice", true)
    self.bat = store.get("bat", true)
    self.batl = int(store.get("batl", 20))
    self.bats = store.get("bats", true)
    self.batv = nil
    self.batw = false
    self.tmr = store.get("tmr", true)
    self.tsnd = string.toupper(str(store.get("tsnd", "ALARM")))
    var TL = {"10-s": 10, "30-s": 30, "1-min": 60, "2-min": 120, "5-min": 300, "Until-stopped": 86400}
    self.trep = TL.find(str(store.get("tlen", "1-min")), 60)
    self.tkeep = store.get("tkeep", true)
    if self.tm == nil                             # a running timer survives saving the settings
      self.tm = 0
      self.tdur = int(store.get("tlast", 300))
      self.tpz = false
      self.tact = 0
    end
    self.ice = 0
    self.hol = store.get("hol", "Netherlands")
    self.hd = nil
    self.ico = self.icons()
    self.f3 = self.font3()
    # Fixed tables, made once: 5x7 digits (rows as 5-bit masks), morph segments (normal, for a 1),
    # ice crystal, runner sprite and colours, brick rainbow
    self.d7 = [[31,17,17,17,17,17,31], [4,12,4,4,4,4,14], [31,1,1,31,16,16,31], [31,1,1,15,1,1,31],
                [17,17,17,31,1,1,1], [31,16,16,31,1,1,31], [31,16,16,31,17,17,31], [31,1,1,1,1,1,1],
                [31,17,17,31,17,17,31], [31,17,17,31,1,1,31]]
    self.sg = [[[0, 0, 5, 0], [5, 2, 5, 6], [5, 6, 5, 10], [0, 12, 5, 12], [0, 6, 0, 10], [0, 2, 0, 6], [0, 6, 5, 6]],
               [[0, 0, 5, 0], [5, 0, 5, 6], [5, 6, 5, 12], [0, 12, 5, 12], [0, 6, 0, 10], [0, 2, 0, 6], [0, 6, 5, 6]]]
    self.flk = ["....#....", ".#..#..#.", "..#.#.#..", "...###...", "#########",
                "...###...", "..#.#.#..", ".#..#..#.", "....#...."]
    self.rsp = [[".....", "..w..", ".bbb.", ".sse.", ".ooos", ".oo.."],
                {"w": 0xFFFFFF, "b": 0x3070FF, "s": 0xFFC090, "e": 0x303040, "o": 0xFF7A20, "d": 0x8A5A30}]
    self.rbw = [0xFF4848, 0xFF9030, 0xFFE040, 0x50E070, 0x48A8FF]
    self.bdays = []                               # [day, month, name] lists
    var E = string.split(str(store.get("bdays", "")), ",")
    for v : E
      var d = 0
      var m = 0
      var nm = ""
      var p = 0                                   # 0 = reading the day, 1 = the month, 2 = the name
      for j : 0 .. size(v) - 1
        var ch = v[j]
        if p == 2
          if nm != "" || ch != " " nm += ch end
        elif ch >= "0" && ch <= "9"
          if p == 0 d = d * 10 + int(ch) else m = m * 10 + int(ch) end
        elif d > 0 && p == 0
          p = 1                                   # any separator: - . / or a space
        elif m > 0
          p = 2                                   # after the month: the name
          if ch != " " nm += ch end
        end
      end
      while size(nm) > 0 && nm[size(nm) - 1] == " " nm = nm[0 .. size(nm) - 2] end   # no trailing spaces
      if d >= 1 && d <= 31 && m >= 1 && m <= 12 self.bdays.push([d, m, string.toupper(nm)]) end
    end
    self.pa = nil
    self.pb = nil
    self.pk = nil
    self.dstr = nil
    self.wkey = nil
    self.rshow = 0
    self.wat = 0
    self.fold = [-3, -3, -3, -3]
    self.fpre = [-3, -3, -3, -3]
    self.fat = [0, 0, 0, 0]
    self.pq = [nil, nil, nil, nil]
    self.pin = 0
    self.pg = nil
    self.ph = []
    if store.get("sym", true) self.ph.push(1) end
    if self.rmode != "Off" self.ph.push(5) end
    if store.get("tmp", true) self.ph.push(2) end
    if store.get("sunp", true) self.ph.push(3) end
    var X = []                                    # only shown on the day or when needed:
    if self.icew X.push(6) end                    # black ice, low battery, holiday, birthday name
    if self.bat X.push(8) end
    if self.hol != "Off" X.push(7) end
    X.push(4)
    var P = []
    if store.get("cal", true) || size(self.ph) == 0 P.push(0) end   # after the calendar, else last
    if size(P) > 0 for k : X P.push(k) end end
    for k : self.ph P.push(k) end
    if P[0] != 0 for k : X P.push(k) end end
    self.ph = P
    self.demo = store.get("demo", false)
    self.dcyc = 0
    self.dtk = 0
    if self.demo                                  # every part, quickly, with made-up data where needed
      self.slot = 3500
      self.ph = [0, 6, 8, 7, 4, 1, 5, 2, 3]
      self.batv = 12
      self.ice = 2
      if self.wk < 0 self.wk = 0 end
      if self.traw == nil self.traw = 12.0 end
    end
    self.pi = 0
    self.pp = -1
    self.ps = now_ms()
    self.tp = self.ps
    self.layout()
  end

  # ---------- colour and pixel helpers ----------
  # Colour c at brightness f (0..1)
  def dim(c, f)
    if f >= 1 return c end
    if f <= 0 return 0 end
    return (int(((c >> 16) & 0xFF) * f) << 16) + (int(((c >> 8) & 0xFF) * f) << 8) + int((c & 0xFF) * f)
  end

  # From colour a towards colour b by f (0..1), per channel
  def blend(a, b, f)
    if f <= 0 return a end
    if f >= 1 return b end
    var r = (a >> 16) & 0xFF
    var g = (a >> 8) & 0xFF
    var u = a & 0xFF
    r = int(r + (((b >> 16) & 0xFF) - r) * f + 0.5)
    g = int(g + (((b >> 8) & 0xFF) - g) * f + 0.5)
    u = int(u + ((b & 0xFF) - u) * f + 0.5)
    return (r << 16) + (g << 8) + u
  end

  # Soft start and stop for animations (half a cosine wave)
  def smooth(t)
    if t <= 0 return 0.0 end
    if t >= 1 return 1.0 end
    return 0.5 - 0.5 * math.cos(t * math.pi)
  end

  # Mix colour c into the 16x16 symbol buffer at x, y with opacity a
  def put(x, y, c, a)
    if a <= 0.02 || x < 0 || y < 0 || x >= 16 || y >= 16 return end
    x = int(x)
    y = int(y)
    var b = self.buf
    var j = (y << 4) + x
    b[j] = a >= 0.98 ? c : self.blend(b[j], c, a)
  end

  # A dot between pixels, shared over the four around it, so slow movement stays smooth
  def soft(x, y, c, a)
    var ix = math.floor(x)
    var iy = math.floor(y)
    var u = x - ix
    var v = y - iy
    ix = int(ix)
    iy = int(iy)
    self.put(ix, iy, c, a * (1 - u) * (1 - v))
    self.put(ix + 1, iy, c, a * u * (1 - v))
    self.put(ix, iy + 1, c, a * (1 - u) * v)
    self.put(ix + 1, iy + 1, c, a * u * v)
  end

  # A round, smooth-edged disc, worked out once: [x0, y0, w, h, colours, opacity].
  # The colour runs from cin in the middle to cout at the edge; cut = [x, y, r] bites a circle out (moon).
  def layer(cx, cy, r, cin, cout, cut)
    var x0 = int(cx - r - 1)
    var y0 = int(cy - r - 1)
    var w = int(cx + r + 2) - x0
    var h = int(cy + r + 2) - y0
    var C = []
    var A = []
    for y : y0 .. y0 + h - 1
      for x : x0 .. x0 + w - 1
        var ex = x + 0.5 - cx
        var ey = y + 0.5 - cy
        var d = math.sqrt(ex * ex + ey * ey)
        var a = clamp(r + 0.5 - d, 0.0, 1.0)
        if cut != nil
          ex = x + 0.5 - cut[0]
          ey = y + 0.5 - cut[1]
          a = a * (1 - clamp(cut[2] + 0.5 - math.sqrt(ex * ex + ey * ey), 0.0, 1.0))
        end
        A.push(a)
        C.push(self.blend(cin, cout, clamp(d / r, 0.0, 1.0)))
      end
    end
    return [x0, y0, w, h, C, A]
  end

  # Put a layer into the symbol buffer, moved by dx, dy, at opacity a
  def paint(L, dx, dy, a)
    var C = L[4]
    var A = L[5]
    var i = 0
    for y : 0 .. L[3] - 1
      for x : 0 .. L[2] - 1
        if A[i] > 0 self.put(L[0] + x + dx, L[1] + y + dy, C[i], A[i] * a) end
        i += 1
      end
    end
  end

  # ---------- weather symbol pieces ----------
  # Cloud k (top, shower, low, back, part) in palette p, shifted dx; colours are cached per pair
  def cld(k, p, dx)
    var id = k + p
    var L = self.lc.find(id)
    if L == nil
      var s = self.cs[k]
      var P = self.pal[p]
      var C = []
      for v : s[5] C.push(self.blend(P[1], P[0], v)) end
      L = [s[0], s[1], s[2], s[3], C, s[4]]
      self.lc[id] = L
    end
    self.paint(L, dx, 0, 1.0)
  end

  # Sun n (0 big, 1 behind a cloud, 2 small with showers): soft glow, eight slowly turning rays, every
  # other ray breathing, then the disc on top
  def sun(n, t)
    var S = self.suns[n]
    var cx = S[0]
    var cy = S[1]
    var r = S[2]
    self.paint(S[3], 0, 0, 0.18 + 0.06 * math.sin(t * 2))
    for i : 0 .. 7
      var a = i * 0.785398 + t * 0.35
      var br = i % 2 ? 0.55 + 0.45 * math.sin(t * 3 + i * 1.570796) : 1.0
      var ca = math.cos(a)
      var sa = math.sin(a)
      self.soft(cx + ca * (r + 1.7) - 0.5, cy + sa * (r + 1.7) - 0.5, 0xFFC840, br)
      self.soft(cx + ca * (r + 2.6) - 0.5, cy + sa * (r + 2.6) - 0.5, 0xFFC840, br * 0.75)
      self.soft(cx + ca * (r + 3.4) - 0.5, cy + sa * (r + 3.4) - 0.5, 0xFF9020, br * 0.5)
    end
    self.paint(S[4], 0, 0, 1.0)
  end

  # Crescent moon n (0 big, 1 behind a cloud, 2 small with showers) with a faint halo
  def moon(n)
    var M = self.moons[n]
    self.paint(M[0], 0, 0, 0.18)
    self.paint(M[1], 0, 0, 1.0)
  end

  # Twinkling stars at x, y pairs; spark: the first one flares into a little cross now and then
  def stars(P, t, spark)
    var i = 0
    while i < size(P)
      var w = 0.5 + 0.5 * math.sin(t * (1.1 + i * 0.21) + i * 1.7)
      var c = (i / 2) % 2 == 0 ? 0xFFFFFF : 0xBFD0FF
      self.put(P[i], P[i + 1], c, 0.2 + 0.8 * w * w)
      if spark && i == 0 && w > 0.9
        self.put(P[0] + 1, P[1], c, 0.35)
        self.put(P[0] - 1, P[1], c, 0.35)
        self.put(P[0], P[1] + 1, c, 0.35)
        self.put(P[0], P[1] - 1, c, 0.35)
      end
      i += 2
    end
  end

  # Falling weather from row y0 down: kind 0 rain, 1 drizzle, 2 snow, 3 hail. n grows with the real
  # amount (qi), wind slants the fall (sl px sideways per px down), o picks other random values.
  def drops(kind, n, o, x0, w, y0, spd, c, t)
    var R = self.rnd
    var span = 17.0 - y0
    var sl = self.sl
    n = clamp(int(n * self.qi + 0.5), 2, 16)
    for i : 0 .. n - 1
      var y = y0 + (t * spd * (0.85 + 0.3 * R[(i + o + 40) % 96]) + R[(i + o + 70) % 96] * span) % span
      # start under the cloud (it drifts by ddx); the slant is centred so the fall stays below it
      var x = x0 + self.ddx + R[(i + o) % 96] * w + sl * (y - y0 - span * 0.5)
      if x < x0 + self.ddx - 0.5 || x > x0 + self.ddx + w + 0.5 continue end
      if kind == 0
        var xi = int(x + 0.5)
        var yi = int(y + 0.5)
        self.put(xi, yi, c, 1.0)
        self.put(int(xi - sl + 0.5), yi - 1, c, 0.45)
        self.put(int(xi - 2 * sl + 0.5), yi - 2, c, 0.15)
        if y > 15.2                                # a small splash on the ground
          var u = (y - 15.2) / (span * 0.12 + 0.01)
          self.put(x - 1 - u, 15, c, 0.5 * (1 - u))
          self.put(x + 1 + u, 15, c, 0.5 * (1 - u))
        end
      elif kind == 1
        self.put(x, y, c, 0.85 - 0.5 * (y - y0) / span)
      elif kind == 2
        var sx = int(x + math.sin(t * 1.8 + i * 1.9) * 1.1 + 0.5)
        var yi = int(y + 0.5)
        self.put(sx, yi, c, 1.0)
        if i % 4 == 0 && int(t * 3 + i) % 4 == 0   # now and then a flake glints
          self.put(sx + 1, yi, c, 0.4)
          self.put(sx - 1, yi, c, 0.4)
          self.put(sx, yi + 1, c, 0.4)
          self.put(sx, yi - 1, c, 0.4)
        end
      else
        if y > 15 y = 15 - (y - 15) * 1.6 end      # pellets bounce once
        self.put(x, y, c, 1.0)
        self.put(x, y - 1, c, 0.25)
      end
    end
  end

  # Dry right now but showers about: one pale drop (or flake) slips out of the cloud every 3.2 s
  def hint(cx, y0, t)
    if self.wh == 0 return end
    var u = t % 3.2
    if u > 1.4 return end
    var a = clamp(u / 0.25, 0.0, 1.0) * (1 - clamp((u - 0.9) / 0.5, 0.0, 1.0))
    var snow = self.wh == 2
    self.soft(cx + (snow ? math.sin(t * 3) * 0.8 : 0), y0 + u * 2.4, snow ? 0xE8F0FF : 0x5AA0F0, a)
  end

  # The weather symbol k into the buffer; t = seconds
  def icon(k, t)
    var b = self.buf
    for i : 0 .. 255 b[i] = 0 end
    var dx = int(math.floor(math.sin(t * (0.5 + min(self.wsv, 50) / 40.0)) * 0.9 + 0.5))   # clouds drift, faster in wind
    self.ddx = dx
    if k == 0
      self.sun(0, t)
    elif k == 1
      self.stars(self.sky[0], t, true)
      var u = t % 6.0                              # a shooting star every 6 s
      if u < 0.8
        for j : 0 .. 5 self.soft(1 + u * 14 - j * 0.9, 1 + u * 6 - j * 0.38, 0xFFFFFF, (1 - u / 0.8) * (1 - j * 0.16)) end
      end
      self.moon(0)
    elif k == 2 || k == 13
      if k == 2 self.sun(1, t) else self.stars(self.sky[1], t, false) self.moon(1) end
      self.cld("part", "white", dx)
      self.hint(7 + dx, 12.5, t)
    elif k == 3
      self.cld("back", "back", -dx)
      self.cld("low", "white", dx)
      self.hint(8 + dx, 13, t)
    elif k == 4
      var j = 0
      for y0 : [2.5, 6.0, 9.5, 13.0]                # four slow fog bands
        var spd = (0.9 + j * 0.35) * (j % 2 ? 1 : -1)
        for x : 0 .. 15
          var v = 0.5 + 0.5 * math.sin(x * 0.45 + t * spd + j * 2.1)
          var w = 0.5 + 0.5 * math.sin(x * 0.23 - t * spd * 0.6 + j)
          self.soft(x, y0 + math.sin(t * 0.8 + j + x * 0.2) * 0.4, 0xD4DAE2, 0.15 + 0.55 * v * w)
        end
        j += 1
      end
    elif k == 5
      self.drops(1, 7, 0, 2, 12, 8.5, 3.2, 0xA8D0FF, t)
      self.cld("top", "white", dx)
    elif k == 6
      self.drops(0, 10, 0, 2, 12, 8.5, 11.0, 0x4C9EFF, t)
      self.cld("top", "rain", dx)
    elif k == 7 || k == 12
      if k == 7 self.sun(2, t) else self.stars(self.sky[2], t, false) self.moon(2) end
      self.drops(0, 6, 10, 1.5, 9, 10.5, 10.0, 0x4C9EFF, t)
      self.cld("shower", "white", dx)
    elif k == 8
      self.drops(2, 10, 0, 2, 12, 8.5, 2.4, 0xFFFFFF, t)
      for x : 0 .. 15 self.put(x, 15, 0xE8EEF6, 0.35 + 0.25 * math.sin(x * 1.3)) end   # thin snow cover
      self.cld("top", "white", dx)
    elif k == 9
      var u = t % 3.6
      var fl = u < 0.12 || (u > 0.22 && u < 0.32)  # double flash
      self.drops(0, 7, 5, 2, 12, 8.5, 11.0, 0x3A6CC0, t)
      if u < 0.6                                   # a new zigzag for every strike
        var a = fl ? 1.0 : clamp(1 - (u - 0.32) / 0.28, 0.0, 1.0)
        var R = self.rnd
        var sd = int(t / 3.6) * 7 + 3
        var x = 8 + (R[sd % 96] - 0.5) * 4
        for y : 8 .. 15
          self.soft(x - 0.5, y, 0xFFE680, 0.3 * a)
          self.soft(x + 0.5, y, 0xFFE680, 0.3 * a)
          self.soft(x, y, 0xFFFFF0, a)
          x += (R[(sd + y) % 96] - 0.5) * 2.4
        end
        if fl
          for gx : 0 .. 15 self.put(gx, 15, 0x9090B0, 0.35) end
        end
      end
      self.cld("top", fl ? "flash" : "storm", dx)
    elif k == 10
      self.drops(3, 8, 0, 2, 12, 8.5, 12.0, 0xE6F6FF, t)
      self.cld("top", "rain", dx)
    elif k == 11
      var spd = 2.6 + min(self.wsv, 80) / 25.0
      var j = 0
      for y0 : [4.0, 8.0, 12.0]                     # wavy streamlines with a gust running along
        var head = (t * spd * 4 + j * 9) % 26 - 5
        for xi : 0 .. 31
          var x = xi * 0.5
          var d = head - x
          var a = 0.3 + (d >= 0 && d < 7 ? 0.7 * (1 - d / 7.0) : 0)
          self.soft(x, y0 + math.sin(x * 0.5 + t * spd * 0.6 + j * 1.3) * 0.7, self.blend(0x7FA4BC, 0xF4FCFF, a), a * 0.75)
        end
        j += 1
      end
      var u = (t * 0.45) % 1.0                     # a leaf tumbling through
      var lx = u * 18 - 1
      var ly = 6 + math.sin(u * 9) * 3
      self.soft(lx, ly, 0xE0A030, 1.0)
      self.soft(lx + math.cos(t * 7) * 0.8, ly + math.sin(t * 7) * 0.8, 0x80B040, 0.8)
    elif k == 14
      self.drops(0, 5, 0, 2, 12, 8.5, 10.0, 0x4C9EFF, t)
      self.drops(2, 5, 30, 2, 12, 8.5, 2.4, 0xFFFFFF, t)
      self.cld("top", "rain", dx)
    end
  end

  # ---------- weather data ----------
  # Temperature (°C) to colour along self.heatmap
  def heat(v)
    var H = self.heatmap
    if v <= H[0][0] return H[0][1] end
    for i : 1 .. size(H) - 1
      if v < H[i][0]
        var p = H[i - 1]
        return self.blend(p[1], H[i][1], (v - p[0]) / (H[i][0] - p[0] + 0.0))
      end
    end
    return H[size(H) - 1][1]
  end

  # Five row colours for block digits: brighter on top, deeper at the bottom
  def shade5(c)
    return [self.blend(c, 0xFFFFFF, 0.25), self.blend(c, 0xFFFFFF, 0.1), c, self.dim(c, 0.8), self.dim(c, 0.62)]
  end


  # ---------- date ----------
  # Local time minus UTC in seconds, from the clock's own hour/minute/second
  def tzo()
    var now = epoch_ms() / 1000
    var off = hour() * 3600 + minute() * 60 + second() - now % 86400
    if off > 50400 off -= 86400 end
    if off < -43200 off += 86400 end
    return off
  end

  def ml(m, y)
    if m == 2 return (y % 4 == 0 && (y % 100 != 0 || y % 400 == 0)) ? 29 : 28 end
    return (m == 4 || m == 6 || m == 9 || m == 11) ? 30 : 31
  end

  # Today's date, once a minute; a new day tears the sheet off
  def dcalc()
    var e = epoch_ms()
    if e < 0 || hour() < 0 return end
    var z = (e / 1000 + self.tzo()) / 86400       # days since 1970-01-01 (a Thursday)
    var wd = (z + 3) % 7
    z += 719468                                   # civil date from days (H. Hinnant)
    var era = z / 146097
    var doe = z - era * 146097
    var yoe = (doe - doe / 1460 + doe / 36524 - doe / 146096) / 365
    var doy = doe - (365 * yoe + yoe / 4 - yoe / 100)
    var mp = (5 * doy + 2) / 153
    var d = doy - (153 * mp + 2) / 5 + 1
    var m = mp < 10 ? mp + 3 : mp - 9
    var y = yoe + era * 400 + (m <= 2 ? 1 : 0)
    if self.dom > 0 && d != self.dom && self.canim
      self.pdom = self.dom
      if self.ph[self.pi] == 0 self.tst = now_ms() else self.tpend = true end
      self.fws = nil
    end
    self.dom = d
    self.wdn = wd
    self.mo = m
    self.yr = y
    self.dstr = self.dtext()
    self.hd = self.holiday()
    if self.tst != nil && self.fws == nil && self.special() self.fws = self.tst + 1600 end
  end

  def two(v)
    return v < 10 ? "0" + str(v) : str(v)
  end

  # Month and year as text (the day is on the calendar), following order, separator, year and name settings
  def dtext(noyear)
    var MN = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]
    var y = noyear || self.dyr == "Hidden" ? nil : (self.dyr == "4-digits" ? str(self.yr) : self.two(self.yr % 100))
    var m = self.mname ? MN[self.mo - 1] : self.two(self.mo)
    if y == nil return m end
    var sp = self.mname ? " " : (self.dsep == "Slash" ? "/" : (self.dsep == "Dash" ? "-" : "."))
    return self.dord == "Year-month" ? y + sp + m : m + sp + y
  end

  # ---------- block digits ----------
  def wid(g, nar)
    var w = 0
    for d : g w += self.step(d, nar) end
    return w
  end

  # Column step for block digit d (its width plus a 1 px gap) in font nar
  def step(d, nar)
    if nar == 3 return 7 end
    if d == 1 return nar == 2 ? 6 : 5 end
    return nar == 2 ? 8 : (nar ? 6 : 7)
  end

  # Block digit d at x, y: 3x5 cells, 2 px wide (narrow: 2-1-2, nar = 2: 2-3-2) and sy px tall; only rows c0..c1 drawn
  def digx(d, x, y, g5, nar, sy, c0, c1)
    if d < 0 return end
    var blk = nar == 3                            # plain 3x5 block font, also for the 1
    var b = self.f35[d]
    var H = type(sy) == 'int' ? [sy, sy, sy, sy, sy] : sy   # px per cell row, or a list of 5 heights
    var top = y
    for r : 0 .. 4
      var bot = top + H[r] - 1
      var t0 = top
      top = bot + 1
      if t0 < c0 t0 = c0 end
      if bot > c1 bot = c1 end
      if t0 <= bot
        for k : 0 .. 2
          var on = d == 1 && !blk ? (k == 1 || (k == 0 && r == 1)) : ((b[r] >> (2 - k)) & 1) == 1
          if on
            var bx = x + k * 2
            var bw = 2
            if nar == 2                           # wide: 2-3-2 = 7 px
              bx = x + (k == 0 ? 0 : (k == 1 ? 2 : 5))
              bw = k == 1 ? 3 : 2
            elif nar && !blk && d != 1
              bx = x + (k == 0 ? 0 : k + 1)
              bw = k == 1 ? 1 : 2
            end
            self.box(bx, t0, bw, bot - t0 + 1, g5[r])
          end
        end
      end
    end
  end

  def dig(d, x, y, g5, nar)
    self.digx(d, x, y, g5, nar, 2, -99, 99)
  end

  # Day number on the calendar with the weekday: 5x7, 1 px strokes (rows as 5-bit masks)
  def day7(d, x, y, c, c0, c1)
    var F = self.d7
    var s = str(d)
    for i : 0 .. size(s) - 1
      var R = F[int(s[i])]
      for r : 0 .. 6
        if y + r >= c0 && y + r <= c1
          for k : 0 .. 4
            if (R[r] >> (4 - k)) & 1 self.box(x + k, y + r, 1, 1, c) end
          end
        end
      end
      x += 6
    end
  end

  # 3x5 letter font (M, N and W wider) for the weekday names and the birthday names
  def font3()
    return {"A": ["###", "#.#", "###", "#.#", "#.#"], "B": ["##.", "#.#", "##.", "#.#", "##."],
            "C": ["###", "#..", "#..", "#..", "###"], "D": ["##.", "#.#", "#.#", "#.#", "##."],
            "E": ["###", "#..", "##.", "#..", "###"], "F": ["###", "#..", "##.", "#..", "#.."],
            "G": ["###", "#..", "#.#", "#.#", "###"], "H": ["#.#", "#.#", "###", "#.#", "#.#"],
            "I": ["###", ".#.", ".#.", ".#.", "###"], "J": ["..#", "..#", "..#", "#.#", "###"],
            "K": ["#.#", "#.#", "##.", "#.#", "#.#"], "L": ["#..", "#..", "#..", "#..", "###"],
            "M": ["#...#", "##.##", "#.#.#", "#...#", "#...#"], "N": ["#..#", "##.#", "#.##", "#..#", "#..#"],
            "O": ["###", "#.#", "#.#", "#.#", "###"], "P": ["###", "#.#", "###", "#..", "#.."],
            "Q": ["###", "#.#", "#.#", "###", "..#"], "R": ["##.", "#.#", "##.", "#.#", "#.#"],
            "S": ["###", "#..", "###", "..#", "###"], "T": ["###", ".#.", ".#.", ".#.", ".#."],
            "U": ["#.#", "#.#", "#.#", "#.#", "###"], "V": ["#.#", "#.#", "#.#", "#.#", ".#."],
            "W": ["#...#", "#...#", "#.#.#", "##.##", "#...#"], "X": ["#.#", "#.#", ".#.", "#.#", "#.#"],
            "Y": ["#.#", "#.#", ".#.", ".#.", ".#."], "Z": ["###", "..#", ".#.", "#..", "###"],
            "0": ["###", "#.#", "#.#", "#.#", "###"], "1": [".#", "##", ".#", ".#", ".#"],
            "2": ["###", "..#", "###", "#..", "###"], "3": ["###", "..#", "###", "..#", "###"],
            "4": ["#.#", "#.#", "###", "..#", "..#"], "5": ["###", "#..", "###", "..#", "###"],
            "6": ["###", "#..", "###", "#.#", "###"], "7": ["###", "..#", "..#", "..#", "..#"],
            "8": ["###", "#.#", "###", "#.#", "###"], "9": ["###", "#.#", "###", "..#", "###"],
            "&": [".#.", "#.#", ".#.", "#.#", ".##"], "-": ["...", "...", "###", "...", "..."],
            "%": ["#.#", "..#", ".#.", "#..", "#.#"], ".": [".", ".", ".", ".", "#"], "'": ["#", "#", ".", ".", "."], "!": ["#", "#", "#", ".", "#"],
            ":": [".", "#", ".", "#", "."], " ": ["..", "..", "..", "..", ".."]}
  end

  # Width of s in the 3x5 letter font; characters it does not have are skipped
  def w3(s)
    var w = -1
    for i : 0 .. size(s) - 1
      var g = self.f3.find(s[i])
      if g != nil w += size(g[0]) + 1 end
    end
    return w
  end

  # s in the 3x5 letter font from x, y; c is one colour or a list used letter by letter; rows c0..c1 only.
  # Returns the column after the text.
  def say(s, x, y, c, c0, c1)
    var n = 0
    for i : 0 .. size(s) - 1
      var g = self.f3.find(s[i])
      if g != nil
        var col = type(c) == 'int' ? c : c[n % size(c)]
        for r : 0 .. 4
          if y + r >= c0 && y + r <= c1
            for k : 0 .. size(g[r]) - 1
              if g[r][k] == "#" self.box(x + k, y + r, 1, 1, col) end
            end
          end
        end
        x += size(g[0]) + 1
        if s[i] != " " n += 1 end
      end
    end
    return x
  end

  # Names of everyone with a birthday today, joined with &
  def bname()
    if self.demo return "ANNA & PIET" end
    var s = ""
    if self.dom <= 0 return s end
    for b : self.bdays
      if b[0] == self.dom && b[1] == self.mo && b[2] != ""
        s += (s != "" ? " & " : "") + b[2]
      end
    end
    return s
  end

  # The birthday name in coloured letters, scrolling through the slot when it is too long; confetti around it
  def namev(oy, t)
    var s = self.bname()
    var x = self.sx(s, t)
    var C = [0xFF5A5A, 0xFFD040, 0x50E080, 0x50B0FF, 0xFF70E0]
    var L = []                                    # letter colours, a different start every day
    for i : 0 .. 4 L.push(C[(i + self.dom) % 5]) end
    self.say(s, x, 5 + oy, L, -99, 99)
    for i : 0 .. 6                                # confetti falls above and below the name
      var y = int(t * (5 + i % 3) + i * 2.3) % 16
      if y < 4 || y > 10
        self.dot((i * 7 + 2 + int(t * 0.8)) % 16, y + oy, C[i % 5])
      end
    end
  end

  # Start column of s in the 3x5 font: centred, or when too long in from the right and out at the left
  # within the slot
  def sx(s, t)
    var w = self.w3(s)
    if w <= 15 return (17 - w) / 2 end
    var dur = self.slot / 1000.0 - 0.8
    var v = (w + 17) / (dur > 1 ? dur : 1.0)
    if v < 10 v = 10.0 end
    return 16 - int(t * v)
  end

  # Weekday name centred in the 15 columns of the calendar head
  def dname(s, x0, y, c, c0, c1)
    self.say(s, x0 + (15 - self.w3(s)) / 2, y, c, c0, c1)
  end

  # Small 3x5 digit, 1 px per cell
  def dig1(d, x, y, c, sy)
    var b = self.f35[d]
    for r : 0 .. 4
      for k : 0 .. 2
        if (b[r] >> (2 - k)) & 1 self.box(x + k, y + r * sy, 1, sy, c) end
      end
    end
  end

  # A row of digits that drop in one after another and bounce once (calendar day number)
  def drop(g, x, y, g5, nar, t)
    var i = 0
    var yo = 0
    for d : g
      if t >= 0
        var e = clamp((t - 0.1 - i * 0.12) / 0.5, 0, 1)
        if e < 0.75                               # falls in from above, speeding up
          var f = 1 - e / 0.75
          yo = -int(f * f * 11 + 0.5)
        else                                      # and bounces up once, a pixel or so
          yo = -int(math.sin((e - 0.75) * 4 * math.pi) * 1.5 + 0.5)
        end
      end
      self.digx(d, x, y + yo, g5, nar, 2, -99, 99)
      x += self.step(d, nar)
      i += 1
    end
  end

  # Temperature in the 16 columns: the clock's digits plus a degree sign if there is room; too wide -> small text
  def layout()
    self.tg = nil
    self.ttx = nil
    if self.traw == nil return end
    var v = self.unit == "F" ? self.traw * 1.8 + 32 : self.traw
    var r = int(v + (v >= 0 ? 0.5 : -0.5))
    var g = []
    if r < 0 g.push(10) end
    var s = str(r < 0 ? -r : r)
    for i : 0 .. size(s) - 1 g.push(int(s[i])) end
    var tc = store.get("tcm", "By-temperature") == "Fixed" ? store.get("tfc", 0xFFFFFF) : self.heat(self.traw)
    self.tc5 = store.get("tgr", false) ? self.shade5(tc) : [tc, tc, tc, tc, tc]
    # the same digits as the clock: block font on the flip clock, narrow with seconds, wide otherwise
    self.tnar = self.face == "Flip-clock" ? 3 : (self.secs && self.face != "Big-clock" ? true : 2)
    var w = self.wid(g, self.tnar) - 1
    if w + 4 <= 16
      self.tg = g
      self.tring = 1
      w += 4
    elif w + 3 <= 16                              # room for a small 2x2 degree sign only
      self.tg = g
      self.tring = 2
      w += 3
    elif w <= 16
      self.tg = g
      self.tring = 0
    else
      self.ttx = str(r) + "°"
      return
    end
    self.ttx = (17 - w) / 2                       # start column of the digits
  end

  # ---------- weather data ----------
  def on_body(w)
    self.busy = false
    self.ticks = 60                              # no usable answer: try again in a minute
    if w == nil return end
    var m = re.search("_2m\":([-0-9.]+)", w)
    var c = re.search("code\":(\\d+)", w)
    var dm = re.search("is_day\":(\\d)", w)
    var wm = re.search("wind_speed_10m\":([0-9.]+)", w)
    var cm = re.search("cloud_cover\":(\\d+)", w)
    var sm = re.search("sunshine_duration\":\\[([0-9.]+)", w)
    var pm = re.search("precipitation\":([0-9.]+)", w)
    var dw = re.search("wind_direction_10m\":(\\d+)", w)
    if m == nil || c == nil return end
    var t = num(m[1])
    if t == nil return end
    self.traw = t
    self.layout()

    # Symbols: 0 clear, 1 clear night, 2 partly, 3 cloudy, 4 fog, 5 drizzle, 6 rain, 7 showers,
    # 8 snow, 9 thunder, 10 hail, 11 windy, 12 showers at night, 13 partly at night, 14 sleet
    var k = int(num(c[1]))
    var day = dm == nil || dm[1] == "1"
    var cc = cm == nil ? nil : num(cm[1])
    var ws = wm == nil ? nil : num(wm[1])
    var pr = pm == nil ? nil : num(pm[1])
    var ss = sm == nil ? nil : num(sm[1])
    # WMO weather code: up to this code -> day symbol, night symbol
    var T = [0, 0, 1,  2, 2, 13,  3, 3, 3,  48, 4, 4,  55, 5, 5,  57, 14, 14,  65, 6, 6,  67, 14, 14,
             77, 8, 8,  82, 7, 12,  86, 8, 8,  95, 9, 9,  99, 10, 10]
    var ic = 3
    var q = 0
    while q < size(T)
      if k <= T[q]
        ic = day ? T[q + 1] : T[q + 2]
        break
      end
      q += 3
    end
    var lit = day && ss != nil && ss >= 450         # at least half of the next quarter hour sunny
    var dry = k >= 51 && k <= 86 && pr != nil && pr <= 0   # precipitation reported, none falling here yet
    # Dry sky: the cloud cover decides, unless the sun is clearly out
    if k <= 3 && cc != nil
      ic = cc >= self.cloud && !lit ? 3 : (cc * 2 >= self.cloud ? (day ? 2 : 13) : (day ? 0 : 1))
    end
    if dry                                          # a cloud with a hint of snow or rain falling from it
      self.wh = (k >= 71 && k <= 77) || k >= 85 ? 2 : 1
      ic = cc != nil && cc >= self.cloud ? 3 : (day ? 2 : 13)
    else
      self.wh = 0
    end
    if k <= 48 && ws != nil && ws >= self.wind ic = 11 end
    # More particles in heavier rain or snow; wind direction and speed slant them
    self.qi = pr != nil && pr > 0 ? clamp(0.5 + pr, 0.6, 1.6) : 1.0
    self.wsv = ws == nil ? 0 : ws
    var wd = dw == nil ? nil : num(dw[1])
    self.sl = 0.0
    if ws != nil && wd != nil && ws > 5
      self.sl = -math.sin(math.pi * wd / 180.0) * (ws > 50 ? 0.4 : (ws - 5) * 0.4 / 45.0)
    end
    self.wk = ic
    self.age = 0
    self.ticks = 15 * 60
    store.set("temp", t)
    # Trend: the temperature in 45 minutes against now
    var mT = self.arr(w, "minutely_15", "temperature_2m")
    if mT != nil
      if size(mT) >= 2
        var d = mT[size(mT) > 3 ? 3 : size(mT) - 1] - t
        self.tdir = d >= 0.3 ? 1 : (d <= -0.3 ? -1 : 0)
        store.set("tdir", self.tdir)
      end
    end
    # Rain per quarter hour (mm) and the start of each quarter (unix time)
    var mP = self.arr(w, "minutely_15", "precipitation")
    var tq = self.arr(w, "minutely_15", "time")
    if mP != nil && tq != nil
      var T = []
      for x : tq T.push(int(x)) end
      if size(mP) == size(T) && size(T) >= 4
        self.rq = mP
        self.rt = T
        store.set("rq", mP)
        store.set("rt", T)
      end
    end
    # Sunrise and sunset of today and tomorrow (unix time)
    for j : 0 .. 1
      var mm = re.search((j == 0 ? "sunrise" : "sunset") + "\":\\[([^\\]]*)", w)
      if mm != nil
        var l = []
        for x : string.split(mm[1], ",") if num(x) != nil l.push(int(num(x))) end end
        if size(l) >= 2
          if j == 0 self.sr = l else self.su = l end
          store.set(j == 0 ? "sr" : "su", l)
        end
      end
    end
    # Black ice within 2 hours: freezing rain, or frost meeting rain, snow, a wet road or hoar frost
    var mD = self.arr(w, "minutely_15", "dew_point_2m")
    var mW = self.arr(w, "minutely_15", "weather_code")
    var hP = self.arr(w, "hourly", "precipitation")
    var lo = t
    var wet = pr != nil && pr > 0
    var frz = false
    var snow = false
    var K = [k]
    if mW != nil for v : mW K.push(int(v)) end end
    for v : K
      if v == 56 || v == 57 || v == 66 || v == 67 frz = true end
      if (v >= 71 && v <= 77) || v == 85 || v == 86 snow = true end
    end
    if mT != nil for v : mT if v < lo lo = v end end end
    if mP != nil for v : mP if v > 0 wet = true end end end
    var past = 0.0                                # rain in the last 3 hours (the hours before this one)
    if hP != nil && size(hP) >= 2 for i : 0 .. size(hP) - 2 past += hP[i] end end
    var dew = mD != nil && size(mD) > 0 ? mD[0] : nil
    self.ice = 0
    if frz self.ice = 2                           # freezing rain or drizzle
    elif (wet || snow) && lo <= 1.0 self.ice = lo <= 0 || snow ? 2 : 1
    elif past >= 0.2 && lo <= 0 self.ice = lo <= -1 ? 2 : 1   # a wet road freezing over
    elif lo <= 0 && dew != nil && t - dew <= 1.0 && (cc == nil || cc < 50) self.ice = 1   # hoar frost
    end
    store.set("wk", ic)
    store.set("wh", self.wh)
    store.set("qi", self.qi)
    store.set("sl", self.sl)
    store.set("wsv", self.wsv)
  end

  # Numbers of the list key inside the JSON block blk ("minutely_15", "hourly"); nil when missing
  def arr(w, blk, key)
    var m = re.search(blk + "\":\\{[^}]*\"" + key + "\":\\[([^\\]]*)", w)
    if m == nil return nil end
    var l = []
    for x : string.split(m[1], ",")
      var v = num(x)
      l.push(v == nil ? 0.0 : v)
    end
    return l
  end

  def loop()
    self.ttick(now_ms())
    if self.tpz rotation.pause() end              # any button clears a pause: keep holding
    if hour() < 0 return end
    var h = hour()
    if self.lasth >= 0 && h != self.lasth self.ring(h, false) end   # hour() just ticked over: :00
    self.lasth = h
    if self.chtst >= 0
      self.chtst -= 1
      if self.chtst < 0 self.ring(h, true) end
    end
    var mi = hour() * 60 + minute()
    if mi != self.dmin && !self.demo              # battery once a minute
      self.batv = sensor.battery()                # nil when the clock has no battery
      if self.batlow()
        if !self.batw                             # just dropped below: beep and show the battery tile now
          if self.bats sound.play({"rtttl": "lowbat:d=8,o=5,b=160:e6,c6,8p,e6,c6"}) end
          var j = self.ph.find(8)
          if j != nil && j != self.pi && self.pp != nil
            self.pp = self.pi
            self.tp = self.ps
            self.pi = j
            self.ps = now_ms()
          end
        end
        self.batw = true
      elif self.batv != nil && self.batv >= self.batl + 5
        self.batw = false                         # charged again: warn again next time
      end
    end
    if mi != self.dmin
      self.dmin = mi
      self.dcalc()
    end
    self.age += 1
    if self.busy && self.ticks < 15 * 60 - 120  # no answer within 2 minutes: give up, try again in a minute
      self.busy = false
      self.ticks = 60
    end
    if self.ticks <= 0 && !self.busy
      self.ticks = 15 * 60
      self.busy = true
      http.get(self.url, / b, st -> self.on_body(b), {'find': "\"current\":", 'keep': 6000})
    end
    self.ticks -= 1
  end


  def duration()
    return self.dur * 1000
  end

  def on_show()
    var now = now_ms()
    if store.get("intro", true) self.rshow = now end   # the rolling and flip clocks spin in
    self.pg = nil                                 # pong starts a fresh rally
    self.pi = 0                                  # always start with the first part
    self.pp = -1
    self.ps = now
    if self.dom < 0 self.dcalc() end
    self.tst = nil
    self.tpend = false
    if self.canim && self.dom > 0 && self.ph[0] == 0   # tear yesterday's sheet off
      self.pdom = self.dom > 1 ? self.dom - 1 : self.ml(self.mo == 1 ? 12 : self.mo - 1, self.yr)
      self.tst = now + 400
    end
    self.fws = self.ph[0] == 0 && self.special() ? now + (self.tst != nil ? 2000 : 300) : nil
    var j = self.ph.find(5)
    if j != nil && self.rainsoon()                # rain on its way: start with the rain tile
      self.pi = j
      self.tst = nil
      self.fws = nil
    end
  end

  # Select: straight on to the next part. Left: next clock face, right: next calendar style (both saved);
  # the new name shows in the sidebar for a moment
  def on_button(btn)
    var now = now_ms()
    if self.tm == 3                               # ringing: any button silences it
      self.tstop()
      return true
    end
    if btn == "select" && self.tm > 0 return self.on_knob("press") end   # select confirms like the knob
    if btn == "select"
      self.ps = now - self.slot
      return false
    end
    if !self.btns return false end                # left/right switch apps as usual
    if btn == "left"
      var i = self.faces.find(self.face)
      self.face = self.faces[i == nil ? 0 : (i + 1) % size(self.faces)]
      store.set("face", self.face)
      self.fresh(now)
      self.lbl = [self.face, now]
      return true
    elif btn == "right"
      var i = self.cstyles.find(self.cstyle)
      self.cstyle = self.cstyles[i == nil ? 0 : (i + 1) % size(self.cstyles)]
      store.set("cstyl", self.cstyle)
      self.pa = nil
      self.pb = nil
      self.pk = nil
      var j = self.ph.find(0)                     # show the calendar right away
      if j != nil && j != self.pi
        self.pp = self.pi
        self.tp = self.ps
        self.pi = j
      end
      self.ps = now
      self.lbl = [self.cstyle, now]
      return true
    end
    return false
  end

  # A new clock face: forget the old one's digits and game, start with its intro
  def fresh(now)
    self.fold = [-3, -3, -3, -3]
    self.pq = [nil, nil, nil, nil]
    self.pg = nil
    self.wkey = nil
    self.rshow = now
    self.layout()
  end

  # Can part k be shown right now?
  def ready(k)
    if k == 0 return self.dom > 0 end
    if k == 1 return self.wk >= 0 end
    if k == 4 return self.bname() != "" end
    if k == 6 return self.ice > 0 && self.age < 3 * 3600 end
    if k == 7 return self.hd != nil end
    if k == 8 return self.batlow() end
    if k == 5
      var R = self.rview()
      if R == nil return false end
      if self.rmode == "Always" return true end
      for v : R[0] if v > 0 return true end end
      return false
    end
    if k == 3                                     # sunrise/sunset data that still reaches into the future
      return self.sr != nil && self.su != nil && size(self.sr) >= 2 && size(self.su) >= 1 && epoch_ms() > 0 &&
             epoch_ms() / 1000 < self.sr[1]
    end
    return self.tg != nil || self.ttx != nil
  end


  # ---------- left slot ----------
  # rect_fill, or into the 15x16 page picture while one is being captured
  def box(x, y, w, h, c)
    var P = self.cap
    if P == nil
      x += self.gx + self.ox
      var a = x < self.gx0 ? self.gx0 : x
      var b = x + w - 1 > self.gx1 ? self.gx1 : x + w - 1
      if a > b || h <= 0 return end
      if self.gf < 1
        if self.gf <= 0 return end
        c = self.dim(c, self.gf)
      end
      if self.gs >= 1
        var y0 = y < 0 ? 0 : y
        var y1 = y + h - 1 > 15 ? 15 : y + h - 1
        if y0 <= y1 rect_fill(a, y0, b - a + 1, y1 - y0 + 1, c) end
      else                                        # squashed towards the middle row (flip)
        for yy : y .. y + h - 1
          var my = int(7.5 + (yy - 7.5) * self.gs + 0.5)
          if my >= 0 && my <= 15 rect_fill(a, my, b - a + 1, 1, c) end
        end
      end
      return
    end
    for yy : y .. y + h - 1
      if yy >= 0 && yy <= 15
        for xx : x .. x + w - 1
          if xx >= 0 && xx <= 14 P[yy * 15 + xx] = c ? c : 1 end   # 1 = black but present
        end
      end
    end
  end

  def dot(x, y, c)
    self.box(x, y, 1, 1, c)
  end

  # Plain text only when nothing is shifted or squashed
  def txt(x, y, s, c)
    if self.gs < 1 || self.gf <= 0 return end
    x += self.gx + self.ox
    if x < self.gx0 || x + text_ink_width(s) - 1 > self.gx1 return end
    text(x, y, s, self.gf < 1 ? self.dim(c, self.gf) : c)
  end

  # A sheet as a 15x16 picture (0 = nothing there)
  def capture(wd, d, cd)
    var P = []
    for i : 0 .. 239 P.push(0) end
    self.cap = P
    self.page(0, 0, 0, wd, d, cd, -1, 0, 15)
    self.cap = nil
    return P
  end

  # Page curl: the fold line x + y = k runs from the bottom-right corner to the top-left. Beyond it today's
  # sheet shows (with a soft shadow along the fold); before it yesterday's sheet, partly covered by the
  # folded-over flap, whose back is shaded lighter towards the fold.
  def curl(e, oy, c0, c1)
    var k = 30 - int(self.smooth(e) * 34 + 0.5)
    var A = self.pa
    var B = self.pb
    var back = self.blend(self.cbod, 0x8890A0, 0.35)
    for y : 0 .. 15
      var py = y + oy
      if py >= c0 && py <= c1
        for x : 0 .. 14
          var i = y * 15 + x
          var s = x + y
          var c = 0
          if s > k
            c = B[i]
            if c && s <= k + 1 c = self.dim(c, 0.5) end      # shadow under the fold
            if c && s == k + 2 c = self.dim(c, 0.78) end
          else
            var rx = k - y
            var ry = k - x
            if s < k && rx >= 0 && rx <= 14 && ry >= 0 && ry <= 15 && A[ry * 15 + rx]
              var d = k - s                                   # distance to the fold
              c = self.dim(back, 1.0 - clamp(d * 0.07, 0, 0.45))
            else
              c = A[i]
              if c && s == k c = self.blend(c, 0xFFFFFF, 0.5) end   # the fold edge catches light
            end
          end
          if c self.dot(x, py, c) end
        end
      end
    end
  end

  # rect_fill limited to rows c0..c1
  def rfc(x, y, w, h, c, c0, c1)
    var y1 = y + h - 1
    if y < c0 y = c0 end
    if y1 > c1 y1 = c1 end
    if y1 >= y && w > 0 self.box(x, y, w, y1 - y + 1, c) end
  end

  # One whole calendar sheet (head, weekday, page, day number) shifted by dx, dy; rows c0..c1 only.
  # wd = weekday on the head, d = day number, t = seconds for the drop-in (< 0 = none).
  def page(dx, dy, oy, wd, d, cd, t, c0, c1)
    var hc = self.chdr
    var bc = self.cbod
    var y = dy + oy
    var st = self.cstyle
    if st == "Minimal"                            # no frame: day name in the header colour, big number below
      if cd self.dname(self.dnam[wd], dx, y, hc, c0, c1) end   # rows 0-4, a free row, the number 6-15
      if d > 0 self.num(d, false, dx, cd ? y + 1 : y - 2, t, bc, c0, c1) end
      return
    end
    if st == "Seasonal" hc = self.season()[1] end
    if st == "Pad" y -= 1 end                     # one row up: the sheets below show along the bottom and right
    if cd
      self.rfc(dx, y, 15, 7, hc, c0, c1)
      self.dname(self.dnam[wd], dx, 1 + y, bc, c0, c1)
      self.rfc(dx, 7 + y, 15, 9, bc, c0, c1)
    else
      self.rfc(1 + dx, 1 + y, 13, 1, hc, c0, c1) # rounded corners
      self.rfc(dx, 2 + y, 15, 2, hc, c0, c1)
      self.rfc(dx, 4 + y, 15, 11, bc, c0, c1)
      self.rfc(1 + dx, 15 + y, 13, 1, bc, c0, c1)
    end
    if d > 0 self.num(d, cd, dx, y, t, self.ctxt, c0, c1) end
  end

  # Calendar sheet (with binder rings for the ring calendar). Tear-off: yesterday's sheet shows first,
  # then its bottom-right corner curls up and the page folds away diagonally, revealing today's sheet.
  def sheet(oy, t, rings)
    var cd = self.cday && self.wdn >= 0
    var c0 = oy < 0 ? 0 : oy                      # keep inside the panel while sliding
    var c1 = 15 + oy > 15 ? 15 : 15 + oy
    var e = -1.0
    if self.tst != nil && self.dom > 0
      e = (now_ms() - self.tst) / 1400.0
      if e >= 1
        self.tst = nil
        self.pa = nil
        self.pb = nil
        self.pk = nil
        e = -1.0
      end
    end
    var old = e < 0 && self.tst != nil            # waiting: still yesterday's sheet
    var wdy = (self.wdn + 6) % 7
    if old
      self.page(0, 0, oy, wdy, self.pdom, cd, -1, c0, c1)
    elif e >= 0                                   # the page curls away
      if self.pk != self.tst
        self.pa = self.capture(wdy, self.pdom, cd)
        self.pb = self.capture(self.wdn, self.dom, cd)
        self.pk = self.tst
      end
      self.curl(e, oy, c0, c1)
    else
      self.page(0, 0, oy, self.wdn, self.dom, cd, self.canim ? -1 : t, c0, c1)
    end
    var st = self.cstyle
    if st == "Pad"                                # edges of the sheets underneath
      self.rfc(1, 15 + oy, 15, 1, self.dim(self.cbod, 0.55), c0, c1)
      self.rfc(15, 1 + oy, 1, 14, self.dim(self.cbod, 0.7), c0, c1)
    elif st == "Seasonal"
      self.flurry(oy, c0, c1)
    end
    if rings
      for x : [2, 5, 9, 12]
        if 0 + oy >= c0 self.dot(x, 0 + oy, 0xD0D4DC) end
        if !cd && !old && e < 0
          self.dot(x, 1 + oy, 0x9AA2AE)
          self.dot(x, 2 + oy, 0x5A606C)
        end
      end
    end
  end

  # Season of the current month: [kind 0 winter, 1 spring, 2 summer, 3 autumn, header colour]
  def season()
    var m = self.mo
    var k = m == 12 || m <= 2 ? 0 : (m <= 5 ? 1 : (m <= 8 ? 2 : 3))
    var C = [0x3A7BD5, 0x3FAE49, 0xF0A020, 0xC8501E]
    return [k, C[k]]
  end

  # Seasonal touch over the sheet: snow in winter, blossom in spring, leaves in autumn, a little sun in summer
  def flurry(oy, c0, c1)
    var k = self.season()[0]
    var t = (now_ms() - self.t0) / 1000.0
    if k == 2                                     # sun in the top-right corner, rays twinkling
      var w = 0.5 + 0.5 * math.sin(t * 3)
      self.rfc(13, oy, 2, 1, 0xFFE040, c0, c1)
      self.rfc(14, 1 + oy, 1, 1, 0xFFE040, c0, c1)
      self.rfc(13, 1 + oy, 1, 1, 0xFFB020, c0, c1)
      self.rfc(11, oy, 1, 1, self.dim(0xFFC030, w), c0, c1)
      self.rfc(14, 3 + oy, 1, 1, self.dim(0xFFC030, 1 - w), c0, c1)
      self.rfc(12, 2 + oy, 1, 1, self.dim(0xFFC030, w), c0, c1)
      return
    end
    var C = k == 0 ? [0xFFFFFF, 0xC8DCFF] : (k == 1 ? [0xFF9CC8, 0xFFFFFF] : [0xE07020, 0xD8A020])
    var spd = k == 0 ? 1.6 : (k == 1 ? 1.2 : 2.0)
    for i : 0 .. 3
      var y = (t * spd + i * 4.5) % 19.0 - 2
      var x = int(i * 4 + 2 + math.sin(t * 1.3 + i * 2) * (k == 3 ? 1.5 : 0.8))
      if y >= 0 && x >= 0 && x <= 14 self.rfc(x, int(y) + oy, 1, 1, C[i % 2], c0, c1) end
    end
  end

  # Day number d on the page at dx, y: 5x7 under a weekday head, else the 2x block digits; rows c0..c1 only
  def num(d, cd, dx, y, t, c, c0, c1)
    if cd
      var n = size(str(d))
      self.day7(d, dx + (15 - (n * 6 - 1)) / 2, 8 + y, c, c0, c1)
      return
    end
    var g = []
    var s = str(d)
    for i : 0 .. size(s) - 1 g.push(int(s[i])) end
    var nar = size(g) > 1
    var w = self.wid(g, nar) - 1
    var x = dx + (15 - w) / 2
    if t >= 0
      self.drop(g, x, 5 + y, [c, c, c, c, c], nar, t)
      return
    end
    for dd : g
      self.digx(dd, x, 5 + y, [c, c, c, c, c], nar, 2, c0, c1)
      x += self.step(dd, nar)
    end
  end

  def calv(oy, t)
    self.sheet(oy, t, self.cstyle == "Rings")
    if self.fws != nil
      var ft = (now_ms() - self.fws) / 1000.0
      if ft >= 3 self.fws = nil
      elif ft >= 0 self.fireworks(ft, oy) end
    end
  end

  # Animated weather symbol, fades in
  def symv(oy, t)
    if self.wk < 0
      self.txt(2, 10 + oy, "...", 0x666666)
      return
    end
    self.icon(self.wk, (now_ms() - self.t0) / 1000.0)
    var f = clamp(t / 0.4, 0, 1)
    var fb = self.buf
    for i : 0 .. 255
      var c = fb[i]
      if c self.dot(i % 16, i / 16 + oy, f < 1 ? self.dim(c, f) : c) end
    end
  end

  # Temperature in the clock's digit font, coloured by the temperature: the digits fill up from the bottom,
  # then a glint runs across. When the value changed since it was last shown, the changed digits roll to
  # the new value instead (up when warmer, down when colder).
  def tmpv(oy, t)
    if self.tg == nil
      if self.ttx != nil
        var s = self.ttx
        self.txt((17 - text_ink_width(s)) / 2, 10 + oy, s, self.tc5[2])
      end
      return
    end
    var key = str(self.tg) + str(self.ttx)
    var old = self.tpg
    var roll = old != nil && self.tpk != key && size(old[0]) == size(self.tg) && old[1] == self.ttx
    var x = self.ttx
    var g5 = self.tc5
    if roll
      var up = self.traw >= old[2]
      for i : 0 .. size(self.tg) - 1
        var n = self.tg[i]
        var o = old[0][i]
        if n == o
          self.digx(n, x, 3 + oy, g5, self.tnar, 2, -99, 99)
        else
          var e = self.smooth(clamp((t - 0.2 - i * 0.12) / 0.5, 0, 1))
          var d = int(e * 11 + 0.5)
          var s = up ? 1 : -1
          self.digx(o, x, 3 - s * d + oy, g5, self.tnar, 2, 3 + oy, 12 + oy)
          self.digx(n, x, 3 + s * (11 - d) + oy, g5, self.tnar, 2, 3 + oy, 12 + oy)
        end
        x += self.step(n, self.tnar)
      end
    else                                          # fills up from the bottom like a thermometer,
      var nar = self.tnar                         # then a glint runs across once
      var e = self.smooth(clamp((t - 0.1) / 0.8, 0, 1))
      var bot = 12 + oy
      var lvl = bot + 1 - int(e * 10 + 0.5)       # top row that is lit
      var L5 = []
      var W5 = []
      for c : g5
        L5.push(self.blend(c, 0xFFFFFF, 0.55))
        W5.push(self.blend(c, 0xFFFFFF, 0.7))
      end
      var x0 = x
      for d : self.tg
        self.digx(d, x, 3 + oy, g5, nar, 2, lvl, bot)
        if e < 1 && lvl <= bot self.digx(d, x, 3 + oy, L5, nar, 2, lvl, lvl) end   # bright rising edge
        x += self.step(d, nar)
      end
      var u = (t - 1.0) / 0.55
      if u > 0 && u < 1
        var a0 = self.gx0
        var a1 = self.gx1
        var bx = x0 - 2 + int(u * (x - x0 + 3)) + self.gx + self.ox
        self.gx0 = bx > a0 ? bx : a0              # a 2 px light band, clipped to the slot
        self.gx1 = bx + 1 < a1 ? bx + 1 : a1
        if self.gx0 <= self.gx1
          var xx = x0
          for d : self.tg
            self.digx(d, xx, 3 + oy, W5, nar, 2, 3 + oy, bot)
            xx += self.step(d, nar)
          end
        end
        self.gx0 = a0
        self.gx1 = a1
      end
    end
    if t > 1.2 || self.tpg == nil                 # remember what is on the panel now
      self.tpk = key
      self.tpg = [self.tg, self.ttx, self.traw]
    end
    var c = self.dim(g5[0], clamp((t - 0.7) / 0.3, 0, 1))   # the degree sign fades in as the fill ends
    if c > 0 && self.tring == 2
      self.box(x, 3 + oy, 2, 2, c)                # small degree sign
    elif c > 0 && self.tring == 1
      self.box(x, 3 + oy, 3, 1, c)                # degree ring
      self.box(x, 5 + oy, 3, 1, c)
      self.dot(x, 4 + oy, c)
      self.dot(x + 2, 4 + oy, c)
      if self.trend && self.tdir != 0 && t > 1.0  # trend arrow under the ring
        var ac = self.dim(self.tdir > 0 ? 0xFF8A2C : 0x3CC4E8, clamp((t - 1.0) / 0.4, 0, 1))
        var ty = self.tdir > 0 ? 8 : 12           # the arrow head
        var dy = self.tdir > 0 ? 1 : -1
        self.dot(x + 1, ty + oy, ac)
        self.box(x, ty + dy + oy, 3, 1, ac)
        self.dot(x + 1, ty + 2 * dy + oy, ac)
        self.dot(x + 1, ty + 3 * dy + oy, ac)
        self.dot(x + 1, ty + 4 * dy + oy, ac)
      end
    end
  end

  # Sunrise or sunset, whichever comes next: the sun rises over (or sinks below) the horizon, the time below
  def sunv(oy, t)
    var e = epoch_ms()
    if self.sr == nil || self.su == nil || e < 0 return end
    var now = e / 1000
    var ev = self.sr[0]
    var rise = true
    if now >= self.sr[0]
      if now < self.su[0]
        ev = self.su[0]
        rise = false
      else
        ev = self.sr[1]
      end
    end
    var c1 = rise ? 0xFFF0A0 : 0xFFC060           # sun centre and rim
    var c2 = rise ? 0xFFB020 : 0xFF5A1A
    var u = self.smooth(t / 2.2)                   # moves once in 2.2 s, then stays
    var cy = rise ? 12.0 - u * 6 : 6.0 + u * 6     # centre of the sun
    for y : 0 .. 8
      for x : 2 .. 14
        var dx = x - 8.0
        var dy = y + 0.5 - cy
        var d = math.sqrt(dx * dx + dy * dy)
        if d <= 4.2
          self.dot(x, y + oy, self.blend(c1, c2, clamp(d / 4.2, 0, 1)))
        end
      end
    end
    if cy <= 8                                     # rays when the sun is up
      var tw = 0.5 + 0.5 * math.sin(t * 5)
      var rc = self.dim(c2, 0.35 + 0.65 * tw)
      self.dot(8, int(cy - 6.5 + 0.5) + oy, rc)
      self.dot(3, int(cy - 4.5 + 0.5) + oy, rc)
      self.dot(13, int(cy - 4.5 + 0.5) + oy, rc)
      self.dot(1, int(cy + 0.5) + oy, rc)
      self.dot(15, int(cy + 0.5) + oy, rc)
    end
    self.box(0, 9 + oy, 16, 1, rise ? 0x8A5A20 : 0x7A3020)   # horizon
    var m = ((ev + self.tzo()) % 86400) / 60
    var h = m / 60
    m = m % 60
    var tc = rise ? 0xFFE0A0 : 0xFFA070
    self.hmtext(h, m, 11 + oy, tc)
  end

  # A time h:mm centred in 16 columns in the 3x5 font, narrow 1, no leading zero. Only when it still
  # does not fit (like 20:45) the gap before the colon goes.
  def hmtext(h, m, y, c, x0)
    if x0 == nil x0 = 0 end
    var hs = str(h)
    var ms = ":" + str(m / 10) + str(m % 10)
    var w = self.w3(hs + ms)
    var tight = w > 16
    var x = x0 + (16 - (tight ? w - 1 : w)) / 2
    x = self.say(hs, x, y, c, -99, 99)
    self.say(ms, tight ? x - 1 : x, y, c, -99, 99)
  end

  # The coming 8 quarter hours of rain from the current one: [mm list, start times], or nil when too old
  def rview()
    var e = epoch_ms()
    if self.demo && e > 0                         # a shower coming in and passing
      var q = e / 1000 / 900 * 900
      return [[0.0, 0.0, 0.2, 0.6, 1.4, 2.5, 0.8, 0.0], [q, q + 900, q + 1800, q + 2700, q + 3600, q + 4500, q + 5400, q + 6300]]
    end
    if self.rq == nil || self.rt == nil || e < 0 return nil end
    var now = e / 1000
    var i0 = 0
    while i0 < size(self.rt) && self.rt[i0] + 900 <= now i0 += 1 end
    if size(self.rt) - i0 < 4 return nil end
    var i1 = i0 + 7 < size(self.rt) - 1 ? i0 + 7 : size(self.rt) - 1
    return [self.rq[i0 .. i1], self.rt[i0 .. i1]]
  end

  # Rain now or within 30 minutes (and the setting on)?
  def rainsoon()
    if !self.rprio return false end
    var R = self.rview()
    if R == nil return false end
    return R[0][0] > 0 || R[0][1] > 0 || (size(R[0]) > 2 && R[0][2] > 0)
  end

  # Rain in the next 2 hours: a bar per quarter hour (2 px wide, the first is now), growing in one after
  # another; below, the time the rain starts (blue) or stops (yellow), or else the total in mm
  def rainv(oy, t)
    var R = self.rview()
    if R == nil return end
    var P = R[0]
    var T = R[1]
    var n = size(P)
    for i : 0 .. n - 1
      var v = P[i]
      if v > 0
        var h = int(1 + math.sqrt(v / 3.0) * 8 + 0.5)
        if h > 9 h = 9 end
        h = int(h * self.smooth((t - 0.1 - i * 0.06) / 0.4) + 0.5)
        if h > 0
          var c = self.blend(0x8CCBFF, 0x2A62FF, clamp(v / 1.0, 0, 1))
          if v > 1 c = self.blend(c, 0xA040E0, clamp((v - 1) / 2.0, 0, 1)) end
          if i % 2 c = self.dim(c, 0.8) end       # neighbouring bars a shade apart
          self.box(i * 2, 10 - h + oy, 2, h, c)
        end
      end
    end
    self.box(0, 10 + oy, 16, 1, 0x283040)          # time axis: now, +1 hour, +2 hours
    self.dot(0, 10 + oy, 0x707C90)
    self.dot(8, 10 + oy, 0x707C90)
    self.dot(15, 10 + oy, 0x707C90)
    var wet = P[0] > 0
    var ch = -1
    for i : 1 .. n - 1
      if ch < 0 && (P[i] > 0) != wet ch = i end
    end
    if ch > 0
      var m = ((T[ch] + self.tzo()) % 86400) / 60
      self.hmtext(m / 60, m % 60, 11 + oy, wet ? 0xFFD040 : 0x4C9EFF)
    else
      var sum = 0.0
      for v : P sum += v end
      var s = str(int(sum + 0.5)) + "MM"
      if sum > 0 && sum < 0.5 s = "1MM" end
      if self.w3(s) > 16 s = str(int(sum + 0.5)) end
      self.say(s, (16 - self.w3(s)) / 2, 11 + oy, wet ? 0x8CCBFF : 0x707C90, -99, 99)
    end
  end

  # ---------- demo mode ----------
  # Called on every switch: each round brings the next clock face and calendar style and a chime burst;
  # the calendar tears off with fireworks, the symbol and the temperature change every time.
  def demostep(k, wrap)
    var now = now_ms()
    if wrap
      self.dcyc += 1
      var F = self.faces
      var S = self.cstyles
      self.face = F[self.dcyc % size(F)]
      self.cstyle = S[self.dcyc % 5]
      self.fresh(now)
      self.chat = now
    end
    if k == 0 && self.dom > 0
      self.pdom = self.dom > 1 ? self.dom - 1 : 28
      self.tst = now + 500
      self.fws = now + 2100
    elif k == 1
      self.wk = (self.wk + 1) % 15
      self.wh = self.wk == 3 ? 1 : 0
    elif k == 2
      self.dtk += 1
      var T = [-6.0, 3.0, 12.0, 24.0, 33.0]
      self.traw = T[self.dtk % 5]
      self.layout()
    elif k == 6
      self.ice = 3 - self.ice                     # risk and icy take turns
    elif k == 7
      self.hd = self.holiday()
    end
  end

  # ---------- black ice ----------
  # An ice crystal that grows from its centre with a shimmer running outward; GLAD / ICE below it,
  # amber for a risk, pulsing red when it is icy
  def icev(oy, t)
    var R = self.flk
    var tw = now_ms() / 1000.0
    for r : 0 .. 8
      for c : 0 .. 8
        if R[r][c] == "#"
          var dr = r > 4 ? r - 4 : 4 - r
          var dc = c > 4 ? c - 4 : 4 - c
          var d = dr > dc ? dr : dc                # distance from the centre
          if d <= t * 14
            var col = self.blend(0xFFFFFF, 0x4AA8FF, d / 4.0)
            var g = d - (tw * 4) % 9
            if g >= 0 && g < 1 col = self.blend(col, 0xFFFFFF, 0.75) end
            self.dot(3 + c, r + oy, col)
          end
        end
      end
    end
    var s = self.nl ? "GLAD" : "ICE"
    var c = self.ice >= 2 ? self.dim(0xFF3030, 0.55 + 0.45 * (0.5 + 0.5 * math.cos(tw * 6.283))) : 0xFFA020
    self.say(s, (16 - self.w3(s)) / 2, 10 + oy, c, -99, 99)
  end

  # ---------- low battery ----------
  def batlow()
    return self.bat && self.batv != nil && self.batv < self.batl
  end

  # A battery that drains: the outline, a level bar that blinks when very low, the percentage below
  def batv2(oy, t)
    var v = self.batv
    var tw = now_ms() / 1000.0
    var c = v < 10 ? 0xFF2828 : 0xFF8C00
    var o = 0xC8C8C8
    self.box(1, 1 + oy, 12, 1, o)                 # outline 12x7 with a knob on the right
    self.box(1, 7 + oy, 12, 1, o)
    self.box(1, 2 + oy, 1, 5, o)
    self.box(12, 2 + oy, 1, 5, o)
    self.box(13, 3 + oy, 2, 3, o)
    var w = int(v * 10 / 100.0 + 0.99)            # level: up to 10 px, at least one
    if w < 1 w = 1 end
    var f = clamp(t / 0.5, 0, 1)                  # the level drains in from full
    var ws = int(10 - (10 - w) * f + 0.5)
    if v >= 10 || (int(tw * 2.5) % 2 == 0)
      self.box(2, 2 + oy, ws, 5, ws > w ? self.blend(c, 0x40D060, (ws - w) / 10.0) : c)
    end
    var s = str(v) + "%"
    self.say(s, (16 - self.w3(s)) / 2, 10 + oy, c, -99, 99)
  end

  # ---------- timer ----------
  # Next length when turning: 5 s steps up to a minute, 10 s up to 2 minutes, 30 s up to 5 minutes, 1 minute up to
  # an hour, then 5 minutes; 5 s to 3 h
  def tstep(d, dir)
    var e = d + (dir < 0 ? -1 : 0)
    var st = e < 60 ? 5 : (e < 120 ? 10 : (e < 300 ? 30 : (e < 3600 ? 60 : 300)))
    d = (d / st) * st + (dir > 0 || d % st == 0 ? dir * st : 0)   # land on the step grid
    return clamp(d, 5, 10800)
  end

  # Keep the app on screen (or let the rotation go on again)
  def thold(on)
    if on == self.tpz return end
    self.tpz = on
    if on rotation.pause() else rotation.resume() end
  end

  def tstop()
    self.tpr = nil
    self.tact = now_ms()
    self.tm = 0
    self.tbeg = nil
    self.thold(false)
  end

  # Knob: turn to set (from off: the last length), press to start, pause, resume or silence; long press cancels.
  # Running or paused, a turn adds or takes off a step.
  def on_knob(ev)
    if !self.tmr return false end
    var now = now_ms()
    if ev == "release"                            # the end of a press the timer took
      var took = self.tm > 0 || now - self.tact < 1500 || self.tpr != nil
      self.tpr = nil
      return took
    end
    var press = ev == "press" || ev == "select"
    var lng = ev == "long"                        # comes 500 ms after "press", which already acted
    if self.tm == 3 && (press || lng || ev == "left" || ev == "right")
      self.tstop()
      return true
    end
    if self.tm >= 5 && (ev == "left" || ev == "right") return true end   # the stopwatch ignores turns
    if ev == "left" || ev == "right"
      var dir = ev == "right" ? 1 : -1
      if self.tm == 1
        self.tdur = self.tstep(self.tdur, dir)
      elif self.tm == 0
        self.tm = 1                               # the first turn opens the timer with the last length
      else
        var left = (self.tm == 4 ? self.trem : self.tend - now) / 1000
        var nl = self.tstep(left < 5 ? 5 : left, dir) - left
        if left + nl < 5 nl = 5 - left end
        if self.tm == 4 self.trem += nl * 1000 else self.tend += nl * 1000 end
        self.tdur = self.tdur + nl > 5 ? self.tdur + nl : 5
      end
      self.tact = now
      self.thold(true)
      return true
    end
    if press
      if self.tm == 1                             # start
        store.set("tlast", self.tdur)
        self.tend = now + self.tdur * 1000
        self.tm = 2
        self.thold(self.tkeep)
      elif self.tm == 2                           # pause
        self.trem = self.tend - now
        self.tm = 4
        self.thold(true)
      elif self.tm == 4                           # resume
        self.tend = now + self.trem
        self.tm = 2
        self.thold(self.tkeep)
      elif self.tm == 5                           # stopwatch: pause
        self.trem = now - self.tend
        self.tm = 6
        self.thold(true)
      elif self.tm == 6                           # stopwatch: on again
        self.tend = now - self.trem
        self.tm = 5
        self.thold(self.tkeep)
      else
        self.tpr = now                            # nothing runs: wait and see whether it becomes a long press
      end
      self.tact = now
      return true
    end
    if lng && self.tm == 0 && self.tpr != nil && now - self.tpr < 1500   # long press while idle: stopwatch
      self.tpr = nil
      self.tend = now + 5000                      # counts down 5, 4, 3, 2, 1 first
      self.tlr = 6
      self.tm = 5
      self.tact = now
      self.thold(self.tkeep)
      return true
    end
    if lng && self.tm > 0
      self.tstop()
      return true
    end
    if lng return now - self.tact < 1500 end      # the long half of a press that just stopped the timer
    return false
  end

  # Called from loop and draw: setting times out after 10 s, the end starts the alarm, the alarm repeats;
  # the stopwatch's count-in beeps every second and higher at the start
  def ttick(now)
    if self.tm == 5 && self.tlr != nil && self.tlr > 0
      var n = now < self.tend ? (self.tend - now + 999) / 1000 : 0
      if n < self.tlr
        self.tlr = n
        sound.play({"rtttl": n > 0 ? "cnt:d=16,o=6,b=200:c" : "go:d=8,o=7,b=200:c"})
      end
    end
    if self.tm == 1 && now - self.tact > 10000 self.tstop() end
    if self.tm == 2 && now >= self.tend
      self.tm = 3
      self.tbeg = now
      self.tlr = nil
      self.thold(self.tkeep)
    end
    if self.tm == 3
      if now - self.tbeg > self.trep * 1000 + 3000
        self.tstop()
      elif self.tlr == nil || (now - self.tlr >= 4000 && now - self.tbeg < self.trep * 1000)
        self.play(self.tsnd, hour() < 0 ? 12 : hour(), self.tlr == nil && !self.tkeep ? "TIMER" : nil)
        self.tlr = now
      end
    end
  end

  # Time left as text that fits 16 columns: 9:59, 59:59, 1H40
  def ttext(sec)
    if sec >= 6000
      var m = (sec + 59) / 60
      return str(m / 60) + "H" + self.two(m % 60)
    end
    return str(sec / 60) + ":" + self.two(sec % 60)
  end

  # Draws ttext centred at row y; a too wide mm:ss drops the colon and dims the seconds
  def tsay(s, y, c)
    var w = self.w3(s)
    if w <= 16 || size(s) != 5
      self.say(s, (16 - w) / 2, y, c, -99, 99)
      return
    end
    var x = self.say(s[0 .. 1], 0, y, c, -99, 99)   # no room for a colon: a wider gap, the seconds dimmed
    self.say(s[3 .. 4], x + 1, y, self.dim(c, 0.55), -99, 99)
  end

  # A ringing alarm clock: red rim, white face with hands, two bells and a hammer that hits them in turn;
  # the whole clock rattles and little sound marks flash beside it. Rests 1 s out of every 4, like the sound.
  def alarmclock(ms)
    var rest = (ms % 4000) >= 3000
    var k = (ms / 70) % 2
    var dx = rest ? 0 : (k == 0 ? -1 : 1)
    var dy = rest ? 0 : (ms / 140) % 2
    for y : 4 .. 13                               # rim and face
      for x : 2 .. 13
        var d = math.sqrt((x - 7.5) * (x - 7.5) + (y - 8.5) * (y - 8.5))
        if d <= 5.4 self.box(x + dx, y - dy, 1, 1, d > 4.3 ? 0xE02020 : 0xF4F4F4) end
      end
    end
    self.box(7 + dx, 6 - dy, 1, 3, 0x202020)      # hands: 12 and 3 o'clock
    self.box(8 + dx, 8 - dy, 2, 1, 0x202020)
    self.box(7 + dx, 8 - dy, 1, 1, 0xE02020)      # hub
    for b : [2, 11]                               # bells
      self.box(b + dx, 2 - dy, 3, 1, 0xFFC020)
      self.box(b + 1 + dx, 1 - dy, 1, 1, 0xFFC020)
      self.box(b + dx, 3 - dy, 3, 1, 0xC08010)
    end
    self.box(7 + dx, 2 - dy, 2, 1, 0x909090)      # hammer: stem, head hits left or right bell
    self.box((rest ? 7 : (k == 0 ? 6 : 9)) + dx, 1 - dy, 1, 1, 0xD0D0D0)
    self.box(4 + dx, 14 - dy, 1, 1, 0x909090)     # feet
    self.box(3 + dx, 15 - dy, 1, 1, 0x909090)
    self.box(11 + dx, 14 - dy, 1, 1, 0x909090)
    self.box(12 + dx, 15 - dy, 1, 1, 0x909090)
    if !rest && (ms / 210) % 2 == 0               # sound marks
      self.box(0, 6, 1, 4, 0xFFD040)
      self.box(15, 6, 1, 4, 0xFFD040)
    end
  end

  # Stopwatch: a little watch whose hand goes round once a second, the time below (12.3 under a minute)
  def swatch(now)
    var ms = self.tm == 6 ? self.trem : now - self.tend
    if ms >= 36000000 && self.tm == 5             # 10 hours: stop there
      self.trem = 35999000
      self.tm = 6
    end
    var run = self.tm == 5
    if ms < 0                                     # count-in: a big digit that fades during its second
      var n = (-ms + 999) / 1000
      var f = (-ms % 1000) / 1000.0
      var cd = run ? self.blend(0x203040, 0xFFFFFF, 0.25 + 0.75 * (f == 0 ? 1 : f)) : 0x707070
      var R = self.d7[n]
      for y : 0 .. 6
        for x : 0 .. 4
          if (R[y] >> (4 - x)) & 1 self.box(3 + x * 2, 1 + y * 2, 2, 2, cd) end
        end
      end
      return
    end
    var c = run ? 0x40A0FF : 0x707070
    self.box(7, 0, 2, 1, c)                       # crown
    for y : 1 .. 8
      for x : 4 .. 11
        var d = math.sqrt((x - 7.5) * (x - 7.5) + (y - 4.5) * (y - 4.5))
        if d <= 3.6 self.box(x, y, 1, 1, d > 2.7 ? c : 0x101828) end
      end
    end
    var a = (ms % 1000) / 1000.0 * 6.28318
    for r : [0.8, 1.6, 2.3]                       # the hand from the middle
      self.box(int(7.5 + math.sin(a) * r), int(4.5 - math.cos(a) * r), 1, 1, run ? 0xFFFFFF : 0xA0A0A0)
    end
    var s = ms < 60000 ? str(ms / 1000) + "." + str((ms / 100) % 10) : self.ttext(ms / 1000)
    var bl = (now / 500) % 2 == 0
    self.tsay(s, 10, run ? 0xFFFFFF : (bl ? 0xC0C0C0 : 0x404040))
  end

  # The timer tile: SET with the length while setting; a bar that drains with the time left; flashing at zero
  def timerv(now)
    var bl = (now / 500) % 2 == 0
    if self.tm == 1
      self.say("SET", 3, 1, 0xFFD040, -99, 99)
      var ar = (now / 300) % 2 == 0 ? 0x806820 : 0x403410
      self.box(0, 3, 1, 1, ar)                    # little arrows: turn me
      self.box(1, 2, 1, 3, ar)
      self.box(14, 2, 1, 3, ar)
      self.box(15, 3, 1, 1, ar)
      self.tsay(self.ttext(self.tdur), 9, 0xFFFFFF)
      return
    end
    if self.tm == 3
      self.alarmclock(now - self.tbeg)
      return
    end
    if self.tm >= 5
      self.swatch(now)
      return
    end
    var ms = self.tm == 4 ? self.trem : self.tend - now
    if ms < 0 ms = 0 end
    var sec = (ms + 999) / 1000
    var f = clamp(ms / (self.tdur * 1000.0), 0, 1)
    var c = f > 0.5 ? 0x40D060 : (f > 0.2 ? 0xFF9C20 : 0xFF3030)
    if self.tm == 4 c = 0x808080 end
    self.box(0, 1, 16, 1, 0x303030)               # frame of the bar
    self.box(0, 6, 16, 1, 0x303030)
    self.box(0, 2, 1, 4, 0x303030)
    self.box(15, 2, 1, 4, 0x303030)
    var w = f * 14
    var wi = int(w)
    if wi > 0 self.box(1, 2, wi, 4, c) end
    if wi < 14 && w > wi self.box(1 + wi, 2, 1, 4, self.dim(c, w - wi)) end   # soft leading edge
    var tc = self.tm == 4 ? (bl ? 0xC0C0C0 : 0x404040) : (sec <= 10 && !bl ? 0xFF3030 : 0xFFFFFF)
    self.tsay(self.ttext(sec), 9, tc)
  end

  # ---------- public holidays ----------
  # Icon pictures: rows, colour per letter (l = blinking light), text colour(s)
  def icons()
    return {
      "crown": [["y....y....y", "yy..yyy..yy", "yyy.yyy.yyy", "yyyyyyyyyyy", "ylyyylyyyly", "yyyyyyyyyyy", "ooooooooooo"],
                {"y": 0xFFC020, "o": 0xFF7000}, 0xFF8000],
      "egg":   [["..ppp..", ".ppppp.", "ppppppp", "yyyyyyy", "pgpgpgp", "ppppppp", "bbbbbbb", ".ppppp.", "..ppp.."],
                {"p": 0xFF8EC0, "y": 0xFFE040, "g": 0x50D080, "b": 0x50A0FF}, 0xFFD040],
      "star":  [["....y....", "....y....", "...yyy...", "yyyyyyyyy", ".yyyyyyy.", "..yyyyy..", "..yy.yy..", ".yy...yy.", ".y.....y."],
                {"y": 0xFFD040}, 0xFFE080],
      "heart": [[".rr...rr.", "rrrr.rrrr", "rrrrrrrrr", "rrrrrrrrr", ".rrrrrrr.", "..rrrrr..", "...rrr...", "....r...."],
                {"r": 0xFF2848}, 0xFF6080],
      "tie":   [[".bbb.", "..b..", ".bbb.", ".bwb.", "bbbbb", "bbwbb", ".bbb.", "..b.."],
                {"b": 0x3070FF, "w": 0xA0C8FF}, 0x50A0FF],
      "tree":  [[".....y.....", "....glg....", "...ggggl...", "....lgg....", "..gglgggg..", "...gggggl..",
                 ".glgggglgg.", "ggggglggggg", ".....b....."],
                {"y": 0xFFD040, "g": 0x20A040, "b": 0x8B5A2B}, [0xFF4040, 0x40C060]],
      "mitre": [["....r....", "...rrr...", "..rrrrr..", "..rryrr..", ".rryyyrr.", ".rrryrrr.", ".rrryrrr.",
                 "yyyyyyyyy", "rrrrrrrrr"],
                {"r": 0xE02020, "y": 0xFFC830}, 0xFF3030],
      "glass": [["w.....w", "wyyyyyw", "wyyyyyw", ".wyyyw.", "..www..", "...w...", "...w...", "...w...", ".wwwww."],
                {"w": 0xB8D0E0, "y": 0xFFD860}, 0xFFD040],
      "flagnl": [nil, nil, [0xFF3040, 0xFFFFFF, 0x3070FF]],
      "flagbe": [nil, nil, [0xFFD020, 0xFF3030]]
    }
  end

  # Day of the year
  def doy(y, m, d)
    for i : 1 .. m - 1 d += self.ml(i, y) end
    return d
  end

  # Easter Sunday as day of the year (Gregorian, anonymous algorithm)
  def easter(y)
    var a = y % 19
    var b = y / 100
    var c = y % 100
    var f = (b + 8) / 25
    var g = (b - f + 1) / 3
    var h = (19 * a + b - b / 4 - g + 15) % 30
    var l = (32 + 2 * (b % 4) + 2 * (c / 4) - h - c % 4) % 7
    var m = (a + 11 * h + 22 * l) / 451
    var n = h + l - 7 * m + 114
    return self.doy(y, n / 31, n % 31 + 1)
  end

  # Today's holiday as [name, icon], or nil
  def holiday()
    var H = nil
    if self.demo                                  # a different one every round
      var D = [["KONINGSDAG", "KING'S DAY", "crown"], ["KERSTMIS", "CHRISTMAS", "tree"], ["PASEN", "EASTER", "egg"],
               ["SINTERKLAAS", "SINTERKLAAS", "mitre"], ["BEVRIJDINGSDAG", "LIBERATION DAY", "flagnl"],
               ["OUDJAAR", "NEW YEAR'S EVE", "glass"], ["MOEDERDAG", "MOTHER'S DAY", "heart"]]
      H = D[self.dcyc % size(D)]
      return [self.nl ? H[0] : H[1], H[2]]
    end
    if self.hol == "Off" || self.dom <= 0 return nil end
    var be = self.hol == "Belgium"
    var d = self.dom
    var m = self.mo
    var e = self.doy(self.yr, m, d) - self.easter(self.yr)   # days after Easter
    var sun = self.wdn == 6
    var nth = (d - 1) / 7 + 1                     # first, second ... of this weekday in the month
    if m == 1 && d == 1 H = ["NIEUWJAAR", "NEW YEAR", "glass"]
    elif e == 0 H = ["PASEN", "EASTER", "egg"]
    elif e == 1 H = ["2E PAASDAG", "EASTER MONDAY", "egg"]
    elif e == 39 H = ["HEMELVAART", "ASCENSION DAY", "star"]
    elif e == 49 H = ["PINKSTEREN", "PENTECOST", "star"]
    elif e == 50 H = ["2E PINKSTERDAG", "WHIT MONDAY", "star"]
    elif m == 5 && sun && nth == 2 H = ["MOEDERDAG", "MOTHER'S DAY", "heart"]
    elif m == 6 && sun && nth == (be ? 2 : 3) H = ["VADERDAG", "FATHER'S DAY", "tie"]
    elif m == 12 && d == (be ? 6 : 5) H = ["SINTERKLAAS", "SINTERKLAAS", "mitre"]
    elif m == 12 && d == 25 H = ["KERSTMIS", "CHRISTMAS", "tree"]
    elif m == 12 && d == 26 && !be H = ["2E KERSTDAG", "BOXING DAY", "tree"]
    elif m == 12 && d == 31 H = ["OUDJAAR", "NEW YEAR'S EVE", "glass"]
    elif be
      if m == 5 && d == 1 H = ["DAG VAN DE ARBEID", "LABOUR DAY", "star"]
      elif m == 7 && d == 21 H = ["NATIONALE FEESTDAG", "NATIONAL DAY", "flagbe"]
      elif m == 8 && d == 15 H = ["O.L.V. HEMELVAART", "ASSUMPTION DAY", "star"]
      elif m == 11 && d == 1 H = ["ALLERHEILIGEN", "ALL SAINTS' DAY", "star"]
      elif m == 11 && d == 11 H = ["WAPENSTILSTAND", "ARMISTICE DAY", "star"]
      end
    elif (m == 4 && d == 27 && !sun) || (m == 4 && d == 26 && self.wdn == 5)   # on Saturday when the 27th is a Sunday
      H = ["KONINGSDAG", "KING'S DAY", "crown"]
    elif m == 5 && d == 5 H = ["BEVRIJDINGSDAG", "LIBERATION DAY", "flagnl"]
    end
    if H == nil return nil end
    return [self.nl ? H[0] : H[1], H[2]]
  end

  # A flag on a pole, waving more towards its end: NL stripes across, BE stripes down
  def flag(be, y0, tw)
    for r : 0 .. 8 self.dot(2, y0 + r, 0x9098A0) end
    var C = be ? [0x404040, 0xFFD020, 0xE02020] : [0xE0202C, 0xFFFFFF, 0x2050D0]
    for c : 0 .. 11
      var a = c * 0.6 - tw * 5
      var dy = int(math.floor(math.sin(a) * c / 11.0 * 1.4 + 0.5))
      var sh = 0.78 + 0.22 * math.cos(a)
      for r : 0 .. 5
        self.dot(3 + c, y0 + 1 + r + dy, self.dim(be ? C[c / 4] : C[r / 2], sh))
      end
    end
  end

  # Holiday: the icon drops in and comes alive (lights, glint, a beating heart, bubbles), the name below it
  def holv(oy, t)
    var h = self.hd
    if h == nil return end
    var I = self.ico[h[1]]
    var tw = now_ms() / 1000.0
    var p = clamp(t / 0.45, 0, 1)
    var y0 = int((1 - p) * (1 - p) * -10) + oy
    if I[0] == nil
      self.flag(h[1] == "flagbe", y0, tw)
    else
      var R = I[0]
      var w = size(R[0])
      var x0 = (16 - w) / 2
      y0 += (9 - size(R)) / 2
      var L = [0xFF3030, 0xFFD040, 0x40A0FF, 0xFF60E0]
      var fb = h[1] == "heart" ? 0.6 + 0.4 * math.abs(math.sin(tw * 3.2)) : 1.0
      for r : 0 .. size(R) - 1
        for c : 0 .. w - 1
          var ch = R[r][c]
          if ch != "."
            var col = ch == "l" ? L[(r * 3 + c + int(tw * 2.5)) % 4] : I[1][ch]
            var g = c + r - (tw * 14) % 48        # a glint runs across now and then
            if g >= 0 && g < 2 col = self.blend(col, 0xFFFFFF, 0.55) end
            self.dot(x0 + c, y0 + r, self.dim(col, fb))
          end
        end
      end
      if h[1] == "glass"                          # bubbles rise in the glass
        for i : 0 .. 2
          var u = (tw * 1.3 + i * 0.37) % 1.0
          self.dot(x0 + 2 + i, y0 + 3 - int(u * 3), 0xFFFFFF)
        end
      end
    end
    self.say(h[0], self.sx(h[0], t), 10 + oy, I[2], -99, 99)
  end

  # ---------- hourly chime ----------
  # A tune in RTTTL for a built-in name (the old Dutch names still work); CUCKOO calls once per hour (1-12).
  # nil = a sound saved on the clock.
  def tune(name, h)
    if name == "VROLIJK" name = "HAPPY" end
    if name == "KOEKOEK" name = "CUCKOO" end
    if name == "PIEP" name = "BEEP" end
    if name == "HAPPY" return "happy:d=16,o=6,b=180:c,e,g,c7,8p,g,4c7" end
    if name == "DINGDONG" return "dingdong:d=4,o=5,b=100:e6,2c6" end
    if name == "WESTMINSTER" return "westminster:d=4,o=5,b=120:e6,c6,d6,2g5,p,g5,d6,e6,2c6" end
    if name == "BEEP" return "beep:d=16,o=6,b=200:a,p,a" end
    if name == "ALARM" || name == "WEKKER" return "alarm:d=16,o=6,b=180:c7,p,c7,p,c7,p,c7" end
    if name == "CUCKOO"
      var n = h % 12 == 0 ? 12 : h % 12
      var r = "cuckoo:d=8,o=6,b=140:"
      for i : 1 .. n r += (i > 1 ? ",p," : "") + "e,4c" end
      return r
    end
    return nil
  end

  # Plays a built-in tune or a saved sound file. Without txt only the sound: a notification always takes the whole
  # screen (an empty one leaves it black), so that is used only with a text, when the app may not be in view.
  def play(name, h, txt)
    var r = self.tune(name, h)
    var sd = r != nil ? {"rtttl": r} : {"file": name}
    if txt != nil
      notify({"text": txt, "sound": sd})
    else
      sound.play(sd)
    end
  end

  # The full hour: light burst plus sound, within the set hours and not at night. test: always.
  def ring(h, test)
    if !test
      if !self.chime || self.isnight() return end
      var a = self.chfrm
      var b = self.chto
      if a <= b ? (h < a || h > b) : (h < a && h > b) return end
    end
    self.chat = now_ms()
    var name = self.chper.find(h, self.chsnd)
    if name == "-" || name == "" return end
    self.play(name, h, nil)
  end

  # Burst of light over the clock: two rings of sparks spreading out from the middle and fading
  def burst(now)
    var e = (now - self.chat) / 1600.0
    if e >= 1
      self.chat = nil
      return
    end
    var C = [0xFFD040, 0xFFFFFF, 0xFF8A2C, 0x50B0FF]
    for wv : 0 .. 1
      var u = e * 1.5 - wv * 0.5
      if u > 0 && u < 1
        var r = 2 + u * 22
        var f = 1 - u
        for i : 0 .. 15
          var a = i * 0.3927 + wv * 0.2
          var x = int((self.swap ? 17.5 : 34.5) + math.cos(a) * r * 1.3)
          var y = int(8 + math.sin(a) * r * 0.45)
          if x >= 0 && x <= 51 && y >= 0 && y <= 15 pixel(x, y, self.dim(C[i % 4], f)) end
        end
      end
    end
  end

  # ---------- special days ----------
  def special()
    if self.dom <= 0 return false end
    if self.nyfw && self.dom == 1 && self.mo == 1 return true end
    for b : self.bdays
      if b[0] == self.dom && b[1] == self.mo return true end
    end
    return false
  end

  # Fireworks over the left part, ft = seconds since they started (3 s)
  def fireworks(ft, oy)
    var X = [4, 10, 7]
    var BY = [4, 3, 5]
    var C = [0xFF4040, 0x40FF80, 0xFFD040, 0x40A0FF, 0xFF60FF]
    for j : 0 .. 2
      var u = ft - j * 0.7
      var c = C[(j * 2 + self.dom) % 5]
      if u >= 0 && u < 0.45                        # the rocket goes up
        var y = 15 - (15 - BY[j]) * u / 0.45
        self.dot(X[j], int(y + 0.5) + oy, 0xFFF4C0)
        self.dot(X[j], int(y + 1.5) + oy, 0x806030)
      elif u >= 0.45 && u < 1.7                    # the burst falls and fades
        var v = u - 0.45
        var r = 5.0 * (1 - math.exp(-3.5 * v))
        var f = 1 - v / 1.25
        for i : 0 .. 9
          var a = i * 0.6283 + j
          var px = X[j] + math.cos(a) * r
          var py = BY[j] + math.sin(a) * r + 2.5 * v * v
          if px >= 0 && px <= 15 self.dot(int(px + 0.5), int(py + 0.5) + oy, self.dim(i % 3 == 0 ? 0xFFFFFF : c, f)) end
        end
      end
    end
  end

  def part(k, oy, t)
    if oy <= -16 || oy >= 16 return end
    if k == 0 self.calv(oy, t)
    elif k == 1 self.symv(oy, t)
    elif k == 2 self.tmpv(oy, t)
    elif k == 4 self.namev(oy, t)
    elif k == 5 self.rainv(oy, t)
    elif k == 6 self.icev(oy, t)
    elif k == 7 self.holv(oy, t)
    elif k == 8 self.batv2(oy, t)
    else self.sunv(oy, t) end
  end

  # ---------- clock ----------
  def cfac()
    if self.colon == "Blinking" return second() % 2 == 0 ? 1.0 : 0 end
    if self.colon == "Pulsing" return 0.15 + 0.85 * (0.5 + 0.5 * math.cos((now_ms() % 1000) * 0.0062832)) end
    return 1.0
  end

  # Weekday bar: seven 4 px marks on row y, or w px marks placed on the flip clock blocks
  def bar(y, w)
    var P = [18, 22, 26, 30, 38, 43, 48]          # flip clock: 4 on the hour block, 3 on the minutes, middle stays black
    for i : 0 .. 6
      var wd = self.mon ? i : (i + 6) % 7        # weekday shown at position i
      self.box(w == nil ? 18 + i * 5 : P[i], y, w == nil ? 4 : w, 1, self.wcol[(self.wknd[wd] ? 2 : 0) + (wd == self.wdn ? 0 : 1)])
    end
  end

  # Digits of the time; -1 = blank leading hour digit
  def hhmm()
    var h = hour()
    var m = minute()
    if !self.h24
      h = h % 12
      if h == 0 h = 12 end
    end
    return [h >= 10 || self.lz ? h / 10 : -1, h % 10, m / 10, m % 10]
  end

  # One flip clock digit n at x: the 2x block digit (6x10) with its top half on rows 3-7 and its
  # bottom half on rows 9-13, the split in between. o = the digit it flips from, e = 0..1 of the flip.
  def fdig(x, n, o, e)
    var g5 = self.tg5
    if o == n || e >= 1
      self.digx(n, x, 3, g5, 3, 2, 3, 7)
      self.digx(n, x, 4, g5, 3, 2, 9, 13)
    elif e < 0.5                                  # old top half folds down onto the split
      var fy = 8 - int((1 - 2 * e) * 5 + 0.5)
      self.digx(n, x, 3, g5, 3, 2, 3, fy - 1)
      self.digx(o, x, 3, g5, 3, 2, fy, 7)
      self.digx(o, x, 4, g5, 3, 2, 9, 13)
    else                                          # new bottom half unfolds below the split
      var by = 8 + int((2 * e - 1) * 5 + 0.5)
      self.digx(n, x, 3, g5, 3, 2, 3, 7)
      self.digx(n, x, 4, g5, 3, 2, 9, by)
      self.digx(o, x, 4, g5, 3, 2, by + 1, 13)
    end
  end

  # Flip-clock: hours and minutes each on one 16 px block over the full height, a black split on
  # row 8, a 1 px colon with a free column on each side; weekday marks in the bottom row
  def flap(now)
    var v = self.hhmm()
    var marks = self.wday == "Marks" && self.wdn >= 0
    var B = [17, 36]
    for b : B self.box(b, 0, 16, 16, self.fcol) end
    var X = [18, 26, 37, 45]
    for i : 0 .. 3
      if v[i] != self.fold[i]
        self.fpre[i] = self.fold[i]
        self.fold[i] = v[i]
        self.fat[i] = now
      end
      # Intro: each tile flips quickly through a few numbers, slowing down, left to right
      var e = (now - self.rshow - i * 90) / (650.0 + i * 160)
      if e < 1 && v[i] >= 0
        var S = 5 + i * 2
        var p = e <= 0 ? 0.0 : (1 - (1 - e) * (1 - e) * (1 - e)) * S
        var k = int(p)
        var a = ((v[i] - S + k) % 10 + 10) % 10
        self.fdig(X[i], (a + 1) % 10, a, p - k)
        continue
      end
      var o = self.fpre[i] < -1 ? v[i] : self.fpre[i]
      self.fdig(X[i], v[i], o, (now - self.fat[i]) / 360.0)
    end
    for b : B self.box(b, 8, 16, 1, 0x000000) end   # the split
    var cf = self.cfac()
    var c = self.dim(self.tg5[1], cf)
    if cf > 0
      self.dot(34, 5, c)
      self.dot(34, 11, c)
    end
    if marks self.bar(15, 2) end
  end

  # Rolling: the big digits, a changed digit rolls up out of view while the new one rolls in from below
  def roll(now)
    var v = self.hhmm()
    var g5 = self.tg5
    var X = [17, 25, 35, 43]
    for i : 0 .. 3
      if v[i] != self.fold[i]
        self.fpre[i] = self.fold[i]
        self.fold[i] = v[i]
        self.fat[i] = now
      end
      var n = v[i]
      var x = X[i]
      # Intro: each digit spins up through a few numbers like an odometer and settles, left to right
      var e = (now - self.rshow - i * 90) / (650.0 + i * 160)
      if e < 1 && n >= 0
        var S = 5 + i * 2                         # numbers passing by
        var p = e <= 0 ? 0.0 : (1 - (1 - e) * (1 - e) * (1 - e)) * S
        var k = int(p)
        var d = int((p - k) * 16 + 0.5)
        var a = ((n - S + k) % 10 + 10) % 10
        var b = (a + 1) % 10
        self.digx(a, x + (a == 1 ? 1 : 0), 1 - d, g5, 2, 3, 0, 15)
        self.digx(b, x + (b == 1 ? 1 : 0), 17 - d, g5, 2, 3, 0, 15)
        continue
      end
      var o = self.fpre[i] < -1 ? v[i] : self.fpre[i]
      var d = int(self.smooth((now - self.fat[i]) / 450.0) * 16 + 0.5)
      if o == n || d >= 16
        self.digx(n, X[i] + (n == 1 ? 1 : 0), 1, g5, 2, 3, 0, 15)
      else
        self.digx(o, X[i] + (o == 1 ? 1 : 0), 1 - d, g5, 2, 3, 0, 15)
        self.digx(n, X[i] + (n == 1 ? 1 : 0), 17 - d, g5, 2, 3, 0, 15)
      end
    end
    var cf = self.cfac()
    if cf > 0
      self.dot(33, 5, self.dim(g5[1], cf))
      self.dot(33, 11, self.dim(g5[3], cf))
    end
  end

  # Word clock: the time in words per 5 minutes (English or Dutch), the hour as a number; a new phrase
  # fades in. Dots on the bottom row count the minutes past the 5.
  def words(now)
    var h = hour()
    var m = minute()
    var H = str(h % 12 == 0 ? 12 : h % 12)
    var N = str((h + 1) % 12 == 0 ? 12 : (h + 1) % 12)
    var P = nil
    if self.dnam[0] == "MA"
      P = [[H + " UUR"], ["VIJF OVER", H], ["TIEN OVER", H], ["KWART", "OVER " + H], ["TIEN VOOR", "HALF " + N],
           ["VIJF VOOR", "HALF " + N], ["HALF " + N], ["VIJF OVER", "HALF " + N], ["TIEN OVER", "HALF " + N],
           ["KWART", "VOOR " + N], ["TIEN VOOR", N], ["VIJF VOOR", N]]
    else
      P = [[H + " O'CLOCK"], ["FIVE PAST", H], ["TEN PAST", H], ["QUARTER", "PAST " + H], ["TWENTY", "PAST " + H],
           ["25 PAST", H], ["HALF PAST", H], ["25 TO", N], ["TWENTY", "TO " + N], ["QUARTER", "TO " + N],
           ["TEN TO", N], ["FIVE TO", N]]
    end
    var L = P[m / 5]
    var key = L[0] + (size(L) > 1 ? L[1] : "")
    if key != self.wkey
      self.wkey = key
      self.wat = now
    end
    var c = self.dim(self.tg5[2], clamp((now - self.wat) / 600.0, 0, 1))
    var y = size(L) > 1 ? 2 : 5
    for line : L
      self.say(line, 17 + (35 - self.w3(line)) / 2, y, c, -99, 99)
      y += 7
    end
    for j : 0 .. 3                                # minutes past the 5
      self.dot(31 + j * 2, 15, j < m % 5 ? self.tg5[2] : 0x303440)
    end
  end

  # A clock hand from the dial centre at angle a (radians from 12 o'clock), length r, into the buffer
  def hand(a, r, c)
    var sa = math.sin(a)
    var ca = math.cos(a)
    for k : 1 .. int(r * 2)                       # whole pixels: crisp lines read best on the LEDs
      self.put(int(7.5 + sa * k * 0.5), int(8.5 - ca * k * 0.5), c, 1.0)
    end
  end

  # Analog: a dial with hour ticks and smooth hands, the digital time beside it
  def analog()
    var b = self.buf
    for i : 0 .. 255 b[i] = 0 end
    var c = self.tg5[2]
    for i : 0 .. 11                               # ticks, the quarters in the time colour
      var a = i * 0.523599
      self.put(int(7.5 + math.sin(a) * 7), int(8.5 - math.cos(a) * 7), i % 3 == 0 ? c : 0x505866, 1.0)
    end
    var h = hour()
    var m = minute()
    var s = second()
    self.hand(((h % 12) + m / 60.0) * 0.523599, 3.8, self.dim(c, 0.8))
    self.hand((m + s / 60.0) * 0.10472, 6.0, c)
    if self.secs self.hand(s * 0.10472, 6.5, 0xFF4040) end
    self.put(7, 8, 0xFFFFFF, 1.0)
    for i : 0 .. 255
      if b[i] self.dot(18 + i % 16, i / 16, b[i]) end
    end
    var hh = self.h24 ? h : (h % 12 == 0 ? 12 : h % 12)
    self.hmtext(hh, m, 6, c, 34)
  end

  # ---------- morph: seven segments that slide, turn and stretch into the next digit ----------
  # Segment lines a-g as 2x2 brush paths in a 7x14 digit (top-left of the brush); the corners belong to the
  # bars across, so a 4 or a 1 gets no stray corner pixels
  def segs(d)
    return self.sg[d == 1 ? 1 : 0]                # a 1 stands full height
  end

  def mplan(o, n)
    var S = self.segs(o)                          # where the old segments are
    var Q = self.segs(n)                          # and the new ones
    var D = [[0, 1, 2, 3, 4, 5], [1, 2], [0, 1, 6, 4, 3], [0, 1, 6, 2, 3], [5, 6, 1, 2], [0, 5, 6, 2, 3],
             [0, 5, 6, 4, 3, 2], [0, 1, 2], [0, 1, 2, 3, 4, 5, 6], [0, 1, 2, 3, 5, 6]]
    var A = o >= 0 ? D[o] : []
    var B = n >= 0 ? D[n] : []
    var plan = []
    var oa = []
    var nb = []
    for s : A if B.find(s) == nil oa.push(s) else plan.push([S[s], Q[s]]) end end
    for s : B if A.find(s) == nil nb.push(s) end end
    var used = []
    for s : nb                                    # each new segment comes from the nearest old one
      var q = Q[s]
      var best = -1
      var bd = 999.0
      for j : 0 .. size(oa) - 1
        if used.find(j) == nil
          var p = S[oa[j]]
          var dx = (p[0] + p[2] - q[0] - q[2]) / 2.0
          var dy = (p[1] + p[3] - q[1] - q[3]) / 2.0
          if dx * dx + dy * dy < bd bd = dx * dx + dy * dy best = j end
        end
      end
      var f
      if best >= 0
        used.push(best)
        var p = S[oa[best]]
        var st = (p[0] - q[0]) * (p[0] - q[0]) + (p[1] - q[1]) * (p[1] - q[1]) + (p[2] - q[2]) * (p[2] - q[2]) + (p[3] - q[3]) * (p[3] - q[3])
        var sw = (p[2] - q[0]) * (p[2] - q[0]) + (p[3] - q[1]) * (p[3] - q[1]) + (p[0] - q[2]) * (p[0] - q[2]) + (p[1] - q[3]) * (p[1] - q[3])
        f = sw < st ? [p[2], p[3], p[0], p[1]] : p   # the way round that travels least
      elif o == -2                                # intro: out of the middle
        f = [2.5, 6.0, 2.5, 6.0]
      else                                        # grows out of its own middle
        var mx = (q[0] + q[2]) / 2.0
        var my = (q[1] + q[3]) / 2.0
        f = [mx, my, mx, my]
      end
      plan.push([f, q])
    end
    for j : 0 .. size(oa) - 1                     # old segments nobody took shrink away
      if used.find(j) == nil
        var p = S[oa[j]]
        var mx = (p[0] + p[2]) / 2.0
        var my = (p[1] + p[3]) / 2.0
        plan.push([p, [mx, my, mx, my]])
      end
    end
    return plan
  end

  # A 2 px thick line between brush positions, shaded by row
  def sline(x, x0, y0, x1, y1, c, g5)
    var ax = x1 > x0 ? x1 - x0 : x0 - x1
    var ay = y1 > y0 ? y1 - y0 : y0 - y1
    var n = int((ax > ay ? ax : ay) + 0.99)
    if n < 1 n = 1 end
    for s : 0 .. n
      var px = int(x0 + (x1 - x0) * s / n + 0.5)
      var py = int(y0 + (y1 - y0) * s / n + 0.5)
      var col = c
      if col == nil
        var r = py * 5 / 13
        col = g5[r < 0 ? 0 : (r > 4 ? 4 : r)]
      end
      self.box(x + px, 1 + py, 2, 2, col)
    end
  end

  def morph(now)
    var v = self.hhmm()
    var g5 = self.tg5
    var X = [18, 26, 37, 45]
    var intro = self.introd(now)
    var gh = self.dim(self.tcol, 0.09)
    for i : 0 .. 3
      if intro || v[i] != self.fold[i] || self.pq[i] == nil
        var o = intro ? -2 : self.fold[i]
        self.pq[i] = self.mplan(o < -2 ? v[i] : o, v[i])   # first sight: no movement
        self.fpre[i] = o < -2 ? v[i] : o
        self.fold[i] = v[i]
        self.fat[i] = now + (intro ? i * 140 : 0)
      end
      var e = self.smooth((now - self.fat[i]) / 600.0)
      var o = self.fpre[i]                        # a 1 sits in the middle, not against the right side
      var w1 = (v[i] == 1 ? e : 0) + (o == 1 ? 1 - e : 0)   # how much of a 1 this is
      var x = X[i] + int(math.floor(w1 * (i == 0 ? -1 : -2) + 0.5))
      if (v[i] >= 0 || self.fold[i] >= 0) && w1 < 0.95   # faint unlit segments, like a real display
        var c = self.dim(gh, 1 - w1)                     # (not behind a 1)
        for s : self.segs(-1)
          self.sline(X[i], s[0], s[1], s[2], s[3], c, g5)
        end
      end
      var gl = 0.5 * math.sin(e * 3.14159)       # moving segments light up on their way
      for p : self.pq[i]
        var a = p[0]
        var b = p[1]
        var mv = a != b
        var q = [a[0] + (b[0] - a[0]) * e, a[1] + (b[1] - a[1]) * e, a[2] + (b[2] - a[2]) * e, a[3] + (b[3] - a[3]) * e]
        if mv && gl > 0.02
          var r = int((q[1] + q[3]) / 2) * 5 / 13
          self.sline(x, q[0], q[1], q[2], q[3], self.blend(g5[r < 0 ? 0 : (r > 4 ? 4 : r)], 0xFFFFFF, gl), g5)
        else
          self.sline(x, q[0], q[1], q[2], q[3], nil, g5)
        end
      end
    end
    var cf = self.cfac()
    if cf > 0
      self.box(34, 4, 2, 2, self.dim(g5[1], cf))
      self.box(34, 10, 2, 2, self.dim(g5[3], cf))
    end
  end

  # ---------- particles: a changed digit bursts into its pixels, which swirl into the new digit ----------
  # Pixels of block digit d (2-3-2 wide, 3 px per row) at x
  def ppix(d, x)
    var L = []
    if d < 0 return L end
    var b = self.f35[d]
    if d == 1 x += 1 end
    for r : 0 .. 4
      for k : 0 .. 2
        var on = d == 1 ? (k == 1 || (k == 0 && r == 1)) : ((b[r] >> (2 - k)) & 1) == 1
        if on
          var bx = x + (k == 0 ? 0 : (k == 1 ? 2 : 5))
          for yy : 0 .. 2
            for xx : 0 .. (k == 1 ? 2 : 1) L.push([bx + xx, 1 + r * 3 + yy]) end
          end
        end
      end
    end
    return L
  end

  # Shuffle L the same way every time for seed s
  def mix(L, s)
    var R = self.rnd
    var j = size(L) - 1
    while j > 0
      var q = int(R[(j * 13 + s) % 96] * (j + 1))
      if q > j q = j end
      var t = L[j]
      L[j] = L[q]
      L[q] = t
      j -= 1
    end
  end

  # Particles from digit o to digit n at x: [start x, y, burst x, y, end x, y (-99 = fades), delay]
  def pmake(i, o, n, x, intro)
    var O = self.ppix(o, x)
    var N = self.ppix(n, x)
    self.mix(O, i * 31 + n + 7)
    self.mix(N, i * 17 + (o < 0 ? 3 : o) + 5)
    var R = self.rnd
    var P = []
    var c = size(O) > size(N) ? size(O) : size(N)
    for j : 0 .. c - 1
      var r1 = R[(j * 5 + i * 11) % 96]
      var r2 = R[(j * 9 + i * 3 + 40) % 96]
      var sx
      var sy
      if intro                                    # scattered over the clock, then they gather
        sx = 17 + r1 * 34
        sy = r2 * 15
      elif size(O) == 0
        sx = x + 2 + r1 * 3
        sy = 6 + r2 * 4
      else
        var p = O[j % size(O)]
        sx = p[0]
        sy = p[1]
      end
      var mx = sx
      var my = sy
      if !intro                                   # blown outward from the digit's middle
        var dx = sx - x - 3 + (r2 - 0.5) * 3
        var dy = sy - 8 + (r1 - 0.5) * 3
        var l = math.sqrt(dx * dx + dy * dy)
        if l < 0.5 l = 0.5 end
        var k = (2 + r2 * 4) / l
        mx = sx + dx * k
        my = sy + dy * k
      end
      var e = j < size(N) ? N[j] : [-99, -99]
      P.push([sx, sy, mx, my, e[0], e[1], r1 * 0.18, intro])
    end
    return P
  end

  def pdraw(P, el, g5)
    for p : P
      var u = el - p[6]
      var x = p[0]
      var y = p[1]
      var f = 1.0
      var w = 0.0
      if u < 0.3
        var q = u <= 0 ? 0.0 : 1 - (1 - u / 0.3) * (1 - u / 0.3)
        x += (p[2] - x) * q
        y += (p[3] - y) * q
        if p[7] f = q end                         # intro: they appear
      else
        w = (u - 0.3) / 0.7
        if w > 1 w = 1.0 end
        if p[4] < -50                             # a pixel too many: it drifts down and fades
          x = p[2]
          y = p[3] + w * 3
          f = 1 - w
        else
          var q = self.smooth(w)
          x = p[2] + (p[4] - p[2]) * q
          y = p[3] + (p[5] - p[3]) * q
        end
      end
      if f > 0.02
        var r = int((y - 1) / 3)
        var c = g5[r < 0 ? 0 : (r > 4 ? 4 : r)]
        if w < 1 c = self.blend(c, 0xFFFFFF, 0.6 * math.sin(w * 3.14159) + (u < 0.3 && !p[7] ? 0.4 : 0)) end
        self.dot(int(x + 0.5), int(y + 0.5), self.dim(c, f))
      end
    end
  end

  def parts(now)
    var v = self.hhmm()
    var g5 = self.tg5
    var X = [17, 25, 35, 43]
    var intro = self.introd(now)
    for i : 0 .. 3
      if intro || v[i] != self.fold[i]
        var o = self.fold[i]
        self.fold[i] = v[i]
        if intro || o >= -1                       # not on first sight
          self.pq[i] = self.pmake(i, intro ? -1 : o, v[i], X[i], intro)
          self.fat[i] = now + (intro ? i * 150 : 0)
        end
      end
      var P = self.pq[i]
      var el = (now - self.fat[i]) / 1000.0
      if P != nil && el < 1.25
        self.pdraw(P, el, g5)
      else
        self.pq[i] = nil
        self.digx(v[i], X[i] + (v[i] == 1 ? 1 : 0), 1, g5, 2, 3, 0, 15)
      end
    end
    var cf = self.cfac()
    if cf > 0
      self.dot(33, 5, self.dim(g5[1], cf))
      self.dot(33, 11, self.dim(g5[3], cf))
    end
  end

  # Digit d 5 px wide and 15 tall with 1 px strokes: the 5x7 day font, its upright parts stretched
  def slim(d, x, c)
    if d < 0 return end
    var F = self.d7
    var H = [1, 3, 3, 1, 3, 3, 1]
    var R = F[d]
    var y = 1
    for r : 0 .. 6
      for k : 0 .. 4
        if (R[r] >> (4 - k)) & 1 self.box(x + k, y, 1, H[r], c) end
      end
      y += H[r]
    end
  end

  # ---------- pong: two paddles rally around the score, and the score is the time ----------
  # When the minute changes the left player misses (the minutes score), at a new hour the right one.
  # State: ball x, y, speed x, y, left and right paddle, last frame, time shown, serve at, point at
  def pong(now)
    var v = self.hhmm()
    var P = self.pg
    if P == nil
      P = [34.0, 8.0, 21.0, 8.0, 6.0, 6.0, now, v, now + 600, 0]
      self.pg = P
    end
    var dt = (now - P[6]) / 1000.0
    P[6] = now
    if dt > 0.1 dt = 0.1 end
    if dt < 0 dt = 0.0 end
    var sv = P[7]
    var hc = sv[0] != v[0] || sv[1] != v[1]
    var ch = hc || sv[2] != v[2] || sv[3] != v[3]
    var miss = 0                                  # -1 the left paddle misses, 1 the right one
    if ch miss = hc ? 1 : -1
    elif second() >= 57 && !self.demo miss = minute() == 59 ? 1 : -1 end
    if now >= P[8]
      P[0] += P[2] * dt
      P[1] += P[3] * dt
      if P[1] < 0 P[1] = -P[1] P[3] = -P[3] end
      if P[1] > 15 P[1] = 30 - P[1] P[3] = -P[3] end
      for s : [-1, 1]
        var px = s < 0 ? 18 : 50                  # the column in front of the paddle
        var py = s < 0 ? P[4] : P[5]
        if P[2] * s > 0 && P[0] * s >= px * s && P[0] * s < (px + 3 * s) * s
          if miss != s && P[1] >= py - 1 && P[1] <= py + 4.5
            P[0] = 2 * px - P[0]
            P[2] = -P[2]
            P[3] = (P[1] - py - 1.5) * 4.5 + (self.rnd[int(now / 7) % 96] - 0.5) * 4
            if P[3] > 13 P[3] = 13.0 end
            if P[3] < -13 P[3] = -13.0 end
          end
        end
      end
      if P[0] < 13 || P[0] > 55                   # a point: the new time shows, serve again
        var left = P[0] < 13
        P[7] = v
        P[9] = now
        P[0] = 34.0
        P[1] = 3 + self.rnd[int(now / 13) % 96] * 10
        P[2] = left ? -21.0 : 21.0                # towards the side that lost
        P[3] = (self.rnd[int(now / 11) % 96] - 0.5) * 16
        P[8] = now + 900
      end
    end
    for s : [-1, 1]                               # the paddles follow the ball when it comes their way
      var j = s < 0 ? 4 : 5
      var t = 6.0
      if P[2] * s > 0 t = P[1] - 1.5 end
      if miss == s t = P[1] > 7 ? 0.0 : 12.0 end    # the loser looks the other way
      var d = t - P[j]
      var mx = 15 * dt
      P[j] += d > mx ? mx : (d < -mx ? -mx : d)
      if P[j] < 0 P[j] = 0.0 end
      if P[j] > 12 P[j] = 12.0 end
    end
    var tc = self.tcol
    for y : 1 .. 14 if ((y + 3) / 2) % 2 == 0 self.dot(34, y, self.dim(tc, 0.18)) end end   # the net: 1 free row top and bottom
    var sv2 = P[7]
    var fl = now - P[9] < 700 && P[9] > 0 ? 1 - (now - P[9]) / 700.0 : 0
    var X = [21, 27, 37, 43]                      # tall, slim digits, dimmed so the ball shows over them
    var c = self.blend(self.dim(tc, 0.5), 0xFFFFFF, fl)
    for i : 0 .. 3 self.slim(sv2[i], X[i], c) end
    self.box(17, int(P[4] + 0.5), 1, 4, tc)
    self.box(51, int(P[5] + 0.5), 1, 4, tc)
    if now >= P[8] || (now / 150) % 2 == 0        # the ball blinks before a serve
      var bx = P[0]
      var by = P[1]
      if now >= P[8]
        for k : 1 .. 2                            # a short fading trail
          self.dot(int(bx - P[2] * 0.03 * k + 0.5), int(by - P[3] * 0.03 * k + 0.5), self.dim(0xFFD040, 0.45 / k))
        end
      end
      self.dot(int(bx + 0.5), int(by + 0.5), 0xFFFFFF)
    end
  end

  # True once, right after the app appeared with the intro switched on (for the animated faces)
  def introd(now)
    if self.rshow > 0 && self.pin != self.rshow && now - self.rshow < 1000
      self.pin = self.rshow
      return true
    end
    return false
  end

  # Sparks [x, y, speed x, speed y, start, colour]: fly, fall with gravity g and fade within life seconds
  def sparks(S, now, life, g)
    var j = 0
    while j < size(S)
      var p = S[j]
      var u = (now - p[4]) / 1000.0
      if u > life
        S.remove(j)
      else
        self.dot(int(p[0] + p[2] * u + 0.5), int(p[1] + p[3] * u + g * u * u + 0.5), self.dim(p[5], 1 - u / life))
        j += 1
      end
    end
  end

  # ---------- breakout: the digits are walls of bricks ----------
  # Each digit is 3x5 bricks of 2x2 px in rainbow rows. A paddle keeps a ball going; when a digit changes
  # the ball is aimed at it and smashes the old bricks (the rest crumble after a while), then the new
  # digit's bricks appear one by one.
  def bcell(d, k, r)
    if d < 0 return false end
    return ((self.f35[d][r] >> (2 - k)) & 1) == 1
  end

  # Is there a brick at pixel x, y? Returns the digit index * 16 + cell, or -1
  def brick(x, y, now)
    var G = self.pg
    if y < 1 || y > 10 return -1 end
    var X = [19, 26, 37, 44]
    for i : 0 .. 3
      if x >= X[i] && x < X[i] + 6
        var k = (x - X[i]) / 2
        var r = (y - 1) / 2
        var j = r * 3 + k
        var ph = G[3][i]
        if ph == 0 && self.bcell(G[1][i], k, r) return i * 16 + j end
        if ph == 1 && self.bcell(G[1][i], k, r) && !G[4][i][j] return i * 16 + j end
        if ph == 2 && self.bcell(G[2][i], k, r) && j <= (now - G[5][i]) / 60 return i * 16 + j end
        return -1
      end
    end
    return -1
  end

  def spark(x, y, c, now)
    var S = self.pg[7]
    for q : 0 .. 3
      var a = self.rnd[(int(now / 3) + q * 23 + int(x) * 7) % 96] * 6.283
      S.push([x + 0.5, y + 0.5, math.cos(a) * 9, math.sin(a) * 9 - 4, now, c])
    end
    while size(S) > 40 S.remove(0) end
  end

  def breakout(now)
    var v = self.hhmm()
    var X = [19, 26, 37, 44]
    var C = self.rbw
    var intro = self.introd(now)
    if self.pg == nil || intro
      # ball x, y, vx, vy; digits shown, digits wanted, phase (0 stands, 1 smash, 2 build), cells gone,
      # phase start, paddle x, sparks, last crumble, last frame
      var G = [[34.0, 12.0, 9.0, -15.0], [v[0], v[1], v[2], v[3]], [v[0], v[1], v[2], v[3]], [0, 0, 0, 0],
               [[], [], [], []], [0, 0, 0, 0], 34.0, [], 0, now]
      for i : 0 .. 3
        for j : 0 .. 14 G[4][i].push(false) end
        if intro
          G[1][i] = -1
          G[3][i] = 2
          G[5][i] = now + i * 250
        end
      end
      self.pg = G
    end
    var G = self.pg
    var dt = (now - G[9]) / 1000.0
    G[9] = now
    if dt > 0.1 dt = 0.1 end
    if dt < 0 dt = 0.0 end
    var tgt = -1
    for i : 0 .. 3
      if v[i] != G[2][i]                          # a new digit: smash the old one first
        G[2][i] = v[i]
        G[3][i] = 1
        G[5][i] = now
        for j : 0 .. 14 G[4][i][j] = false end
      end
      if G[3][i] == 1
        if tgt < 0 tgt = i end
        var left = 0
        for j : 0 .. 14 if self.bcell(G[1][i], j % 3, j / 3) && !G[4][i][j] left += 1 end end
        if left == 0                              # all gone: build the new digit
          G[1][i] = G[2][i]
          G[3][i] = 2
          G[5][i] = now + 150
        elif now - G[5][i] > 2500 && now - G[8] > 90   # the rest crumbles
          G[8] = now
          for j : 0 .. 14
            if self.bcell(G[1][i], j % 3, j / 3) && !G[4][i][j]
              G[4][i][j] = true
              self.spark(X[i] + (j % 3) * 2, 1 + (j / 3) * 2, C[j / 3], now)
              break
            end
          end
        end
      elif G[3][i] == 2 && now - G[5][i] > 15 * 60 + 100
        G[1][i] = G[2][i]
        G[3][i] = 0
      end
    end
    # The ball, in small steps so it cannot slip through a brick
    var B = G[0]
    var n = int(dt * 40) + 1
    var h = dt / n
    for s : 1 .. n
      var nx = B[0] + B[2] * h
      var ny = B[1] + B[3] * h
      if nx < 17 B[2] = math.abs(B[2]) nx = B[0] end
      if nx > 51.9 B[2] = -math.abs(B[2]) nx = B[0] end
      if ny < 0 B[3] = math.abs(B[3]) ny = B[1] end
      var hx = self.brick(int(nx), int(B[1]), now)
      if hx >= 0
        B[2] = -B[2]
        nx = B[0]
      end
      var hy = self.brick(int(nx), int(ny), now)
      if hy >= 0
        B[3] = -B[3]
        ny = B[1]
      end
      for q : [hx, hy]                            # a hit on a digit being smashed breaks the brick
        var di = q >= 0 ? q / 16 : 0              # plain locals: Berry clobbers q in G[4][q / 16][q % 16] = true
        var bj = q >= 0 ? q % 16 : 0
        if q >= 0 && G[3][di] == 1 && !G[4][di][bj]
          var row = G[4][di]
          row[bj] = true
          self.spark(X[di] + (bj % 3) * 2, 1 + (bj / 3) * 2, C[bj / 3], now)
        end
      end
      if B[3] > 0 && ny >= 14.5 && B[1] < 14.5 && math.abs(nx - G[6]) <= 3.6
        var vx = tgt >= 0 ? (X[tgt] + 3 - nx) / 0.8 : (nx - G[6]) * 3.5 + (self.rnd[int(now / 17) % 96] - 0.5) * 6
        if vx > 13 vx = 13.0 end
        if vx < -13 vx = -13.0 end
        if vx > -2.5 && vx < 2.5 vx = vx < 0 ? -2.5 : 2.5 end
        B[2] = vx
        B[3] = -math.sqrt(18 * 18 - vx * vx)
        ny = 14.4
      end
      B[0] = nx
      B[1] = ny
      if B[1] > 17                                # missed: serve again from the paddle
        B[0] = G[6]
        B[1] = 13.0
        B[3] = -15.0
      end
    end
    # The paddle follows the ball
    var d = B[0] - G[6]
    var mx = 26 * dt
    G[6] = clamp(G[6] + (d > mx ? mx : (d < -mx ? -mx : d)), 19.5, 48.5)
    # Draw: bricks, colon, paddle, ball, sparks
    for i : 0 .. 3
      for j : 0 .. 14
        var k = j % 3
        var r = j / 3
        var ph = G[3][i]
        var c = nil
        if ph == 0 && self.bcell(G[1][i], k, r) c = C[r]
        elif ph == 1 && self.bcell(G[1][i], k, r) && !G[4][i][j]
          c = now - G[5][i] > 2000 && (now / 120) % 2 == 0 ? self.blend(C[r], 0xFFFFFF, 0.4) : C[r]   # about to crumble
        elif ph == 2 && self.bcell(G[2][i], k, r)
          var a = (now - G[5][i]) / 60.0 - j     # appears with a white flash
          if a >= 0 c = a < 2 ? self.blend(0xFFFFFF, C[r], a / 2) : C[r] end
        end
        if c != nil
          self.box(X[i] + k * 2, 1 + r * 2, 2, 2, c)
          self.dot(X[i] + k * 2, 1 + r * 2, self.blend(c, 0xFFFFFF, 0.35))   # a little shine
        end
      end
    end
    var cf = self.cfac()
    if cf > 0
      self.dot(34, 4, self.dim(self.tcol, cf))
      self.dot(34, 7, self.dim(self.tcol, cf))
    end
    var px = int(G[6] - 2.5 + 0.5)
    self.box(px, 15, 6, 1, 0x9AA4B4)
    self.dot(px + 1, 15, 0xE0E8F0)
    self.dot(int(B[0] - B[2] * 0.03 + 0.5), int(B[1] - B[3] * 0.03 + 0.5), 0x606060)
    self.dot(int(B[0]), int(B[1]), 0xFFFFFF)
    self.sparks(G[7], now, 0.6, 12)
  end

  # ---------- snake: a snake roams the edge and redraws the digits ----------
  # It winds along the edges and through the lanes between the digits eating berries; when a digit changes it slithers over the old digit, eating
  # it, then traces the new one, which stays behind where it went.
  def spath(d)
    if d < 0 return [] end
    var P = [[[0,0],[4,0],[4,13],[0,13],[0,0]], [[1,1],[2,1],[2,0],[2,13]], [[0,0],[4,0],[4,6],[0,6],[0,13],[4,13]],
             [[0,0],[4,0],[4,6],[1,6],[4,6],[4,13],[0,13]], [[0,0],[0,6],[4,6],[4,0],[4,13]],
             [[4,0],[0,0],[0,6],[4,6],[4,13],[0,13]], [[4,0],[0,0],[0,13],[4,13],[4,6],[0,6]],
             [[0,0],[4,0],[4,13]], [[0,6],[0,0],[4,0],[4,13],[0,13],[0,6],[4,6]],
             [[4,6],[0,6],[0,0],[4,0],[4,13],[0,13]]]
    return P[d]
  end

  def snake(now)
    var v = self.hhmm()
    var X = [20, 27, 37, 44]
    var intro = self.introd(now)
    if self.pg == nil || intro
      # body (head first), route of [x, y, what: 0 move, 1 eat, 2 draw], lit pixels, digits planned,
      # berry, next step, berry eaten at
      var body = []
      for k : 0 .. 9 body.push([30 - k, 15]) end
      var G = [body, [], {}, [-3, -3, -3, -3], [34, 6], now, 0]
      if !intro                                   # the digits are there already
        for i : 0 .. 3
          var P = self.spath(v[i])
          G[3][i] = v[i]
          for j : 1 .. size(P) - 1
            var a = P[j - 1]
            var b = P[j]
            var x = a[0]
            var y = a[1]
            G[2][(y + 1) * 64 + X[i] + x] = true
            while x != b[0] || y != b[1]
              if x != b[0]
                x += b[0] > x ? 1 : -1
              else
                y += b[1] > y ? 1 : -1
              end
              G[2][(y + 1) * 64 + X[i] + x] = true
            end
          end
        end
      end
      self.pg = G
    end
    var G = self.pg
    var R = G[1]
    if v[0] != G[3][0] || v[1] != G[3][1] || v[2] != G[3][2] || v[3] != G[3][3]
      var busy = false
      for w : R if w[2] != 0 busy = true end end
      if !busy R.clear() end
      for i : 0 .. 3
        if v[i] != G[3][i]
          var last = nil
          var P = self.spath(G[3][i])             # eat the old digit
          for j : 0 .. size(P) - 1
            R.push([X[i] + P[j][0], 1 + P[j][1], j == 0 ? 0 : 1])
            last = R[size(R) - 1]
          end
          P = self.spath(v[i])                    # and draw the new one
          for j : 0 .. size(P) - 1
            R.push([X[i] + P[j][0], 1 + P[j][1], j == 0 ? 0 : 2])
            last = R[size(R) - 1]
          end
          if last != nil R.push([last[0], last[1] < 8 ? 0 : 15, 0]) end   # back out to the edge
          G[3][i] = v[i]
        end
      end
    end
    var st = 0
    while now >= G[5] && st < 6                   # 32 steps a second
      G[5] += 31
      st += 1
      var B = G[0]
      var hx = B[0][0]
      var hy = B[0][1]
      if size(R) == 0                             # along the edge to the berry's lane, then through it
        R.push([G[4][0], hy, 0])
        R.push([G[4][0], hy < 8 ? 15 : 0, 0])
      end
      var w = R[0]
      if hx != w[0]
        hx += w[0] > hx ? 1 : -1
      elif hy != w[1]
        hy += w[1] > hy ? 1 : -1
      end
      var key = hy * 64 + hx
      if w[2] == 1 && G[2].contains(key) G[2].remove(key) end
      if w[2] == 2 G[2][key] = true end
      if hx == w[0] && hy == w[1]
        R.remove(0)
        if size(R) > 0 && R[0][2] != 0            # a path starts here: this pixel counts too
          if R[0][2] == 1 && G[2].contains(key) G[2].remove(key) end
          if R[0][2] == 2 G[2][key] = true end
        end
      end
      B.insert(0, [hx, hy])
      B.pop()
      if hx == G[4][0] && hy == G[4][1]           # a berry: crunch, and a new one further on
        G[6] = now
        var L = [18, 25, 34, 42, 50]              # the lanes between the digits
        var at = L.find(hx) == nil ? 0 : L.find(hx)
        var q = L[(at + 1 + int(self.rnd[int(now / 7) % 96] * 3.99)) % 5]
        G[4] = [q, 2 + int(self.rnd[int(now / 11) % 96] * 11.99)]
      end
    end
    if now - G[5] > 500 G[5] = now end
    # Draw: digits, berry, snake (bright head, body fading)
    var g5 = self.tg5
    for k : G[2].keys()
      var y = k / 64
      var r = (y - 1) * 5 / 14
      self.dot(k % 64, y, g5[r < 0 ? 0 : (r > 4 ? 4 : r)])
    end
    if (now / 250) % 4 != 0 self.dot(G[4][0], G[4][1], 0xFF3040) end
    var B = G[0]
    for k : 0 .. size(B) - 1
      var j = size(B) - 1 - k
      var c = j == 0 ? 0xC8FF70 : self.blend(0x40E050, 0x0E5A1A, j / 9.0)
      if j > 0 && now - G[6] < 300 && j == int((now - G[6]) / 30) c = 0xFFFFFF end   # the berry runs down the body
      self.dot(B[j][0], B[j][1], c)
    end
  end

  # ---------- runner: a little runner bumps new digits into place ----------
  # Our runner (blue beanie, orange jacket) jogs along a scrolling meadow and hops over pebbles. When a
  # digit changes he runs under it and jumps; the head bump flips the digit to its new value.
  def runner(now)
    var v = self.hhmm()
    var X = [22, 28, 36, 42]
    var intro = self.introd(now)
    if self.pg == nil || intro
      # x, jump start, jump height, digits shown, digits wanted, queue, bump done, pebbles, scroll, last frame,
      # bounce times, sparks, facing (1 right), next pebble
      var G = [24.0, 0, 0, [v[0], v[1], v[2], v[3]], [v[0], v[1], v[2], v[3]], [], false, [], 0.0, now,
               [0, 0, 0, 0], [], 1, now + 1500]
      if intro
        G[0] = 17.0
        for i : 0 .. 3
          G[3][i] = -1
          if v[i] >= 0 G[5].push(i) end
        end
      end
      self.pg = G
    end
    var G = self.pg
    var dt = (now - G[9]) / 1000.0
    G[9] = now
    if dt > 0.1 dt = 0.1 end
    if dt < 0 dt = 0.0 end
    for i : 0 .. 3
      if v[i] != G[4][i]
        G[4][i] = v[i]
        if G[5].find(i) == nil G[5].push(i) end
      end
    end
    var jt = (now - G[1]) / 1000.0
    var jumping = G[1] > 0 && jt < (G[2] > 2 ? 0.5 : 0.42)
    var jy = 0.0
    if jumping jy = G[2] * math.sin(jt / (G[2] > 2 ? 0.5 : 0.42) * 3.14159) end
    var tx = size(G[5]) > 0 ? X[G[5][0]] + 0.0 : 24.0
    var moving = false
    if !jumping
      if G[6]                                     # a bump just finished
        G[6] = false
        G[5].remove(0)
      end
      var d = tx - G[0]
      if d > 0.3 || d < -0.3
        var mx = 16 * dt
        G[0] += d > mx ? mx : (d < -mx ? -mx : d)
        G[12] = d > 0 ? 1 : -1
        moving = true
      elif size(G[5]) > 0                         # under the digit: jump!
        G[1] = now
        G[2] = 3.0
        G[12] = 1
      end
    elif G[2] > 2 && jt >= 0.25 && !G[6]          # the head hits the digit: it flips
      G[6] = true
      var i = G[5][0]
      G[3][i] = G[4][i]
      G[10][i] = now
      for q : 0 .. 5
        var a = 3.14159 + q * 0.63
        G[11].push([X[i] + 2.0, 6.0, math.cos(a) * 10, math.sin(a) * 6, now, q % 2 == 0 ? 0xFFE040 : 0xFFFFFF])
      end
    end
    # The meadow scrolls while he runs at home; pebbles come along and he hops over them
    var home = size(G[5]) == 0 && !moving
    if home
      G[8] += 12 * dt
      if now > G[13] && size(G[7]) < 2
        G[7].push(53.0)
        G[13] = now + 1400 + int(self.rnd[int(now / 9) % 96] * 2200)
      end
    end
    var j = 0
    while j < size(G[7])
      if home G[7][j] -= 12 * dt end
      var px = G[7][j]
      if px < 15 G[7].remove(j)
      else
        if home && !jumping && px - G[0] > 4.5 && px - G[0] < 6.5   # hop
          G[1] = now
          G[2] = 2.0
        end
        j += 1
      end
    end
    # Draw: hills far away, the ground, pebbles, the digits, the runner, sparks
    var s = G[8]
    for x : 17 .. 51
      var hh = int(1.5 + math.sin((x + s * 0.3) * 0.35) + math.sin((x + s * 0.3) * 0.13))
      if hh > 0 self.box(x, 15 - hh, 1, hh, 0x0C3014) end
      self.dot(x, 15, (x + int(s)) % 4 < 2 ? 0x48A030 : 0x2E7020)
    end
    for px : G[7]
      self.dot(int(px), 14, 0x9098A0)
      self.dot(int(px) + 1, 14, 0x606870)
    end
    var tc = self.tcol
    for i : 0 .. 3
      var u = now - G[10][i]
      var y = u < 180 && G[10][i] > 0 ? -1 : 0
      var c = u < 400 && G[10][i] > 0 ? self.blend(0xFFFFFF, tc, u / 400.0) : tc
      if G[3][i] >= 0 self.day7(G[3][i], X[i], y, c, 0, 15) end
    end
    var cf = self.cfac()
    if cf > 0
      self.dot(34, 2, self.dim(tc, cf))
      self.dot(34, 4, self.dim(tc, cf))
    end
    var SP = self.rsp[0]
    var legs = jumping ? "d...d" : (moving || home ? ((now / 110) % 2 == 0 ? ".d.d." : "..d..") : ".d.d.")
    var P = self.rsp[1]
    var x0 = int(G[0] + 0.5)
    var y0 = 9 - int(jy + 0.5)
    for r : 1 .. 6
      var row = r < 6 ? SP[r] : legs
      for k : 0 .. 4
        var ch = row[G[12] > 0 ? k : 4 - k]
        if ch != "." self.dot(x0 + k, y0 + r - 1, P[ch]) end
      end
    end
    self.sparks(G[11], now, 0.5, 10)
  end

  # ---------- space defender: a cannon shoots the old digit away, the new one descends ----------
  # Digits are 3x5 blocks of 2x2 px. A little cannon patrols the bottom under twinkling stars; when a digit
  # changes it moves under the old digit and shoots it apart block by block, then the new digit comes down
  # from the sky. In between it shoots down little invaders that drift by under the digits.
  def defender(now)
    var v = self.hhmm()
    var X = [19, 26, 37, 44]
    var g5 = self.tg5
    var intro = self.introd(now)
    if self.pg == nil || intro
      # digits shown, wanted, phase (0 stands, 1 shot at, 2 coming down), blocks gone, phase start,
      # cannon x, bullets, sparks, last frame, last shot, little invaders [x, y, speed, colour], next one
      var G = [[v[0], v[1], v[2], v[3]], [v[0], v[1], v[2], v[3]], [0, 0, 0, 0], [[], [], [], []], [0, 0, 0, 0],
               34.0, [], [], now, 0, [], now + 800]
      for i : 0 .. 3
        for j : 0 .. 14 G[3][i].push(false) end
        if intro
          G[0][i] = v[i]
          G[2][i] = 2
          G[4][i] = now + i * 220
        end
      end
      self.pg = G
    end
    var G = self.pg
    var dt = (now - G[8]) / 1000.0
    G[8] = now
    if dt > 0.1 dt = 0.1 end
    if dt < 0 dt = 0.0 end
    for i : 0 .. 3
      if v[i] != G[1][i]
        G[1][i] = v[i]
        G[2][i] = 1
        G[4][i] = now
        for j : 0 .. 14 G[3][i][j] = false end
      end
      if G[2][i] == 2 && now - G[4][i] > 900
        G[2][i] = 0
      end
    end
    # Aim: the lowest block left of the first digit being shot at (minutes first)
    var tx = 34 + 14 * math.sin(now / 1700.0)
    var ti = -1
    var tj = -1
    var i = 3
    while i >= 0 && ti < 0
      if G[2][i] == 1
        var j = 14
        while j >= 0
          if self.bcell(G[0][i], j % 3, j / 3) && !G[3][i][j]
            ti = i
            tj = j
            break
          end
          j -= 1
        end
        if ti < 0                                 # all gone: the new digit comes down
          G[0][i] = G[1][i]
          G[2][i] = 2
          G[4][i] = now + 200
        end
      end
      i -= 1
    end
    # In between, little invaders drift across under the digits and get shot down
    var T = G[10]
    if ti < 0 && now > G[11] && size(T) < 2
      var r1 = self.rnd[int(now / 13) % 96]
      var r2 = self.rnd[int(now / 7) % 96]
      var C = [0xFF50D0, 0x50E0FF, 0xFFD040, 0xFF7040]
      T.push(r1 < 0.5 ? [16.0, 11 + int(r2 * 2), 6 + r2 * 6, C[int(r2 * 3.99)]] : [52.0, 11 + int(r2 * 2), -6 - r2 * 6, C[int(r1 * 3.99)]])
      G[11] = now + 900 + int(r1 * 1800)
    end
    var k = 0
    while k < size(T)
      T[k][0] += T[k][2] * dt
      if T[k][0] < 14 || T[k][0] > 54 T.remove(k) else k += 1 end
    end
    if ti >= 0
      tx = X[ti] + (tj % 3) * 2 + 0.5
    elif size(T) > 0                              # aim a little ahead of the first invader
      tx = T[0][0] + 0.5 + T[0][2] * (13 - T[0][1]) / 70.0
      if tx < 17 tx = 17.0 end
      if tx > 51 tx = 51.0 end
    end
    var d = tx - G[5]
    var mx = 30 * dt
    G[5] += d > mx ? mx : (d < -mx ? -mx : d)
    var cx = int(G[5] + 0.5)
    var aim = ti >= 0 || size(T) > 0
    if aim && d < 0.6 && d > -0.6 && now - G[9] > (ti >= 0 ? 110 : 350) && size(G[6]) < 3   # fire
      G[9] = now
      G[6].push([cx, 13.0])
    end
    # Bullets fly up and blow up the first block they meet
    var j = 0
    while j < size(G[6])
      var b = G[6][j]
      var hit = false
      var n = int(70 * dt) + 1                    # 1 px at a time, so no block is skipped
      while n > 0 && !hit
       n -= 1
       b[1] -= 70 * dt / (int(70 * dt) + 1)
       if b[1] < 0 hit = true end
       var y = int(b[1])
       var m = 0
       while m < size(T) && !hit                 # an invader hit: it bursts
         if y == T[m][1] && (b[0] == int(T[m][0]) || b[0] == int(T[m][0]) + 1)
           hit = true
           self.spark(T[m][0], y, T[m][3], now)
           self.spark(T[m][0] + 1, y, 0xFFFFFF, now)
           T.remove(m)
         else
           m += 1
         end
       end
       if !hit && y >= 1 && y <= 10
        for q : 0 .. 3
          if b[0] >= X[q] && b[0] < X[q] + 6
            var k = (b[0] - X[q]) / 2
            var c = (y - 1) / 2 * 3 + k
            var solid = G[2][q] != 2 && self.bcell(G[0][q], k, (y - 1) / 2) && !(G[2][q] == 1 && G[3][q][c])
            if solid
              hit = true
              if G[2][q] == 1
                G[3][q][c] = true
                self.spark(X[q] + k * 2, 1 + (y - 1) / 2 * 2, 0xFFB040, now)
                self.spark(X[q] + k * 2 + 1, 1 + (y - 1) / 2 * 2 + 1, 0xFFFFFF, now)
              end
            end
          end
        end
       end
      end
      if hit G[6].remove(j) else j += 1 end
    end
    # Draw: stars, digits, bullets, cannon, sparks
    for s : 0 .. 9
      var sx = 17 + int(self.rnd[s * 7] * 35)
      var sy = int(self.rnd[s * 7 + 3] * 16)
      var tw = 0.5 + 0.5 * math.sin(now / 400.0 + s * 1.7)
      self.dot(sx, sy, self.dim(0x8090C0, 0.15 + 0.35 * tw))
    end
    for q : 0 .. 3
      var oy = 0
      if G[2][q] == 2                             # coming down, settling with a little bounce
        var u = (now - G[4][q]) / 900.0
        if u < 0 continue end
        oy = int(-13 * (1 - self.smooth(u < 1 ? u : 1.0)) + 0.5)
      end
      for c : 0 .. 14
        var k = c % 3
        var r = c / 3
        if self.bcell(G[0][q], k, r) && !(G[2][q] == 1 && G[3][q][c])
          var col = g5[r]
          if G[2][q] == 1 && (now / 100) % 2 == 0 col = self.blend(col, 0xFF5050, 0.35) end   # under fire
          self.box(X[q] + k * 2, 1 + r * 2 + oy, 2, 2, col)
        end
      end
    end
    var cf = self.cfac()
    if cf > 0
      self.dot(34, 4, self.dim(self.tcol, cf))
      self.dot(34, 7, self.dim(self.tcol, cf))
    end
    for t : T                                     # invaders: two pixels, wings flapping
      var x = int(t[0])
      var up = (now / 200) % 2 == 0
      self.dot(x, t[1], t[3])
      self.dot(x + 1, t[1], t[3])
      self.dot(up ? x - 1 : x + 2, t[1] - (up ? 1 : 0), self.dim(t[3], 0.5))
    end
    for b : G[6]
      self.dot(b[0], int(b[1]), 0xFFF0A0)
      self.dot(b[0], int(b[1]) + 1, 0x806020)
    end
    var fl = now - G[9] < 80                      # muzzle flash
    self.dot(cx, 13, fl ? 0xFFFFFF : 0x40E070)
    self.box(cx - 1, 14, 3, 1, 0x40E070)
    self.box(cx - 2, 15, 5, 1, 0x2A9A4A)
    self.sparks(G[7], now, 0.5, 12)
  end

  # ---------- pixel rain: digits crumble into sand, the new one piles up grain by grain ----------
  # Grains of the old digit drop to the floor (bottom ones first) and fade; then grains rain down from
  # the top and stack up into the new digit from the bottom.
  def sand(now)
    var v = self.hhmm()
    var g5 = self.tg5
    var X = [17, 25, 35, 43]
    var intro = self.introd(now)
    for i : 0 .. 3
      if intro || v[i] != self.fold[i]
        var o = self.fold[i]
        self.fold[i] = v[i]
        if intro || o >= -1
          var O = intro ? [] : self.ppix(o, X[i])
          var N = self.ppix(v[i], X[i])
          var R = self.rnd
          var A = []
          for j : 0 .. size(O) - 1                  # [x, y, delay]
            A.push([O[j][0], O[j][1], (15 - O[j][1]) * 0.025 + R[(j * 7 + i) % 96] * 0.12])
          end
          var B = []
          var n = size(N)
          var t0 = size(O) > 0 ? 0.55 : 0.0
          for j : 0 .. n - 1                        # bottom first
            var p = N[n - 1 - j]
            B.push([p[0], p[1], t0 + j * 0.011 + R[(j * 5 + i * 3) % 96] * 0.05])
          end
          self.pq[i] = [A, B]
          self.fat[i] = now + (intro ? i * 200 : 0)
        end
      end
      var P = self.pq[i]
      var el = (now - self.fat[i]) / 1000.0
      if P != nil && el < 2.6
        for g : P[0]                              # old grains fall and fade on the floor
          var u = el - g[2]
          var y = g[1] + 0.0
          var f = 1.0
          if u > 0
            y += 40 * u * u
            if y >= 15
              var tl = math.sqrt((15 - g[1]) / 40.0)
              f = 1 - (u - tl) / 0.35
              y = 15.0
            end
          end
          var r = int((g[1] - 1) / 3)
          if f > 0 self.dot(g[0], int(y), self.dim(self.blend(g5[r > 4 ? 4 : r], 0xE0B060, u > 0 ? 0.4 : 0), f)) end
        end
        for g : P[1]                              # new grains rain down onto their place
          var u = el - g[2]
          if u > 0
            var y = -1 + 40 * u * u
            var land = y >= g[1]
            if land y = g[1] end
            var r = int((g[1] - 1) / 3)
            var c = g5[r > 4 ? 4 : r]
            if !land c = self.blend(c, 0xFFE8A0, 0.5) end
            self.dot(g[0], int(y), c)
          end
        end
      else
        self.pq[i] = nil
        self.digx(v[i], X[i] + (v[i] == 1 ? 1 : 0), 1, g5, 2, 3, 0, 15)
      end
    end
    var cf = self.cfac()
    if cf > 0
      self.dot(33, 5, self.dim(g5[1], cf))
      self.dot(33, 11, self.dim(g5[3], cf))
    end
  end

  # ---------- blocks: digits built from falling block pieces ----------
  # Each digit is 3x5 cells of 2x3 px, split into pieces of up to four touching cells. When a digit
  # changes its rows flash and clear away, then the pieces of the new digit drop in one by one, bottom
  # first, sliding sideways into place as they fall.
  def bpieces(d, i)
    var C = [0x40D8F0, 0xF0D838, 0xB050F0, 0x50E060, 0xF04848, 0x4878F0, 0xF09030]
    var free = []
    for c : 0 .. 14 free.push(self.bcell(d, c % 3, c / 3)) end
    var P = []
    var c = 14
    while c >= 0                                  # bottom right first
      if free[c]
        var cells = [c]
        free[c] = false
        var q = 0
        while q < size(cells) && size(cells) < 4  # grow over touching cells
          var a = cells[q]
          for b : [a + 1, a - 1, a - 3, a + 3]
            if size(cells) < 4 && b >= 0 && b <= 14 && free[b] && (b / 3 == a / 3 || b % 3 == a % 3)
              free[b] = false
              cells.push(b)
            end
          end
          q += 1
        end
        var s = (size(P) + i * 3 + (d < 0 ? 0 : d)) % 7
        P.push([cells, C[s], ((size(P) * 5 + i) % 5 - 2) * 2])   # cells, colour, sideways start
      end
      c -= 1
    end
    return P
  end

  def bdraw(x, y, c)
    self.box(x, y, 2, 3, c)
    self.dot(x, y, self.blend(c, 0xFFFFFF, 0.45))
    self.dot(x + 1, y + 2, self.dim(c, 0.6))
  end

  def blocks(now)
    var v = self.hhmm()
    var X = [19, 26, 37, 44]
    var intro = self.introd(now)
    for i : 0 .. 3
      if intro || v[i] != self.fold[i] || self.pq[i] == nil
        var o = self.fold[i]
        var old = self.pq[i]
        self.fold[i] = v[i]
        self.pq[i] = [intro || o < -2 || old == nil ? [] : old[1], self.bpieces(v[i], i)]
        self.fat[i] = o < -2 && !intro ? now - 60000 : now + (intro ? i * 300 : 0)
      end
      var P = self.pq[i]
      var el = (now - self.fat[i]) / 1000.0
      var t0 = size(P[0]) > 0 ? 0.75 : 0.0
      if el < t0                                  # the old digit: rows flash, then clear
        var fl = el < 0.45 && int(el / 0.09) % 2 == 0
        for p : P[0]
          for c : p[0]
            var r = c / 3
            if el < 0.45 + (4 - r) * 0.07         # cleared from the bottom up
              self.bdraw(X[i] + (c % 3) * 2, 1 + r * 3, fl ? 0xFFFFFF : p[1])
            end
          end
        end
      end
      var j = 0
      for p : P[1]                                # the new pieces drop in
        var u = el - t0 - j * 0.3
        j += 1
        if u < 0 continue end
        var e = u / 0.5
        if e > 1 e = 1.0 end
        var top = 99
        for c : p[0] if c / 3 < top top = c / 3 end end
        var dy = int((1 - e) * (1 + top * 3 + 6) / 3) * 3   # falls in steps of a cell
        var dx = int((1 - e * 2 < 0 ? 0 : 1 - e * 2) * p[2] / 2) * 2
        var col = u > 0.5 && u < 0.62 ? 0xFFFFFF : p[1]    # a flash as it lands
        for c : p[0]
          self.bdraw(X[i] + (c % 3) * 2 + dx, 1 + (c / 3) * 3 - dy, col)
        end
      end
    end
    var cf = self.cfac()
    if cf > 0
      self.dot(34, 5, self.dim(self.tcol, cf))
      self.dot(34, 11, self.dim(self.tcol, cf))
    end
  end

  # ---------- binary: the time as columns of lights ----------
  # Hours, minutes and seconds, each digit a column of bits (8-4-2-1 from the top). Hours glow cyan,
  # minutes pink and seconds amber; a bit that switches on pops open with a white flash, one that switches
  # off shrinks and fades; unlit bits glow faintly; every new minute a band of light sweeps across.
  def binary(now)
    var v = self.hhmm()
    var s = second()
    var D = [v[0] < 0 ? 0 : v[0], v[1], v[2], v[3], s / 10, s % 10]
    var N = [2, 4, 3, 4, 3, 4]                    # bits per column
    var X = [21, 25, 31, 35, 41, 45]
    var C = [0x30D0FF, 0x30D0FF, 0xFF50C8, 0xFF50C8, 0xFFB030, 0xFFB030]
    if self.pg == nil
      var B = []
      var T = []
      for c : 0 .. 5
        for b : 0 .. 3
          B.push((D[c] >> b) & 1)
          T.push(now - 9999)
        end
      end
      self.pg = [B, T, now - 9999, v[3]]
    end
    var G = self.pg
    if G[3] != v[3]                               # a new minute: sweep
      G[3] = v[3]
      G[2] = now
    end
    var sw = (now - G[2]) / 700.0                 # sweep position 0..1
    for c : 0 .. 5
      for b : 0 .. 3
        if b < N[c]
          var k = c * 4 + b
          var on = (D[c] >> b) & 1
          if on != G[0][k]
            G[0][k] = on
            G[1][k] = now + (on == 1 ? b * 40 : 0)   # carries ripple up the column
          end
          var u = (now - G[1][k]) / 1000.0
          var x = X[c]
          var y = 1 + (3 - b) * 4
          var col = self.blend(C[c], 0xFFFFFF, b * 0.06)
          var e = 1.0
          var g = 0.0
          if sw >= 0 && sw < 1                    # the sweep lights up what it passes
            var d = math.abs((x + 1 - 17) / 35.0 - sw) * 8
            if d < 1 g = 1 - d end
          end
          if on == 1
            if u < 0
              self.dot(x + 1, y + 1, self.dim(col, 0.08))
              continue
            end
            e = u < 0.25 ? u / 0.25 : 1.0
            var br = 0.82 + 0.18 * math.sin(now / 600.0 + c * 0.9 + b * 1.3)   # breathing
            var cc = self.blend(self.dim(col, br), 0xFFFFFF, (1 - e) * 0.8 + g * 0.5)
            self.dot(x + 1, y + 1, cc)            # the middle, then the edges, then the corners as it opens
            if e > 0.3
              var ce = self.dim(cc, e)
              self.dot(x, y + 1, ce)
              self.dot(x + 2, y + 1, ce)
              self.dot(x + 1, y, ce)
              self.dot(x + 1, y + 2, ce)
            end
            if e > 0.7
              var co = self.dim(cc, 0.4 * e)
              self.dot(x, y, co)
              self.dot(x + 2, y, co)
              self.dot(x, y + 2, co)
              self.dot(x + 2, y + 2, co)
            end
          else
            var f = u < 0.35 ? 1 - u / 0.35 : 0.0   # switching off: shrinks and fades
            if f > 0
              var cc = self.dim(col, f)
              self.dot(x + 1, y + 1, cc)
              if f > 0.4
                var ce = self.dim(cc, f)
                self.dot(x, y + 1, ce)
                self.dot(x + 2, y + 1, ce)
                self.dot(x + 1, y, ce)
                self.dot(x + 1, y + 2, ce)
              end
            else
              self.dot(x + 1, y + 1, self.dim(col, 0.1 + g * 0.4))   # unlit bit
            end
          end
        end
      end
    end
    var cf = self.cfac()                          # separators between hours, minutes and seconds
    if cf > 0
      for x : [29, 39]
        self.dot(x, 6, self.dim(0x808080, cf))
        self.dot(x, 10, self.dim(0x808080, cf))
      end
    end
  end

  def clock(now)
    if hour() < 0
      text(self.swap ? 10 : 27, 10, "--:--", 0x666666)
      return
    end
    if self.face == "Flip-clock" self.flap(now) return end
    if self.face == "Rolling" self.roll(now) return end
    if self.face == "Word-clock" self.words(now) return end
    if self.face == "Analog" self.analog() return end
    if self.face == "Morph" self.morph(now) return end
    if self.face == "Particles" self.parts(now) return end
    if self.face == "Pong" self.pong(now) return end
    if self.face == "Breakout" self.breakout(now) return end
    if self.face == "Snake" self.snake(now) return end
    if self.face == "Runner" self.runner(now) return end
    if self.face == "Space-Defender" self.defender(now) return end
    if self.face == "Pixel-Rain" self.sand(now) return end
    if self.face == "Blocks" self.blocks(now) return end
    if self.face == "Binary" self.binary(now) return end
    var v = self.hhmm()
    var g5 = self.tg5
    var cf = self.cfac()
    var under = self.date && self.dstr != nil
    var bar = self.wday == "Marks" && self.wdn >= 0
    if self.face != "Big-clock" && !under && !bar && self.secs   # free rows: tall narrow digits, tall seconds
      var X = [19, 25, 33, 39]
      for i : 0 .. 3 self.digx(v[i], X[i], 1, g5, true, 3, 0, 15) end
      if cf > 0
        self.dot(31, 5, self.dim(g5[1], cf))
        self.dot(31, 11, self.dim(g5[3], cf))
      end
      var s = second()
      self.dig1(s / 10, 45, 6, g5[2], 2)
      self.dig1(s % 10, 49, 6, g5[2], 2)
      return
    end
    if self.face == "Big-clock" || (!under && !bar)   # 15 px tall digits, nothing below
      var sh = self.face == "Big-clock" ? -2 : 0  # Big-clock sits 2 columns further left
      var X = [19, 27, 37, 45]
      for i : 0 .. 3 self.digx(v[i], X[i] + sh + (v[i] == 1 ? 1 : 0), 1, g5, 2, 3, 0, 15) end
      if cf > 0
        self.dot(35 + sh, 5, self.dim(g5[1], cf))
        self.dot(35 + sh, 11, self.dim(g5[3], cf))
      end
      return
    end
    var y = under ? 0 : (bar ? 2 : 3)
    if self.secs                                  # narrow digits plus small seconds
      var X = [19, 25, 33, 39]
      for i : 0 .. 3 self.dig(v[i], X[i], y, g5, true) end
      if cf > 0
        self.dot(31, y + 3, self.dim(g5[1], cf))
        self.dot(31, y + 6, self.dim(g5[3], cf))
      end
      var s = second()
      self.dig1(s / 10, 45, y + 5, g5[2], 1)
      self.dig1(s % 10, 49, y + 5, g5[2], 1)
    else
      var X = [19, 27, 37, 45]
      for i : 0 .. 3 self.dig(v[i], X[i] + (v[i] == 1 ? 1 : 0), y, g5, 2) end
      if cf > 0
        self.dot(35, y + 3, self.dim(g5[1], cf))
        self.dot(35, y + 6, self.dim(g5[3], cf))
      end
    end
    if under && (!bar || int((now - self.t0) / self.slot) % 2 == 1)
      var s = self.dstr
      if text_ink_width(s) > 34 s = self.dtext(true) end   # too wide: drop the year
      self.txt(18 + (34 - text_ink_width(s)) / 2, 16, s, self.dcol)
    elif bar
      self.bar(under ? 13 : 14)
    end
  end

  def isnight()
    if !self.night || self.demo || hour() < 0 return false end
    var h = hour()
    if self.nfrom == self.nto return false end
    return self.nfrom < self.nto ? (h >= self.nfrom && h < self.nto) : (h >= self.nfrom || h < self.nto)
  end

  # The sidebar rotation: next part after slot seconds (parts without data yet are skipped), with the switch animation
  def side(now)
    var n = size(self.ph)
    var sl = self.ph[self.pi] == 5 && self.rainsoon() ? self.slot * 2 : self.slot   # rain on its way: twice as long
    if n > 1 && now - self.ps >= sl
      var j = self.pi
      for i : 1 .. n
        var q = (self.pi + i) % n
        if self.ready(self.ph[q]) j = q break end
      end
      if j != self.pi
        self.pp = self.pi
        self.tp = self.ps
        self.pi = j
        if self.demo self.demostep(self.ph[j], j == 0) end
        if self.ph[j] == 0
          if self.tpend                           # a new day came while the calendar was away
            self.tpend = false
            self.tst = now + 500
          end
          if self.special() self.fws = now + (self.tst != nil ? 2100 : 400) end
        end
      end
      self.ps = now
    end
    var A = self.pp >= 0 ? self.ph[self.pp] : -1
    var B = self.ph[self.pi]
    var tA = (now - self.tp) / 1000.0
    var tB = (now - self.ps) / 1000.0
    var an = self.anim
    var lin = clamp((now - self.ps) / (an == "Flip" || an == "Fade" ? 600.0 : 500.0), 0, 1)
    var e = self.smooth(lin)
    if A >= 0 && lin < 1 && an != "None"
      var off = int((1 - e) * 16 + 0.5)
      if an == "Slide-down"
        self.part(A, 16 - off, tA)
        self.part(B, -off, tB)
      elif an == "Slide-left" || an == "Slide-right"
        var sx = int((1 - e) * 17 + 0.5)
        var dir = an == "Slide-left" ? 1 : -1
        self.gx = (sx - 17) * dir
        self.part(A, 0, tA)
        self.gx = sx * dir
        self.part(B, 0, tB)
      elif an == "Flip"                           # the old part folds flat, the new one unfolds
        var c = math.cos(lin * 3.14159)
        if lin < 0.5
          self.gs = c
          self.part(A, 0, tA)
        else
          self.gs = -c
          self.part(B, 0, tB)
        end
      elif an == "Fade"                           # fade out, then fade in
        if lin < 0.5
          self.gf = 1 - 2 * lin
          self.part(A, 0, tA)
        else
          self.gf = 2 * lin - 1
          self.part(B, 0, tB)
        end
      else                                        # slide up
        self.part(A, off - 16, tA)
        self.part(B, off, tB)
      end
    else
      self.part(B, 0, tB)
    end
  end

  # Where box and dot draw: 0 the whole screen, 1 the sidebar's 16 columns (one empty column always separates
  # them from the clock), 2 the clock (its columns 17-51 move to 0-34 when it is on the left)
  def area(k)
    self.ox = k == 1 ? (self.swap ? 36 : 0) : (k == 2 && self.swap ? -17 : 0)
    self.gx0 = k == 1 ? self.ox : 0
    self.gx1 = k == 1 ? self.ox + 15 : 51
  end

  def draw()
    clear()
    font("small")
    var now = now_ms()
    self.ttick(now)
    if self.isnight() && self.tm == 0             # night: only the dimmed clock, in the middle (not while a timer runs)
      self.gx = self.face == "Flip-clock" ? -9 : (self.face == "Standard" ? -10 : -8)
      self.gf = self.nbri
      self.clock(now)
      self.gx = 0
      self.gf = 1.0
      return
    end
    self.area(1)
    if self.tm > 0 self.timerv(now) else self.side(now) end
    self.gx = 0
    self.gs = 1.0
    self.gf = 1.0
    self.area(2)
    self.clock(now)
    if self.batlow() && !self.isnight()           # a dot in the clock's outer top corner: orange, blinking red when very low
      if self.batv >= 10 || (now / 500) % 2 == 0 self.dot(self.swap ? 17 : 51, 0, self.batv < 10 ? 0xFF2020 : 0xFF8C00) end
    end
    self.ox = 0
    if self.age > 15 * 60 + 600 && !self.demo pixel(self.swap ? 0 : 17, 15, 0xFF0000) end   # weather data overdue
    if self.chat != nil self.burst(now) end
    if self.lbl != nil                            # the name of the face or calendar style just picked
      var u = (now - self.lbl[1]) / 1000.0
      var s = ""
      for ch : string.split(string.toupper(self.lbl[0]), "-") s += (s != "" ? " " : "") + ch end
      var w = self.w3(s)
      var dur = w > 15 ? (w + 17) / 20.0 : 1.4     # long names scroll through once, at reading speed
      if u > dur
        self.lbl = nil
      else
        self.area(1)
        self.gf = w <= 15 && u > 1.1 ? (1.4 - u) / 0.3 : 1.0
        self.box(0, 0, 16, 16, 0x000000)
        self.say(s, w > 15 ? 16 - int(u * 20) : (17 - w) / 2, 5, 0xFFD040, -99, 99)
        self.gf = 1.0
        self.area(0)
      end
    end
  end
end

return TimeTiles()
