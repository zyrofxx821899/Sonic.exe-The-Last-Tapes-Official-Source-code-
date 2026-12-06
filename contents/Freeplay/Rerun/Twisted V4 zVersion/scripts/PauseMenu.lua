--[[
  THE SONIC.EXE: THE LAST TAPES  -  PAUSE MENU + CUADRO DE CREDITOS
  (Psych Engine 0.7.3, Android)

  DONDE PONERLO:
      mods/<carpeta de The Last Tapes>/scripts/PauseMenu.lua
  Cada cancion vive en su propio mod, asi que Menu.lua COPIA este archivo solo a la carpeta
  scripts del mod de la cancion cada vez que le das JUGAR. No tienes que hacer nada mas.
  (Alternativa manual: ponerlo en mods/scripts/, o en tu mod con "runsGlobally": true en
  su pack.json. Si carga dos veces, la segunda copia se apaga sola.)

  QUE HACE:
    * Pausa (boton atras / pausa) -> menu con RESUME, RESTART SONG y EXIT.
      EXIT te lleva al FREEPLAY de Menu.lua (no al del juego).
    * Al terminar la cancion: pantalla con tu SCORE y tu rango (SFC / GFC / FC / SDCB / Clear);
      al tocar te lleva al Freeplay de Menu.lua.
    * Si mueres: pantalla GAME OVER con RETRY y EXIT (EXIT -> Freeplay de Menu.lua).
    * Al empezar la cancion aparece un cuadro con los creditos y se esconde solo.
    * En la cancion "Menu" NO hace nada (ahi manda Menu.lua).

  PARA EDITAR LOS CREDITOS: busca la tabla SONG_CREDITS aqui abajo.
]]

------------------------------------------------------------------------
--  CONFIGURACION
------------------------------------------------------------------------
local SHOW_SECONDS = 5      -- segundos que se ve el cuadro de creditos
local PAUSE_BUTTON = true   -- boton "II" arriba a la derecha para pausar tocando la pantalla
local DEBUG        = false  -- true = al empezar sale "PauseMenu cargado" (sirve para comprobar que cargo)

-- Solo se usan si el juego no recordo de donde venias (Menu.lua lo guarda solo al lanzar
-- una cancion). Dejalos vacios si todo funciona.
local HOME_MOD  = ''        -- carpeta del mod donde esta la cancion Menu
local HOME_SONG = ''        -- CARPETA de data donde esta Menu.lua (ej: 'The_Sonic_Exe_The_Last_Tapes')

-- true = ignora los "Gameplay Changers" guardados (Botplay, Practice, Health Loss, Instakill)
-- para que SIEMPRE recibas dano y puedas morir. Ponlo en false si quieres usarlos.
local FORCE_NORMAL_RULES = true

-- Creditos por cancion. La clave es el nombre de la cancion en minusculas y SIN espacios
-- ni simbolos (ej: "Too Slow Rerun" -> 'tooslowrerun').
-- Cada linea de `lines` sale en el cuadro. Si una cancion no esta aqui, el cuadro muestra
-- su nombre y la carpeta del mod.
local SONG_CREDITS = {
  ['tooslowrerun'] = {
    title = 'Too Slow Rerun',
    lines = { 'Mod: Too Slow Rerun', 'Creditos: por agregar' },
  },
  ['twisted'] = {
    title = 'Twisted v4 Restored',
    lines = { 'Mod: Twisted V4 zVersion', 'Creditos: por agregar' },
  },
  ['youcantrunghostlab'] = {
    title = "You Can't Run Ghostlab",
    lines = { 'Mod: You Cant Run Ghostlab', 'Creditos: por agregar' },
  },
  ['confrontingyourselfffmix'] = {
    title = 'Confronting Yourself (FF Mix)',
    lines = { 'Mod: Confronting Yourself (FF Mix)', 'Creditos: por agregar' },
  },
  ['chaos2025'] = {
    title = 'Chaos 2025',
    lines = { 'Mod: Chaos 2025 zPlayable', 'Creditos: por agregar' },
  },
}

------------------------------------------------------------------------
--  CONSTANTES Y UTILIDADES
------------------------------------------------------------------------
local W, H  = 1280, 720
local CAM   = 'camOther'
local FONT  = 'vcr.ttf'     -- fuente que viene con el juego (asi no depende de la carpeta del mod)

