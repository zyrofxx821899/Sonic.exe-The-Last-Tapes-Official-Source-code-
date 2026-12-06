local angle = true
local angleVar = 0
local time = 0.7
local ease = circOut
local angleStrong = 1

function opponentNoteHit(i, direction)
    if not mustHitSection then
        if direction == 0 then
            angleVar = -angleStrong
        elseif direction == 1 then
            angleVar = 0
        elseif direction == 2 then
            angleVar = 0
        elseif direction == 3 then
            angleVar = angleStrong
        end
    end
end

function goodNoteHit(i, direction)
    if mustHitSection then
        if direction == 0 then
            angleVar = -angleStrong
        elseif direction == 1 then
            angleVar = 0
        elseif direction == 2 then
            angleVar = 0
        elseif direction == 3 then
            angleVar = angleStrong
        end
    end
end

function noteMiss(i, direction)
    if mustHitSection then
        resetCam()
    end
end

function setOffs(offs, angle)
    angleStrong = angle
end

function onUpdate()
    if angle then
        doTweenAngle('camAngle', 'camGame', angleVar, time, ease)
    end
end

function onUpdatePost()
    if mustHitSection then
        if getProperty('boyfriend.animation.curAnim.name') == 'idle' then
            resetCam()
        end
    else
        if getProperty('dad.animation.curAnim.name') == 'idle' then
            resetCam()
        end
    end
end

function resetCam()
    angleVar = 0
end

function onGameOver()
    resetCam()

end
