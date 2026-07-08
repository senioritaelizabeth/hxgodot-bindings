/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("AudioStreamInteractive.AutoAdvanceMode") #end @:is_bitfield(false) extern enum AudioStreamInteractive_AutoAdvanceMode {
	/**
		Disable auto-advance (default).
	**/
	AUTO_ADVANCE_DISABLED();
	/**
		Enable auto-advance, a clip must be specified.
	**/
	AUTO_ADVANCE_ENABLED();
	/**
		Enable auto-advance, but instead of specifying a clip, the playback will return to hold (see [method add_transition]).
	**/
	AUTO_ADVANCE_RETURN_TO_HOLD();
}