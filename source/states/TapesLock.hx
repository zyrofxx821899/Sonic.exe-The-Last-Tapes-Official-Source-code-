package states;

import flixel.FlxCamera;
import flixel.FlxState;

class TapesLock
{
	static var active:Bool = false;

	public static function quit():Void
	{
		#if sys
		Sys.exit(0);
		#else
		lime.system.System.exit(0);
		#end
	}

	public static function run(state:FlxState):Void
	{
		if (active) return;
		active = true;

		if (FlxG.sound.music != null) FlxG.sound.music.stop();

		var cam:FlxCamera = new FlxCamera();
		cam.bgColor.alpha = 0;
		FlxG.cameras.add(cam, false);

		var cover:FlxSprite = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
		cover.cameras = [cam];
		state.add(cover);

		var noise:FlxSprite = new FlxSprite();
		noise.frames = Paths.getSparrowAtlas('menu/screenstatic');
		noise.animation.addByPrefix('loop', 'screenSTATIC', 24, true);
		noise.animation.play('loop');
		noise.setGraphicSize(FlxG.width, FlxG.height);
		noise.updateHitbox();
		noise.alpha = 0.35;
		noise.cameras = [cam];
		state.add(noise);

		cam.flash(FlxColor.RED, 0.6);
		FlxG.sound.play(Paths.sound('welcomeMoment'), 1);

		popup(state, cam, 2.0, true);
		for (delay in [0.3, 0.8, 1.4, 2.0])
		{
			new FlxTimer().start(delay, function(_:FlxTimer)
			{
				cam.shake(0.01, 0.2);
				popup(state, cam, 1.0 + FlxG.random.float() * 0.8, false);
			});
		}

		new FlxTimer().start(4.5, function(_:FlxTimer) quit());
	}

	static function popup(state:FlxState, cam:FlxCamera, size:Float, center:Bool):Void
	{
		var p:FlxSprite = new FlxSprite();
		p.frames = Paths.getSparrowAtlas('menu/error_popups');
		p.animation.addByPrefix('idle', 'idle', 24, true);
		p.animation.play('idle');
		p.scale.set(size, size);
		p.updateHitbox();
		p.cameras = [cam];
		if (center) p.screenCenter();
		else p.setPosition(FlxG.random.int(-120, 640), FlxG.random.int(-80, 360));
		state.add(p);
	}
}