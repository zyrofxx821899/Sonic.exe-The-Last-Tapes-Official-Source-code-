-- ============================================================
--  PauseMenu.lua  (v2 - Sonic.exe Edition)
--  The Last Tapes | Psych Engine 0.7.3 (Android)
--  Pausa + boton de pausa, Game Over, Resultados, HUD y efectos
-- ============================================================

local CFG = {
  creditSeconds    = 5,
  pauseButton      = true,
  pauseBtnW        = 96,     -- tamano del boton de pausa (antes 78x58)
  pauseBtnH        = 100,
  debug            = false,

  homeMod          = '',     -- mod/cancion a la que vuelve "EXIT"
  homeSong         = '',
  forceNormalRules = true,

  hudImage         = 'hud',  -- images/hud.png
  hudFit           = true,   -- ajusta el marco al ancho real de la barra de vida
  hudPadX          = 34,     -- margen del marco a cada lado de la barra (px)
  hudMaxScale      = 0.5,    -- el marco nunca se escala por encima de esto
  hudScale         = 0.5,    -- solo se usa si hudFit = false
  hudYOffset       = 0,      -- sube/baja el marco (px, positivo = hacia abajo)
  hudAlpha         = 1,

  gameFx           = true,   -- efectos Sonic.exe dentro de la cancion
  dangerHealth     = 0.7,    -- vida (0-2) por debajo de la cual aparece el peligro
}

local SONG_CREDITS = {
  ['tooslowrerun'] = {
    title = 'Too Slow Rerun',
    lines = { 'Mod: Too Slow Rerun', 'Creditos: hreds' },
  },
  ['twisted'] = {
    title = 'Twisted v4 Restored',
    lines = { 'Mod: Twisted V4 zVersion', 'Creditos: zjosiz' },
  },
  ['youcantrunghostlab'] = {
    title = "You Can't Run Ghostlab",
    lines = { 'Mod: You Cant Run Ghostlab', 'Creditos: hreds' },
  },
  ['confrontingyourselfffmix'] = {
    title = 'Confronting Yourself (FF Mix)',
    lines = { 'Mod: Confronting Yourself (FF Mix)', 'Creditos: ???' },
  },
  ['chaos2025'] = {
    title = 'Chaos 2025',
    lines = { 'Mod: Chaos 2025 zPlayable', 'Creditos: zjosiz' },
  },
}

local CREEPY = { "YOU CAN'T RUN", 'TOO SLOW', 'NO ESCAPE', 'I AM GOD', 'FUN IS INFINITE', 'COME BACK' }

-- ------------------------------------------------------------
--  Constantes y estado
-- ------------------------------------------------------------
local W, H = 1280, 720
local CAM  = 'camOther'
local FONT = 'vcr.ttf'

local RED, BLOOD, GOLD, PURPLE, CYAN = 'FF1111', 'B80000', 'FFD700', 'B400FF', '00E5FF'
local WHITE, GREY, DIM = 'FFFFFF', 'B4B4B4', '6A6A6A'

local S   = { now = 0, uid = 0, lastToggle = -10, disabled = false }
local TW  = {}
local TM  = {}
local PB  = { tags = {} }
local CR  = { tags = {} }
local GF  = { tags = {}, spike = 0, acc = 0, eyeT = 4, missT = -10 }
local HUD = { tag = 'ltp_hudpanel', ok = false }
local P   = { open = false, busy = false, sel = 1, tags = {}, btns = {}, mode = 'pause', fxT = 1.5, acc = 0 }
local R   = { open = false, tags = {}, t = 0, counters = {}, done = false, fxT = 1.2, acc = 0,
              maxCombo = 0, own = { sick = 0, good = 0, bad = 0, shit = 0 } }

-- ------------------------------------------------------------
--  Utilidades
-- ------------------------------------------------------------
local function fl(v) return math.floor(v + 0.5) end
local function rnd(a, b) return a + math.random() * (b - a) end

local function tagOf(prefix)
  S.uid = S.uid + 1
  return 'ltp_' .. prefix .. S.uid
end

local function exists(tag) return luaSpriteExists(tag) or luaTextExists(tag) end
local function tint(tag, hex) setProperty(tag .. '.color', getColorFromHex(hex)) end

local function esc(s)
  s = tostring(s):gsub('\\', '\\\\'):gsub('"', '\\"')
  return s
end

