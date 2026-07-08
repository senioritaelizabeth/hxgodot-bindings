/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Node.DuplicateFlags") #end @:is_bitfield(false) extern enum Node_DuplicateFlags {
	/**
		Duplicate the node's signal connections that are connected with the [constant Object.CONNECT_PERSIST] flag.
	**/
	DUPLICATE_SIGNALS();
	/**
		Duplicate the node's groups.
	**/
	DUPLICATE_GROUPS();
	/**
		Duplicate the node's script (also overriding the duplicated children's scripts, if combined with [constant DUPLICATE_USE_INSTANTIATION]).
	**/
	DUPLICATE_SCRIPTS();
	/**
		Duplicate using [method PackedScene.instantiate]. If the node comes from a scene saved on disk, reuses [method PackedScene.instantiate] as the base for the duplicated node and its children.
	**/
	DUPLICATE_USE_INSTANTIATION();
	/**
		Duplicate also non-serializable variables (i.e. without [constant @GlobalScope.PROPERTY_USAGE_STORAGE]).
	**/
	DUPLICATE_INTERNAL_STATE();
	/**
		Duplicate using default flags. This constant is useful to add or remove a single flag.
		[codeblock]
		# Duplicate non-exported variables.
		var dupe = duplicate(DUPLICATE_DEFAULT | DUPLICATE_INTERNAL_STATE)
		[/codeblock]
	**/
	DUPLICATE_DEFAULT();
}