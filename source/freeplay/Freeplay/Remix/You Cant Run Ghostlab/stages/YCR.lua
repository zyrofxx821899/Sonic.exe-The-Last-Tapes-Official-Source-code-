function onCreatePost()
    precacheImage('brim')
precacheImage('ice cap floor')
precacheImage('ice cap floor')
precacheImage('ice cap bg')
precacheImage('scrapbrainfloor2')
precacheImage('scrapbrainfloor1')
precacheImage('shaderscrapbrain')
precacheImage('shaderscrapbrain2')
precacheImage('scrapbrain')
precacheImage('static')

precacheImage('3')

precacheImage('2')

precacheImage('1')

precacheImage('go')

precacheImage('Phase3Static')

precacheImage('pixelNotes')



precacheImage('bg')

precacheImage('grass')


precacheImage('encoreBFRTX')
precacheImage('ycr_boyfriend_sprite_sheet')
precacheImage('Sonic_EXE_Pixel')
precacheImage('ycr_sonic_sheet')
precacheImage('YCR_EncoreRTX')


end


function onCreate()

makeLuaSprite('bg', 'YCR/bg', 0, 0)
addLuaSprite('bg', false)
scaleObject('bg', 1, 1)
setScrollFactor('bg', 0.9, 0.9);

makeLuaSprite('brim', 'YCR/brimRTX', 0, 0)
addLuaSprite('brim', false)
scaleObject('brim', 1, 1)


makeLuaSprite('grass', 'YCR/grassRTX', 0, 0)
addLuaSprite('grass', false)
scaleObject('grass', 1, 1)

makeLuaSprite('scrapbrain', 'YCR/scrapbrain', -100, 0)
addLuaSprite('scrapbrain', false)
scaleObject('scrapbrain', 1, 1)
setScrollFactor('scrapbrain', 0.9, 0.9);

makeLuaSprite('shaderscrapbrain', 'YCR/shaderscrapbrain', -100, 0)
addLuaSprite('shaderscrapbrain', false)
scaleObject('shaderscrapbrain', 1, 1)
setScrollFactor('shaderscrapbrain', 0.9, 0.9);

makeLuaSprite('shaderscrapbrain2', 'YCR/shaderscrapbrain2', -100, 0)
addLuaSprite('shaderscrapbrain2', false)
scaleObject('shaderscrapbrain2', 1, 1)
setScrollFactor('shaderscrapbrain2', 0.9, 0.9);

makeLuaSprite('scrapbrainfloor2', 'YCR/scrapbrainfloorRTX', -50, -200)
addLuaSprite('scrapbrainfloor2', false)
scaleObject('scrapbrainfloor2', 1, 1.1)


makeLuaSprite('scrapbrainfloor1', 'YCR/scrapbrainfloorRTX', -50, -280)
addLuaSprite('scrapbrainfloor1', false)
scaleObject('scrapbrainfloor1', 1, 1.1)


makeLuaSprite('ice cap bg', 'YCR/ice cap bg', -50, 0)
addLuaSprite('ice cap bg', false)
scaleObject('ice cap bg', 2.2, 2.2)
setScrollFactor('ice cap bg', 0.9, 0.9);
setProperty('ice cap bg.antialiasing', false);

makeLuaSprite('ice cap floor', 'YCR/ice cap floor', 0, 0)
addLuaSprite('ice cap floor', false)
scaleObject('ice cap floor', 2.2, 2.2)
setProperty('ice cap floor.antialiasing', false);

setProperty('scrapbrain.visible',false)
setProperty('shaderscrapbrain2.visible',false)
setProperty('shaderscrapbrain.visible',false)
setProperty('scrapbrainfloor1.visible',false)
setProperty('scrapbrainfloor2.visible',false)
setProperty('ice cap bg.visible',false)
setProperty('ice cap floor.visible',false)
setProperty('brim.visible',false)


end
