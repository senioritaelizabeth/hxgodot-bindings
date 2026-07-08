/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRFutureResult.ResultStatus") #end @:is_bitfield(false) extern enum OpenXRFutureResult_ResultStatus {
	/**
		The asynchronous function is running.
	**/
	RESULT_RUNNING();
	/**
		The asynchronous function has finished.
	**/
	RESULT_FINISHED();
	/**
		The asynchronous function has been cancelled.
	**/
	RESULT_CANCELLED();
}