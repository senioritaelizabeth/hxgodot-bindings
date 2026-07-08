/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Animation.UpdateMode") #end @:is_bitfield(false) extern enum Animation_UpdateMode {
	/**
		Update between keyframes and hold the value.
	**/
	UPDATE_CONTINUOUS();
	/**
		Update at the keyframes.
	**/
	UPDATE_DISCRETE();
	/**
		Same as [constant UPDATE_CONTINUOUS] but works as a flag to capture the value of the current object and perform interpolation in some methods. See also [method AnimationMixer.capture], [member AnimationPlayer.playback_auto_capture], and [method AnimationPlayer.play_with_capture].
	**/
	UPDATE_CAPTURE();
}