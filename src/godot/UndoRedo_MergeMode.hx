/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("UndoRedo.MergeMode") #end @:is_bitfield(false) extern enum UndoRedo_MergeMode {
	/**
		Makes "do"/"undo" operations stay in separate actions.
	**/
	MERGE_DISABLE();
	/**
		Merges this action with the previous one if they have the same name. Keeps only the first action's "undo" operations and the last action's "do" operations. Useful for sequential changes to a single value.
	**/
	MERGE_ENDS();
	/**
		Merges this action with the previous one if they have the same name.
	**/
	MERGE_ALL();
}