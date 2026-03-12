package mobile;

import flixel.FlxCamera;
import flixel.FlxG;
import flixel.group.FlxGroup;
import flixel.util.FlxDestroyUtil;
import mobile.MobilePad;
import mobile.Hitbox;
import mobile.JoyStick;
import flixel.FlxBasic;
import flixel.group.FlxGroup; //fuck you FlxGroup.

/**
 * A simple mobile manager for who doesn't want to create these manually
 * if you're making big projects or have a experience to how controls work, create the controls yourself
 */
class MobileControlManager extends FlxGroup {
	public var mobilePadCam:FlxCamera;
	public var mobilePad:MobilePad;
	public var joyStickCam:FlxCamera;
	public var joyStick:JoyStick;
	public var hitboxCam:FlxCamera;
	public var hitbox:Hitbox;

	public function new():Void
	{
		super();
		trace("MobileControlManager initialized.");
	}

	public function addMobilePad(DPad:String, Action:String):Void
	{
		if (mobilePad != null) removeMobilePad();
		mobilePad = new MobilePad(DPad, Action);
		add(mobilePad);
	}

	public function removeMobilePad():Void
	{
		if (mobilePad != null)
		{
			remove(mobilePad);
			mobilePad = FlxDestroyUtil.destroy(mobilePad);
		}

		if(mobilePadCam != null)
		{
			FlxG.cameras.remove(mobilePadCam);
			mobilePadCam = FlxDestroyUtil.destroy(mobilePadCam);
		}
	}

	public function addMobilePadCamera():Void
	{
		mobilePadCam = new FlxCamera();
		mobilePadCam.bgColor.alpha = 0;
		FlxG.cameras.add(mobilePadCam, false);
		mobilePad.cameras = [mobilePadCam];
	}

	public function addHitbox(Mode:String):Void
	{
		if (hitbox != null) removeHitbox();
		hitbox = new Hitbox(Mode);
		add(hitbox);
	}

	public function removeHitbox():Void
	{
		if (hitbox != null)
		{
			remove(hitbox);
			hitbox = FlxDestroyUtil.destroy(hitbox);
		}

		if(hitboxCam != null)
		{
			FlxG.cameras.remove(hitboxCam);
			hitboxCam = FlxDestroyUtil.destroy(hitboxCam);
		}
	}

	public function addHitboxCamera():Void
	{
		hitboxCam = new FlxCamera();
		hitboxCam.bgColor.alpha = 0;
		FlxG.cameras.add(hitboxCam, false);
		hitbox.cameras = [hitboxCam];
	}

	public function addJoyStick(x:Float = 0, y:Float = 0, ?graphic:String, ?onMove:Float->Float->Float->String->Void):Void
	{
		if (joyStick != null) removeJoyStick();
		joyStick = new JoyStick(x, y, graphic, onMove);
		add(joyStick);
	}

	public function removeJoyStick():Void
	{
		if (joyStick != null)
		{
			remove(joyStick);
			joyStick = FlxDestroyUtil.destroy(joyStick);
		}

		if(joyStickCam != null)
		{
			FlxG.cameras.remove(joyStickCam);
			joyStickCam = FlxDestroyUtil.destroy(joyStickCam);
		}
	}

	public function addJoyStickCamera():Void {
		joyStickCam = new FlxCamera();
		joyStickCam.bgColor.alpha = 0;
		FlxG.cameras.add(joyStickCam, false);
		joyStick.cameras = [joyStickCam];
	}

	override public function destroy():Void {
		super.destroy();
		removeMobilePad();
		removeHitbox();
		removeJoyStick();
	}
}
