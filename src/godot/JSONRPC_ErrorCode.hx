/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("JSONRPC.ErrorCode") #end @:is_bitfield(false) extern enum JSONRPC_ErrorCode {
	/**
		The request could not be parsed as it was not valid by JSON standard ([method JSON.parse] failed).
	**/
	PARSE_ERROR();
	/**
		A method call was requested but the request's format is not valid.
	**/
	INVALID_REQUEST();
	/**
		A method call was requested but no function of that name existed in the JSONRPC subclass.
	**/
	METHOD_NOT_FOUND();
	/**
		A method call was requested but the given method parameters are not valid. Not used by the built-in JSONRPC.
	**/
	INVALID_PARAMS();
	/**
		An internal error occurred while processing the request. Not used by the built-in JSONRPC.
	**/
	INTERNAL_ERROR();
}