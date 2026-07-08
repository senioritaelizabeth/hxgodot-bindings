/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRInterface.PerfSettingsNotificationLevel") #end @:is_bitfield(false) extern enum OpenXRInterface_PerfSettingsNotificationLevel {
	/**
		The sub-domain has reached a level where no further actions other than currently applied are necessary.
	**/
	PERF_SETTINGS_NOTIF_LEVEL_NORMAL();
	/**
		The sub-domain has reached an early warning level where the application should start proactive mitigation actions.
	**/
	PERF_SETTINGS_NOTIF_LEVEL_WARNING();
	/**
		The sub-domain has reached a critical level where the application should start drastic mitigation actions.
	**/
	PERF_SETTINGS_NOTIF_LEVEL_IMPAIRED();
}