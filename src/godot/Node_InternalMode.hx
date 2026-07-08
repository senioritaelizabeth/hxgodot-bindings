/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Node.InternalMode") #end @:is_bitfield(false) extern enum Node_InternalMode {
	/**
		The node will not be internal.
	**/
	INTERNAL_MODE_DISABLED();
	/**
		The node will be placed at the beginning of the parent's children, before any non-internal sibling.
	**/
	INTERNAL_MODE_FRONT();
	/**
		The node will be placed at the end of the parent's children, after any non-internal sibling.
	**/
	INTERNAL_MODE_BACK();
}