package states;

import flixel.effects.FlxFlicker;
import options.OptionsState;
import objects.TapesPrompt;

typedef TapesEntry =
{
	var key:String;
	var name:String;
	var image:String;
	var basic:String;
	var white:String;
	var locked:Bool;
	var desc:String;
	@:optional var lockedAnim:String;
}

class MainMenuState extends MusicBeatState
{
	public static var psychEngineVersion:String = '1.0';
	public static var versionText:String = 'The Sonic.exe: The Last Tapes 1.1.5';
	public static var curSelected:Int = 2;

	static inline var BTN_X:Float = 44;
	static inline var BTN_Y0:Float = 34;
	static inline var BTN_PITCH:Float = 98;
	static inline var BTN_SCALE:Float = 1.15;
	static inline var SEL_DX:Float = 36;

	var items:Array<TapesEntry> = [
		{key: 'story_mode', name: 'Story Mode', image: 'menu/menu_story_mode', basic: 'story_mode basic', white: 'story_mode white', locked: true, desc: 'The full story.'},
		{key: 'encore', name: 'Encore', image: 'menu/menu_encore', basic: 'encore basic', white: 'encore white', locked: false, desc: 'The gala show: the grand encore.'},
		{key: 'freeplay', name: 'Freeplay', image: 'menu/menu_freeplay', basic: 'freeplay basic', white: 'freeplay white', locked: false, desc: 'Pick a song and play.'},
		{key: 'sound_test', name: 'Sound Test', image: 'menu/menu_sound_test', basic: 'sound_test basic', white: 'sound_test white', lockedAnim: 'sound_test locked', locked: true, desc: 'Listen to the music of the mod.'},
		{key: 'options', name: 'Options', image: 'menu/menu_options', basic: 'options basic', white: 'options white', locked: false, desc: 'Tape settings: graphics, visuals, gameplay and more.'},
		{key: 'extras', name: 'Extras', image: 'menu/menu_extras', basic: 'extras basic', white: 'extras white', locked: false, desc: 'Team credits.'}
	];

	var rows:Array<FlxSprite> = [];
	var marker:FlxSprite;
	var logo:FlxSprite;
	var infoTitle:FlxText;
	var chip:FlxText;
	var infoDesc:FlxText;
	var clock:FlxText;
	var recDot:FlxSprite;
	var recTxt:FlxText;
	var exitPrompt:TapesPrompt;

	var ready:Bool = false;
	var busy:Bool = false;
	var sealed:Bool = false;
	var t:Float = 0;
	var lastSec:Int = -1;
	var jitterIn:Float = 2;
	var pressedRow:Int = -1;
	var pressY:Float = 0;

	#if !mobile
	var exitBox:FlxSprite;
	var exitDown:Bool = false;
	#end

