function onEvent(n,v1,v2)
	songPos = getSongPosition()
	
	if n == 'fadeBlackout' then
		if v1 == 'black' then
			doTweenAlpha('DIFFERENTBARNAME'..songPos,'camGame',0,v2,'sineinout')
		end
		
		if v1 == 'normal' then
			doTweenAlpha('DIFFERENTBARNAME'..songPos,'camGame',1,v2,'sineinout')
		end
		
	end
end