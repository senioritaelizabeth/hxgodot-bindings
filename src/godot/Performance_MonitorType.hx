/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Performance.MonitorType") #end @:is_bitfield(false) extern enum Performance_MonitorType {
	/**
		Monitor output is formatted as an integer value.
	**/
	MONITOR_TYPE_QUANTITY();
	/**
		Monitor output is formatted as computer memory. Submitted values should represent a number of bytes.
	**/
	MONITOR_TYPE_MEMORY();
	/**
		Monitor output is formatted as time in milliseconds. Submitted values should represent a time in seconds (not milliseconds).
	**/
	MONITOR_TYPE_TIME();
	/**
		Monitor output is formatted as a percentage. Submitted values should represent a fractional value rather than the percentage directly, e.g. [code]0.5[/code] for [code]50.00%[/code].
	**/
	MONITOR_TYPE_PERCENTAGE();
}