	override function create():Void
	{
		#if MODS_ALLOWED
		Mods.pushGlobalMods();
		#end
		Mods.loadTopMod();

		#if DISCORD_ALLOWED
		DiscordClient.changePresence("In the Menus", null);
		#end

		persistentUpdate = persistentDraw = true;
		FlxG.mouse.visible = true;

		if (curSelected < 0 || curSelected >= items.length) curSelected = 2;

		var bg:FlxSprite = new FlxSprite();
		bg.frames = Paths.getSparrowAtlas('menu/Main_Menu_Spritesheet_Animation');
		bg.animation.addByPrefix('loop', 'BG instance', ClientPrefs.data.lowQuality ? 12 : 24, true);
		bg.animation.play('loop');
		bg.antialiasing = ClientPrefs.data.antialiasing;
		add(bg);

		if (!ClientPrefs.data.lowQuality)
		{
			var noise:FlxSprite = new FlxSprite();
			noise.frames = Paths.getSparrowAtlas('menu/screenstatic');
			noise.animation.addByPrefix('loop', 'screenSTATIC', 24, true);
			noise.animation.play('loop');
			noise.setGraphicSize(FlxG.width, FlxG.height);
			noise.updateHitbox();
			noise.alpha = 0.1;
			add(noise);

			for (i in 0...7)
			{
				var a:Float = 0.5 * (1 - i / 7);
				add(solid(0, i * 9, FlxG.width, 9, FlxColor.BLACK, a));
				add(solid(0, FlxG.height - (i + 1) * 9, FlxG.width, 9, FlxColor.BLACK, a));
			}
		}

		logo = new FlxSprite().loadGraphic(Paths.image('menu/Logo'));
		logo.scale.set(0.2, 0.2);
		logo.updateHitbox();
		logo.antialiasing = ClientPrefs.data.antialiasing;
		logo.setPosition(985 - logo.width / 2, 250 - logo.height / 2);
		add(logo);

		add(solid(676, 470, 568, 150, 0xFF3A2A44, 1));
		add(solid(680, 474, 560, 142, 0xFF0C0C0C, 0.9));
		add(solid(680, 474, 8, 142, 0xFFFF1111, 1));
		infoTitle = text(706, 484, 330, '', 34, FlxColor.WHITE, LEFT);
		chip = text(1030, 492, 190, '', 20, 0xFFFF1111, RIGHT);
		infoDesc = text(706, 536, 510, '', 20, 0xFFB4B4B4, LEFT);
		add(infoTitle);
		add(chip);
		add(infoDesc);

		marker = solid(14, BTN_Y0 + 8 + curSelected * BTN_PITCH, 8, 72, 0xFFFF1111, 1);
		add(marker);

		for (i in 0...items.length)
		{
			var e:TapesEntry = items[i];
			var spr:FlxSprite = new FlxSprite(-760, BTN_Y0 + i * BTN_PITCH);
			spr.frames = Paths.getSparrowAtlas(e.image);
			spr.animation.addByPrefix('idle', e.basic, 24, true);
			spr.animation.addByPrefix('selected', e.white, 24, true);
			if (e.lockedAnim != null) spr.animation.addByPrefix('locked', e.lockedAnim, 24, true);
			spr.animation.play('idle');
			spr.scale.set(BTN_SCALE, BTN_SCALE);
			spr.updateHitbox();
			spr.antialiasing = ClientPrefs.data.antialiasing;
			rows.push(spr);
			add(spr);

			var target:Float = (i == curSelected) ? BTN_X + SEL_DX : BTN_X;
			FlxTween.tween(spr, {x: target}, 0.45, {ease: FlxEase.cubeOut, startDelay: i * 0.07});
		}

		add(solid(0, 624, FlxG.width, 4, 0xFF2A1A1A, 1));
		add(solid(0, 628, FlxG.width, 92, 0xFF0A0A0A, 1));

		var vx:Float = 40;
		var vw:Float = 640;
		#if mobile
		vx = 160;
		vw = 520;
		#end
		add(text(vx, 662, vw, versionText, 18, 0xFFB4B4B4, LEFT));

		recDot = solid(700, 658, 14, 14, 0xFFFF1111, 1);
		add(recDot);
		recTxt = text(722, 652, 80, 'REC', 24, 0xFFFF1111, LEFT);
		add(recTxt);
		clock = text(800, 652, 200, '00:00:00', 24, FlxColor.WHITE, LEFT);
		add(clock);

		#if !mobile
		exitBox = solid(1066, 640, 174, 60, 0xFF3A2A44, 1);
		add(exitBox);
		add(text(1066, 650, 174, 'EXIT', 26, FlxColor.WHITE, CENTER));
		#end

		select(curSelected, true);

		new FlxTimer().start(0.45 + items.length * 0.07, function(_:FlxTimer) ready = true);

		#if mobile
		addVirtualPad(UP_DOWN, A_B);
		#end

		super.create();
	}

	function solid(x:Float, y:Float, w:Float, h:Float, color:FlxColor, alpha:Float):FlxSprite
	{
		var s:FlxSprite = new FlxSprite(x, y).makeGraphic(Std.int(w), Std.int(h), color);
		s.alpha = alpha;
		return s;
	}

