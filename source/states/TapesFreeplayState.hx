package states;

import backend.Song;
import backend.TapesSongs;
import flixel.math.FlxMath;
import objects.TapesPrompt;

class TapesFreeplayState extends MusicBeatState
{
	public static var curCat:Int = 0;
	static var lastSel:Array<Int> = [0, 0, 0, 0, 0, 0];

	static inline var LIST_X:Float = 40;
	static inline var LIST_Y:Float = 150;
	static inline var LIST_H:Float = 460;
	static inline var CARD_W:Float = 580;
	static inline var CARD_H:Float = 64;
	static inline var CARD_PITCH:Float = 72;

	var songs:Array<TapesSong> = [];
	var curSel:Int = 0;
	var cards:FlxTypedGroup<FlxSprite>;
	var cardBoxes:Array<FlxSprite> = [];
	var cardTexts:Array<FlxText> = [];
	var tabBoxes:Array<FlxSprite> = [];
	var tabTexts:Array<FlxText> = [];

	var infoName:FlxText;
	var infoMod:FlxText;
	var chipDiff:FlxText;
	var chipState:FlxText;
	var infoMsg:FlxText;
	var playBox:FlxSprite;
	var playTxt:FlxText;
	var accent:FlxSprite;

	var scrollY:Float = 0;
	var targetScroll:Float = 0;
	var dragging:Bool = false;
	var dragMoved:Bool = false;
	var dragStartY:Float = 0;
	var scrollStart:Float = 0;
	var pressCard:Int = -1;
	var pressTab:Int = -1;
	var pressPlay:Bool = false;
	var busy:Bool = false;
	var t:Float = 0;

	#if !mobile
	var backBox:FlxSprite;
	var backDown:Bool = false;
	#end

	public function new(cat:Int = -1)
	{
		super();
		if (cat >= 0 && cat < TapesSongs.categories.length) curCat = cat;
	}

