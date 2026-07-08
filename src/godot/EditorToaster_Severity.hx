/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("EditorToaster.Severity") #end @:is_bitfield(false) extern enum EditorToaster_Severity {
	/**
		Toast will display with an INFO severity.
	**/
	SEVERITY_INFO();
	/**
		Toast will display with a WARNING severity and have a corresponding color.
	**/
	SEVERITY_WARNING();
	/**
		Toast will display with an ERROR severity and have a corresponding color.
	**/
	SEVERITY_ERROR();
}