	function text(x:Float, y:Float, w:Float, str:String, size:Int, color:FlxColor, align:FlxTextAlign):FlxText
	{
		var tx:FlxText = new FlxText(x, y, w, str, size);
		tx.setFormat(Paths.font('gaslight.ttf'), size, color, align, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		tx.borderSize = 2;
		tx.scrollFactor.set();
		return tx;
	}

	function pad2(n:Int):String
	{
		return (n < 10) ? '0' + n : '' + n;
	}

	function timecode(s:Int):String
	{
		return pad2(Std.int(s / 3600)) + ':' + pad2(Std.int(s / 60) % 60) + ':' + pad2(s % 60);
	}

	function refreshInfo():Void
	{
		var e:TapesEntry = items[curSelected];
		infoTitle.text = e.name.toUpperCase();
		if (e.locked)
		{
			chip.text = 'LOCKED';
			chip.color = 0xFFFF1111;
			infoDesc.text = 'Coming soon in a future update.';
		}
		else
		{
			chip.text = 'AVAILABLE';
			chip.color = 0xFF55FF66;
			infoDesc.text = e.desc;
		}
	}

	function select(i:Int, silent:Bool = false):Void
	{
		curSelected = i;

		for (k in 0...items.length)
		{
			var e:TapesEntry = items[k];
			var spr:FlxSprite = rows[k];

			if (e.locked)
			{
				spr.animation.play(e.lockedAnim != null ? 'locked' : 'idle', true);
				spr.color = 0xFF707070;
			}
			else
			{
				spr.animation.play(k == i ? 'selected' : 'idle', true);
				spr.color = FlxColor.WHITE;
			}

			if (ready)
			{
				FlxTween.cancelTweensOf(spr, ['x']);
				FlxTween.tween(spr, {x: (k == i) ? BTN_X + SEL_DX : BTN_X}, 0.12, {ease: FlxEase.quadOut});
			}
		}

		var ty:Float = BTN_Y0 + 8 + i * BTN_PITCH;
		if (ready)
		{
			FlxTween.cancelTweensOf(marker, ['y']);
			FlxTween.tween(marker, {y: ty}, 0.12, {ease: FlxEase.quadOut});
		}
		else marker.y = ty;

		refreshInfo();
		if (!silent) FlxG.sound.play(Paths.sound('scrollMenu'), 0.6);
	}

	function shakeRow(spr:FlxSprite):Void
	{
		var x0:Float = BTN_X + SEL_DX;
		FlxTween.tween(spr, {x: x0 - 22}, 0.05, {onComplete: function(_:FlxTween)
		{
			FlxTween.tween(spr, {x: x0 + 16}, 0.07, {onComplete: function(_:FlxTween)
			{
				FlxTween.tween(spr, {x: x0}, 0.08, {ease: FlxEase.quadOut});
			}});
		}});
	}

	function jitter():Void
	{
		var spr:FlxSprite = rows[curSelected];
		var y0:Float = BTN_Y0 + curSelected * BTN_PITCH;
		spr.y = y0 + FlxG.random.int(-6, 6);
		new FlxTimer().start(0.04, function(_:FlxTimer) spr.y = y0 + FlxG.random.int(-4, 4));
		new FlxTimer().start(0.09, function(_:FlxTimer) spr.y = y0);
	}

	function activate(i:Int):Void
	{
		if (!ready || busy) return;
		var e:TapesEntry = items[i];
		select(i, true);

		if (e.locked)
		{
			FlxG.sound.play(Paths.sound('cancelMenu'), 0.8);
			shakeRow(rows[i]);
			if (ClientPrefs.data.flashing) FlxG.camera.flash(0x66FF0000, 0.25);
			return;
		}

		busy = true;
		FlxG.sound.play(Paths.sound('confirmMenu'));
		if (ClientPrefs.data.flashing) FlxG.camera.flash(0x66FF0000, 0.25);

		for (k in 0...rows.length)
			if (k != i) FlxTween.tween(rows[k], {alpha: 0}, 0.4, {ease: FlxEase.quadOut});

		FlxFlicker.flicker(rows[i], 0.8, 0.06, false, false, function(_:FlxFlicker)
		{
			go(e.key);
		});
	}

	function go(key:String):Void
	{
		switch (key)
		{
			case 'encore':
				MusicBeatState.switchState(new TapesFreeplayState(5));
			case 'freeplay':
				MusicBeatState.switchState(new TapesFreeplayState(0));
			case 'options':
				OptionsState.onPlayState = false;
				if (PlayState.SONG != null)
				{
					PlayState.SONG.arrowSkin = null;
					PlayState.SONG.splashSkin = null;
					PlayState.stageUI = 'normal';
				}
				MusicBeatState.switchState(new OptionsState());
			case 'extras':
				MusicBeatState.switchState(new CreditsState());
		}
	}

	function askExit():Void
	{
		busy = true;
		exitPrompt = new TapesPrompt('Do you want to leave\nThe Sonic.exe: The Last Tapes?', 'YES', 'NO');
		exitPrompt.onYes = function() TapesLock.quit();
		exitPrompt.onNo = function()
		{
			busy = false;
			exitPrompt = null;
		};
		add(exitPrompt);
	}

	function padTouched():Bool
	{
		#if mobile
		if (virtualPad != null)
			return virtualPad.buttonUp.pressed || virtualPad.buttonDown.pressed
				|| virtualPad.buttonA.pressed || virtualPad.buttonB.pressed
				|| virtualPad.buttonUp.justPressed || virtualPad.buttonDown.justPressed
				|| virtualPad.buttonA.justPressed || virtualPad.buttonB.justPressed;
		#end
		return false;
	}

	function rowAt(px:Float, py:Float):Int
	{
		if (px > 650) return -1;
		for (i in 0...items.length)
		{
			var top:Float = BTN_Y0 + i * BTN_PITCH - 4;
			if (py >= top && py < top + BTN_PITCH) return i;
		}
		return -1;
	}

	function keyInput():Void
	{
		if (controls.UI_UP_P) select(FlxMath.wrap(curSelected - 1, 0, items.length - 1));
		else if (controls.UI_DOWN_P) select(FlxMath.wrap(curSelected + 1, 0, items.length - 1));
		else if (controls.ACCEPT) activate(curSelected);
		else if (controls.BACK) askExit();
	}

	function touchInput():Void
	{
		if (padTouched())
		{
			pressedRow = -1;
			return;
		}

		var px:Float = FlxG.mouse.screenX;
		var py:Float = FlxG.mouse.screenY;

		if (FlxG.mouse.justPressed)
		{
			pressedRow = rowAt(px, py);
			pressY = py;
			if (pressedRow >= 0 && pressedRow != curSelected) select(pressedRow);

			#if !mobile
			exitDown = FlxG.mouse.overlaps(exitBox);
			#end
		}

		if (FlxG.mouse.justReleased)
		{
			if (pressedRow >= 0 && rowAt(px, py) == pressedRow && Math.abs(py - pressY) < 24)
				activate(pressedRow);
			pressedRow = -1;

			#if !mobile
			if (exitDown && FlxG.mouse.overlaps(exitBox)) askExit();
			exitDown = false;
			#end
		}
	}

	override function update(elapsed:Float):Void
	{
		if (FlxG.sound.music != null && FlxG.sound.music.volume < 0.8)
			FlxG.sound.music.volume = Math.min(FlxG.sound.music.volume + 0.5 * elapsed, 0.8);

		t += elapsed;
		var pulse:Float = 0.2 + 0.006 * Math.sin(t * 2);
		logo.scale.set(pulse, pulse);
		marker.alpha = 0.65 + 0.35 * Math.sin(t * 6);

		var blink:Bool = Std.int(t * 1.6) % 2 == 0;
		recDot.alpha = blink ? 1 : 0.15;
		recTxt.alpha = blink ? 1 : 0.3;

		var sec:Int = Std.int(t);
		if (sec != lastSec)
		{
			lastSec = sec;
			clock.text = timecode(sec);
		}

		if (!sealed && (FlxG.keys.justPressed.SEVEN || FlxG.keys.justPressed.NUMPADSEVEN))
		{
			sealed = true;
			busy = true;
			TapesLock.run(this);
		}

		if (ready && !busy && !TapesPrompt.open)
		{
			keyInput();
			touchInput();

			jitterIn -= elapsed;
			if (jitterIn <= 0)
			{
				jitterIn = 2.5 + FlxG.random.float() * 4;
				if (!ClientPrefs.data.lowQuality && ClientPrefs.data.flashing) jitter();
			}
		}

		super.update(elapsed);
	}

	override function destroy():Void
	{
		TapesPrompt.open = false;
		super.destroy();
	}
}
