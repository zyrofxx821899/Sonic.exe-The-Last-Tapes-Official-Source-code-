package backend;

#if android
import extension.androidtools.Permissions;
import extension.androidtools.Settings;
import extension.androidtools.os.Build;
import extension.androidtools.os.Environment;
#end

class TapesStorage
{
	public static inline var FOLDER:String = '.THE-LAST-TAPES';

	public static function baseDir():String
	{
		return '/storage/emulated/0/Download/' + FOLDER + '/';
	}

	public static function hasPermission():Bool
	{
		#if android
		try
		{
			return Environment.isExternalStorageManager();
		}
		catch (e:Dynamic)
		{
			return false;
		}
		#else
		return true;
		#end
	}

	public static function canRead():Bool
	{
		#if android
		try
		{
			return FileSystem.exists(baseDir() + 'mods');
		}
		catch (e:Dynamic)
		{
			return false;
		}
		#else
		return true;
		#end
	}

	public static function request():Void
	{
		#if android
		try
		{
			if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R)
				Settings.requestSetting('MANAGE_APP_ALL_FILES_ACCESS_PERMISSION');
			else
				Permissions.requestPermissions(['READ_EXTERNAL_STORAGE', 'WRITE_EXTERNAL_STORAGE']);
		}
		catch (e:Dynamic) {}
		#end
	}

	public static function apply():Void
	{
		#if android
		if (canRead())
		{
			try
			{
				Sys.setCwd(baseDir());
			}
			catch (e:Dynamic) {}
		}
		#end
	}
}