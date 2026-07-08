/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The GDExtensionManager loads, initializes, and keeps track of all available [GDExtension] libraries in the project.
	[b]Note:[/b] Do not worry about GDExtension unless you know what you are doing.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(false) @:api_type("core") @:is_resource(false) @:is_node(false) extern class GDExtensionManager extends godot.Object {
	/**
		Loads an extension by absolute file path. The [param path] needs to point to a valid [GDExtension]. Returns [constant LOAD_STATUS_OK] if successful.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4024158731.)
	@:hash_compatibility(null)
	@:nativeName("load_extension")
	public static function load_extension(path:String):godot.GDExtensionManager_LoadStatus;
	/**
		Reloads the extension at the given file path. The [param path] needs to point to a valid [GDExtension], otherwise this method may return either [constant LOAD_STATUS_NOT_LOADED] or [constant LOAD_STATUS_FAILED].
		[b]Note:[/b] You can only reload extensions in the editor. In release builds, this method always fails and returns [constant LOAD_STATUS_FAILED].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4024158731.)
	@:hash_compatibility(null)
	@:nativeName("reload_extension")
	public static function reload_extension(path:String):godot.GDExtensionManager_LoadStatus;
	/**
		Unloads an extension by file path. The [param path] needs to point to an already loaded [GDExtension], otherwise this method returns [constant LOAD_STATUS_NOT_LOADED].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4024158731.)
	@:hash_compatibility(null)
	@:nativeName("unload_extension")
	public static function unload_extension(path:String):godot.GDExtensionManager_LoadStatus;
	/**
		Returns [code]true[/code] if the extension at the given file [param path] has already been loaded successfully. See also [method get_loaded_extensions].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3927539163.)
	@:hash_compatibility(null)
	@:nativeName("is_extension_loaded")
	public static function is_extension_loaded(path:String):Bool;
	/**
		Returns the file paths of all currently loaded extensions.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_loaded_extensions")
	public static function get_loaded_extensions():godot.PackedStringArray;
	/**
		Returns the [GDExtension] at the given file [param path], or [code]null[/code] if it has not been loaded or does not exist.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(49743343)
	@:hash_compatibility(null)
	@:nativeName("get_extension")
	public static function get_extension(path:String):godot.GDExtension;
	/**
		Emitted after the editor has finished reloading one or more extensions.
	**/
	@:signal
	@:nativeName("extensions_reloaded")
	public static var extensions_reloaded : godot.Signal;
	/**
		Signal arguments: (extension: GDExtension)
		
		Emitted after the editor has finished loading a new extension.
		[b]Note:[/b] This signal is only emitted in editor builds.
	**/
	@:signal
	@:nativeName("extension_loaded")
	@:signal_arg(0, "extension", "GDExtension")
	public static var extension_loaded : godot.Signal;
	/**
		Signal arguments: (extension: GDExtension)
		
		Emitted before the editor starts unloading an extension.
		[b]Note:[/b] This signal is only emitted in editor builds.
	**/
	@:signal
	@:nativeName("extension_unloading")
	@:signal_arg(0, "extension", "GDExtension")
	public static var extension_unloading : godot.Signal;
}