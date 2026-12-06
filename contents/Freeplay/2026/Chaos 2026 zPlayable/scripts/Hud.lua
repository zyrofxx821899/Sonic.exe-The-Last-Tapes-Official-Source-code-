function goodNoteHit(id,data,type,sus)
misses = getProperty('songMisses')
	if misses == 0 then
setTextColor('scoreTxt', 'FFD620')
    elseif misses >0 then
		setTextColor('scoreTxt', 'FFFFFF')
	end
end
function onSongStart()
    for i = 0, getProperty('opponentStrums.length') - 1 do
        setPropertyFromGroup('opponentStrums', i, 'visible', false);

        local strum = 'dadStrum' .. i;
        local dir = 'LEFT';

        if i == 1 then
            dir = 'DOWN';
        elseif i == 2 then
            dir = 'UP'
        elseif i == 3 then
            dir = 'RIGHT';
        end

        makeAnimatedLuaSprite(strum, getPropertyFromGroup('opponentStrums', i, 'texture'),
        getPropertyFromGroup('opponentStrums', i, 'x'), getPropertyFromGroup('opponentStrums', i, 'y'));
        addAnimationByPrefix(strum, 'static', 'arrow' .. dir);
        scaleObject(strum, getPropertyFromGroup('opponentStrums', i, 'scale.x'),
        getPropertyFromGroup('opponentStrums', i, 'scale.y'));
        setObjectCamera(strum, 'hud');
        addLuaSprite(strum);
        objectPlayAnimation(strum, 'static');
    end
end

function onUpdatePost(elasped)
	setTextSize('scoreTxt', 13)
	setTextString('scoreTxt', 'Score: '..score..' | Combo Breaks: '..misses..' | Accuracy: '..(math.floor(getProperty('ratingPercent') * 10000)/100)..'% - '..ratingFC..'')--no touch	 
    for i = 0, getProperty('opponentStrums.length') - 1 do
        local strum = 'dadStrum' .. i;
        setProperty(strum .. '.x', getPropertyFromGroup('opponentStrums', i, 'x'));
        setProperty(strum .. '.y', getPropertyFromGroup('opponentStrums', i, 'y'));
        setProperty(strum .. '.angle', getPropertyFromGroup('opponentStrums', i, 'angle'));
        setProperty(strum .. '.alpha', getPropertyFromGroup('opponentStrums', i, 'alpha'));
    end
end
function onCreatePost()
    makeLuaSprite('menstruacion', 'menstruacion', 710, 45);
	scaleObject('menstruacion', 1, 1);
setObjectCamera('menstruacion', 'camHUD')
setProperty('menstruacion.antialiasing', false)
addLuaSprite('menstruacion', false)
if not middlescroll then
makeLuaSprite('menstruacionp2', 'menstruacion', 70, 45);
	scaleObject('menstruacionp2', 1, 1);
setObjectCamera('menstruacionp2', 'camHUD')
setProperty('menstruacionp2.antialiasing', false)
addLuaSprite('menstruacionp2', false)
end
if downscroll then
setProperty("menstruacion.y", 560)
setProperty("menstruacionp2.y", 560)
end
if middlescroll then
setProperty("menstruacion.x", 377)
end
setTextFont('scoreTxt', 'NiseSegaSonic.TTF')
setProperty('timeBar.visible', false)
setProperty('timeBarBG.visible', false)
setProperty('timeTxt.visible', false)
setProperty('iconP1.y', getProperty('iconP1.y')+20)
setProperty('iconP2.y', getProperty('iconP2.y')+20)
setProperty('healthBar.y', getProperty('healthBar.y') +20)
setProperty('scoreTxt.y', getProperty('scoreTxt.y')-60)
end