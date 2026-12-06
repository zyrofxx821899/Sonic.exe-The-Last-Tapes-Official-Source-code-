boomspeed = 4
bam = 1
songEnded = false
function onEvent(n,v1,v2)

if n == "Cam Boom Speed" then

boomspeed = tonumber(v1)
bam = tonumber(v2)

end

end
function onBeatHit()

	if curBeat % boomspeed == 0 and not songEnded then
		triggerEvent("Add Camera Zoom",0.030*bam,0.012*bam)
		if getProperty('camGame.zoom') >= 1.75 then
			
			setProperty('camGame.zoom',getProperty('camGame.zoom')+1.085*bam);
			setProperty('camHUD.zoom',getProperty('camHUD.zoom')+0.01*bam);
		end
	end

end

function onEndSong()
songEnded = true
return Function_Continue;
end