package objects;

import flixel.group.FlxSpriteGroup;

class TapesPrompt extends FlxSpriteGroup
{
	public static var open:Bool = false;

	public var onYes:Void->Void;
	public var onNo:Void->Void;

	var yesBox:FlxSprite;
	var noBox:FlxSprite;
	var sel:Int = 0;
	var down:Int = -1;
	var ready:Bool = false;
	var closed:Bool = false;

	public function new(question:String, yes:String, no:String)
	{
		super();
		open = true;

		var dim:FlxSprite = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
		dim.alpha = 0.7;
		add(dim);

		add(new FlxSprite(190, 190).makeGraphic(900, 340, 0xFF4B2A66));
		add(new FlxSprite(196, 196).makeGraphic(888, 328, 0xFF0F0F0F));
		add(new FlxSprite(196, 196).makeGraphic(10, 328, 0xFFFF1111));
		add(label(question, 230, 240, 820, 34));

		yesBox = new FlxSprite(300, 420).makeGraphic(280, 76, FlxColor.WHITE);
		noBox = new FlxSprite(700, 420).makeGraphic(280, 76, FlxColor.WHITE);
		add(yesBox);
		add(noBox);
		add(label(yes, 300, 436, 280, 36));
		add(label(no, 700, 436, 280, 36));
		paint();

		new FlxTimer().start(0.2, function(_:FlxTimer) ready = true);
	}

	function label(str:String, x:Float, y:Float, w:Float, size:Int):FlxText
	{
		var t:FlxText = new FlxText(x, y, w, str, size);
		t.setFormat(Paths.font('gaslight.ttf'), size, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		t.borderSize = 2;
		return t;
	}

	function paint():Void
	{
		yesBox.color = (sel == 0) ? 0xFFFF1111 : 0xFF3A2A44;
		noBox.color = (sel == 1) ? 0xFFFF1111 : 0xFF3A2A44;
	}

	function hit():Int
	{
		if (FlxG.mouse.overlaps(yesBox)) return 0;
		if (FlxG.mouse.overlaps(noBox)) return 1;
		return -1;
	}

	function choose(i:Int):Void
	{
		closed = true;
		open = false;
		if (i == 0) FlxG.sound.play(Paths.sound('confirmMenu'), 0.8);
		kill();
		if (i == 0)
		{
			if (onYes != null) onYes();
		}
		else if (onNo != null) onNo();
	}

	override function update(elapsed:Float):Void
	{
		super.update(elapsed);
		if (!ready || closed) return;

		var c:Controls = Controls.instance;

		if (c.UI_LEFT_P || c.UI_RIGHT_P)
		{
			sel = 1 - sel;
			paint();
			FlxG.sound.play(Paths.sound('scrollMenu'), 0.6);
		}

		if (c.ACCEPT)
		{
			choose(sel);
			return;
		}

		if (c.BACK)
		{
			choose(1);
			return;
		}

		if (FlxG.mouse.justPressed)
		{
			down = hit();
			if (down >= 0)
			{
				sel = down;
				paint();
			}
		}

		if (FlxG.mouse.justReleased)
		{
			var h:Int = hit();
			var d:Int = down;
			down = -1;
			if (d >= 0 && h == d) choose(h);
		}
	}

	override function destroy():Void
	{
		open = false;
		super.destroy();
	}
}