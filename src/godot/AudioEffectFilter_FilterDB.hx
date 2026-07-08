/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("AudioEffectFilter.FilterDB") #end @:is_bitfield(false) extern enum AudioEffectFilter_FilterDB {
	/**
		Cutting off at 6dB per octave.
	**/
	FILTER_6DB();
	/**
		Cutting off at 12dB per octave.
	**/
	FILTER_12DB();
	/**
		Cutting off at 18dB per octave.
	**/
	FILTER_18DB();
	/**
		Cutting off at 24dB per octave.
	**/
	FILTER_24DB();
}