local function mkRect(list, x, y, w, h, color, alpha, cam, back)
  local tag = tagOf('r')
  makeLuaSprite(tag, nil, fl(x), fl(y))
  makeGraphic(tag, math.max(1, fl(w)), math.max(1, fl(h)), 'FFFFFF')
  if color ~= 'FFFFFF' then tint(tag, color) end
  setObjectCamera(tag, cam or CAM)
  if alpha and alpha < 1 then setProperty(tag .. '.alpha', alpha) end
  addLuaSprite(tag, not back)
  list[#list + 1] = { tag, 's' }
  return tag
end

local function mkText(list, str, x, y, w, size, color, align, border)
  local tag = tagOf('t')
  makeLuaText(tag, str, w, x, y)
  setTextSize(tag, size)
  setTextFont(tag, FONT)
  setTextAlignment(tag, align or 'left')
  setTextColor(tag, color or WHITE)
  setTextBorder(tag, border or 2, '000000')
  setObjectCamera(tag, CAM)
  addLuaText(tag, true)
  list[#list + 1] = { tag, 't' }
  return tag
end

local function clearList(list)
  for i = #list, 1, -1 do
    local it = list[i]
    if it[2] == 's' then
      if luaSpriteExists(it[1]) then removeLuaSprite(it[1], true) end
    else
      if luaTextExists(it[1]) then removeLuaText(it[1], true) end
    end
    list[i] = nil
  end
end

local function centerText(tag, y, h, size)
  local th = getProperty(tag .. '.height')
  if type(th) ~= 'number' or th < 4 then th = size * 1.25 end
  setProperty(tag .. '.y', fl(y + (h - th) / 2))
end

-- ------------------------------------------------------------
--  Tweens y timers propios (siguen corriendo con el juego pausado)
-- ------------------------------------------------------------
local EASE = {
  linear  = function(t) return t end,
  cubeOut = function(t) local u = 1 - t; return 1 - u * u * u end,
  cubeIn  = function(t) return t * t * t end,
  quadOut = function(t) return 1 - (1 - t) * (1 - t) end,
  backOut = function(t) local u = t - 1; return 1 + 2.70158 * u * u * u + 1.70158 * u * u end,
}

local function tween(tag, prop, to, dur, ease, delay, done)
  for i = #TW, 1, -1 do
    if TW[i].tag == tag and TW[i].prop == prop then table.remove(TW, i) end
  end
  TW[#TW + 1] = { tag = tag, prop = prop, to = to, dur = dur, t = 0, delay = delay or 0,
                  ease = EASE[ease or 'cubeOut'] or EASE.cubeOut, done = done }
end

local function updateTweens(dt)
  for i = #TW, 1, -1 do
    local tw = TW[i]
    if tw then
      if not exists(tw.tag) then
        table.remove(TW, i)
      elseif tw.delay > 0 then
        tw.delay = tw.delay - dt
      else
        if tw.from == nil then
          local f = getProperty(tw.tag .. '.' .. tw.prop)
          if type(f) ~= 'number' then f = tw.to end
          tw.from = f
        end
        tw.t = tw.t + dt
        local k = tw.t / tw.dur
        if k > 1 then k = 1 end
        setProperty(tw.tag .. '.' .. tw.prop, tw.from + (tw.to - tw.from) * tw.ease(k))
        if k >= 1 then
          table.remove(TW, i)
          if tw.done then pcall(tw.done) end
        end
      end
    end
  end
end

local function after(sec, fn)
  TM[#TM + 1] = { t = sec, fn = fn }
end

local function updateTimers(dt)
  local due
  for i = #TM, 1, -1 do
    TM[i].t = TM[i].t - dt
    if TM[i].t <= 0 then
      due = due or {}
      due[#due + 1] = TM[i].fn
      table.remove(TM, i)
    end
  end
  if due then
    for i = #due, 1, -1 do pcall(due[i]) end
  end
end

local function hexMix(a, b, k)
  local function ch(h, i) return tonumber(string.sub(h, i, i + 1), 16) or 0 end
  local out = ''
  for i = 1, 5, 2 do
    local v = math.floor(ch(a, i) + (ch(b, i) - ch(a, i)) * k + 0.5)
    if v < 0 then v = 0 elseif v > 255 then v = 255 end
    out = out .. string.format('%02X', v)
  end
  return out
end

local GLYPHS = '#@$&0123456789?!/<>'
local function corrupt(str)
  local out = {}
  for i = 1, #str do
    local ch = string.sub(str, i, i)
    if ch ~= ' ' and math.random() < 0.3 then
      local k = math.random(1, #GLYPHS)
      ch = string.sub(GLYPHS, k, k)
    end
    out[i] = ch
  end
  return table.concat(out)
end

local function fmtNum(n)
  local str = tostring(math.floor(tonumber(n) or 0))
  local out = str:reverse():gsub('(%d%d%d)', '%1,'):reverse()
  out = out:gsub('^,', '')
  return out
end

-- ------------------------------------------------------------
--  Efectos Sonic.exe
-- ------------------------------------------------------------
local GLITCH_COLORS = { RED, WHITE, CYAN, 'FF00AA' }

local function glitchBurst(n, alpha)
  for i = 1, (n or 3) do
    local h = math.random(6, 46)
    local tag = tagOf('gl')
    makeLuaSprite(tag, nil, math.random(-100, 0), math.random(0, H - h))
    makeGraphic(tag, W + 100, h, GLITCH_COLORS[math.random(1, #GLITCH_COLORS)])
    setObjectCamera(tag, CAM)
    setProperty(tag .. '.alpha', alpha or 0.2)
    addLuaSprite(tag, true)
    after(0.06 + math.random() * 0.08, function()
      if luaSpriteExists(tag) then removeLuaSprite(tag, true) end
    end)
  end
end

local function flash(color, dur, alpha)
  dur = dur or 0.3
  local tag = tagOf('fl')
  makeLuaSprite(tag, nil, 0, 0)
  makeGraphic(tag, W, H, color)
  setObjectCamera(tag, CAM)
  setProperty(tag .. '.alpha', alpha or 0.5)
  addLuaSprite(tag, true)
  tween(tag, 'alpha', 0, dur, 'linear')
  after(dur + 0.05, function()
    if luaSpriteExists(tag) then removeLuaSprite(tag, true) end
  end)
end

-- Vineta de sangre: capas apiladas en los 4 bordes (simula degradado)
local function mkVignette(list, color, thick, layers, alphaEach)
  local v = { layers = {}, a = alphaEach }
  for j = 1, layers do
    local th = thick * (layers - j + 1) / layers
    v.layers[#v.layers + 1] = mkRect(list, 0, 0, W, th, color, 0)
    v.layers[#v.layers + 1] = mkRect(list, 0, H - th, W, th, color, 0)
    v.layers[#v.layers + 1] = mkRect(list, 0, 0, th, H, color, 0)
    v.layers[#v.layers + 1] = mkRect(list, W - th, 0, th, H, color, 0)
  end
  return v
end

local function setVignette(v, k)
  if not v then return end
  for _, tg in ipairs(v.layers) do
    if luaSpriteExists(tg) then setProperty(tg .. '.alpha', v.a * k) end
  end
end

-- Gotas de sangre que bajan desde arriba
local function mkDrips(list, n, maxLen, delayBase)
  for i = 1, n do
    local w   = math.random(7, 15)
    local x   = math.random(20, W - 40)
    local len = rnd(60, maxLen)
    local dur = rnd(0.9, 2.3)
    local dl  = delayBase + rnd(0, 1.2)
    local stem = mkRect(list, x, -4, w, 100, BLOOD, 0.95)
    setProperty(stem .. '.origin.y', 0)
    setProperty(stem .. '.scale.y', 0.001)
    local blob = mkRect(list, x - 3, -(w + 14), w + 6, w + 6, BLOOD, 0.95)
    tween(stem, 'scale.y', len / 100, dur, 'quadOut', dl)
    tween(blob, 'y', len - 6, dur, 'quadOut', dl)
  end
end

-- Ojos rojos que aparecen un instante en la oscuridad
local function sonicEyes()
  local tmp = {}
  local x, y = rnd(60, W - 220), rnd(70, H - 150)
  local gap = rnd(52, 76)
  for i = 0, 1 do
    local ex = x + i * gap
    mkRect(tmp, ex, y, 32, 13, 'FF0000', 0.95)
    mkRect(tmp, ex + 12, y + 1, 8, 11, '000000', 1)
  end
  after(rnd(0.12, 0.22), function() clearList(tmp) end)
end

-- Chispas doradas estilo anillos de Sonic
local function ringBurst(list, cx, cy, n, color)
  for i = 1, n do
    local a = rnd(0, math.pi * 2)
    local d = rnd(120, 360)
    local s = math.random(6, 14)
    local tg = mkRect(list, cx, cy, s, s, color or GOLD, 1)
    tween(tg, 'x', cx + math.cos(a) * d, 0.9, 'cubeOut')
    tween(tg, 'y', cy + math.sin(a) * d, 0.9, 'cubeOut')
    tween(tg, 'alpha', 0, 0.9, 'linear', 0.25)
  end
end

-- Titulo con aberracion cromatica (3 copias)
local function mkGlitchTitle(list, str, y, size, color)
  local g = { str = str, y = y, ready = 0 }
  g.b = mkText(list, str, 0, y, W, size, CYAN, 'center', 0)
  g.a = mkText(list, str, 0, y, W, size, 'FF00AA', 'center', 0)
  g.m = mkText(list, str, 0, y, W, size, color, 'center', 4)
  setProperty(g.b .. '.alpha', 0.55)
  setProperty(g.a .. '.alpha', 0.55)
  return g
end

local function dropTitle(g)
  g.ready = S.now + 0.7
  for _, tg in ipairs({ g.b, g.a, g.m }) do
    setProperty(tg .. '.y', -220)
    tween(tg, 'y', g.y, 0.55, 'backOut')
  end
end

local function jitterTitle(g, amt)
  if not g or S.now < g.ready or not luaTextExists(g.m) then return end
  setProperty(g.a .. '.x', rnd(-amt, amt))
  setProperty(g.a .. '.y', g.y + rnd(-amt / 2, amt / 2))
  setProperty(g.b .. '.x', rnd(-amt, amt))
  setProperty(g.b .. '.y', g.y + rnd(-amt / 2, amt / 2))
end

local function corruptTitle(g)
  if not g or S.now < g.ready or not luaTextExists(g.m) then return end
  local c = corrupt(g.str)
  for _, tg in ipairs({ g.b, g.a, g.m }) do setTextString(tg, c) end
  jitterTitle(g, 10)
  after(0.08, function()
    for _, tg in ipairs({ g.b, g.a, g.m }) do
      if luaTextExists(tg) then setTextString(tg, g.str) end
    end
  end)
end

-- ------------------------------------------------------------
--  Utilidades de cancion / mod
-- ------------------------------------------------------------
local function isMenuSong()
  return getVar and getVar('theLastTapesMenu') == true
end

local function currentMod()
  local m = runHaxeCode([[
    import backend.Mods;
    return Mods.currentModDirectory;
  ]])
  if type(m) == 'string' then return m end
  return ''
end

local function lookupCredits()
  local raw = tostring(songName or '')
  local key = string.lower(raw):gsub('[^%w]', '')
  local info = SONG_CREDITS[key]
  if info then return info end
  local lines = {}
  local mod = currentMod()
  if mod ~= '' then lines[1] = 'Mod: ' .. mod end
  return { title = raw, lines = lines }
end

-- ------------------------------------------------------------
--  Creditos ("AHORA SUENA")
-- ------------------------------------------------------------
local function showCredits()
  clearList(CR.tags)
  local info  = lookupCredits()
  local lines = info.lines or {}
  local w     = 560
  local h     = 84 + #lines * 26
  local x, y  = 24, 24
  local off   = -(w + 60)

  mkRect(CR.tags, x, y, w, h, PURPLE, 1)
  mkRect(CR.tags, x + 4, y + 4, w - 8, h - 8, '0F0F0F', 0.94)
  mkRect(CR.tags, x + 4, y + 4, 8, h - 8, RED, 1)
  mkText(CR.tags, 'AHORA SUENA', x + 28, y + 12, w - 48, 16, RED, 'left', 1)
  local titleStr = tostring(info.title or '')
  local tt = mkText(CR.tags, titleStr, x + 28, y + 34, w - 48, 26, WHITE, 'left', 2)
  if not string.find(titleStr, '[\128-\255]') then
    setTextString(tt, '')
    for i = 1, #titleStr do
      after(0.3 + i * 0.03, function()
        if luaTextExists(tt) then setTextString(tt, string.sub(titleStr, 1, i)) end
      end)
    end
  end
  for i, l in ipairs(lines) do
    mkText(CR.tags, l, x + 28, y + 70 + (i - 1) * 26, w - 48, 18, GREY, 'left', 1)
  end

  local finals = {}
  for i, it in ipairs(CR.tags) do
    local fx = getProperty(it[1] .. '.x')
    if type(fx) == 'number' then
      finals[i] = fx
      setProperty(it[1] .. '.x', fx + off)
      tween(it[1], 'x', fx, 0.5, 'cubeOut')
    end
  end

  glitchBurst(2, 0.14)

  local mine = CR.tags
  after(CFG.creditSeconds, function()
    for i, it in ipairs(mine) do
      if finals[i] and exists(it[1]) then tween(it[1], 'x', finals[i] + off, 0.45, 'cubeIn') end
    end
    after(0.5, function() clearList(mine) end)
  end)
end

-- ------------------------------------------------------------
--  Congelar / descongelar el juego
-- ------------------------------------------------------------
local FREEZE = [[
  try { if (FlxG.sound.music != null) FlxG.sound.music.pause(); } catch (e:Dynamic) {}
  try { if (game.vocals != null) game.vocals.pause(); } catch (e:Dynamic) {}
  try { if (game.opponentVocals != null) game.opponentVocals.pause(); } catch (e:Dynamic) {}
  try { FlxTween.globalManager.forEach(function(twn:FlxTween) { if (!twn.finished) twn.active = false; }); } catch (e:Dynamic) {}
  try { FlxTimer.globalManager.forEach(function(tmr:FlxTimer) { if (!tmr.finished) tmr.active = false; }); } catch (e:Dynamic) {}
  try { game.mobileControls.visible = false; } catch (e:Dynamic) {}
  game.paused = true;
]]

local THAW = [[
  try { FlxTween.globalManager.forEach(function(twn:FlxTween) { twn.active = true; }); } catch (e:Dynamic) {}
  try { FlxTimer.globalManager.forEach(function(tmr:FlxTimer) { tmr.active = true; }); } catch (e:Dynamic) {}
  try { game.mobileControls.visible = true; } catch (e:Dynamic) {}
  game.paused = false;
]]

local RESYNC = [[
  try { if (!game.startingSong) game.resyncVocals(); } catch (e:Dynamic) {}
]]

-- ------------------------------------------------------------
--  Boton de pausa (esquina superior derecha)
-- ------------------------------------------------------------
local function pbVisible(v)
  for _, it in ipairs(PB.tags) do
    if luaSpriteExists(it[1]) then setProperty(it[1] .. '.visible', v) end
  end
end

local function buildPauseButton()
  if not CFG.pauseButton then return end
  local w, h = CFG.pauseBtnW, CFG.pauseBtnH
  local x, y = W - w - 8, 10
  PB.glow  = mkRect(PB.tags, x - 6, y - 6, w + 12, h + 12, RED, 0.12)
  PB.outer = mkRect(PB.tags, x, y, w, h, PURPLE, 0.92)
  PB.inner = mkRect(PB.tags, x + 4, y + 4, w - 8, h - 8, '14141C', 0.92)
  local bw, bh = 15, 46
  PB.barL = mkRect(PB.tags, x + w / 2 - 22, y + (h - bh) / 2, bw, bh, WHITE, 1)
  PB.barR = mkRect(PB.tags, x + w / 2 + 7,  y + (h - bh) / 2, bw, bh, WHITE, 1)
  PB.x, PB.y, PB.w, PB.h = x, y, w, h
end

local function pbStep()
  if not PB.outer or P.open or R.open then return end
  local k = (math.sin(S.now * 3) + 1) / 2
  setProperty(PB.glow .. '.alpha', 0.08 + 0.16 * k)
  tint(PB.outer, hexMix(PURPLE, 'FF3355', k * 0.6))
end

local function pbPress()
  for _, tg in ipairs({ PB.outer, PB.inner, PB.barL, PB.barR }) do
    setProperty(tg .. '.scale.x', 0.85)
    setProperty(tg .. '.scale.y', 0.85)
    tween(tg, 'scale.x', 1, 0.25, 'backOut')
    tween(tg, 'scale.y', 1, 0.25, 'backOut')
  end
end

-- ------------------------------------------------------------
--  Salir / reiniciar / reanudar
-- ------------------------------------------------------------
local function restartSongNow()
  P.busy = true
  runHaxeCode(THAW)
  local cover = mkRect(P.tags, 0, 0, W, H, '000000', 0)
  tween(cover, 'alpha', 1, 0.2, 'linear')
  after(0.25, function() restartSong(true) end)
end

local function exitToFreeplay()
  P.busy = true
  runHaxeCode(THAW)
  local cover = mkRect(P.tags, 0, 0, W, H, '000000', 0)
  tween(cover, 'alpha', 1, 0.2, 'linear')
  after(0.25, function()
    local r = runHaxeCode([[
      import backend.Song;
      import states.PlayState;
      import states.MainMenuState;
      import backend.MusicBeatState;
      import backend.Mods;
      import sys.FileSystem;
      import lime.system.System;

      var hm = FlxG.save.data.menuHomeMod;
      var hf = FlxG.save.data.menuHomeFolder;
      var hj = FlxG.save.data.menuHomeJson;
      if (hm == null || hm == "") hm = "]] .. esc(CFG.homeMod) .. [[";
      if (hf == null || hf == "") hf = "]] .. esc(CFG.homeSong) .. [[";
      if (hj == null || hj == "") hj = hf;

      if (FlxG.sound.music != null) FlxG.sound.music.stop();

      var found = (hm != null && hf != null && hm != "" && hf != "");
      if (found) {
        found = false;
        var prev = Mods.currentModDirectory;
        Mods.currentModDirectory = hm;
        var fF = Paths.formatToSongPath(hf);
        var fJ = Paths.formatToSongPath(hj);
        try { if (FileSystem.exists(Paths.modsJson(fF + "/" + fJ))) found = true; } catch (e:Dynamic) {}
        try { if (!found && FileSystem.exists(Paths.modsJson(hf + "/" + hj))) found = true; } catch (e:Dynamic) {}
        if (!found) Mods.currentModDirectory = prev;
      }

      if (!found) {
        FlxG.save.data.menuReturn = null;
        FlxG.save.data.menuReturnAt = null;
        FlxG.save.flush();
        MusicBeatState.switchState(new MainMenuState());
        return "missing:" + hm + "/" + hf + "/" + hj;
      } else {
        var pos = FlxG.save.data.menuPos;
        if (pos != null && pos != "") FlxG.save.data.menuReturn = "freeplay:" + pos;
        else FlxG.save.data.menuReturn = "freeplay";
        FlxG.save.data.menuReturnAt = System.getTimer();
        FlxG.save.data.menuReturnTTL = 60000;
        FlxG.save.flush();

        PlayState.SONG = Song.loadFromJson(hj, hf);
        PlayState.isStoryMode = false;
        PlayState.storyDifficulty = 1;
        MusicBeatState.resetState();
      }
    ]])
    if type(r) == 'string' and string.sub(r, 1, 8) == 'missing:' and debugPrint then
      debugPrint('PauseMenu: no encuentro la cancion Menu (' .. string.sub(r, 9) .. ')', 'FF4444')
    end
  end)
end

local function closeMenu()
  clearList(P.tags)
  P.btns, P.vig, P.title, P.bar, P.bar2, P.creepy = {}, nil, nil, nil, nil, nil
  P.open = false
end

local function resumeGame()
  closeMenu()
  runHaxeCode(THAW .. RESYNC)
  P.busy = false
  pbVisible(true)
end

local function act(i)
  if P.mode == 'dead' then
    if i == 1 then restartSongNow() else exitToFreeplay() end
  else
    if i == 1 then resumeGame()
    elseif i == 2 then restartSongNow()
    else exitToFreeplay() end
  end
end

-- Animacion de "presionado" y luego ejecuta la accion
local function activate(i)
  if P.busy then return end
  local b = P.btns[i]
  if not b then return end
  P.busy = true
  playSound((P.mode ~= 'dead' and i == 1) and 'cancelMenu' or 'confirmMenu', 0.9)
  tint(b.outer, WHITE)
  setProperty(b.fill .. '.alpha', 0.9)
  tween(b.fill, 'alpha', 0.35, 0.2, 'linear')
  for _, tg in ipairs({ b.outer, b.inner, b.fill, b.accent, b.text }) do
    setProperty(tg .. '.scale.x', 0.94)
    setProperty(tg .. '.scale.y', 0.88)
    tween(tg, 'scale.x', 1, 0.22, 'backOut')
    tween(tg, 'scale.y', 1, 0.22, 'backOut')
  end
  glitchBurst(2, 0.2)
  after(0.2, function() act(i) end)
end

-- ------------------------------------------------------------
--  Menu de pausa / Game Over (mismo constructor)
-- ------------------------------------------------------------
local function mkButton(i, name, x, y, w, h, delay)
  local b = { x = x, y = y, w = w, h = h, parts = {} }
  local function add(tag, px)
    b.parts[#b.parts + 1] = { tag = tag, bx = px }
    return tag
  end
  b.glow   = add(mkRect(P.tags, x - 10, y - 10, w + 20, h + 20, RED, 0), x - 10)
  b.outer  = add(mkRect(P.tags, x, y, w, h, PURPLE, 1), x)
  b.inner  = add(mkRect(P.tags, x + 4, y + 4, w - 8, h - 8, '17171F', 1), x + 4)
  b.fill   = add(mkRect(P.tags, x + 4, y + 4, w - 8, h - 8, RED, 0.35), x + 4)
  setProperty(b.fill .. '.origin.x', 0)
  setProperty(b.fill .. '.scale.x', 0.001)
  b.accent = add(mkRect(P.tags, x + 4, y + 4, 8, h - 8, RED, 1), x + 4)
  b.text   = add(mkText(P.tags, name, x, y, w, 34, WHITE, 'center', 2), x)
  centerText(b.text, y, h, 34)
  b.arrow  = add(mkText(P.tags, '>', x + 24, y, 50, 40, GOLD, 'left', 2), x + 24)
  centerText(b.arrow, y, h, 40)
  setProperty(b.arrow .. '.alpha', 0)

  for _, p in ipairs(b.parts) do
    setProperty(p.tag .. '.x', p.bx - 760)
    tween(p.tag, 'x', p.bx + ((i == 1) and 28 or 0), 0.5, 'backOut', delay)
  end
  return b
end

local function paintButtons(initial)
  for i, b in ipairs(P.btns) do
    local sel = (i == P.sel)
    tint(b.outer, sel and GOLD or PURPLE)
    tint(b.inner, sel and '2A2410' or '17171F')
    setTextColor(b.text, sel and WHITE or GREY)
    tween(b.fill, 'scale.x', sel and 1 or 0.001, 0.25, 'cubeOut')
    if not initial then
      for _, p in ipairs(b.parts) do
        tween(p.tag, 'x', p.bx + (sel and 28 or 0), 0.2, 'backOut')
      end
    end
  end
end

local function buildMenu(mode)
  clearList(P.tags)
  P.btns, P.sel, P.mode = {}, 1, mode
  local dead = (mode == 'dead')

  mkRect(P.tags, 0, 0, W, H, '000000', dead and 0.9 or 0.78)
  P.vig = mkVignette(P.tags, dead and RED or BLOOD, 170, 4, dead and 0.28 or 0.17)
  setVignette(P.vig, 1)

  if dead then
    local pool = mkRect(P.tags, 0, H - 300, W, 300, '6E0000', 0.92)
    setProperty(pool .. '.origin.y', 300)
    setProperty(pool .. '.scale.y', 0.001)
    tween(pool, 'scale.y', 0.3, 7, 'quadOut', 0.4)
  end
  mkDrips(P.tags, dead and 14 or 8, dead and 330 or 190, 0.1)

  P.bar  = mkRect(P.tags, 0, 0, W, 6, RED, 1)
  P.bar2 = mkRect(P.tags, 0, H - 6, W, 6, RED, 1)

  P.titleStr = dead and 'GAME OVER' or 'PAUSA'
  P.title = mkGlitchTitle(P.tags, P.titleStr, 52, dead and 84 or 76, RED)
  dropTitle(P.title)

  mkText(P.tags, string.upper(tostring(songName or '')), 0, 160, W, 24, GREY, 'center', 2)
  local sc = tonumber(getProperty('songScore')) or 0
  local ms = tonumber(getProperty('songMisses')) or 0
  mkText(P.tags, 'Score: ' .. fmtNum(sc) .. '  |  Misses: ' .. fmtNum(ms), 0, 192, W, 20, DIM, 'center', 1)

  local names = { 'RESUME', 'RESTART SONG', 'EXIT' }
  local y0 = 250
  if dead then names = { 'RETRY', 'EXIT' }; y0 = 290 end
  local bx, bw, bh = 440, 400, 84
  for i, name in ipairs(names) do
    P.btns[i] = mkButton(i, name, bx, y0 + (i - 1) * 104, bw, bh, 0.1 + 0.09 * (i - 1))
  end

  if dead then
    P.creepy = mkText(P.tags, CREEPY[math.random(1, #CREEPY)], 0, 590, W, 30, RED, 'center', 2)
    P.creepyT = 1.2
  end
  mkText(P.tags, 'Toca una opcion', 0, 664, W, 18, DIM, 'center', 1)
  paintButtons(true)
end

local function openPause()
  if P.open then return end
  P.open, P.busy = true, false
  runHaxeCode(FREEZE)
  pbVisible(false)
  buildMenu('pause')
  playSound('scrollMenu', 0.6)
  glitchBurst(3, 0.18)
end

local function openGameOver()
  P.open, P.busy = true, false
  runHaxeCode(FREEZE)
  pbVisible(false)
  buildMenu('dead')
  playSound('fnf_loss_sfx', 0.9)
  pcall(playMusic, 'gameOver', 0.6, true)
  pcall(cameraShake, CAM, 0.012, 0.35)
  flash(RED, 0.6, 0.4)
  glitchBurst(5, 0.25)
end

local function menuStep(dt)
  if P.busy then return end
  P.acc = P.acc + dt
  if P.acc >= 0.033 then
    P.acc = 0
    setVignette(P.vig, 0.7 + 0.3 * math.sin(S.now * 3.2))
    jitterTitle(P.title, (P.mode == 'dead') and 3 or 2)
  end
  if P.bar and exists(P.bar) then setProperty(P.bar .. '.alpha', 0.7 + 0.3 * math.sin(S.now * 6)) end
  if P.bar2 and exists(P.bar2) then setProperty(P.bar2 .. '.alpha', 0.7 + 0.3 * math.sin(S.now * 6 + 1)) end

  for i, b in ipairs(P.btns) do
    if exists(b.glow) then
      if i == P.sel then
        tint(b.outer, hexMix(GOLD, 'FFF3A8', (math.sin(S.now * 5) + 1) / 2))
        setProperty(b.glow .. '.alpha', 0.26 + 0.1 * math.sin(S.now * 4))
        setProperty(b.arrow .. '.alpha', 0.65 + 0.35 * math.sin(S.now * 10))
      else
        setProperty(b.glow .. '.alpha', 0)
        setProperty(b.arrow .. '.alpha', 0)
      end
    end
  end

  if P.creepy and luaTextExists(P.creepy) then
    P.creepyT = P.creepyT - dt
    if P.creepyT <= 0 then
      P.creepyT = rnd(0.9, 2.2)
      setTextString(P.creepy, CREEPY[math.random(1, #CREEPY)])
      setProperty(P.creepy .. '.alpha', (math.random() < 0.3) and 0.15 or 1)
    end
  end

  P.fxT = P.fxT - dt
  if P.fxT <= 0 then
    P.fxT = 1.6 + math.random() * 2.6
    glitchBurst(math.random(1, 2), 0.14)
    corruptTitle(P.title)
    if P.mode == 'dead' and math.random() < 0.6 then sonicEyes() end
  end
end

local function pauseInput()
  if type(mouseClicked) == 'function' and mouseClicked('left') then
    local mx, my = getMouseX(CAM), getMouseY(CAM)
    if type(mx) == 'number' and type(my) == 'number' then
      for i, b in ipairs(P.btns) do
        if mx >= b.x - 10 and mx <= b.x + b.w + 40 and my >= b.y and my <= b.y + b.h then
          P.sel = i
          paintButtons()
          activate(i)
          return
        end
      end
    end
  end
  if keyJustPressed('up') then
    P.sel = (P.sel == 1) and #P.btns or (P.sel - 1)
    paintButtons(); playSound('scrollMenu', 0.6)
  elseif keyJustPressed('down') then
    P.sel = (P.sel % #P.btns) + 1
    paintButtons(); playSound('scrollMenu', 0.6)
  elseif keyJustPressed('accept') then
    activate(P.sel)
  end
end

-- ------------------------------------------------------------
--  Pantalla de resultados (Score)
-- ------------------------------------------------------------
local RANKS = {
  SFC   = { 'FFD700', 'Sick Full Combo' },
  GFC   = { '33FF66', 'Good Full Combo' },
  FC    = { '33AAFF', 'Full Combo' },
  SDCB  = { 'FF9933', 'Single Digit Combo Breaks' },
  Clear = { 'FF4444', 'Cancion completada' },
}

local function gradeOf(pct, miss)
  if pct >= 99.99 and miss == 0 then return 'S+', GOLD end
  if pct >= 95 then return 'S', GOLD end
  if pct >= 90 then return 'A', '33FF66' end
  if pct >= 80 then return 'B', '33AAFF' end
  if pct >= 70 then return 'C', 'FF9933' end
  if pct >= 60 then return 'D', 'FF6644' end
  return 'F', 'FF2222'
end

local function readStats()
  local st = { sick = R.own.sick, good = R.own.good, bad = R.own.bad, shit = R.own.shit,
               miss = tonumber(getProperty('songMisses')) or 0, combo = R.maxCombo }
  local ok, s = pcall(runHaxeCode, [==[
    var r = game.ratingsData;
    var out = "";
    for (i in 0...r.length) out += r[i].name + ":" + r[i].hits + ";";
    return out;
  ]==])
  if ok and type(s) == 'string' then
    for name, n in string.gmatch(s, '(%a+):(%d+);') do
      if st[name] ~= nil then st[name] = tonumber(n) end
    end
  end
  return st
end

local function fmtVal(kind, v)
  if kind == 'pct' then return string.format('%.2f%%', v) end
  return fmtNum(v)
end

local function addCounter(tag, to, dur, delay, kind)
  R.counters[#R.counters + 1] = { tag = tag, to = to, dur = dur, delay = delay, t = 0, kind = kind or 'int' }
end

local function stepCounters(dt, force)
  local all = true
  for _, c in ipairs(R.counters) do
    if not c.done and luaTextExists(c.tag) then
      if force then
        c.delay, c.t = 0, c.dur
      elseif c.delay > 0 then
        c.delay = c.delay - dt
      else
        c.t = c.t + dt
      end
      if c.delay <= 0 then
        local k = math.min(1, c.t / c.dur)
        local e = 1 - (1 - k) ^ 3
        setTextString(c.tag, fmtVal(c.kind, c.to * e))
        if k >= 1 then c.done = true end
      end
    end
    if not c.done then all = false end
  end
  if all then R.done = true end
end

local function showResults()
  if R.open then return end
  R.open, R.t, R.done, R.counters = true, S.now, false, {}
  pbVisible(false)

  local score = tonumber(getProperty('songScore')) or 0
  local acc   = (tonumber(getProperty('ratingPercent')) or 0) * 100
  local rank  = getProperty('ratingFC')
  if type(rank) ~= 'string' or rank == '' then rank = 'Clear' end
  local info  = RANKS[rank] or { WHITE, '' }
  local st    = readStats()
  local grade, gcol = gradeOf(acc, st.miss)

  mkRect(R.tags, 0, 0, W, H, '000000', 0.86)
  R.vig = mkVignette(R.tags, BLOOD, 150, 4, 0.16)
  setVignette(R.vig, 1)
  mkDrips(R.tags, 6, 150, 0.2)
  mkRect(R.tags, 0, 0, W, 6, RED, 1)
  mkRect(R.tags, 0, H - 6, W, 6, RED, 1)

  R.title = mkGlitchTitle(R.tags, 'CANCION COMPLETADA', 22, 44, WHITE)
  dropTitle(R.title)
  mkText(R.tags, string.upper(tostring(songName or '')), 0, 82, W, 22, GREY, 'center', 2)

  -- Columna izquierda: rango, FC y score
  local gx, gw = 20, 620
  mkText(R.tags, 'RANGO', gx, 128, gw, 22, DIM, 'center', 2)
  local g = mkText(R.tags, grade, gx, 150, gw, 210, gcol, 'center', 6)
  setProperty(g .. '.alpha', 0)
  setProperty(g .. '.scale.x', 2.6)
  setProperty(g .. '.scale.y', 2.6)
  tween(g, 'alpha', 1, 0.25, 'linear', 0.5)
  tween(g, 'scale.x', 1, 0.45, 'backOut', 0.5)
  tween(g, 'scale.y', 1, 0.45, 'backOut', 0.5)

  mkText(R.tags, string.upper(rank), gx, 408, gw, 44, info[1], 'center', 3)
  mkText(R.tags, info[2], gx, 458, gw, 22, GREY, 'center', 2)
  mkText(R.tags, 'SCORE', gx, 510, gw, 22, DIM, 'center', 2)
  local sTag = mkText(R.tags, '0', gx, 534, gw, 60, WHITE, 'center', 4)
  addCounter(sTag, score, 1.4, 1.0)

  -- Columna derecha: estadisticas
  local px, py, pw, ph = 690, 140, 540, 500
  mkRect(R.tags, px, py, pw, ph, PURPLE, 0.9)
  mkRect(R.tags, px + 4, py + 4, pw - 8, ph - 8, '0E0E14', 0.92)
  mkText(R.tags, 'ESTADISTICAS', px, py + 12, pw, 22, DIM, 'center', 2)

  local rows = {
    { 'SICK',      st.sick,  '33DDFF' },
    { 'GOOD',      st.good,  '33FF66' },
    { 'BAD',       st.bad,   'FFAA33' },
    { 'SHIT',      st.shit,  'FF6644' },
    { 'MISS',      st.miss,  'FF1111' },
    { 'COMBO MAX', st.combo, 'FFFFFF' },
  }
  for i, rw in ipairs(rows) do
    local y = py + 48 + (i - 1) * 56
    local ac = mkRect(R.tags, px + 26, y + 3, 6, 34, rw[3], 1)
    local lb = mkText(R.tags, rw[1], px + 46, y, 260, 30, rw[3], 'left', 2)
    local vl = mkText(R.tags, '0', px + 290, y, pw - 290 - 30, 30, WHITE, 'right', 2)
    local delay = 0.55 + (i - 1) * 0.12
    for _, tg in ipairs({ ac, lb, vl }) do
      local bx = getProperty(tg .. '.x')
      if type(bx) == 'number' then
        setProperty(tg .. '.x', bx + 460)
        setProperty(tg .. '.alpha', 0)
        tween(tg, 'x', bx, 0.4, 'cubeOut', delay)
        tween(tg, 'alpha', 1, 0.25, 'linear', delay)
      end
    end
    addCounter(vl, rw[2], 0.7, delay + 0.15)
  end

  local ay = py + 48 + 6 * 56 + 4
  mkText(R.tags, 'PRECISION', px + 46, ay, 260, 26, WHITE, 'left', 2)
  local pTag = mkText(R.tags, '0.00%', px + 290, ay, pw - 290 - 30, 26, gcol, 'right', 2)
  addCounter(pTag, acc, 1.2, 1.4, 'pct')
  mkRect(R.tags, px + 46, ay + 40, pw - 92, 16, '2A2A33', 1)
  local bar = mkRect(R.tags, px + 46, ay + 40, pw - 92, 16, gcol, 1)
  setProperty(bar .. '.origin.x', 0)
  setProperty(bar .. '.scale.x', 0.001)
  tween(bar, 'scale.x', math.max(0.001, math.min(1, acc / 100)), 1.2, 'cubeOut', 1.4)

  R.footer = mkText(R.tags, 'Toca para continuar', 0, 668, W, 20, DIM, 'center', 1)
  setProperty(R.footer .. '.alpha', 0)

  after(0.5, function()
    if R.open then
      flash(info[1], 0.45, 0.35)
      glitchBurst(3, 0.22)
      pcall(cameraShake, CAM, 0.008, 0.2)
      if string.sub(grade, 1, 1) == 'S' then ringBurst(R.tags, gx + gw / 2, 270, 26, GOLD) end
    end
  end)
  playSound('confirmMenu', 0.8)
end

local function resultsStep(dt)
  stepCounters(dt, false)
  R.acc = R.acc + dt
  if R.acc >= 0.033 then
    R.acc = 0
    setVignette(R.vig, 0.7 + 0.3 * math.sin(S.now * 3))
    jitterTitle(R.title, 2)
  end
  if R.footer and luaTextExists(R.footer) then
    if R.done then setProperty(R.footer .. '.alpha', 0.5 + 0.5 * math.sin(S.now * 4))
    else setProperty(R.footer .. '.alpha', 0) end
  end
  R.fxT = R.fxT - dt
  if R.fxT <= 0 then
    R.fxT = 1.6 + math.random() * 2.4
    glitchBurst(1, 0.12)
    corruptTitle(R.title)
  end
  if P.busy then return end
  if (S.now - R.t) > 0.5 then
    local tap = type(mouseClicked) == 'function' and mouseClicked('left')
    if tap or keyJustPressed('accept') then
      if not R.done then
        stepCounters(0, true)
      elseif (S.now - R.t) > 1.0 then
        exitToFreeplay()
      end
    end
  end
end

-- ------------------------------------------------------------
--  HUD (panel hud.png + texto "Score | Misses")
-- ------------------------------------------------------------
local function refreshScoreText()
  local sc = tonumber(getProperty('songScore')) or 0
  local ms = tonumber(getProperty('songMisses')) or 0
  setProperty('scoreTxt.text', 'Score: ' .. fl(sc) .. ' | Misses: ' .. fl(ms) .. '\n')
end

local function buildHud()
  local tag = HUD.tag
  -- Las canciones viven en OTROS mods: buscamos hud.png en el mod actual, en el
  -- mod principal (el del menu) y en homeMod, y lo cargamos directo del archivo.
  -- Tambien medimos el area visible (sin margen transparente) del marco.
  makeLuaSprite(tag, nil, 0, 0)
  local okLoad, found = pcall(runHaxeCode, [==[
    import sys.FileSystem;
    import backend.Mods;
    import openfl.display.BitmapData;

    var spr = game.modchartSprites.get("]==] .. tag .. [==[");
    var res = "missing";
    if (spr != null) {
      var cands = [Mods.currentModDirectory, FlxG.save.data.menuHomeMod, "]==] .. esc(CFG.homeMod) .. [==["];
      var path = "";
      var where = "";
      for (c in cands) {
        if (path == "" && c != null && c != "") {
          var p = Paths.mods(c + "/images/]==] .. esc(CFG.hudImage) .. [==[.png");
          try { if (FileSystem.exists(p)) { path = p; where = c; } } catch (e:Dynamic) {}
        }
      }
      if (path == "") {
        try {
          var g = Paths.mods("images/]==] .. esc(CFG.hudImage) .. [==[.png");
          if (FileSystem.exists(g)) { path = g; where = "global"; }
        } catch (e:Dynamic) {}
      }
      if (path != "") {
        try {
          var bmd = BitmapData.fromFile(path);
          spr.loadGraphic(bmd);
          res = "ok:" + where + "|0|0|" + bmd.width + "|" + bmd.height;
          try {
            var bb = bmd.getColorBoundsRect(0xFF000000, 0x00000000, false);
            if (bb != null && bb.width > 8 && bb.height > 2) {
              res = "ok:" + where + "|" + bb.x + "|" + bb.y + "|" + bb.width + "|" + bb.height;
            }
          } catch (e:Dynamic) {}
        } catch (e:Dynamic) {}
      }
    }
    return res;
  ]==])
  if CFG.debug and debugPrint then debugPrint('HUD: ' .. tostring(found), '00FFFF') end
  setProperty(tag .. '.antialiasing', true)

  local w = getProperty(tag .. '.width')
  local down = (downscroll == true)
  if type(w) == 'number' and w > 8 then
    local h0 = getProperty(tag .. '.height')
    local bx, by, bw, bh = 0, 0, w, h0
    if okLoad and type(found) == 'string' then
      local _, x1, y1, w1, h1 = string.match(found, '^ok:(.-)|([%d%.%-]+)|([%d%.%-]+)|([%d%.%-]+)|([%d%.%-]+)$')
      if x1 then bx, by, bw, bh = tonumber(x1), tonumber(y1), tonumber(w1), tonumber(h1) end
    end

    -- datos reales de la barra de vida de Psych
    local barW = tonumber(getProperty('healthBar.width')) or 0
    if barW < 100 or barW > W then barW = 600 end
    local barH = tonumber(getProperty('healthBar.height')) or 0
    if barH < 4 or barH > 80 then barH = 19 end
    local barX = tonumber(getProperty('healthBar.x'))
    local barY = tonumber(getProperty('healthBar.y'))
    local cx = barX and (barX + barW / 2) or (W / 2)
    local cy = barY and (barY + barH / 2) or (down and (H * 0.11 + barH / 2) or (H * 0.89 + barH / 2))

    local sc = CFG.hudScale
    if CFG.hudFit and bw > 8 then sc = (barW + CFG.hudPadX * 2) / bw end
    if sc > CFG.hudMaxScale then sc = CFG.hudMaxScale end

    scaleObject(tag, sc, sc)
    -- centra el area visible del marco sobre la barra de vida
    local fcx = (bx + bw / 2) * sc
    local fcy = (by + bh / 2) * sc
    setProperty(tag .. '.x', fl(cx - fcx))
    setProperty(tag .. '.y', fl(cy - fcy + CFG.hudYOffset))
    setProperty(tag .. '.alpha', CFG.hudAlpha)
    setObjectCamera(tag, 'camHUD')
    addLuaSprite(tag, false)
    HUD.sy = getProperty(tag .. '.scale.y')
    HUD.ok = true
  else
    -- Si no se encuentra images/hud.png: no se dibuja nada extra
    if luaSpriteExists(tag) then removeLuaSprite(tag, true) end
    if CFG.debug and debugPrint then debugPrint('PauseMenu: no encuentro images/' .. CFG.hudImage .. '.png', 'FF4444') end
  end
  refreshScoreText()
end

-- ------------------------------------------------------------
--  Efectos Sonic.exe dentro de la cancion
-- ------------------------------------------------------------
local function buildGameFx()
  if not CFG.gameFx then return end
  GF.vig = mkVignette(GF.tags, BLOOD, 150, 4, 0.2)
end

local function gameFxStep(dt)
  if not GF.vig or P.open or R.open then return end
  local hp = getProperty('health')
  local danger = 0
  if type(hp) == 'number' and hp < CFG.dangerHealth then
    danger = (CFG.dangerHealth - hp) / CFG.dangerHealth
  end
  GF.spike = math.max(0, GF.spike - dt * 2.2)
  GF.acc = GF.acc + dt
  if GF.acc >= 0.033 then
    GF.acc = 0
    local pulse = 0.65 + 0.35 * math.sin(S.now * (5 + danger * 5))
    local k = math.min(1, danger * pulse + GF.spike)
    if math.abs(k - (GF.last or -1)) > 0.01 then
      GF.last = k
      setVignette(GF.vig, k)
    end
  end
  if danger > 0.35 then
    GF.eyeT = GF.eyeT - dt
    if GF.eyeT <= 0 then
      GF.eyeT = rnd(2.5, 5)
      sonicEyes()
      glitchBurst(2, 0.15)
    end
  end
end

-- ------------------------------------------------------------
--  Reglas / muerte
-- ------------------------------------------------------------
local function forceNormalRules()
  if not CFG.forceNormalRules then return end
  setProperty('cpuControlled', false)
  setProperty('practiceMode', false)
  setProperty('healthLoss', 1)
  setProperty('instakillOnMiss', false)
  setProperty('botplayTxt.visible', false)
end

local function checkDeath()
  if P.open or R.open or P.busy then return end
  if getProperty('practiceMode') == true then return end
  if getProperty('endingSong') == true then return end
  local hp = getProperty('health')
  if type(hp) == 'number' and hp <= 0 then openGameOver() end
end

-- ------------------------------------------------------------
--  Callbacks de Psych Engine
-- ------------------------------------------------------------
function onCreate()
  if getVar('ltPauseLoaded') then
    S.disabled = true
    return
  end
  setVar('ltPauseLoaded', true)
end

function onCreatePost()
  if S.disabled or isMenuSong() then return end
  forceNormalRules()
  buildHud()
  buildPauseButton()
  buildGameFx()
  if CFG.debug and debugPrint then debugPrint('PauseMenu v2 cargado', '00FF66') end
end

function onSongStart()
  if S.disabled or isMenuSong() then return end
  showCredits()
end

function onUpdateScore(miss)
  if S.disabled or isMenuSong() then return end
  refreshScoreText()
end

function onBeatHit()
  if S.disabled or isMenuSong() or not HUD.ok or P.open or R.open then return end
  setProperty(HUD.tag .. '.scale.y', HUD.sy * 1.06)
  tween(HUD.tag, 'scale.y', HUD.sy, 0.28, 'cubeOut')
end

function goodNoteHit(id, direction, noteType, isSustainNote)
  if S.disabled or isMenuSong() or isSustainNote then return end
  local c = tonumber(getProperty('combo')) or 0
  if c > R.maxCombo then R.maxCombo = c end
  local r = getPropertyFromGroup('notes', id, 'rating')
  if R.own[r] ~= nil then R.own[r] = R.own[r] + 1 end
end

function noteMiss(id, direction, noteType, isSustainNote)
  if S.disabled or isMenuSong() or P.open or R.open then return end
  if (S.now - GF.missT) < 0.2 then return end
  GF.missT = S.now
  GF.spike = 1
  flash(RED, 0.2, 0.15)
  glitchBurst(2, 0.18)
  pcall(cameraShake, 'camHUD', 0.004, 0.1)
end

function onUpdate(elapsed)
  if S.disabled then return end
  if type(elapsed) ~= 'number' then elapsed = 1 / 60 end
  S.now = S.now + elapsed
  updateTweens(elapsed)
  updateTimers(elapsed)

  if R.open then
    resultsStep(elapsed)
    return
  end
  if P.open then
    menuStep(elapsed)
    if not P.busy then pauseInput() end
    return
  end

  checkDeath()
  pbStep()
  gameFxStep(elapsed)

  if PB.x and not isMenuSong() and not getProperty('endingSong') then
    if type(mouseClicked) == 'function' and mouseClicked('left') then
      local mx, my = getMouseX(CAM), getMouseY(CAM)
      if type(mx) == 'number' and type(my) == 'number'
         and mx >= PB.x - 12 and mx <= PB.x + PB.w + 12 and my >= PB.y - 12 and my <= PB.y + PB.h + 12
         and (S.now - S.lastToggle) > 0.3 then
        S.lastToggle = S.now
        pbPress()
        openPause()
      end
    end
  end
end

function onPause()
  if S.disabled or isMenuSong() then return Function_Continue end
  if R.open or (P.open and P.mode == 'dead') then return Function_Stop end
  if (S.now - S.lastToggle) < 0.3 then return Function_Stop end
  S.lastToggle = S.now
  if P.busy then return Function_Stop end
  if P.open then resumeGame() else openPause() end
  return Function_Stop
end

function onEndSong()
  if S.disabled or isMenuSong() then return Function_Continue end
  showResults()
  return Function_Stop
end

function onGameOver()
  if S.disabled or isMenuSong() then return Function_Continue end
  if not (P.open and P.mode == 'dead') and not R.open then openGameOver() end
  return Function_Stop
end
