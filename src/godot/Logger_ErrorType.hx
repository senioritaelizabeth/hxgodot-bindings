/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Logger.ErrorType") #end @:is_bitfield(false) extern enum Logger_ErrorType {
	/**
		The message received is an error.
	**/
	ERROR_TYPE_ERROR();
	/**
		The message received is a warning.
	**/
	ERROR_TYPE_WARNING();
	/**
		The message received is a script error.
	**/
	ERROR_TYPE_SCRIPT();
	/**
		The message received is a shader error.
	**/
	ERROR_TYPE_SHADER();
}