local lerpSpeed = 5 
local flip = false
local percent = 50
local posY = 675

function onCreatePost()
    for i = 0, getProperty('unspawnNotes.length') - 1 do
        if getPropertyFromGroup('unspawnNotes', i, 'isSustainNote') then
            setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true)
        end
    end

    setObjectOrder('noteGroup', getObjectOrder('uiGroup') + 10)
    posY = downscroll and 105 or 675

    setProperty('healthBar.numDivisions', 10000)
end

function onUpdate(elapsed)
    for i = 0, getProperty('notes.length') - 1 do
        if getSongPosition() > getPropertyFromGroup('notes', i, 'strumTime') + 40 and getPropertyFromGroup('notes', i, 'mustPress') then
            setPropertyFromGroup('notes', i, 'color', getColorFromHex('404040')) 
        end
    end

function onUpdatePost(e)
    flip = getProperty('healthBar.flipX') or getProperty('healthBar.angle') == 180 or getProperty('healthBar.scale.x') == -1
    percent = math.lerp(percent, math.max((getProperty('health') * 50), 0), (e * 10))
    if percent > 100 then percent = 100 end
    setProperty('healthBar.percent', percent)

    local usePer = (flip and percent or remap(percent, 0, 100, 100, 0)) * 0.01
    local part1 = getProperty('healthBar.x') + ((getProperty('healthBar.width')) * usePer)
    local iconParts = {
        part1 + (150 * getProperty('iconP1.scale.x') - 150) / 2 - 26,
        part1 - (150 * getProperty('iconP2.scale.x')) / 2 - 26 * 2
    }

    for i = 1, 2 do
        setProperty('iconP'..i..'.x', iconParts[flip and ((i % 2) + 1) or i])
        setProperty('iconP'..i..'.flipX', flip)
    end
end

function goodNoteHit(id, direction, noteType, isSustainNote)
    if isSustainNote then
        scoreChange = 1
        if getPropertyFromGroup('notes', id, 'gfNote') or noteType == 'GF Sing' then
            setProperty('gf.holdTimer', 0)
        else
            setProperty('boyfriend.holdTimer', 0)
        end
    else
        scoreChange = 0
        displayedScore = math.floor(score)
    end
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
    health = getProperty('health')
    if getProperty('health') > 0.25 then
        setProperty('health', health- 0.08);
    end
    if isSustainNote then
        scoreChange = 1
        if getPropertyFromGroup('notes', id, 'gfNote') or noteType == 'GF Sing' then
            setProperty('gf.holdTimer', 0)
        else
            setProperty('dad.holdTimer', -1)
        end
    else
        scoreChange = 0
        displayedScore = math.floor(score)
    end
end

function onUpdateScore(miss)
    if miss then
        playSound('missnote' .. getRandomInt(1, 3), 0.45)
    end
end

function lerp(a, b, t)
    return a + (b - a) * t
end

function math.lerp(a, b, t)
    return (b - a) * t + a
end

function getColorFromHex(hex)
    hex = hex:gsub("#", "")
    return tonumber(hex, 16)
end

function formatNumber(n)
    local formatted = tostring(n)
    local k
    while true do
        formatted, k = formatted:gsub("^(-?%d+)(%d%d%d)", '%1,%2')
        if k == 0 then
            break
        end
    end
    return formatted
end

function remap(v, str1, stp1, str2, stp2)
    return str2 + (v - str1) * ((stp2 - str2) / (stp1 - str1))
end
end