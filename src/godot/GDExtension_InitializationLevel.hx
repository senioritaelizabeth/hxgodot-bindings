/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("GDExtension.InitializationLevel") #end @:is_bitfield(false) extern enum GDExtension_InitializationLevel {
	/**
		The library is initialized at the same time as the core features of the engine.
	**/
	INITIALIZATION_LEVEL_CORE();
	/**
		The library is initialized at the same time as the engine's servers (such as [RenderingServer] or [PhysicsServer3D]).
	**/
	INITIALIZATION_LEVEL_SERVERS();
	/**
		The library is initialized at the same time as the engine's scene-related classes.
	**/
	INITIALIZATION_LEVEL_SCENE();
	/**
		The library is initialized at the same time as the engine's editor classes. Only happens when loading the GDExtension in the editor.
	**/
	INITIALIZATION_LEVEL_EDITOR();
}