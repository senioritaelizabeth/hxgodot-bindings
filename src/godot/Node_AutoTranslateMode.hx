/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Node.AutoTranslateMode") #end @:is_bitfield(false) extern enum Node_AutoTranslateMode {
	/**
		Inherits [member auto_translate_mode] from the node's parent. This is the default for any newly created node.
	**/
	AUTO_TRANSLATE_MODE_INHERIT();
	/**
		Always automatically translate. This is the inverse of [constant AUTO_TRANSLATE_MODE_DISABLED], and the default for the root node.
	**/
	AUTO_TRANSLATE_MODE_ALWAYS();
	/**
		Never automatically translate. This is the inverse of [constant AUTO_TRANSLATE_MODE_ALWAYS].
		String parsing for translation template generation will be skipped for this node and children that are set to [constant AUTO_TRANSLATE_MODE_INHERIT].
	**/
	AUTO_TRANSLATE_MODE_DISABLED();
}