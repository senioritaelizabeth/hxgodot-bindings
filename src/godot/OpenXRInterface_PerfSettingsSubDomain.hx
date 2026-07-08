/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRInterface.PerfSettingsSubDomain") #end @:is_bitfield(false) extern enum OpenXRInterface_PerfSettingsSubDomain {
	/**
		The compositing performance within the runtime has reached a new level.
	**/
	PERF_SETTINGS_SUB_DOMAIN_COMPOSITING();
	/**
		The application rendering performance has reached a new level.
	**/
	PERF_SETTINGS_SUB_DOMAIN_RENDERING();
	/**
		The temperature of the device has reached a new level.
	**/
	PERF_SETTINGS_SUB_DOMAIN_THERMAL();
}