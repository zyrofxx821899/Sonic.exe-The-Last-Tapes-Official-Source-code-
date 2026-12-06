local finalAlphaValue = 0;
local triggered = false;
function onCreatePost()
	  mP = 0
memPeak = 0
	  makeLuaText('fakefps','? FPS',0,5,5)
  setTextBorder("fakefps", 0, '000000')
  setTextSize('fakefps', 16)
  addLuaText('fakefps')
  makeLuaText('fakemem','?',0,5,20)
  setTextBorder("fakemem", 0, '000000')
  setTextSize('fakemem', 16)
  addLuaText('fakemem')
    addHaxeLibrary('Main');
    runHaxeCode([[
Main.fpsVar.visible = false;
  ]]);
  setObjectCamera('fakefps','other')
  setObjectCamera('fakemem','other')
end
function mathlerp(from,to,i)return from+(to-from)*i end
function onUpdate()
local m = round(getPropertyFromClass("openfl.system.System", "totalMemory") / 1000000, 1);
if mP < m then
mP = m
end
local peakLv = 0
yepp = ""
if m> 1024 then
memory = round(m / 1024,2)
measure = "GB"
else
memory = m
measure = "MB"
end
if mP> 1024 then
memPeak = round(mP / 1024,2)
measurePeak = "GB"
else
memPeak = mP
measurePeak = "MB"
end
end
function onUpdatePost()
  setTextString('fakefps', getPropertyFromClass("Main", "fpsVar.currentFPS")..' FPS')
  setTextString('fakemem', math.abs(fakeRoundDecimal(getPropertyFromClass("openfl.system.System", "totalMemory") / 1000000, 1)).." MB".." / "..memPeak.." "..measurePeak.. "")
end

function onEndSong() 
addHaxeLibrary('Main');
  runHaxeCode([[
Main.fpsVar.visible = true;
  ]]);
end
function onExitSong() 
addHaxeLibrary('Main');
  runHaxeCode([[
Main.fpsVar.visible = true;
  ]]);
end
function fakeRoundDecimal(v, f)
  local mult = 1;
  for i = 1,f do
      mult = mult * 10;
  end
  return math.floor(v * mult) / mult;
end
function milliToHuman(milliseconds)
	local totalseconds = math.floor(milliseconds / 1000)
	local seconds = totalseconds % 60
	local minutes = math.floor(totalseconds / 60)
	minutes = minutes % 60
	return string.format("%02d:%02d", minutes, seconds)  
end
function round(x, n)
  n = math.pow(10, n or 0)
  x = x * n
  if x >= 0 then x = math.floor(x + 0.5) else x = math.ceil(x - 0.5) end
  return x / n
end