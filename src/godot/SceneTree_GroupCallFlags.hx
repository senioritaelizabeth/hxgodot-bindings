/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("SceneTree.GroupCallFlags") #end @:is_bitfield(false) extern enum SceneTree_GroupCallFlags {
	/**
		Call nodes within a group with no special behavior (default).
	**/
	GROUP_CALL_DEFAULT();
	/**
		Call nodes within a group in reverse tree hierarchy order (all nested children are called before their respective parent nodes).
	**/
	GROUP_CALL_REVERSE();
	/**
		Call nodes within a group at the end of the current frame (can be either process or physics frame), similar to [method Object.call_deferred].
	**/
	GROUP_CALL_DEFERRED();
	/**
		Call nodes within a group only once, even if the call is executed many times in the same frame. Must be combined with [constant GROUP_CALL_DEFERRED] to work.
		[b]Note:[/b] Different arguments are not taken into account. Therefore, when the same call is executed with different arguments, only the first call will be performed.
	**/
	GROUP_CALL_UNIQUE();
}