/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("EditorDock.DockLayout") #end @:is_bitfield(true) extern enum EditorDock_DockLayout {
	/**
		Allows placing the dock in the vertical dock slots on either side of the editor.
	**/
	DOCK_LAYOUT_VERTICAL();
	/**
		Allows placing the dock in the horizontal dock slots at the bottom.
	**/
	DOCK_LAYOUT_HORIZONTAL();
	/**
		Allows making the dock floating (opened as a separate window).
	**/
	DOCK_LAYOUT_FLOATING();
	/**
		Allows placing the dock in all available slots.
	**/
	DOCK_LAYOUT_ALL();
}