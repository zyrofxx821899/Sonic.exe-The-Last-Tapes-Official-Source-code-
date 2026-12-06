package states;

import backend.TapesStorage;
import objects.TapesPrompt;

class IntroMenuState extends MusicBeatState
{
	public static var done:Bool = false;

	var ui:FlxTypedGroup<FlxSprite>;
	var phase:String = 'terminal';
	var prompt:TapesPrompt;
	var lineObjs:Array<FlxText> = [];
	var lineStrs:Array<String> = [
		'> THE_LAST_TAPES.EXE',
		'> READING TAPE ........ OK',
		'> CORRUPTED FILES: 666',
		'> WARNING: DISTURBING CONTENT'
	];
	var lineColors:Array<FlxColor> = [FlxColor.WHITE, FlxColor.WHITE, 0xFFFF1111, 0xFFFF1111];
	var typing:Bool = true;
	var moving:Bool = false;
	var tapText:FlxText;
	var tapReady:Bool = false;
	var pollT:Float = 0;
	var permShown:Bool = false;
	var t:Float = 0;

	override function create():Void
	{
		FlxG.mouse.visible = true;
		persistentUpdate = persistentDraw = true;

		add(solid(0, 0, FlxG.width, FlxG.height, 0xFF0A0A0A, 1));

		var noise:FlxSprite = new FlxSprite();
		noise.frames = Paths.getSparrowAtlas('menu/screenstatic');
		noise.animation.addByPrefix('loop', 'screenSTATIC', 24, true);
		noise.animation.play('loop');
		noise.setGraphicSize(FlxG.width, FlxG.height);
		noise.updateHitbox();
		noise.alpha = 0.3;
		add(noise);

		ui = new FlxTypedGroup<FlxSprite>();
		add(ui);

		#if mobile
		addVirtualPad(LEFT_RIGHT, A_B);
		#end

		super.create();

		TapesStorage.apply();
		if (TapesStorage.canRead()) buildTerminal();
		else buildStorage();
	}

	function solid(x:Float, y:Float, w:Float, h:Float, color:FlxColor, alpha:Float):FlxSprite
	{
		var s:FlxSprite = new FlxSprite(x, y).makeGraphic(Std.int(w), Std.int(h), color);
		s.alpha = alpha;
		return s;
	}

