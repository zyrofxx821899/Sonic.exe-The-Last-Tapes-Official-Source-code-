function onCreate()
    makeLuaSprite('cyclesSky','Stages/X//sky',-610,-0)
    addLuaSprite('cyclesSky')
    setProperty('cyclesSky.alpha',0.5)
    scaleObject('cyclesSky',0.5,0.5)
    setScrollFactor('cyclesSky',0.9,0.9)

    makeLuaSprite('cyclesMontain','Stages/X/hills1',-600,-0)
    scaleObject('cyclesMontain',0.55,0.55)
    addLuaSprite('cyclesMontain')
    setScrollFactor('cyclesMontain',0.95,0.95)

    makeLuaSprite('cyclesGround','Stages/X/floor',-530,10)
    scaleObject('cyclesGround',0.55,0.55)
    addLuaSprite('cyclesGround')

    makeAnimatedLuaSprite('cyclesNotKnux','Stages/X/NotKnuckles_Assets',100,50)
    addAnimationByPrefix('cyclesNotKnux','hands','Notknuckles',24,true)
    scaleObject('cyclesNotKnux',0.55,0.55)
    addLuaSprite('cyclesNotKnux')
    if not lowQuality then
        makeAnimatedLuaSprite('cyclesTree2','Stages/X/WeirdAssFlower_Assets',-450,220)
        addAnimationByPrefix('cyclesTree2','tree','flower',24,true)
        scaleObject('cyclesTree2',0.8,0.8)
        addLuaSprite('cyclesTree2')

        makeLuaSprite('cyclesPlant','Stages/X/smallflower',-735,-40)
        scaleObject('cyclesPlant',0.6,0.6)
        addLuaSprite('cyclesPlant')

        makeLuaSprite('cyclesPlant2','Stages/X/smallflower2',-735,-40)
        scaleObject('cyclesPlant2',0.6,0.6)
        addLuaSprite('cyclesPlant2')

        
        makeLuaSprite('cyclesTree1','Stages/X/tree',-550,-200)
        scaleObject('cyclesTree1',0.65,0.65)
        addLuaSprite('cyclesTree1')

        makeLuaSprite('black_vignette', 'black_vignette', 0, 0)
        setObjectCamera('black_vignette', 'other')
        addLuaSprite('black_vignette', true)
    end
end