/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRAndroidThreadSettingsExtension.ThreadType") #end @:is_bitfield(false) extern enum OpenXRAndroidThreadSettingsExtension_ThreadType {
	/**
		Hints to the XR runtime that the thread is doing time critical CPU tasks.
	**/
	THREAD_TYPE_APPLICATION_MAIN();
	/**
		Hints to the XR runtime that the thread is doing background CPU tasks.
	**/
	THREAD_TYPE_APPLICATION_WORKER();
	/**
		Hints to the XR runtime that the thread is doing time critical graphics device tasks.
	**/
	THREAD_TYPE_RENDERER_MAIN();
	/**
		Hints to the XR runtime that the thread is doing background graphics device tasks.
	**/
	THREAD_TYPE_RENDERER_WORKER();
}