/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("AudioStreamInteractive.TransitionFromTime") #end @:is_bitfield(false) extern enum AudioStreamInteractive_TransitionFromTime {
	/**
		Start transition as soon as possible, don't wait for any specific time position.
	**/
	TRANSITION_FROM_TIME_IMMEDIATE();
	/**
		Transition when the clip playback position reaches the next beat.
	**/
	TRANSITION_FROM_TIME_NEXT_BEAT();
	/**
		Transition when the clip playback position reaches the next bar.
	**/
	TRANSITION_FROM_TIME_NEXT_BAR();
	/**
		Transition when the current clip finished playing.
	**/
	TRANSITION_FROM_TIME_END();
}