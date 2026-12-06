function onEvent(n,v1,v2)


	if n == 'negro' then

           makeLuaSprite('negro', 'prey/bla', 0, 0)
           scaleObject('negro', 3.0, 3.0);
           setObjectCamera('negro', 'other')
           addLuaSprite('negro', 'true')

	end



end