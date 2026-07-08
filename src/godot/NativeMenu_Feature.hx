/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("NativeMenu.Feature") #end @:is_bitfield(false) extern enum NativeMenu_Feature {
	/**
		[NativeMenu] supports native global main menu.
	**/
	FEATURE_GLOBAL_MENU();
	/**
		[NativeMenu] supports native popup menus.
	**/
	FEATURE_POPUP_MENU();
	/**
		[NativeMenu] supports menu open and close callbacks.
	**/
	FEATURE_OPEN_CLOSE_CALLBACK();
	/**
		[NativeMenu] supports menu item hover callback.
	**/
	FEATURE_HOVER_CALLBACK();
	/**
		[NativeMenu] supports menu item accelerator/key callback.
	**/
	FEATURE_KEY_CALLBACK();
}