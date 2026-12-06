--data/'song'/

function onCreate()
    --Sprites mods/characters
    setPropertyFromClass('GameOverSubstate', 'characterName', 'bf-dead')
    --Death sound mods/sounds
    setPropertyFromClass('GameOverSubstate', 'deathSoundName', 'shock')
    --Dead music mods/music
    setPropertyFromClass('GameOverSubstate', 'loopSoundName', 'the-pico-is-ded')
    --Retry sound mods/music
    setPropertyFromClass('GameOverSubstate', 'endSoundName', 'i-am-ded')
end