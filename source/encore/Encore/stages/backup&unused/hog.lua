function onCreate() -- i literally needed to prechace this shit, because it had frame drops after 1st transition LMFAO // btw if you want to use it then go ahead lol

	precacheImage('Stages/hog/bg')
	precacheImage('Stages/hog/motains')
	precacheImage('Stages/hog/HillsandHills')
	precacheImage('Stages/hog/Waterfalls')
	precacheImage('Stages/hog/trees')
	precacheImage('Stages/hog/floor')
	precacheImage('Stages/hog/rocks')
	precacheImage('Stages/hog/dead')
	precacheImage('Stages/hog/motainsdaead')
	precacheImage('Stages/hog/DEADHills')
	precacheImage('Stages/hog/DEADWaterfalls')
	precacheImage('Stages/hog/deadtrees')
	precacheImage('Stages/hog/DEADfloor')
	precacheImage('Stages/hog/deadrocks')
	precacheImage('Stages/hog/red/static')
	precacheImage('Stages/hog/red/dead2')
	precacheImage('Stages/hog/red/motainsdaead2')
	precacheImage('Stages/hog/red/DEADHills2')
	precacheImage('Stages/hog/red/DEADWaterfalls2')
	precacheImage('Stages/hog/red/deadtrees2')
	precacheImage('Stages/hog/red/DEADfloor2')
	precacheImage('Stages/hog/red/deadrocks2')
	precacheImage('characters/Hog')
	precacheImage('characters/tzenbf')
	precacheImage('characters/tzenbf-red')
	precacheImage('characters/scorched')
	precacheImage('characters/scorched_idk')
	precacheImage('xain_veins')
	addLuaScript('scripts/blast/script')


	addCharacterToList('bf-tzenhog', 'boyfriend') -- adding the characters to list
	addCharacterToList('bf-tzenhog2', 'boyfriend')
	addCharacterToList('Scorched', 'dad')
	addCharacterToList('Scorched2', 'dad')


	-- background shit
	makeLuaSprite('bg', 'Stages/hog/bg', -900, -190);
	setLuaSpriteScrollFactor('bg', 0.6, 0.6);
	scaleObject('bg', 1.2, 1.2);

	makeLuaSprite('motains', 'Stages/hog/motains', -800, -50);
	setLuaSpriteScrollFactor('motains', 1, 1);
	scaleObject('motains', 1.2, 1.2);

	makeAnimatedLuaSprite('HillsandHills', 'Stages/hog/HillsandHills', -500, 150);
	setLuaSpriteScrollFactor('HillsandHills', 0.7, 0.7);
	addAnimationByPrefix('HillsandHills', 'HillsandHills', 'DumbassMF', 14, true);
	scaleObject('HillsandHills', 1, 1);

	makeAnimatedLuaSprite('Waterfalls', 'Stages/hog/Waterfalls', -950, 150);
	setLuaSpriteScrollFactor('Waterfalls', 0.7, 0.7);
	addAnimationByPrefix('Waterfalls', 'Waterfalls', 'British', 14, true);
	scaleObject('Waterfalls', 0.9, 0.9);

	makeLuaSprite('trees', 'Stages/hog/trees', -570, -100);
	setLuaSpriteScrollFactor('trees', 0.8, 0.8);
	scaleObject('trees', 1, 1);
	
	makeLuaSprite('floor', 'Stages/hog/floor', -800, 700);
	setLuaSpriteScrollFactor('floor', 1, 1);
	scaleObject('floor', 1.2, 1.2);

	makeLuaSprite('rocks', 'Stages/hog/rocks', -680, 575);
	setLuaSpriteScrollFactor('rocks', 1, 1);
	scaleObject('rocks', 1, 1);
      ------- here are the sprites after the transition
	  makeLuaSprite('dead', 'Stages/hog/dead', -900, -190);
	  setLuaSpriteScrollFactor('dead', 0.6, 0.6);
	  scaleObject('dead', 1.2, 1.2);
  
	  makeLuaSprite('motainsdaead', 'Stages/hog/motainsdaead', -800, -50);
	  setLuaSpriteScrollFactor('motainsdaead', 1, 1);
	  scaleObject('motainsdaead', 1.2, 1.2);
  
	  makeAnimatedLuaSprite('DEADHills', 'Stages/hog/DEADHills', -500, 150);
	  setLuaSpriteScrollFactor('DEADHills', 0.7, 0.7);
	  addAnimationByPrefix('DEADHills', 'DEADHills', 'DumbassMF', 14, true);
	  scaleObject('DEADHills', 1, 1);
  
	  makeAnimatedLuaSprite('DEADWaterfalls', 'Stages/hog/DEADWaterfalls', -950, 150);
	  setLuaSpriteScrollFactor('DEADWaterfalls', 0.7, 0.7);
	  addAnimationByPrefix('DEADWaterfalls', 'DEADWaterfalls', 'British', 14, true);
	  scaleObject('DEADWaterfalls', 0.9, 0.9);
  
	  makeLuaSprite('deadtrees', 'Stages/hog/deadtrees', -570, -100);
	  setLuaSpriteScrollFactor('deadtrees', 0.8, 0.8);
	  scaleObject('deadtrees', 1, 1);
	  
	makeLuaSprite('DEADfloor', 'Stages/hog/DEADfloor', -800, 700);
	 setLuaSpriteScrollFactor('DEADfloor', 1, 1);
	 scaleObject('DEADfloor', 1.2, 1.2);
  
	makeLuaSprite('deadrocks', 'Stages/hog/deadrocks', -680, 575);
	setLuaSpriteScrollFactor('deadrocks', 1, 1);
	scaleObject('deadrocks', 1, 1);

	--------
   makeAnimatedLuaSprite('static','Stages/hog/red/staticBACKGROUND2',-700,-400)
   addAnimationByPrefix('static','dance','menuSTATICNEW instance ',24,true)
   objectPlayAnimation('static','dance',false)
   setScrollFactor('static', 1, 1);
   scaleObject('static', 1.8, 1.8);

   makeLuaSprite('dead2', 'Stages/hog/red/dead', -900, -190);
   setLuaSpriteScrollFactor('dead2', 0.6, 0.6);
   scaleObject('dead2', 1.2, 1.2);

   makeLuaSprite('motainsdaead2', 'Stages/hog/red/motainsdaeadred', -800, -50);
   setLuaSpriteScrollFactor('motainsdaead2', 1, 1);
   scaleObject('motainsdaead2', 1.2, 1.2);

   makeAnimatedLuaSprite('DEADHills2', 'Stages/hog/red/DEADHillsred', -500, 150);
   setLuaSpriteScrollFactor('DEADHills', 0.7, 0.7);
   addAnimationByPrefix('DEADHills', 'DEADHills', 'DumbassMF', 14, true);
   scaleObject('DEADHills2', 1, 1);

   makeAnimatedLuaSprite('DEADWaterfalls2', 'Stages/hog/red/DEADWaterfalls', -950, 150);
   setLuaSpriteScrollFactor('DEADWaterfalls2', 0.7, 0.7);
   addAnimationByPrefix('DEADWaterfalls2', 'DEADWaterfalls', 'British', 14, true);
   scaleObject('DEADWaterfalls2', 0.9, 0.9);

   makeLuaSprite('deadtrees2', 'Stages/hog/red/deadtreesred', -570, -100);
   setLuaSpriteScrollFactor('deadtrees2', 0.8, 0.8);
   scaleObject('deadtrees2', 1, 1);
   
 makeLuaSprite('DEADfloor2', 'Stages/hog/red/DEADfloorred', -800, 700);
  setLuaSpriteScrollFactor('DEADfloor2', 1, 1);
  scaleObject('DEADfloor2', 1.2, 1.2);

 makeLuaSprite('deadrocks2', 'Stages/hog/red/deadrocksred', -680, 575);
 setLuaSpriteScrollFactor('deadrocks2', 1, 1);
 scaleObject('deadrocks2', 1, 1);

    makeLuaSprite('thej', 'xain_veins', 0, 0)
    setObjectCamera('thej', 'other')
	--addLuaSprite('thej', true)

	addLuaSprite('bg', false);
	addLuaSprite('motains', false);
	addLuaSprite('Waterfalls', false);
	addLuaSprite('HillsandHills', false); -- sonic.exe games be like: "Own OC do not steal!!!!"
	addLuaSprite('trees', false);
	addLuaSprite('floor', false);
	addLuaSprite('rocks', true);