local RED, GOLD, PURPLE = 'FF1111', 'FFD700', 'B400FF'
local WHITE, GREY, DIM  = 'FFFFFF', 'B4B4B4', '6A6A6A'

local now, uid, lastToggle = 0, 0, -10
local disabled = false      -- true si ya hay otra copia de este script cargada
local pb = { tags = {} }    -- boton de pausa tactil
local res = { open = false, tags = {}, t = 0 }   -- pantalla de resultados
local tweens, timers = {}, {}
local cr = { tags = {} }                       -- cuadro de creditos
local pz = { open = false, busy = false, sel = 1, tags = {}, btns = {} }   -- pausa

local function fl(v) return math.floor(v + 0.5) end

local function tagOf(prefix)
  uid = uid + 1
  return 'ltp_' .. prefix .. uid
end

local function exists(tag) return luaSpriteExists(tag) or luaTextExists(tag) end
local function tint(tag, hex) setProperty(tag .. '.color', getColorFromHex(hex)) end

local function esc(s)
  s = tostring(s):gsub('\\', '\\\\'):gsub('"', '\\"')
  return s
end

local function mkRect(list, x, y, w, h, color, alpha)
  local tag = tagOf('r')
  makeLuaSprite(tag, nil, fl(x), fl(y))
  makeGraphic(tag, fl(w), fl(h), 'FFFFFF')
  if color ~= 'FFFFFF' then tint(tag, color) end
  setObjectCamera(tag, CAM)
  if alpha and alpha < 1 then setProperty(tag .. '.alpha', alpha) end
  addLuaSprite(tag, true)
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

-- tweens y temporizadores propios (siguen funcionando aunque el juego este en pausa)
local EASE = {
  linear  = function(t) return t end,
  cubeOut = function(t) local u = 1 - t; return 1 - u * u * u end,
  cubeIn  = function(t) return t * t * t end,
}

local function tween(tag, prop, to, dur, ease)
  for i = #tweens, 1, -1 do
    if tweens[i].tag == tag and tweens[i].prop == prop then table.remove(tweens, i) end
  end
  local from = getProperty(tag .. '.' .. prop)
  if type(from) ~= 'number' then from = to end
  tweens[#tweens + 1] = { tag = tag, prop = prop, from = from, to = to, t = 0, dur = dur,
                          ease = EASE[ease or 'cubeOut'] or EASE.cubeOut }
end

local function updateTweens(dt)
  for i = #tweens, 1, -1 do
    local tw = tweens[i]
    if not exists(tw.tag) then
      table.remove(tweens, i)
    else
      tw.t = tw.t + dt
      local k = tw.t / tw.dur
      if k > 1 then k = 1 end
      setProperty(tw.tag .. '.' .. tw.prop, tw.from + (tw.to - tw.from) * tw.ease(k))
      if k >= 1 then table.remove(tweens, i) end
    end
  end
end

