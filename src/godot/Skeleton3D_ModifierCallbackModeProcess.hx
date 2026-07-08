/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Skeleton3D.ModifierCallbackModeProcess") #end @:is_bitfield(false) extern enum Skeleton3D_ModifierCallbackModeProcess {
	/**
		Set a flag to process modification during physics frames (see [constant Node.NOTIFICATION_INTERNAL_PHYSICS_PROCESS]).
	**/
	MODIFIER_CALLBACK_MODE_PROCESS_PHYSICS();
	/**
		Set a flag to process modification during process frames (see [constant Node.NOTIFICATION_INTERNAL_PROCESS]).
	**/
	MODIFIER_CALLBACK_MODE_PROCESS_IDLE();
	/**
		Do not process modification. Use [method advance] to process the modification manually.
	**/
	MODIFIER_CALLBACK_MODE_PROCESS_MANUAL();
}