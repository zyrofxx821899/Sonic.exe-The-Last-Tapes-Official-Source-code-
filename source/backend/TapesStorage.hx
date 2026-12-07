package backend;

#if android
import android.Permissions;
import sys.FileSystem;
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
			FileSystem.readDirectory('/storage/emulated/0/Download');
			return true;
		}
		catch (e:Dynamic)
		{
			return false;
		}
		#else
		return true;
		#end
	}

	public static function ensure():Void
	{
		#if android
		try
		{
			if (!FileSystem.exists(baseDir())) FileSystem.createDirectory(baseDir());
			if (!FileSystem.exists(baseDir() + 'mods')) FileSystem.createDirectory(baseDir() + 'mods');
		}
		catch (e:Dynamic) {}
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
			Permissions.requestPermissions([Permissions.READ_EXTERNAL_STORAGE, Permissions.WRITE_EXTERNAL_STORAGE]);
		}
		catch (e:Dynamic) {}
		#end
	}

	public static function apply():Void
	{
		#if android
		if (hasPermission()) ensure();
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
