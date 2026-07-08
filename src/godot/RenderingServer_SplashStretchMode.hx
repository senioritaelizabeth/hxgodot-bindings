/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingServer.SplashStretchMode") #end @:is_bitfield(false) extern enum RenderingServer_SplashStretchMode {
	/**
		No stretching is applied.
	**/
	SPLASH_STRETCH_MODE_DISABLED();
	/**
		Stretches image to fullscreen while preserving aspect ratio.
	**/
	SPLASH_STRETCH_MODE_KEEP();
	/**
		Stretches the height of the image based on the width of the screen.
	**/
	SPLASH_STRETCH_MODE_KEEP_WIDTH();
	/**
		Stretches the width of the image based on the height of the screen.
	**/
	SPLASH_STRETCH_MODE_KEEP_HEIGHT();
	/**
		Stretches the image to cover the entire screen while preserving aspect ratio.
	**/
	SPLASH_STRETCH_MODE_COVER();
	/**
		Stretches the image to cover the entire screen but doesn't preserve aspect ratio.
	**/
	SPLASH_STRETCH_MODE_IGNORE();
}