end



function onStepHit() -- NOO HE DEAD
	if curStep == 863 then
		triggerEvent('Change Character', '1', 'Scorched')
		removeLuaSprite('bg', true);
	    removeLuaSprite('motains', true);
	    removeLuaSprite('Waterfalls', true);
	    removeLuaSprite('HillsandHills', true);
	    removeLuaSprite('trees', true);
	    removeLuaSprite('floor', true);
	    removeLuaSprite('rocks', true);
		addLuaSprite('dead', false);
		addLuaSprite('motainsdaead', false);
		addLuaSprite('DEADWaterfalls', false);
		addLuaSprite('DEADHills', false);
		addLuaSprite('deadtrees', false);
		addLuaSprite('DEADfloor', false);
		addLuaSprite('deadrocks', true);
	end
	if curStep == 4160 then -- WOAH WHAT THE FUCK HE KILLED YOUR SCREEN!!!
		triggerEvent('Change Character', '1', 'Scorched2')
		triggerEvent('Change Character', 'BF', 'bf-tzenhog2')
		removeLuaSprite('dead', true);
		removeLuaSprite('motainsdaead', true);
		removeLuaSprite('DEADWaterfalls', true);
		removeLuaSprite('DEADHills', true);
		removeLuaSprite('deadtrees', true);
		removeLuaSprite('DEADfloor', true);
		removeLuaSprite('deadrocks', true);
		addLuaSprite('thej', true)
		addLuaSprite('static', false)
		addLuaSprite('dead2', false);
		addLuaSprite('motainsdaead2', false);
		addLuaSprite('DEADWaterfalls2', false);
		addLuaSprite('DEADHills2', false);
		addLuaSprite('deadtrees2', false);
		addLuaSprite('DEADfloor2', false);
		addLuaSprite('deadrocks2', true);
	end
end


----   i swear if this still has frame drops im gonna  ----

