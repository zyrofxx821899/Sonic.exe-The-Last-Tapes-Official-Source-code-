
function onCreate()
	-- background shit

        setProperty('skipCountdown',true)
	--THE TOP BAR
	makeLuaSprite('UpperBar', 'empty', 0, -120)
	makeGraphic('UpperBar', 1280, 120, '000000')
	setObjectCamera('UpperBar', 'other')
	addLuaSprite('UpperBar', false)


	--THE BOTTOM BAR
	makeLuaSprite('LowerBar', 'empty', 0, 720)
	makeGraphic('LowerBar', 1280, 120, '000000')
	setObjectCamera('LowerBar', 'other')
	addLuaSprite('LowerBar', false)


	makeAnimatedLuaSprite('bg', 'prey/bg', -5150, 100);
        addAnimationByPrefix('bg', 'idle', 'Loop01 instance 1', 25, true);
        setProperty("bg.scale.x", 4.3);
        setProperty("bg.scale.y", 3.0);
	objectPlayAnimation('bg', 'idle', true);



	makeAnimatedLuaSprite('floor', 'prey/Movi', -850, -700);
	addAnimationByPrefix('floor', 'idle', 'movi run', 20, true);
	objectPlayAnimation('floor', 'idle', true);
        setProperty("floor.scale.x", 1.8);
        setProperty("floor.scale.y", 1.8);


	makeLuaSprite('bla', 'prey/bla', -900, -700);
        setProperty("bla.scale.x", 2.5);
        setProperty("bla.scale.y", 2.5);


	makeLuaSprite('bla2', 'prey/bla', 0, 0);
        setProperty("bla2.scale.x", 2.5);
        setProperty("bla2.scale.y", 2.5);
	setObjectCamera('bla2', 'other')


	makeAnimatedLuaSprite('bg2', 'prey/bg', -5150, 100);
        addAnimationByPrefix('bg2', 'idle', 'Loop01 instance 1', 50, true);
        setProperty("bg2.scale.x", 4.3);
        setProperty("bg2.scale.y", 3.0);
	objectPlayAnimation('bg2', 'idle', true);



	makeAnimatedLuaSprite('floor2', 'prey/Movi', -850, -700);
	addAnimationByPrefix('floor2', 'idle', 'movi run', 30, true);
	objectPlayAnimation('floor2', 'idle', true);
        setProperty("floor2.scale.x", 1.8);
        setProperty("floor2.scale.y", 1.8);


	makeAnimatedLuaSprite('fur', 'prey/Furnace_sheet', -1100, 1100);
	addAnimationByPrefix('fur', 'idle', 'Furnace idle', 24, true);
	objectPlayAnimation('fur', 'idle', true);
        setProperty("fur.scale.x", 6.0);
        setProperty("fur.scale.y", 6.0);

	makeAnimatedLuaSprite('fur2', 'prey/Furnace_sheet', 2600, 600);
	addAnimationByPrefix('fur2', 'idle', 'Furnace idle', 24, true);
	objectPlayAnimation('fur2', 'idle', true);
        setProperty("fur2.scale.x", 6.0);
        setProperty("fur2.scale.y", 6.0);
        setProperty('fur2.flipX', true)



	addLuaSprite('bla', false);
	addLuaSprite('bg', false);
	addLuaSprite('bg2', false);
	addLuaSprite('fur', true);
	addLuaSprite('fur2', true);
	addLuaSprite('floor', true);
	addLuaSprite('floor2', true);
	addLuaSprite('bla2', true);


	setProperty('bg.visible', false)
	setProperty('floor.visible', false)
	setProperty('bg2.visible', false)
	setProperty('floor2.visible', false)
	setProperty('bla2.visible', false)


end

function onCreatePost()

   --makeLuaTexts
   makeLuaText('Watermark', 'Port by Thepotra', 0, 15, getProperty('healthBarBG.y') + 30);

  
   --addLuaText
   addLuaText('Watermark')


   --Text fonts
   setTextFont('botplayTxt', 'Minecrafter.Alt.ttf')
   setTextFont('Watermark', 'Minecrafter.Alt.ttf');

   
   --Text sizes
   setTextSize('Watermark', 20);
   setTextSize('botplayTxt', 30);