	function makeText(x:Float, y:Float, w:Float, str:String, size:Int, color:FlxColor, align:FlxTextAlign):FlxText
	{
		var tx:FlxText = new FlxText(x, y, w, str, size);
		tx.setFormat(Paths.font('gaslight.ttf'), size, color, align, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		tx.borderSize = 2;
		return tx;
	}

	function clearUI():Void
	{
		for (m in ui.members)
			if (m != null) m.destroy();
		ui.clear();
		lineObjs = [];
		tapText = null;
	}

	function buildStorage():Void
	{
		phase = 'storage';
		clearUI();
		ui.add(solid(0, 0, FlxG.width, 6, 0xFFFF1111, 1));
		ui.add(solid(0, FlxG.height - 6, FlxG.width, 6, 0xFFFF1111, 1));

		permShown = TapesStorage.hasPermission();
		var msg:String = permShown
			? 'TAPES NOT FOUND\n\nPut the mobile assets inside:\nDownload/' + TapesStorage.FOLDER + '/mods'
			: 'ACCESS TO FILES IS REQUIRED\n\nAllow "All files access" so the game can read the tapes.';

		ui.add(makeText(120, 170, 1040, msg, 32, FlxColor.WHITE, CENTER));
		tapText = makeText(120, 500, 1040, permShown ? 'TAP TO CONTINUE' : 'TAP TO ALLOW ACCESS', 30, 0xFFFF1111, CENTER);
		ui.add(tapText);
		ui.add(makeText(120, 560, 1040, 'BACK: CONTINUE WITHOUT TAPES', 22, 0xFFB4B4B4, CENTER));
		pollT = 0;
	}

	function buildTerminal():Void
	{
		phase = 'terminal';
		typing = true;
		clearUI();
		ui.add(solid(0, 0, FlxG.width, 6, 0xFFFF1111, 1));
		ui.add(solid(0, FlxG.height - 6, FlxG.width, 6, 0xFFFF1111, 1));

		for (i in 0...lineStrs.length)
		{
			var l:FlxText = makeText(120, 150 + i * 52, 1040, '', 30, lineColors[i], LEFT);
			lineObjs.push(l);
			ui.add(l);
		}
		typeLine(0);
	}

	function typeLine(i:Int):Void
	{
		if (!typing || phase != 'terminal') return;
		if (i >= lineStrs.length)
		{
			new FlxTimer().start(0.4, function(_:FlxTimer) showPrompt());
			return;
		}

		var obj:FlxText = lineObjs[i];
		var full:String = lineStrs[i];
		var n:Int = 0;
		new FlxTimer().start(0.025, function(tmr:FlxTimer)
		{
			if (!typing || phase != 'terminal') return;
			n++;
			obj.text = full.substr(0, n);
			if (n >= full.length) new FlxTimer().start(0.14, function(_:FlxTimer) typeLine(i + 1));
		}, full.length);
	}

	function skipTyping():Void
	{
		typing = false;
		for (i in 0...lineObjs.length)
			lineObjs[i].text = lineStrs[i];
		showPrompt();
	}

	function showPrompt():Void
	{
		if (prompt != null || phase != 'terminal') return;
		typing = false;
		prompt = new TapesPrompt('Are you sure you want to enter\nThe Sonic.exe: The Last Tapes?', 'YES', 'NO');
		prompt.onYes = function()
		{
			prompt = null;
			goWarning();
		};
		prompt.onNo = function()
		{
			prompt = null;
			moving = true;
			TapesLock.run(this);
		};
		add(prompt);
	}

	function goWarning():Void
	{
		phase = 'warning';
		clearUI();
		for (i in 0...16)
		{
			ui.add(solid(i * 80, 0, 40, 22, 0xFFFF1111, 1));
			ui.add(solid(i * 80 + 40, FlxG.height - 22, 40, 22, 0xFFFF1111, 1));
		}
		ui.add(solid(144, 134, 992, 452, 0xFF4B2A66, 1));
		ui.add(solid(150, 140, 980, 440, 0xFF0F0F0F, 0.96));
		ui.add(solid(190, 196, 170, 170, 0xFFFF1111, 1));
		ui.add(makeText(190, 188, 170, '!', 130, FlxColor.WHITE, CENTER));
		ui.add(makeText(390, 196, 700, 'EPILEPSY WARNING', 40, 0xFFFF1111, LEFT));
		ui.add(makeText(390, 262, 700, 'This mod contains flashing lights and intense visual effects that may affect people with photosensitive epilepsy. You can turn off the flashes in Options.', 26, FlxColor.WHITE, LEFT));
		tapText = makeText(150, 500, 980, 'TAP THE SCREEN TO CONTINUE', 28, 0xFFB4B4B4, CENTER);
		tapText.alpha = 0;
		ui.add(tapText);
		tapReady = false;
		new FlxTimer().start(1.4, function(_:FlxTimer) tapReady = true);
	}

	function goSplash():Void
	{
		phase = 'splash';
		clearUI();
		var a:FlxText = makeText(0, 400, FlxG.width, '', 44, FlxColor.WHITE, CENTER);
		var b:FlxText = makeText(0, 466, FlxG.width, '', 30, 0xFFFF1111, CENTER);
		ui.add(solid(380, 372, 520, 3, 0xFF4B2A66, 1));
		ui.add(a);
		ui.add(b);
		typeInto(a, 'THE LAST TAPES TEAM', 22, function()
		{
			new FlxTimer().start(0.25, function(_:FlxTimer) typeInto(b, 'PRESENTS', 14, null));
		});
		new FlxTimer().start(3.2, function(_:FlxTimer) finish());
	}

	function typeInto(obj:FlxText, full:String, cps:Float, cb:Void->Void):Void
	{
		var n:Int = 0;
		new FlxTimer().start(1 / cps, function(tmr:FlxTimer)
		{
			n++;
			obj.text = full.substr(0, n);
			if (n >= full.length && cb != null) cb();
		}, full.length);
	}

	function finish():Void
	{
		if (moving) return;
		moving = true;
		done = true;
		MusicBeatState.switchState(new MainMenuState());
	}

	override function update(elapsed:Float):Void
	{
		t += elapsed;

		if (phase == 'storage')
		{
			if (tapText != null) tapText.alpha = 0.55 + 0.45 * Math.sin(t * 4);

			pollT += elapsed;
			if (pollT >= 0.5)
			{
				pollT = 0;
				TapesStorage.apply();
				if (TapesStorage.canRead()) buildTerminal();
				else if (TapesStorage.hasPermission() != permShown) buildStorage();
			}

			if (phase == 'storage')
			{
				if (controls.BACK) buildTerminal();
				else if (FlxG.mouse.justPressed)
				{
					if (!TapesStorage.hasPermission()) TapesStorage.request();
					else buildTerminal();
				}
			}
		}
		else if (phase == 'terminal')
		{
			if (typing && prompt == null && FlxG.mouse.justPressed) skipTyping();
		}
		else if (phase == 'warning')
		{
			if (tapReady && tapText != null) tapText.alpha = 0.55 + 0.45 * Math.sin(t * 4);
			if (tapReady && (FlxG.mouse.justPressed || controls.ACCEPT)) goSplash();
		}
		else if (phase == 'splash')
		{
			if (!moving && (FlxG.mouse.justPressed || controls.ACCEPT)) finish();
		}

		super.update(elapsed);
	}
}