/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("AudioStreamGenerator.AudioStreamGeneratorMixRate") #end @:is_bitfield(false) extern enum AudioStreamGenerator_AudioStreamGeneratorMixRate {
	/**
		Current [AudioServer] output mixing rate.
	**/
	MIX_RATE_OUTPUT();
	/**
		Current [AudioServer] input mixing rate.
	**/
	MIX_RATE_INPUT();
	/**
		Custom mixing rate, specified by [member mix_rate].
	**/
	MIX_RATE_CUSTOM();
	/**
		Maximum value for the mixing rate mode enum.
	**/
	MIX_RATE_MAX();
}