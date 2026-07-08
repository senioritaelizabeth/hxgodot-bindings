/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Resource.DeepDuplicateMode") #end @:is_bitfield(false) extern enum Resource_DeepDuplicateMode {
	/**
		No subresources at all are duplicated. This is useful even in a deep duplication to have all the arrays and dictionaries duplicated but still pointing to the original resources.
	**/
	DEEP_DUPLICATE_NONE();
	/**
		Only subresources without a path or with a scene-local path will be duplicated.
	**/
	DEEP_DUPLICATE_INTERNAL();
	/**
		Every subresource found will be duplicated, even if it has a non-local path. In other words, even potentially big resources stored separately will be duplicated.
	**/
	DEEP_DUPLICATE_ALL();
}