end
function onSongStart()


         noteTweenX("nota1", 4, -1000, 0.1, cubeInOut)
         noteTweenX("nota2", 5, -1000, 0.1, cubeInOut)
         noteTweenX("nota3", 6, -1000, 0.1, cubeInOut)
         noteTweenX("nota4", 7, -1000, 0.1, cubeInOut)
         noteTweenX("nota5", 0, -1000, 0.1, cubeInOut)
         noteTweenX("nota6", 1, -1000, 0.1, cubeInOut)
         noteTweenX("nota7", 2, -1000, 0.1, cubeInOut)
         noteTweenX("nota8", 3, -1000, 0.1, cubeInOut)



end

function onEvent(name,value1,value2)
	if name == 'Play Luz' then 
		

		if value1 == '2' then
	        setProperty('bg.visible', true)
	        setProperty('floor.visible', true)
	        setProperty('bla.visible', false)

	end
		if value1 == 'dad' then
			doTweenX("dad", "dad", 100, 0.3, "linear")	


	end
		if value1 == 'dad2' then
			doTweenX("dad", "dad", 750, 2.0, "linear")	


	end
		if value1 == 'dad3' then
			doTweenX("dad", "dad", -1000, 1.5, "linear")	


	end
		if value1 == 'turbo' then
	        setProperty('bg2.visible', true)
	        setProperty('floor2.visible', true)
	        setProperty('bg.visible', false)
	        setProperty('floor.visible', false)

	end
		if value1 == 'final' then
	        setProperty('bla2.visible', true)

	end
		if value1 == 'fur' then
		setProperty('fur.x', -1100)
		doTweenX('fur','fur', 2600, 5.0,'cubeInOut')


	end
		if value1 == 'fur2' then
		setProperty('fur2.x', 2600)
		doTweenX('fur2','fur2', 900, 0.5,'cubeInOut')

	end
		if value1 == 'nada' then
        	doTweenAlpha('AlphaTween1', 'healthBarBG', 0, 0.25)
        	doTweenAlpha('AlphaTween2', 'healthBar', 0, 0.25)
        	doTweenAlpha('AlphaTween3', 'scoreTxt', 0, 0.25)
        	doTweenAlpha('AlphaTween4', 'iconP1', 0, 0.25)
        	doTweenAlpha('AlphaTween5', 'iconP2', 0, 0.25)
        	doTweenAlpha('AlphaTween6', 'timeBar', 0, 0.25)
        	doTweenAlpha('AlphaTween7', 'timeBarBG', 0, 0.25)
        	doTweenAlpha('AlphaTween8', 'timeTxt', 0, 0.25)
                noteTweenX("nota1", 4, -1000, 0.1, cubeInOut)
                noteTweenX("nota2", 5, -1000, 0.1, cubeInOut)
                noteTweenX("nota3", 6, -1000, 0.1, cubeInOut)
                noteTweenX("nota4", 7, -1000, 0.1, cubeInOut)
                noteTweenX("nota5", 0, -1000, 0.1, cubeInOut)
                noteTweenX("nota6", 1, -1000, 0.1, cubeInOut)
                noteTweenX("nota7", 2, -1000, 0.1, cubeInOut)
                noteTweenX("nota8", 3, -1000, 0.1, cubeInOut)

	end
		if value1 == 'si' then
        	doTweenAlpha('AlphaTween1', 'healthBarBG', 1, 0.25)
        	doTweenAlpha('AlphaTween2', 'healthBar', 1, 0.25)
        	doTweenAlpha('AlphaTween3', 'scoreTxt', 1, 0.25)
        	doTweenAlpha('AlphaTween4', 'iconP1', 1, 0.25)
        	doTweenAlpha('AlphaTween5', 'iconP2', 1, 0.25)
        	doTweenAlpha('AlphaTween6', 'timeBar', 1, 0.25)
        	doTweenAlpha('AlphaTween7', 'timeBarBG', 1, 0.25)
        	doTweenAlpha('AlphaTween8', 'timeTxt', 1, 0.25)
                noteTweenX("nota1", 4, 750, 0.1, cubeInOut)
                noteTweenX("nota2", 5, 870, 0.1, cubeInOut)
                noteTweenX("nota3", 6, 990, 0.1, cubeInOut)
                noteTweenX("nota4", 7, 1110, 0.1, cubeInOut)
                noteTweenX("nota5", 0, 50, 0.1, cubeInOut)
                noteTweenX("nota6", 1, 170, 0.1, cubeInOut)
                noteTweenX("nota7", 2, 290, 0.1, cubeInOut)
                noteTweenX("nota8", 3, 410, 0.1, cubeInOut)


	end
		if value1 == 'marco' then
        	doTweenAlpha('AlphaTween1', 'healthBarBG', 0, 0.25)
        	doTweenAlpha('AlphaTween2', 'healthBar', 0, 0.25)
        	doTweenAlpha('AlphaTween3', 'scoreTxt', 0, 0.25)
        	doTweenAlpha('AlphaTween4', 'iconP1', 0, 0.25)
        	doTweenAlpha('AlphaTween5', 'iconP2', 0, 0.25)
        	doTweenAlpha('AlphaTween6', 'timeBar', 0, 0.25)
        	doTweenAlpha('AlphaTween7', 'timeBarBG', 0, 0.25)
        	doTweenAlpha('AlphaTween8', 'timeTxt', 0, 0.25)
        	doTweenY('UpperBar', 'UpperBar', 0, 0.5, 'Linear')
        	doTweenY('LowerBar', 'LowerBar', 600, 0.5, 'Linear')
                noteTweenX("nota1", 4, -1000, 0.1, cubeInOut)
                noteTweenX("nota2", 5, -1000, 0.1, cubeInOut)
                noteTweenX("nota3", 6, -1000, 0.1, cubeInOut)
                noteTweenX("nota4", 7, -1000, 0.1, cubeInOut)
                noteTweenX("nota5", 0, -1000, 0.1, cubeInOut)
                noteTweenX("nota6", 1, -1000, 0.1, cubeInOut)
                noteTweenX("nota7", 2, -1000, 0.1, cubeInOut)
                noteTweenX("nota8", 3, -1000, 0.1, cubeInOut)
	end
		if value1 == 'no' then
        	doTweenAlpha('AlphaTween1', 'healthBarBG', 1, 0.25)
        	doTweenAlpha('AlphaTween2', 'healthBar', 1, 0.25)
        	doTweenAlpha('AlphaTween3', 'scoreTxt', 1, 0.25)
        	doTweenAlpha('AlphaTween4', 'iconP1', 1, 0.25)
        	doTweenAlpha('AlphaTween5', 'iconP2', 1, 0.25)
        	doTweenAlpha('AlphaTween6', 'timeBar', 1, 0.25)
        	doTweenAlpha('AlphaTween7', 'timeBarBG', 1, 0.25)
        	doTweenAlpha('AlphaTween8', 'timeTxt', 1, 0.25)
        	doTweenY('UpperBar', 'UpperBar', -120, 0.5, 'Linear')
	        doTweenY('LowerBar', 'LowerBar', 720, 0.5, 'Linear')
                noteTweenX("nota1", 4, 750, 0.1, cubeInOut)
                noteTweenX("nota2", 5, 870, 0.1, cubeInOut)
                noteTweenX("nota3", 6, 990, 0.1, cubeInOut)
                noteTweenX("nota4", 7, 1110, 0.1, cubeInOut)
                noteTweenX("nota5", 0, 50, 0.1, cubeInOut)
                noteTweenX("nota6", 1, 170, 0.1, cubeInOut)
                noteTweenX("nota7", 2, 290, 0.1, cubeInOut)
                noteTweenX("nota8", 3, 410, 0.1, cubeInOut)

 		end
	end
end