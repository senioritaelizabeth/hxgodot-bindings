/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("FlowContainer.LastWrapAlignmentMode") #end @:is_bitfield(false) extern enum FlowContainer_LastWrapAlignmentMode {
	/**
		The last partially filled row or column will wrap aligned to the previous row or column in accordance with [member alignment].
	**/
	LAST_WRAP_ALIGNMENT_INHERIT();
	/**
		The last partially filled row or column will wrap aligned to the beginning of the previous row or column.
	**/
	LAST_WRAP_ALIGNMENT_BEGIN();
	/**
		The last partially filled row or column will wrap aligned to the center of the previous row or column.
	**/
	LAST_WRAP_ALIGNMENT_CENTER();
	/**
		The last partially filled row or column will wrap aligned to the end of the previous row or column.
	**/
	LAST_WRAP_ALIGNMENT_END();
}