local function after(sec, fn)
  timers[#timers + 1] = { t = sec, fn = fn }
end

local function updateTimers(dt)
  local due
  for i = #timers, 1, -1 do
    timers[i].t = timers[i].t - dt
    if timers[i].t <= 0 then
      due = due or {}
      due[#due + 1] = timers[i].fn
      table.remove(timers, i)
    end
  end
  if due then
    for i = #due, 1, -1 do pcall(due[i]) end
  end
end

local function isMenuSong()
  return getVar and getVar('theLastTapesMenu') == true
end

------------------------------------------------------------------------
--  CUADRO DE CREDITOS (aparece al empezar la cancion)
------------------------------------------------------------------------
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

local function showCredits()
  clearList(cr.tags)
  local info  = lookupCredits()
  local lines = info.lines or {}
  local w     = 560
  local h     = 84 + #lines * 26
  local x, y  = 24, 24
  local off   = -(w + 60)

  mkRect(cr.tags, x, y, w, h, PURPLE, 1)
  mkRect(cr.tags, x + 4, y + 4, w - 8, h - 8, '0F0F0F', 0.94)
  mkRect(cr.tags, x + 4, y + 4, 8, h - 8, RED, 1)
  mkText(cr.tags, 'AHORA SUENA', x + 28, y + 12, w - 48, 16, RED, 'left', 1)
  mkText(cr.tags, info.title or '', x + 28, y + 34, w - 48, 26, WHITE, 'left', 2)
  for i, l in ipairs(lines) do
    mkText(cr.tags, l, x + 28, y + 70 + (i - 1) * 26, w - 48, 18, GREY, 'left', 1)
  end

  -- entra deslizando desde la izquierda
  local finals = {}
  for i, it in ipairs(cr.tags) do
    local fx = getProperty(it[1] .. '.x')
    if type(fx) == 'number' then
      finals[i] = fx
      setProperty(it[1] .. '.x', fx + off)
      tween(it[1], 'x', fx, 0.5, 'cubeOut')
    end
  end

  -- y se va solo
  local mine = cr.tags
  after(SHOW_SECONDS, function()
    for i, it in ipairs(mine) do
      if finals[i] and exists(it[1]) then tween(it[1], 'x', finals[i] + off, 0.45, 'cubeIn') end
    end
    after(0.5, function() clearList(mine) end)
  end)
end

------------------------------------------------------------------------
--  PAUSE MENU
------------------------------------------------------------------------
-- Congela musica, voces, tweens y timers del juego, y oculta los botones tactiles.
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

local STYLE = {
  idle = { PURPLE, '1B1B1B' },
  sel  = { GOLD,   '34301A' },
}

local function paintButtons()
  for i, b in ipairs(pz.btns) do
    local st = STYLE[(i == pz.sel) and 'sel' or 'idle']
    tint(b.outer, st[1])
    tint(b.inner, st[2])
  end
end

local function closePauseUI()
  clearList(pz.tags)
  pz.btns = {}
  pz.open = false
end

local function resumeGame()
  closePauseUI()
  runHaxeCode(THAW .. RESYNC)
end

local function restartSongNow()
  pz.busy = true
  runHaxeCode(THAW)
  local cover = mkRect(pz.tags, 0, 0, W, H, '000000', 0)
  tween(cover, 'alpha', 1, 0.2, 'linear')
  after(0.25, function() restartSong(true) end)
end

-- EXIT: vuelve a la cancion Menu y Menu.lua abre SU Freeplay en la categoria/cancion donde estabas.
local function exitToFreeplay()
  pz.busy = true
  runHaxeCode(THAW)
  local cover = mkRect(pz.tags, 0, 0, W, H, '000000', 0)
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

      // Menu.lua guardo estos datos al arrancar (mod + carpeta de data + nombre del json)
      var hm = FlxG.save.data.menuHomeMod;
      var hf = FlxG.save.data.menuHomeFolder;
      var hj = FlxG.save.data.menuHomeJson;
      if (hm == null || hm == "") hm = "]] .. esc(HOME_MOD) .. [[";
      if (hf == null || hf == "") hf = "]] .. esc(HOME_SONG) .. [[";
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
        // no encuentro la cancion Menu: limpio las marcas (asi la proxima vez empieza desde el principio)
        FlxG.save.data.menuReturn = null;
        FlxG.save.data.menuReturnAt = null;
        FlxG.save.flush();
        MusicBeatState.switchState(new MainMenuState());
        return "missing:" + hm + "/" + hf + "/" + hj;
      } else {
        // Menu.lua lee esto UNA vez y abre su Freeplay directo (sin intro). Caduca solo.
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

local function activate(i)
  if pz.busy then return end
  if pz.mode == 'dead' then
    playSound('confirmMenu', 0.9)
    if i == 1 then restartSongNow() else exitToFreeplay() end
    return
  end
  if i == 1 then
    playSound('cancelMenu', 0.7)
    resumeGame()
  elseif i == 2 then
    playSound('confirmMenu', 0.9)
    restartSongNow()
  elseif i == 3 then
    playSound('confirmMenu', 0.9)
    exitToFreeplay()
  end
end

local function buildPauseUI(mode)
  clearList(pz.tags)
  pz.btns, pz.sel = {}, 1
  pz.mode = mode or 'pause'

  mkRect(pz.tags, 0, 0, W, H, '000000', (pz.mode == 'dead') and 0.85 or 0.72)
  mkRect(pz.tags, 0, 0, W, 6, RED, 1)
  mkText(pz.tags, (pz.mode == 'dead') and 'GAME OVER' or 'PAUSA', 0, 70, W, 72, RED, 'center', 4)
  mkText(pz.tags, string.upper(tostring(songName or '')), 0, 160, W, 24, GREY, 'center', 2)

  local names = { 'RESUME', 'RESTART SONG', 'EXIT' }
  if pz.mode == 'dead' then names = { 'RETRY', 'EXIT' } end
  local bx, bw, bh = 440, 400, 84
  for i, name in ipairs(names) do
    local y = 230 + (i - 1) * 100
    local outer = mkRect(pz.tags, bx, y, bw, bh, PURPLE, 1)
    local inner = mkRect(pz.tags, bx + 4, y + 4, bw - 8, bh - 8, '1B1B1B', 1)
    local text  = mkText(pz.tags, name, bx, y, bw, 34, WHITE, 'center', 2)
    local th = getProperty(text .. '.height')
    if type(th) ~= 'number' or th < 4 then th = 34 * 1.25 end
    setProperty(text .. '.y', fl(y + (bh - th) / 2))
    pz.btns[i] = { outer = outer, inner = inner, text = text, x = bx, y = y, w = bw, h = bh }
  end
  mkText(pz.tags, 'Toca una opcion', 0, 664, W, 18, DIM, 'center', 1)
  paintButtons()
end

local function openPause()
  if pz.open then return end
  pz.open, pz.busy = true, false
  runHaxeCode(FREEZE)
  buildPauseUI()
  playSound('scrollMenu', 0.6)
end

local function openGameOver()
  pz.open, pz.busy = true, false
  runHaxeCode(FREEZE)
  buildPauseUI('dead')
  playSound('cancelMenu', 0.8)
end

------------------------------------------------------------------------
--  RESULTADOS (al terminar la cancion): score + rango FC/GFC/SFC...
------------------------------------------------------------------------
local RANKS = {
  SFC   = { 'FFD700', 'Sick Full Combo' },
  GFC   = { '33FF66', 'Good Full Combo' },
  FC    = { '33AAFF', 'Full Combo' },
  SDCB  = { 'FF9933', 'Single Digit Combo Breaks' },
  Clear = { 'FF4444', 'Cancion completada' },
}

local function fmtNum(n)
  local str = tostring(math.floor(tonumber(n) or 0))
  local out = str:reverse():gsub('(%d%d%d)', '%1,'):reverse()
  out = out:gsub('^,', '')
  return out
end

local function showResults()
  if res.open then return end
  res.open, res.t = true, now

  local score = getProperty('songScore')
  local rank  = getProperty('ratingFC')
  if type(rank) ~= 'string' or rank == '' then rank = 'Clear' end
  local info = RANKS[rank] or { WHITE, '' }

  mkRect(res.tags, 0, 0, W, H, '000000', 0.82)
  mkRect(res.tags, 0, 0, W, 6, RED, 1)
  mkText(res.tags, 'CANCION COMPLETADA', 0, 60, W, 44, WHITE, 'center', 3)
  mkText(res.tags, string.upper(tostring(songName or '')), 0, 118, W, 24, GREY, 'center', 2)
  mkText(res.tags, 'SCORE', 0, 220, W, 24, DIM, 'center', 2)
  mkText(res.tags, fmtNum(score), 0, 250, W, 72, WHITE, 'center', 4)
  local r = mkText(res.tags, string.upper(rank), 0, 370, W, 110, info[1], 'center', 5)
  mkText(res.tags, info[2], 0, 500, W, 24, GREY, 'center', 2)
  mkText(res.tags, 'Toca para continuar', 0, 650, W, 20, DIM, 'center', 1)

  -- el rango "cae" desde arriba
  local fy = getProperty(r .. '.y')
  if type(fy) == 'number' then
    setProperty(r .. '.y', fy - 120)
    tween(r, 'y', fy, 0.5, 'cubeOut')
  end
  playSound('confirmMenu', 0.8)
end

local function pauseInput()
  if type(mouseClicked) == 'function' and mouseClicked('left') then
    local mx, my = getMouseX(CAM), getMouseY(CAM)
    if type(mx) == 'number' and type(my) == 'number' then
      for i, b in ipairs(pz.btns) do
        if mx >= b.x and mx <= b.x + b.w and my >= b.y and my <= b.y + b.h then
          pz.sel = i
          paintButtons()
          activate(i)
          return
        end
      end
    end
  end
  if keyJustPressed('up') then
    pz.sel = (pz.sel == 1) and #pz.btns or (pz.sel - 1)
    paintButtons(); playSound('scrollMenu', 0.6)
  elseif keyJustPressed('down') then
    pz.sel = (pz.sel % #pz.btns) + 1
    paintButtons(); playSound('scrollMenu', 0.6)
  elseif keyJustPressed('accept') then
    activate(pz.sel)
  end
end

------------------------------------------------------------------------
--  CALLBACKS DE PSYCH ENGINE
------------------------------------------------------------------------
function onCreate()
  -- si el script cargo dos veces (carpeta global + copia en el mod), la segunda se apaga
  if getVar('ltPauseLoaded') then
    disabled = true
    return
  end
  setVar('ltPauseLoaded', true)
end

local function buildPauseButton()
  if not PAUSE_BUTTON then return end
  local x, y, w, h = W - 92, 14, 78, 58
  mkRect(pb.tags, x, y, w, h, PURPLE, 0.85)
  mkRect(pb.tags, x + 3, y + 3, w - 6, h - 6, '1B1B1B', 0.85)
  local t = mkText(pb.tags, 'II', x, y, w, 30, WHITE, 'center', 2)
  local th = getProperty(t .. '.height')
  if type(th) ~= 'number' or th < 4 then th = 30 * 1.25 end
  setProperty(t .. '.y', fl(y + (h - th) / 2))
  pb.x, pb.y, pb.w, pb.h = x, y, w, h
end

-- Quita Botplay / Practice / Health Loss / Instakill guardados en los ajustes, que son los que
-- hacen que "no te haga dano" y no puedas morir.
local function forceNormalRules()
  if not FORCE_NORMAL_RULES then return end
  setProperty('cpuControlled', false)
  setProperty('practiceMode', false)
  setProperty('healthLoss', 1)
  setProperty('instakillOnMiss', false)
  setProperty('botplayTxt.visible', false)
end

-- Plan B de muerte: si la vida llega a 0 y el juego no abrio el Game Over (porque lo
-- cancelamos en onGameOver), lo abrimos nosotros. Asi siempre puedes morir.
local function checkDeath()
  if pz.open or res.open or pz.busy then return end
  if getProperty('practiceMode') == true then return end
  if getProperty('endingSong') == true then return end
  local hp = getProperty('health')
  if type(hp) == 'number' and hp <= 0 then openGameOver() end
end

function onCreatePost()
  if disabled or isMenuSong() then return end
  forceNormalRules()
  buildPauseButton()
  if DEBUG and debugPrint then debugPrint('PauseMenu cargado', '00FF66') end
end

function onSongStart()
  if disabled or isMenuSong() then return end
  showCredits()
end

function onUpdate(elapsed)
  if disabled then return end
  if type(elapsed) ~= 'number' then elapsed = 1 / 60 end
  now = now + elapsed
  updateTweens(elapsed)
  updateTimers(elapsed)
  if res.open then
    -- (un pequeno retraso para que no se salte por un toque accidental)
    if (now - res.t) > 0.8 and not pz.busy then
      local tap = type(mouseClicked) == 'function' and mouseClicked('left')
      if tap or keyJustPressed('accept') then exitToFreeplay() end
    end
    return
  end
  if not pz.open then checkDeath() end
  if pz.open then
    if not pz.busy then pauseInput() end
  elseif pb.x and not isMenuSong() and not getProperty('endingSong') then
    if type(mouseClicked) == 'function' and mouseClicked('left') then
      local mx, my = getMouseX(CAM), getMouseY(CAM)
      if type(mx) == 'number' and type(my) == 'number'
         and mx >= pb.x - 10 and mx <= pb.x + pb.w + 10 and my >= pb.y - 10 and my <= pb.y + pb.h + 10
         and (now - lastToggle) > 0.3 then
        lastToggle = now
        openPause()
      end
    end
  end
end

-- Boton atras / pausa: abre el menu de pausa (y si ya esta abierto, reanuda).
function onPause()
  if disabled or isMenuSong() then return Function_Continue end   -- en el Menu manda Menu.lua
  if res.open or (pz.open and pz.mode == 'dead') then return Function_Stop end
  if (now - lastToggle) < 0.3 then return Function_Stop end
  lastToggle = now
  if pz.busy then return Function_Stop end
  if pz.open then resumeGame() else openPause() end
  return Function_Stop
end

-- Terminar la cancion: en vez de ir al Freeplay del juego, mostramos score + rango y luego
-- volvemos al Freeplay de Menu.lua.
function onEndSong()
  if disabled or isMenuSong() then return Function_Continue end
  showResults()
  return Function_Stop
end

-- Morir: cancelamos el game over normal y mostramos el nuestro (RETRY / EXIT).
function onGameOver()
  if disabled or isMenuSong() then return Function_Continue end
  if not (pz.open and pz.mode == 'dead') and not res.open then openGameOver() end
  return Function_Stop
end