	override function create():Void
	{
		#if MODS_ALLOWED
		Mods.pushGlobalMods();
		#end
		Mods.loadTopMod();

		#if DISCORD_ALLOWED
		DiscordClient.changePresence("In the Menus", null);
		#end

		persistentUpdate = true;
		FlxG.mouse.visible = true;

		if (FlxG.sound.music == null) FlxG.sound.playMusic(Paths.music('freakyMenu'), 0.8);

		var bg:FlxSprite = new FlxSprite();
		bg.frames = Paths.getSparrowAtlas('menu/Main_Menu_Spritesheet_Animation');
		bg.animation.addByPrefix('loop', 'BG instance', ClientPrefs.data.lowQuality ? 12 : 24, true);
		bg.animation.play('loop');
		bg.antialiasing = ClientPrefs.data.antialiasing;
		add(bg);
		add(solid(0, 0, FlxG.width, FlxG.height, 0xFF000000, 0.55));

		add(text(40, 18, 600, 'FREEPLAY', 44, FlxColor.WHITE, LEFT));

		for (i in 0...TapesSongs.categories.length)
		{
			var box:FlxSprite = solid(40 + i * 198, 90, 186, 44, 0xFFFFFFFF, 1);
			var tx:FlxText = text(40 + i * 198, 99, 186, TapesSongs.categories[i], 22, FlxColor.WHITE, CENTER);
			tabBoxes.push(box);
			tabTexts.push(tx);
			add(box);
			add(tx);
		}

		cards = new FlxTypedGroup<FlxSprite>();
		add(cards);

		add(solid(676, 150, 568, 460, 0xFF3A2A44, 1));
		add(solid(680, 154, 560, 452, 0xFF0C0C0C, 0.92));
		accent = solid(680, 154, 8, 452, 0xFFFF1111, 1);
		add(accent);

		infoName = text(710, 176, 510, '', 40, FlxColor.WHITE, LEFT);
		infoMod = text(710, 270, 510, '', 20, 0xFFB4B4B4, LEFT);
		chipDiff = text(710, 320, 220, '', 24, 0xFFFF1111, LEFT);
		chipState = text(930, 320, 290, '', 24, FlxColor.WHITE, RIGHT);
		infoMsg = text(710, 380, 510, '', 18, 0xFFB4B4B4, LEFT);
		add(infoName);
		add(infoMod);
		add(chipDiff);
		add(chipState);
		add(infoMsg);

		playBox = solid(760, 510, 400, 70, 0xFFFF1111, 1);
		playTxt = text(760, 524, 400, 'PLAY', 36, FlxColor.WHITE, CENTER);
		add(playBox);
		add(playTxt);

		add(solid(0, 624, FlxG.width, 96, 0xFF0A0A0A, 1));
		var vx:Float = 40;
		#if mobile
		vx = 160;
		#end
		add(text(vx, 662, 640, MainMenuState.versionText, 18, 0xFFB4B4B4, LEFT));

		#if !mobile
		backBox = solid(1066, 640, 174, 60, 0xFF3A2A44, 1);
		add(backBox);
		add(text(1066, 650, 174, 'BACK', 26, FlxColor.WHITE, CENTER));
		#end

		#if mobile
		addVirtualPad(LEFT_FULL, A_B);
		#end

		super.create();
		setCat(curCat);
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

	function maxScroll():Float
	{
		return Math.max(0, songs.length * CARD_PITCH - LIST_H);
	}

	function setCat(i:Int, silent:Bool = true):Void
	{
		curCat = i;
		songs = TapesSongs.list(TapesSongs.categories[i]);
		curSel = Std.int(FlxMath.bound(lastSel[i], 0, Math.max(0, songs.length - 1)));

		for (k in 0...tabBoxes.length)
		{
			tabBoxes[k].color = (k == i) ? 0xFFFF1111 : 0xFF3A2A44;
			tabBoxes[k].alpha = (k == i) ? 1 : 0.85;
		}

		for (m in cards.members)
			if (m != null) m.destroy();
		cards.clear();
		cardBoxes = [];
		cardTexts = [];

		for (k in 0...songs.length)
		{
			var box:FlxSprite = solid(LIST_X, LIST_Y + k * CARD_PITCH, CARD_W, CARD_H, 0xFFFFFFFF, 1);
			var tx:FlxText = text(LIST_X + 20, LIST_Y + k * CARD_PITCH + 16, CARD_W - 40, songs[k].name, 28, FlxColor.WHITE, LEFT);
			cardBoxes.push(box);
			cardTexts.push(tx);
			cards.add(box);
			cards.add(tx);
		}

		scrollY = 0;
		targetScroll = 0;
		ensureVisible();
		scrollY = targetScroll;
		refreshInfo();
		layoutCards();
		if (!silent) FlxG.sound.play(Paths.sound('scrollMenu'), 0.6);
	}

	function select(i:Int, silent:Bool = false):Void
	{
		if (songs.length == 0) return;
		curSel = i;
		lastSel[curCat] = i;
		ensureVisible();
		refreshInfo();
		if (!silent) FlxG.sound.play(Paths.sound('scrollMenu'), 0.6);
	}

	function ensureVisible():Void
	{
		var top:Float = curSel * CARD_PITCH;
		if (top + targetScroll < 0) targetScroll = -top;
		if (top + CARD_H + targetScroll > LIST_H) targetScroll = LIST_H - top - CARD_H;
		targetScroll = FlxMath.bound(targetScroll, -maxScroll(), 0);
	}

	function layoutCards():Void
	{
		for (i in 0...songs.length)
		{
			var y:Float = LIST_Y + i * CARD_PITCH + scrollY;
			var vis:Bool = y >= LIST_Y - 4 && y + CARD_H <= LIST_Y + LIST_H + 4;
			var sel:Bool = (i == curSel);
			var b:FlxSprite = cardBoxes[i];
			var tx:FlxText = cardTexts[i];
			b.visible = vis;
			tx.visible = vis;
			b.y = y;
			tx.y = y + 16;
			b.x = LIST_X + (sel ? 24 : 0);
			tx.x = b.x + 20;
			b.color = sel ? songs[i].color : 0xFF2A1A33;
			b.alpha = sel ? 1 : 0.9;
		}
	}

	function chartPath(s:TapesSong):String
	{
		var prev:String = Mods.currentModDirectory;
		Mods.currentModDirectory = s.mod;
		var fo:String = Paths.formatToSongPath(s.folder != null ? s.folder : s.json);
		var fi:String = Paths.formatToSongPath(s.json);
		var p:String = Paths.modsJson(fo + '/' + fi);
		Mods.currentModDirectory = prev;
		return p;
	}

	function chartExists(s:TapesSong):Bool
	{
		try
		{
			return FileSystem.exists(chartPath(s));
		}
		catch (e:Dynamic)
		{
			return false;
		}
	}

	function refreshInfo():Void
	{
		if (songs.length == 0)
		{
			infoName.text = 'NO TAPES';
			infoMod.text = '';
			chipDiff.text = '';
			chipState.text = '';
			infoMsg.text = '';
			return;
		}

		var s:TapesSong = songs[curSel];
		var parts:Array<String> = s.mod.split('/');
		infoName.text = s.name.toUpperCase();
		infoMod.text = parts[parts.length - 1];
		chipDiff.text = s.diff;
		accent.color = s.color;
		playBox.color = s.color;

		if (chartExists(s))
		{
			chipState.text = 'READY';
			chipState.color = 0xFF55FF66;
			infoMsg.text = '';
		}
		else
		{
			chipState.text = 'EMPTY TAPE';
			chipState.color = 0xFFFF1111;
			infoMsg.text = 'Missing: ' + chartPath(s);
		}
	}

	function play():Void
	{
		if (busy || songs.length == 0) return;
		var s:TapesSong = songs[curSel];

		if (!chartExists(s))
		{
			FlxG.sound.play(Paths.sound('cancelMenu'), 0.8);
			return;
		}

		busy = true;
		FlxG.sound.play(Paths.sound('confirmMenu'));
		if (ClientPrefs.data.flashing) FlxG.camera.flash(0x66FF0000, 0.3);

		new FlxTimer().start(0.5, function(_:FlxTimer) launch(s));
	}

	function launch(s:TapesSong):Void
	{
		Mods.currentModDirectory = s.mod;

		try
		{
			Song.loadFromJson(s.json, s.folder != null ? s.folder : s.json);
		}
		catch (e:haxe.Exception)
		{
			Mods.loadTopMod();
			busy = false;
			FlxG.sound.play(Paths.sound('cancelMenu'), 0.8);
			chipState.text = 'ERROR';
			chipState.color = 0xFFFF1111;
			infoMsg.text = e.message;
			return;
		}

		PlayState.isStoryMode = false;
		Difficulty.resetList();
		PlayState.storyDifficulty = 1;

		if (FlxG.sound.music != null) FlxG.sound.music.stop();

		LoadingState.prepareToSong();
		LoadingState.loadAndSwitchState(new PlayState());
	}

	function back():Void
	{
		if (busy) return;
		busy = true;
		FlxG.sound.play(Paths.sound('cancelMenu'));
		MusicBeatState.switchState(new MainMenuState());
	}

	function padTouched():Bool
	{
		#if mobile
		if (virtualPad != null)
			return virtualPad.buttonUp.pressed || virtualPad.buttonDown.pressed
				|| virtualPad.buttonLeft.pressed || virtualPad.buttonRight.pressed
				|| virtualPad.buttonA.pressed || virtualPad.buttonB.pressed
				|| virtualPad.buttonUp.justPressed || virtualPad.buttonDown.justPressed
				|| virtualPad.buttonLeft.justPressed || virtualPad.buttonRight.justPressed
				|| virtualPad.buttonA.justPressed || virtualPad.buttonB.justPressed;
		#end
		return false;
	}

	function inList(px:Float, py:Float):Bool
	{
		return px >= LIST_X && px <= LIST_X + CARD_W + 30 && py >= LIST_Y && py <= LIST_Y + LIST_H;
	}

	function cardAt(px:Float, py:Float):Int
	{
		if (!inList(px, py)) return -1;
		var rel:Float = py - LIST_Y - scrollY;
		var i:Int = Std.int(rel / CARD_PITCH);
		if (i < 0 || i >= songs.length) return -1;
		if (rel - i * CARD_PITCH > CARD_H) return -1;
		return i;
	}

	function tabAt(px:Float, py:Float):Int
	{
		if (py < 90 || py > 134) return -1;
		for (i in 0...tabBoxes.length)
		{
			var x:Float = 40 + i * 198;
			if (px >= x && px <= x + 186) return i;
		}
		return -1;
	}

	function inPlay(px:Float, py:Float):Bool
	{
		return px >= 760 && px <= 1160 && py >= 510 && py <= 580;
	}

	function keyInput():Void
	{
		if (songs.length > 0 && controls.UI_UP_P) select(FlxMath.wrap(curSel - 1, 0, songs.length - 1));
		else if (songs.length > 0 && controls.UI_DOWN_P) select(FlxMath.wrap(curSel + 1, 0, songs.length - 1));
		else if (controls.UI_LEFT_P) setCat(FlxMath.wrap(curCat - 1, 0, TapesSongs.categories.length - 1), false);
		else if (controls.UI_RIGHT_P) setCat(FlxMath.wrap(curCat + 1, 0, TapesSongs.categories.length - 1), false);
		else if (controls.ACCEPT) play();
		else if (controls.BACK) back();

		if (FlxG.mouse.wheel != 0 && songs.length > 0)
			select(Std.int(FlxMath.bound(curSel - FlxG.mouse.wheel, 0, songs.length - 1)));
	}

	function touchInput(elapsed:Float):Void
	{
		if (padTouched())
		{
			dragging = false;
			pressCard = -1;
			pressTab = -1;
			pressPlay = false;
			return;
		}

		var px:Float = FlxG.mouse.screenX;
		var py:Float = FlxG.mouse.screenY;

		if (FlxG.mouse.justPressed)
		{
			pressTab = tabAt(px, py);
			pressPlay = inPlay(px, py);
			pressCard = cardAt(px, py);
			dragging = inList(px, py);
			dragMoved = false;
			dragStartY = py;
			scrollStart = scrollY;

			#if !mobile
			backDown = FlxG.mouse.overlaps(backBox);
			#end
		}

		if (FlxG.mouse.pressed && dragging)
		{
			var d:Float = py - dragStartY;
			if (Math.abs(d) > 20) dragMoved = true;
			if (dragMoved)
			{
				scrollY = FlxMath.bound(scrollStart + d, -maxScroll(), 0);
				targetScroll = scrollY;
			}
		}

		if (FlxG.mouse.justReleased)
		{
			if (!dragMoved)
			{
				if (pressTab >= 0 && tabAt(px, py) == pressTab && pressTab != curCat) setCat(pressTab, false);
				else if (pressPlay && inPlay(px, py)) play();
				else if (pressCard >= 0 && cardAt(px, py) == pressCard)
				{
					if (pressCard == curSel) play();
					else select(pressCard);
				}
			}

			#if !mobile
			if (backDown && FlxG.mouse.overlaps(backBox)) back();
			backDown = false;
			#end

			dragging = false;
			dragMoved = false;
			pressCard = -1;
			pressTab = -1;
			pressPlay = false;
		}
	}

	override function update(elapsed:Float):Void
	{
		t += elapsed;

		if (!busy && !TapesPrompt.open)
		{
			keyInput();
			touchInput(elapsed);
		}

		if (!dragMoved) scrollY += (targetScroll - scrollY) * Math.min(1, elapsed * 14);
		layoutCards();

		playBox.alpha = 0.85 + 0.15 * Math.sin(t * 5);

		super.update(elapsed);
	}
}