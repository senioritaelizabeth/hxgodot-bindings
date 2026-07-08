/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRInterface.PerfSettingsLevel") #end @:is_bitfield(false) extern enum OpenXRInterface_PerfSettingsLevel {
	/**
		The application has entered a non-XR section (head-locked / static screen), during which power savings are to be prioritized.
	**/
	PERF_SETTINGS_LEVEL_POWER_SAVINGS();
	/**
		The application has entered a low and stable complexity section, during which reducing power is more important than occasional late rendering frames.
	**/
	PERF_SETTINGS_LEVEL_SUSTAINED_LOW();
	/**
		The application has entered a high or dynamic complexity section, during which the XR Runtime strives for consistent XR compositing and frame rendering within a thermally sustainable range.
	**/
	PERF_SETTINGS_LEVEL_SUSTAINED_HIGH();
	/**
		The application has entered a section with very high complexity, during which the XR Runtime is allowed to step up beyond the thermally sustainable range.
	**/
	PERF_SETTINGS_LEVEL_BOOST();
}