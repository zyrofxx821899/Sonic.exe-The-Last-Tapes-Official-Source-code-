function onCreatePost()
    precacheImage('Ctx')

precacheImage('ptx')

precacheImage('shadow')
precacheImage('tails')
precacheImage('knuckles')
precacheImage('eggman')
precacheImage('all')
precacheImage('jumpscare1')

precacheImage('bartop')
precacheImage('barbot')
end

function onCreate()

makeLuaSprite('CIELO', 'greenhill/Ctx', 0, -300)
addLuaSprite('CIELO', false)
setScrollFactor('CIELO', 0.9, 0.9);


makeLuaSprite('ptx', 'greenhill/ptx', -25, -110)
addLuaSprite('ptx', false)

makeLuaSprite('shadow', 'greenhill/shadow', -25, -110)
addLuaSprite('shadow', false)


makeLuaSprite('tails', 'greenhill/tails', 600, 1100)
addLuaSprite('tails', true)

makeLuaSprite('knuckles', 'greenhill/knuckles', 1500, 1100)
addLuaSprite('knuckles', true)

makeLuaSprite('eggman', 'greenhill/eggman', 600, 1100)
addLuaSprite('eggman', true)

makeLuaSprite('all', 'greenhill/all', 1500, 1100)
addLuaSprite('all', true)

makeLuaSprite('jumpscare1', 'greenhill/jumpscare1', -30, 0)
addLuaSprite('jumpscare1', true)
setObjectCamera('jumpscare1', 'hud');
scaleObject('jumpscare1', 1.2, 1.1)

makeLuaSprite('bartop', 'greenhill/bartop', 0, -150)
addLuaSprite('bartop', true)
setObjectCamera('bartop', 'hud');

makeLuaSprite('barbot', 'greenhill/barbot', 0, 150)
addLuaSprite('barbot', true)
setObjectCamera('barbot', 'hud');


doTweenAlpha('all', 'all', 0, 0.1, 'circInOut');
doTweenAlpha('tails', 'tails', 0, 0.1, 'circInOut');
doTweenAlpha('knuckles', 'knuckles', 0, 0.1, 'circInOut');
doTweenAlpha('eggman', 'eggman', 0, 0.1, 'circInOut');
doTweenAlpha('jumpscare1', 'jumpscare1', 0, 0.1, 'circInOut');

end
