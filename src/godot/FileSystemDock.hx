/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This class is available only in [EditorPlugin]s and can't be instantiated. You can access it using [method EditorInterface.get_file_system_dock].
	While [FileSystemDock] doesn't expose any methods for file manipulation, it can listen for various file-related signals.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(false) @:api_type("editor") @:is_resource(false) @:is_node(true) extern class FileSystemDock extends godot.EditorDock {
	public function new();
	/**
		Sets the given [param path] as currently selected, ensuring that the selected file/directory is visible.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("navigate_to_path")
	public function navigate_to_path(path:String):Void;
	/**
		Registers a new [EditorResourceTooltipPlugin].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2258356838.)
	@:hash_compatibility(null)
	@:nativeName("add_resource_tooltip_plugin")
	public function add_resource_tooltip_plugin(plugin:godot.EditorResourceTooltipPlugin):Void;
	/**
		Removes an [EditorResourceTooltipPlugin]. Fails if the plugin wasn't previously added.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2258356838.)
	@:hash_compatibility(null)
	@:nativeName("remove_resource_tooltip_plugin")
	public function remove_resource_tooltip_plugin(plugin:godot.EditorResourceTooltipPlugin):Void;
	/**
		Signal arguments: (file: String)
		
		Emitted when a new scene is created that inherits the scene at [param file] path.
	**/
	@:signal
	@:nativeName("inherit")
	@:signal_arg(0, "file", "String")
	public var inherit : godot.Signal;
	/**
		Signal arguments: (files: PackedStringArray)
		
		Emitted when the given scenes are being instantiated in the editor.
	**/
	@:signal
	@:nativeName("instantiate")
	@:signal_arg(0, "files", "PackedStringArray")
	public var instantiate : godot.Signal;
	/**
		Signal arguments: (resource: Resource)
		
		Emitted when an external [param resource] had its file removed.
	**/
	@:signal
	@:nativeName("resource_removed")
	@:signal_arg(0, "resource", "Resource")
	public var resource_removed : godot.Signal;
	/**
		Signal arguments: (file: String)
		
		Emitted when the given [param file] was removed.
	**/
	@:signal
	@:nativeName("file_removed")
	@:signal_arg(0, "file", "String")
	public var file_removed : godot.Signal;
	/**
		Signal arguments: (folder: String)
		
		Emitted when the given [param folder] was removed.
	**/
	@:signal
	@:nativeName("folder_removed")
	@:signal_arg(0, "folder", "String")
	public var folder_removed : godot.Signal;
	/**
		Signal arguments: (old_file: String, new_file: String)
		
		Emitted when a file is moved from [param old_file] path to [param new_file] path.
	**/
	@:signal
	@:nativeName("files_moved")
	@:signal_arg(0, "old_file", "String")
	@:signal_arg(1, "new_file", "String")
	public var files_moved : godot.Signal;
	/**
		Signal arguments: (old_folder: String, new_folder: String)
		
		Emitted when a folder is moved from [param old_folder] path to [param new_folder] path.
	**/
	@:signal
	@:nativeName("folder_moved")
	@:signal_arg(0, "old_folder", "String")
	@:signal_arg(1, "new_folder", "String")
	public var folder_moved : godot.Signal;
	/**
		Emitted when folders change color.
	**/
	@:signal
	@:nativeName("folder_color_changed")
	public var folder_color_changed : godot.Signal;
	/**
		Emitted when the selection changes. Use [method EditorInterface.get_selected_paths] in the connected method to get the selected paths.
	**/
	@:signal
	@:nativeName("selection_changed")
	public var selection_changed : godot.Signal;
	/**
		Emitted when the user switches file display mode or split mode.
	**/
	@:signal
	@:nativeName("display_mode_changed")
	public var display_mode_changed : godot.Signal;
}