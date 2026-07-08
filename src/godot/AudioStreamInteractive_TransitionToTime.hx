/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("AudioStreamInteractive.TransitionToTime") #end @:is_bitfield(false) extern enum AudioStreamInteractive_TransitionToTime {
	/**
		Transition to the same position in the destination clip. This is useful when both clips have exactly the same length and the music should fade between them.
	**/
	TRANSITION_TO_TIME_SAME_POSITION();
	/**
		Transition to the start of the destination clip.
	**/
	TRANSITION_TO_TIME_START();
	/**
		Transition to the last played position in the destination clip, if there was a previous transition from that clip. Otherwise, plays from the start of the destination clip.
	**/
	TRANSITION_TO_TIME_PREVIOUS_POSITION();
}