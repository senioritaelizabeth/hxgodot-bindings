/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("NativeMenu.SystemMenus") #end @:is_bitfield(false) extern enum NativeMenu_SystemMenus {
	/**
		Invalid special system menu ID.
	**/
	INVALID_MENU_ID();
	/**
		Global main menu ID.
	**/
	MAIN_MENU_ID();
	/**
		Application (first menu after "Apple" menu on macOS) menu ID.
	**/
	APPLICATION_MENU_ID();
	/**
		"Window" menu ID (on macOS this menu includes standard window control items and a list of open windows).
	**/
	WINDOW_MENU_ID();
	/**
		"Help" menu ID (on macOS this menu includes help search bar).
	**/
	HELP_MENU_ID();
	/**
		Dock icon right-click menu ID (on macOS this menu include standard application control items and a list of open windows).
	**/
	DOCK_MENU_ID();
}