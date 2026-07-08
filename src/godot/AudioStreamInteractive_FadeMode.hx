/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("AudioStreamInteractive.FadeMode") #end @:is_bitfield(false) extern enum AudioStreamInteractive_FadeMode {
	/**
		Do not use fade for the transition. This is useful when transitioning from a clip-end to clip-beginning, and each clip has their begin/end.
	**/
	FADE_DISABLED();
	/**
		Use a fade-in in the next clip, let the current clip finish.
	**/
	FADE_IN();
	/**
		Use a fade-out in the current clip, the next clip will start by itself.
	**/
	FADE_OUT();
	/**
		Use a cross-fade between clips.
	**/
	FADE_CROSS();
	/**
		Use automatic fade logic depending on the transition from/to. It is recommended to use this by default.
	**/
	FADE_AUTOMATIC();
}