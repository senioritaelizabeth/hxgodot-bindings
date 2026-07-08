/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Node.ProcessThreadMessages") #end @:is_bitfield(true) extern enum Node_ProcessThreadMessages {
	/**
		Allows this node to process threaded messages created with [method call_deferred_thread_group] right before [method _process] is called.
	**/
	FLAG_PROCESS_THREAD_MESSAGES();
	/**
		Allows this node to process threaded messages created with [method call_deferred_thread_group] right before [method _physics_process] is called.
	**/
	FLAG_PROCESS_THREAD_MESSAGES_PHYSICS();
	/**
		Allows this node to process threaded messages created with [method call_deferred_thread_group] right before either [method _process] or [method _physics_process] are called.
	**/
	FLAG_PROCESS_THREAD_MESSAGES_ALL();
}