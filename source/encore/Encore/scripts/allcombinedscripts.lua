local curGameOver = nil
local enableShake = true
local dadCharacters = {'MaddyWaddy', 'Xeno1', 'YCRSonicEXE'} -- put here the Characters who have shake enabled


function onCreatePost()

	setProperty('timeBar.color', getColorFromHex('FF0000'))

end

--function onCreatePost()
--	makeLuaSprite('Health', 'healthbarSacorg')
	--setObjectCamera('Health', 'hud')
--	addLuaSprite('Health', true)
	--setObjectOrder('Health', getObjectOrder('healthBar') + 1)
	--setProperty('healthBar.visible', true)
--end

function opponentNoteHit()
    if enableShake == true then
        for dadLength = 1,#dadCharacters do
            if getProperty('dad.curCharacter') == dadCharacters[dadLength] then
                cameraShake('camGame',0.005,0.1)
                cameraShake('camHUD',0.003,0.1)
            end
        end
    end
end

function onUpdatePost(elapsed)
    setProperty('scoreTxt.text','Score: '..score..' | Combo Breaks: '..misses..' | Accuracy: '..round(rating * 100, 2)..'% ['..ratingFC..']')
end

function round(x, n)
    n = math.pow(10, n or 0)
    x = x * n
    if x >= 0 then x = math.floor(x + 0.5) else x = math.ceil(x - 0.5) end
    return x / n
end