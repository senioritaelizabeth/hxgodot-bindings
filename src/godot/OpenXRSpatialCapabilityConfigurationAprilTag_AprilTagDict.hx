/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRSpatialCapabilityConfigurationAprilTag.AprilTagDict") #end @:is_bitfield(false) extern enum OpenXRSpatialCapabilityConfigurationAprilTag_AprilTagDict {
	/**
		4 by 4 bits, minimum Hamming distance between any two codes = 5, 30 codes.
	**/
	APRIL_TAG_DICT_16H5();
	/**
		5 by 5 bits, minimum Hamming distance between any two codes = 9, 35 codes.
	**/
	APRIL_TAG_DICT_25H9();
	/**
		 6 by 6 bits, minimum Hamming distance between any two codes = 10, 2320 codes.
	**/
	APRIL_TAG_DICT_36H10();
	/**
		6 by 6 bits, minimum Hamming distance between any two codes = 11, 587 codes.
	**/
	APRIL_TAG_DICT_36H11();
}