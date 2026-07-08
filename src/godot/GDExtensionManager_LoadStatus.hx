/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("GDExtensionManager.LoadStatus") #end @:is_bitfield(false) extern enum GDExtensionManager_LoadStatus {
	/**
		The extension has loaded successfully.
	**/
	LOAD_STATUS_OK();
	/**
		The extension has failed to load, possibly because it does not exist or has missing dependencies.
	**/
	LOAD_STATUS_FAILED();
	/**
		The extension has already been loaded.
	**/
	LOAD_STATUS_ALREADY_LOADED();
	/**
		The extension has not been loaded.
	**/
	LOAD_STATUS_NOT_LOADED();
	/**
		The extension requires the application to restart to fully load.
	**/
	LOAD_STATUS_NEEDS_RESTART();
}