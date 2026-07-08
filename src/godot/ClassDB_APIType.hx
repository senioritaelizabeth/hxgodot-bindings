/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("ClassDB.APIType") #end @:is_bitfield(false) extern enum ClassDB_APIType {
	/**
		Native Core class type.
	**/
	API_CORE();
	/**
		Native Editor class type.
	**/
	API_EDITOR();
	/**
		GDExtension class type.
	**/
	API_EXTENSION();
	/**
		GDExtension Editor class type.
	**/
	API_EDITOR_EXTENSION();
	/**
		Unknown class type.
	**/
	API_NONE();
}