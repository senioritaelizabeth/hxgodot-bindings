/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Node.ProcessMode") #end @:is_bitfield(false) extern enum Node_ProcessMode {
	/**
		Inherits [member process_mode] from the node's parent. This is the default for any newly created node.
	**/
	PROCESS_MODE_INHERIT();
	/**
		Stops processing when [member SceneTree.paused] is [code]true[/code]. This is the inverse of [constant PROCESS_MODE_WHEN_PAUSED], and the default for the root node.
	**/
	PROCESS_MODE_PAUSABLE();
	/**
		Process [b]only[/b] when [member SceneTree.paused] is [code]true[/code]. This is the inverse of [constant PROCESS_MODE_PAUSABLE].
	**/
	PROCESS_MODE_WHEN_PAUSED();
	/**
		Always process. Keeps processing, ignoring [member SceneTree.paused]. This is the inverse of [constant PROCESS_MODE_DISABLED].
	**/
	PROCESS_MODE_ALWAYS();
	/**
		Never process. Completely disables processing, ignoring [member SceneTree.paused]. This is the inverse of [constant PROCESS_MODE_ALWAYS].
	**/
	PROCESS_MODE_DISABLED();
}