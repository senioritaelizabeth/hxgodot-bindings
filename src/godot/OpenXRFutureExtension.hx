/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This is a support extension in OpenXR that allows other OpenXR extensions to start asynchronous functions and get a callback after this function finishes. It is not intended for consumption within GDScript but can be accessed from GDExtension.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class OpenXRFutureExtension extends godot.OpenXRExtensionWrapper {
	public function new();
	/**
		Returns [code]true[/code] if futures are available in the OpenXR runtime used. This function will only return a usable result after OpenXR has been initialized.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_active")
	public function is_active():Bool;
	/**
		Register an OpenXR Future object so we monitor for completion. [param future] must be an [code]XrFutureEXT[/code] value previously returned by an API that started an asynchronous function.
		You can optionally specify [param on_success], it will be invoked on successful completion of the future.
		Or you can use the returned [OpenXRFutureResult] object to [code]await[/code] its [signal OpenXRFutureResult.completed] signal.
		[codeblock]
		var future_result = OpenXRFutureExtension.register_future(future)
		await future_result.completed
		if future_result.get_status() == OpenXRFutureResult.RESULT_FINISHED:
			# Handle your success
			pass
		[/codeblock]
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1038012256)
	@:hash_compatibility(null)
	@:nativeName("register_future")
	@:argMeta(0, ":meta"("uint64"))
	@:argMeta(1, ":default_value"("Callable()"))
	#if gdscript @:argMeta(1, ":noNullPad"("Callable()")) #end
	public function register_future(@:meta("uint64") future:Int, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?on_success:godot.Callable):godot.OpenXRFutureResult;
	/**
		Cancels an in-progress future. [param future] must be an [code]XrFutureEXT[/code] value previously returned by an API that started an asynchronous function.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("cancel_future")
	@:argMeta(0, ":meta"("uint64"))
	public function cancel_future(@:meta("uint64") future:Int):Void;
}