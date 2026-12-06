package backend;

typedef TapesSong =
{
	var name:String;
	var mod:String;
	var json:String;
	@:optional var folder:String;
	@:optional var diff:String;
	@:optional var color:Int;
}

class TapesSongs
{
	public static final categories:Array<String> = ['Sonic.exe', 'Rerun', 'Remix', 'Remake', '2026', 'Encore'];

	static function f(cat:String, name:String, mod:String, json:String, ?folder:String, ?diff:String):TapesSong
	{
		return {name: name, mod: 'Freeplay/' + cat + '/' + mod, json: json, folder: folder, diff: (diff == null) ? 'HARD' : diff, color: 0xFFFF1111};
	}

	static function e(name:String, folder:String, color:Int):TapesSong
	{
		return {name: name, mod: 'Encore', json: folder + '-hard', folder: folder, diff: 'HARD', color: color};
	}

	public static function list(cat:String):Array<TapesSong>
	{
		switch (cat)
		{
			case 'Sonic.exe':
				return [
					f(cat, '77 Rings', '77rings', '77-rings-hard', '77-rings'),
					f(cat, 'Endeavours', 'Endeavours', 'endeavours-hard', 'endeavours'),
					f(cat, 'Extricate Hex', 'extricate-hex', 'extricate-hex-hard', 'extricate-hex'),
					f(cat, 'Facade', 'facade', 'facade-hard', 'facade'),
					f(cat, 'Faker', 'FAKER V2', 'faker-hard', 'faker'),
					f(cat, 'Menacing', 'Lord', 'Menacing-hard', 'Menacing'),
					f(cat, 'Breaking Point', 'MAD AS SHIT', 'breaking-point-hard', 'breaking-point'),
					f(cat, 'Partner', 'partner', 'partner-hard', 'partner'),
					f(cat, 'Prey', 'prey', 'prey-hard', 'prey'),
					f(cat, 'Sharpy Showdown', 'sharpy-showdown-exetior', 'sharpy-showdown-hard', 'sharpy-showdown'),
					f(cat, 'Sonic One Shot', 'Sonic one shot', 's-hard', 's'),
					f(cat, 'I Am God', 'vs_REAL_sonicexe', 'i-am-god', 'i-am-god')
				];
			case 'Rerun':
				return [
					f(cat, 'Endless Rerun', 'endless-RERUN', 'endless-rerun-hard', 'endless-rerun'),
					f(cat, 'Third Party', 'third-party-v2', 'third-party-hard', 'third-party'),
					f(cat, 'Too Slow Rerun', 'Too Slow Rerun', 'Too_Slow_rerun'),
					f(cat, 'Twisted v4 Restored', 'Twisted V4 zVersion', 'twisted')
				];
			case 'Remix':
				return [
					f(cat, 'B3 Endless', 'B3 Endless', 'endless-hard', 'endless'),
					f(cat, 'B3 Infinite', 'B3 Infinite', 'fun-is-infinite-b3-hard', 'fun-is-infinite-b3'),
					f(cat, 'Confronting Yourself (FF Mix)', 'Confronting Yourself (FF Mix)', 'confronting-yourself-(ff-mix)', null, 'YOURSELF'),
					f(cat, "You Can't Run Ghostlab", 'You Cant Run Ghostlab', 'You_Cant_Run_ghostlab')
				];
			case 'Remake':
				return [
					f(cat, 'Extreme Zap', 'sonichu REMASTERED', 'extreme-zap-hard', 'extreme-zap'),
					f(cat, 'Shocker', 'sonichu REMASTERED', 'shocker-hard', 'shocker')
				];
			case '2026':
				return [
					f(cat, 'Chaos 2025', 'Chaos 2026 zPlayable', 'chaos-2025', 'chaos-2025')
				];
			case 'Encore':
				return [
					e('Too Slow Encore', 'too-slow-encore', 0xFF2A5BFF),
					e("You Can't Run Encore", 'you-cant-run-encore', 0xFFFF2A2A),
					e('Triple Trouble Encore', 'triple-trouble-encore', 0xFF9B30FF),
					e('B4cksl4sh Encore', 'b4cksl4sh-encore', 0xFF00D4C8),
					e('Cycles Encore', 'cycles-encore', 0xFF55FF66),
					e('Endless Encore', 'endless-encore', 0xFFFFD700),
					e('Execution Encore', 'execution-encore', 0xFFFF7A1A),
					e('Faker Encore', 'faker-encore', 0xFFFF55AA),
					e('Sunshine Encore', 'sunshine-encore', 0xFFFFE14A)
				];
		}
		return [];
	}
}