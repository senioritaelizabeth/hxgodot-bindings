/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Result object tracking the asynchronous result of an OpenXR Future object, you can use this object to track the result status.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(false) @:api_type("core") @:is_resource(true) @:is_node(false) extern class OpenXRFutureResult extends godot.RefCounted {
	public function new();
	/**
		Returns the status of this result.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2023607463)
	@:hash_compatibility(null)
	@:nativeName("get_status")
	public function get_status():godot.OpenXRFutureResult_ResultStatus;
	/**
		Return the [code]XrFutureEXT[/code] value this result relates to.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_future")
	public function get_future():Int;
	/**
		Cancel this future, this will interrupt and stop the asynchronous function.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("cancel_future")
	public function cancel_future():Void;
	/**
		Stores the result value we expose to the user.
		[b]Note:[/b] This method should only be called by an OpenXR extension that implements an asynchronous function.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1114965689)
	@:hash_compatibility(null)
	@:nativeName("set_result_value")
	public function set_result_value(result_value:Dynamic):Void;
	/**
		Returns the result value of our asynchronous function (if set by the extension). The type of this result value depends on the function being called. Consult the documentation of the relevant function.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1214101251)
	@:hash_compatibility(null)
	@:nativeName("get_result_value")
	public function get_result_value():Dynamic;
	/**
		Signal arguments: (result: OpenXRFutureResult)
		
		Emitted when the asynchronous function is finished or has been cancelled.
	**/
	@:signal
	@:nativeName("completed")
	@:signal_arg(0, "result", "OpenXRFutureResult")
	public var completed : godot.Signal;
}