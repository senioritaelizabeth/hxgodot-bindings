/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[EditorInterface] gives you control over Godot editor's window. It allows customizing the window, saving and (re-)loading scenes, rendering mesh previews, inspecting and editing resources and objects, and provides access to [EditorSettings], [EditorFileSystem], [EditorResourcePreview], [ScriptEditor], the editor viewport, and information about scenes.
	[b]Note:[/b] This class shouldn't be instantiated directly. Instead, access the singleton directly by its name.
	[codeblocks]
	[gdscript]
	var editor_settings = EditorInterface.get_editor_settings()
	[/gdscript]
	[csharp]
	// In C# you can access it via the static Singleton property.
	EditorSettings settings = EditorInterface.Singleton.GetEditorSettings();
	[/csharp]
	[/codeblocks]
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(false) @:api_type("editor") @:is_resource(false) @:is_node(false) extern class EditorInterface extends godot.Object {
#if use_properties
	/**
		If [code]true[/code], enables distraction-free mode which hides side docks to increase the space available for the main view.
	**/
	@:index(null)
	@:getter("is_distraction_free_mode_enabled")
	@:setter("set_distraction_free_mode")
	public static var distraction_free_mode(get, set) : Bool;
#else

	/**
		If [code]true[/code], enables distraction-free mode which hides side docks to increase the space available for the main view.
	**/
	@:index(null)
	@:getter("is_distraction_free_mode_enabled")
	@:setter("set_distraction_free_mode")
	public static var distraction_free_mode : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the Movie Maker mode is enabled in the editor. See [MovieWriter] for more information.
	**/
	@:index(null)
	@:getter("is_movie_maker_enabled")
	@:setter("set_movie_maker_enabled")
	public static var movie_maker_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code], the Movie Maker mode is enabled in the editor. See [MovieWriter] for more information.
	**/
	@:index(null)
	@:getter("is_movie_maker_enabled")
	@:setter("set_movie_maker_enabled")
	public static var movie_maker_enabled : Bool;
#end
	/**
		Restarts the editor. This closes the editor and then opens the same project. If [param save] is [code]true[/code], the project will be saved before restarting.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3216645846.)
	@:hash_compatibility(null)
	@:nativeName("restart_editor")
	@:argMeta(0, ":default_value"("true"))
	#if gdscript @:argMeta(0, ":noNullPad"("true")) #end
	public static function restart_editor(@:default_value("true") #if gdscript @:noNullPad("true") #end save:Bool = true):Void;
	/**
		Returns the editor's [EditorCommandPalette] instance.
		[b]Warning:[/b] Removing and freeing this node will render a part of the editor useless and may cause a crash.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2471163807.)
	@:hash_compatibility(null)
	@:nativeName("get_command_palette")
	public static function get_command_palette():godot.EditorCommandPalette;
	/**
		Returns the editor's [EditorFileSystem] instance.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(780151678)
	@:hash_compatibility(null)
	@:nativeName("get_resource_filesystem")
	public static function get_resource_filesystem():godot.EditorFileSystem;
	/**
		Returns the [EditorPaths] singleton.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1595760068)
	@:hash_compatibility(null)
	@:nativeName("get_editor_paths")
	public static function get_editor_paths():godot.EditorPaths;
	/**
		Returns the editor's [EditorResourcePreview] instance.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(943486957)
	@:hash_compatibility(null)
	@:nativeName("get_resource_previewer")
	public static function get_resource_previewer():godot.EditorResourcePreview;
	/**
		Returns the editor's [EditorSelection] instance.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2690272531.)
	@:hash_compatibility(null)
	@:nativeName("get_selection")
	public static function get_selection():godot.EditorSelection;
	/**
		Returns the editor's [EditorSettings] instance.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4086932459.)
	@:hash_compatibility(null)
	@:nativeName("get_editor_settings")
	public static function get_editor_settings():godot.EditorSettings;
	/**
		Returns the editor's [EditorToaster].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3612675797.)
	@:hash_compatibility(null)
	@:nativeName("get_editor_toaster")
	public static function get_editor_toaster():godot.EditorToaster;
	/**
		Returns the editor's [EditorUndoRedoManager].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3819628421.)
	@:hash_compatibility(null)
	@:nativeName("get_editor_undo_redo")
	public static function get_editor_undo_redo():godot.EditorUndoRedoManager;
	/**
		Returns mesh previews rendered at the given size as an [Array] of [Texture2D]s.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(878078554)
	@:hash_compatibility(null)
	@:nativeName("make_mesh_previews")
	@:argMeta(1, ":meta"("int32"))
	public static function make_mesh_previews(meshes:Array<godot.Mesh>, @:meta("int32") preview_size:Int):Array<godot.Texture2D>;
	/**
		Sets the enabled status of a plugin. The plugin name is the same as its directory name.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2678287736.)
	@:hash_compatibility(null)
	@:nativeName("set_plugin_enabled")
	public static function set_plugin_enabled(plugin:String, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the specified [param plugin] is enabled. The plugin name is the same as its directory name.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3927539163.)
	@:hash_compatibility(null)
	@:nativeName("is_plugin_enabled")
	public static function is_plugin_enabled(plugin:String):Bool;
	/**
		Returns the editor's [Theme].
		[b]Note:[/b] When creating custom editor UI, prefer accessing theme items directly from your GUI nodes using the [code]get_theme_*[/code] methods.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3846893731.)
	@:hash_compatibility(null)
	@:nativeName("get_editor_theme")
	public static function get_editor_theme():godot.Theme;
	/**
		Returns the main container of Godot editor's window. For example, you can use it to retrieve the size of the container and place your controls accordingly.
		[b]Warning:[/b] Removing and freeing this node will render the editor useless and may cause a crash.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2783021301.)
	@:hash_compatibility(null)
	@:nativeName("get_base_control")
	public static function get_base_control():godot.Control;
	/**
		Returns the editor control responsible for main screen plugins and tools. Use it with plugins that implement [method EditorPlugin._has_main_screen].
		[b]Note:[/b] This node is a [VBoxContainer], which means that if you add a [Control] child to it, you need to set the child's [member Control.size_flags_vertical] to [constant Control.SIZE_EXPAND_FILL] to make it use the full available space.
		[b]Warning:[/b] Removing and freeing this node will render a part of the editor useless and may cause a crash.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1706218421)
	@:hash_compatibility(null)
	@:nativeName("get_editor_main_screen")
	public static function get_editor_main_screen():godot.VBoxContainer;
	/**
		Returns the editor's [ScriptEditor] instance.
		[b]Warning:[/b] Removing and freeing this node will render a part of the editor useless and may cause a crash.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(90868003)
	@:hash_compatibility(null)
	@:nativeName("get_script_editor")
	public static function get_script_editor():godot.ScriptEditor;
	/**
		Returns the 2D editor [SubViewport]. It does not have a camera. Instead, the view transforms are done directly and can be accessed with [member Viewport.global_canvas_transform].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3750751911.)
	@:hash_compatibility(null)
	@:nativeName("get_editor_viewport_2d")
	public static function get_editor_viewport_2d():godot.SubViewport;
	/**
		Returns the specified 3D editor [SubViewport], from [code]0[/code] to [code]3[/code]. The viewport can be used to access the active editor cameras with [method Viewport.get_camera_3d].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1970834490)
	@:hash_compatibility(null)
	@:nativeName("get_editor_viewport_3d")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function get_editor_viewport_3d(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end idx:Int = 0):godot.SubViewport;
	/**
		Sets the editor's current main screen to the one specified in [param name]. [param name] must match the title of the tab in question exactly (e.g. [code]2D[/code], [code]3D[/code], [code skip-lint]Script[/code], [code]Game[/code], or [code]Asset Store[/code] for default tabs).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_main_screen_editor")
	public static function set_main_screen_editor(name:String):Void;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_distraction_free_mode")
	public static function set_distraction_free_mode(enter:Bool):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_distraction_free_mode_enabled")
	public static function get_distraction_free_mode():Bool;
	/**
		Returns [code]true[/code] if multiple window support is enabled in the editor. Multiple window support is enabled if [i]all[/i] of these statements are true:
		- [member EditorSettings.interface/multi_window/enable] is [code]true[/code].
		- [member EditorSettings.interface/editor/display/single_window_mode] is [code]false[/code].
		- [member Viewport.gui_embed_subwindows] is [code]false[/code]. This is forced to [code]true[/code] on platforms that don't support multiple windows such as Web, or when the [code]--single-window[/code] [url=$DOCS_URL/tutorials/editor/command_line_tutorial.html]command line argument[/url] is used.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_multi_window_enabled")
	public static function is_multi_window_enabled():Bool;
	/**
		Returns the actual scale of the editor UI ([code]1.0[/code] being 100% scale). This can be used to adjust position and dimensions of the UI added by plugins.
		[b]Note:[/b] This value is set via the [member EditorSettings.interface/editor/appearance/display_scale] and [member EditorSettings.interface/editor/appearance/custom_display_scale] settings. The editor must be restarted for changes to be properly applied.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_editor_scale")
	public static function get_editor_scale():Float;
	/**
		Returns the language currently used for the editor interface.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_editor_language")
	public static function get_editor_language():String;
	/**
		Returns [code]true[/code] if the 3D editor currently has snapping mode enabled, and [code]false[/code] otherwise.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_node_3d_snap_enabled")
	public static function is_node_3d_snap_enabled():Bool;
	/**
		Returns the amount of units the 3D editor's translation snapping is set to.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_node_3d_translate_snap")
	public static function get_node_3d_translate_snap():Float;
	/**
		Returns the amount of degrees the 3D editor's rotational snapping is set to.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_node_3d_rotate_snap")
	public static function get_node_3d_rotate_snap():Float;
	/**
		Returns the amount of units the 3D editor's scale snapping is set to.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_node_3d_scale_snap")
	public static function get_node_3d_scale_snap():Float;
	/**
		Pops up the [param dialog] in the editor UI with [method Window.popup_exclusive]. The dialog must have no current parent, otherwise the method fails.
		See also [method Window.set_unparent_when_invisible].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2015770942)
	@:hash_compatibility([2478844058.])
	@:nativeName("popup_dialog")
	@:argMeta(1, ":default_value"("Rect2i(0, 0, 0, 0)"))
	#if gdscript @:argMeta(1, ":noNullPad"("Rect2i(0, 0, 0, 0)")) #end
	public static function popup_dialog(dialog:godot.Window, @:default_value("Rect2i(0, 0, 0, 0)") #if gdscript @:noNullPad("Rect2i(0, 0, 0, 0)") #end ?rect:godot.Rect2i):Void;
	/**
		Pops up the [param dialog] in the editor UI with [method Window.popup_exclusive_centered]. The dialog must have no current parent, otherwise the method fails.
		See also [method Window.set_unparent_when_invisible].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(346557367)
	@:hash_compatibility([1723337679])
	@:nativeName("popup_dialog_centered")
	@:argMeta(1, ":default_value"("Vector2i(0, 0)"))
	#if gdscript @:argMeta(1, ":noNullPad"("Vector2i(0, 0)")) #end
	public static function popup_dialog_centered(dialog:godot.Window, @:default_value("Vector2i(0, 0)") #if gdscript @:noNullPad("Vector2i(0, 0)") #end ?minsize:godot.Vector2i):Void;
	/**
		Pops up the [param dialog] in the editor UI with [method Window.popup_exclusive_centered_ratio]. The dialog must have no current parent, otherwise the method fails.
		See also [method Window.set_unparent_when_invisible].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2093669136)
	@:hash_compatibility([1310934579])
	@:nativeName("popup_dialog_centered_ratio")
	@:argMeta(1, ":meta"("float"))
	@:argMeta(1, ":default_value"("0.8"))
	#if gdscript @:argMeta(1, ":noNullPad"("0.8")) #end
	public static function popup_dialog_centered_ratio(dialog:godot.Window, @:meta("float") @:default_value("0.8") #if gdscript @:noNullPad("0.8") #end ratio:Float = 0.8):Void;
	/**
		Pops up the [param dialog] in the editor UI with [method Window.popup_exclusive_centered_clamped]. The dialog must have no current parent, otherwise the method fails.
		See also [method Window.set_unparent_when_invisible].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3763385571.)
	@:hash_compatibility([3433759678.])
	@:nativeName("popup_dialog_centered_clamped")
	@:argMeta(1, ":default_value"("Vector2i(0, 0)"))
	#if gdscript @:argMeta(1, ":noNullPad"("Vector2i(0, 0)")) #end
	@:argMeta(2, ":meta"("float"))
	@:argMeta(2, ":default_value"("0.75"))
	#if gdscript @:argMeta(2, ":noNullPad"("0.75")) #end
	public static function popup_dialog_centered_clamped(dialog:godot.Window, @:default_value("Vector2i(0, 0)") #if gdscript @:noNullPad("Vector2i(0, 0)") #end ?minsize:godot.Vector2i, @:meta("float") @:default_value("0.75") #if gdscript @:noNullPad("0.75") #end fallback_ratio:Float = 0.75):Void;
	/**
		Returns the name of the currently activated feature profile. If the default profile is currently active, an empty string is returned instead.
		In order to get a reference to the [EditorFeatureProfile], you must load the feature profile using [method EditorFeatureProfile.load_from_file].
		[b]Note:[/b] Feature profiles created via the user interface are loaded from the [code]feature_profiles[/code] directory, as a file with the [code].profile[/code] extension. The editor configuration folder can be found by using [method EditorPaths.get_config_dir].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_current_feature_profile")
	public static function get_current_feature_profile():String;
	/**
		Selects and activates the specified feature profile with the given [param profile_name]. Set [param profile_name] to an empty string to reset to the default feature profile.
		A feature profile can be created programmatically using the [EditorFeatureProfile] class.
		[b]Note:[/b] The feature profile that gets activated must be located in the [code]feature_profiles[/code] directory, as a file with the [code].profile[/code] extension. If a profile could not be found, an error occurs. The editor configuration folder can be found by using [method EditorPaths.get_config_dir].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_current_feature_profile")
	public static function set_current_feature_profile(profile_name:String):Void;
	/**
		Pops up an editor dialog for selecting a [Node] from the edited scene. The [param callback] must take a single argument of type [NodePath]. It is called on the selected [NodePath] or the empty path [code]^""[/code] if the dialog is canceled. If [param valid_types] is provided, the dialog will only show Nodes that match one of the listed Node types. If [param current_value] is provided, the Node will be automatically selected in the tree, if it exists.
		[b]Example:[/b] Display the node selection dialog as soon as this node is added to the tree for the first time:
		[codeblock]
		func _ready():
			if Engine.is_editor_hint():
				EditorInterface.popup_node_selector(_on_node_selected, ["Button"])
		
		func _on_node_selected(node_path):
			if node_path.is_empty():
				print("node selection canceled")
			else:
				print("selected ", node_path)
		[/codeblock]
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2444591477.)
	@:hash_compatibility([2271411043.])
	@:nativeName("popup_node_selector")
	@:argMeta(1, ":default_value"("Array[StringName]([])"))
	#if gdscript @:argMeta(1, ":noNullPad"("[]")) #end
	@:argMeta(2, ":default_value"("null"))
	#if gdscript @:argMeta(2, ":noNullPad"("null")) #end
	public static function popup_node_selector(callback:godot.Callable, @:default_value("Array[StringName]([])") #if gdscript @:noNullPad("[]") #end ?valid_types:Array<godot.StringName>, @:default_value("null") #if gdscript @:noNullPad("null") #end current_value:godot.Node = null):Void;
	/**
		Pops up an editor dialog for selecting properties from [param object]. The [param callback] must take a single argument of type [NodePath]. It is called on the selected property path (see [method NodePath.get_as_property_path]) or the empty path [code]^""[/code] if the dialog is canceled. If [param type_filter] is provided, the dialog will only show properties that match one of the listed [enum Variant.Type] values. If [param current_value] is provided, the property will be selected automatically in the property list, if it exists.
		[codeblock]
		func _ready():
			if Engine.is_editor_hint():
				EditorInterface.popup_property_selector(this, _on_property_selected, [TYPE_INT])
		
		func _on_property_selected(property_path):
			if property_path.is_empty():
				print("property selection canceled")
			else:
				print("selected ", property_path)
		[/codeblock]
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2955609011.)
	@:hash_compatibility([261221679])
	@:nativeName("popup_property_selector")
	@:argMeta(2, ":default_value"("PackedInt32Array()"))
	#if gdscript @:argMeta(2, ":noNullPad"("PackedInt32Array()")) #end
	@:argMeta(3, ":default_value"("\"\""))
	#if gdscript @:argMeta(3, ":noNullPad"("\"\"")) #end
	public static function popup_property_selector(object:godot.Object, callback:godot.Callable, @:default_value("PackedInt32Array()") #if gdscript @:noNullPad("PackedInt32Array()") #end ?type_filter:godot.PackedInt32Array, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end current_value:String = "\"\""):Void;
	/**
		Pops up an editor dialog for selecting a method from [param object]. The [param callback] must take a single argument of type [String] which will contain the name of the selected method or be empty if the dialog is canceled. If [param current_value] is provided, the method will be selected automatically in the method list, if it exists.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3585505226.)
	@:hash_compatibility(null)
	@:nativeName("popup_method_selector")
	@:argMeta(2, ":default_value"("\"\""))
	#if gdscript @:argMeta(2, ":noNullPad"("\"\"")) #end
	public static function popup_method_selector(object:godot.Object, callback:godot.Callable, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end current_value:String = "\"\""):Void;
	/**
		Pops up an editor dialog for quick selecting a resource file. The [param callback] must take a single argument of type [String] which will contain the path of the selected resource or be empty if the dialog is canceled. If [param base_types] is provided, the dialog will only show resources that match these types. Only types deriving from [Resource] are supported.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2271411043.)
	@:hash_compatibility(null)
	@:nativeName("popup_quick_open")
	@:argMeta(1, ":default_value"("Array[StringName]([])"))
	#if gdscript @:argMeta(1, ":noNullPad"("[]")) #end
	public static function popup_quick_open(callback:godot.Callable, @:default_value("Array[StringName]([])") #if gdscript @:noNullPad("[]") #end ?base_types:Array<godot.StringName>):Void;
	/**
		Pops up an editor dialog for creating an object.
		The [param callback] must take a single argument of type [String], which will contain the type name of the selected object (or the script path of the type, if the type is created from a script), or be an empty string if no item is selected.
		The [param base_type] specifies the base type of objects to display. For example, if you set this to "Resource", all types derived from [Resource] will display in the create dialog.
		The [param current_type] will be passed in the search box of the create dialog, and the specified type can be immediately selected when the dialog pops up. If the [param current_type] is not derived from [param base_type], there will be no result of the type in the dialog.
		The [param dialog_title] allows you to define a custom title for the dialog. This is useful if you want to accurately hint the usage of the dialog. If the [param dialog_title] is an empty string, the dialog will use "Create New 'Base Type'" as the default title.
		The [param type_blocklist] contains a list of type names, and the types in the blocklist will be hidden from the create dialog.
		[b]Note:[/b] Trying to list the base type in the [param type_blocklist] will hide all types derived from the base type from the create dialog.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(495277124)
	@:hash_compatibility(null)
	@:nativeName("popup_create_dialog")
	@:argMeta(1, ":default_value"("\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("\"\"")) #end
	@:argMeta(2, ":default_value"("\"\""))
	#if gdscript @:argMeta(2, ":noNullPad"("\"\"")) #end
	@:argMeta(3, ":default_value"("\"\""))
	#if gdscript @:argMeta(3, ":noNullPad"("\"\"")) #end
	@:argMeta(4, ":default_value"("Array[StringName]([])"))
	#if gdscript @:argMeta(4, ":noNullPad"("[]")) #end
	public static function popup_create_dialog(callback:godot.Callable, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end ?base_type:godot.StringName, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end current_type:String = "\"\"", @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end dialog_title:String = "\"\"", @:default_value("Array[StringName]([])") #if gdscript @:noNullPad("[]") #end ?type_blocklist:Array<godot.StringName>):Void;
	/**
		Returns the editor's [FileSystemDock] instance.
		[b]Warning:[/b] Removing and freeing this node will render a part of the editor useless and may cause a crash.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3751012327.)
	@:hash_compatibility(null)
	@:nativeName("get_file_system_dock")
	public static function get_file_system_dock():godot.FileSystemDock;
	/**
		Selects the file, with the path provided by [param file], in the FileSystem dock.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("select_file")
	public static function select_file(file:String):Void;
	/**
		Returns an array containing the paths of the currently selected files (and directories) in the [FileSystemDock].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_selected_paths")
	public static function get_selected_paths():godot.PackedStringArray;
	/**
		Returns the current path being viewed in the [FileSystemDock].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_current_path")
	public static function get_current_path():String;
	/**
		Returns the current directory being viewed in the [FileSystemDock]. If a file is selected, its base directory will be returned using [method String.get_base_dir] instead.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_current_directory")
	public static function get_current_directory():String;
	/**
		Returns the editor's [EditorInspector] instance.
		[b]Warning:[/b] Removing and freeing this node will render a part of the editor useless and may cause a crash.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3517113938.)
	@:hash_compatibility(null)
	@:nativeName("get_inspector")
	public static function get_inspector():godot.EditorInspector;
	/**
		Shows the given property on the given [param object] in the editor's Inspector dock. If [param inspector_only] is [code]true[/code], plugins will not attempt to edit [param object].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(127962172)
	@:hash_compatibility([2564140749.])
	@:nativeName("inspect_object")
	@:argMeta(1, ":default_value"("\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("\"\"")) #end
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public static function inspect_object(object:godot.Object, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end for_property:String = "\"\"", @:default_value("false") #if gdscript @:noNullPad("false") #end inspector_only:Bool = false):Void;
	/**
		Edits the given [Resource]. If the resource is a [Script] you can also edit it with [method edit_script] to specify the line and column position.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(968641751)
	@:hash_compatibility(null)
	@:nativeName("edit_resource")
	public static function edit_resource(resource:godot.Resource):Void;
	/**
		Edits the given [Node]. The node will be also selected if it's inside the scene tree.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1078189570)
	@:hash_compatibility(null)
	@:nativeName("edit_node")
	public static function edit_node(node:godot.Node):Void;
	/**
		Edits the given [Script]. The line and column on which to open the script can also be specified. The script will be open with the user-configured editor for the script's language which may be an external editor.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(219829402)
	@:hash_compatibility([3664508569.])
	@:nativeName("edit_script")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("-1"))
	#if gdscript @:argMeta(1, ":noNullPad"("-1")) #end
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(2, ":default_value"("0"))
	#if gdscript @:argMeta(2, ":noNullPad"("0")) #end
	@:argMeta(3, ":default_value"("true"))
	#if gdscript @:argMeta(3, ":noNullPad"("true")) #end
	public static function edit_script(script:godot.Script, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end line:Int = -1, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end column:Int = 0, @:default_value("true") #if gdscript @:noNullPad("true") #end grab_focus:Bool = true):Void;
	/**
		Opens the scene at the given path. If [param set_inherited] is [code]true[/code], creates a new inherited scene.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1168363258)
	@:hash_compatibility([83702148])
	@:nativeName("open_scene_from_path")
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	public static function open_scene_from_path(scene_filepath:String, @:default_value("false") #if gdscript @:noNullPad("false") #end set_inherited:Bool = false):Void;
	/**
		Reloads the scene at the given path. Fails if the scene is not open.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("reload_scene_from_path")
	public static function reload_scene_from_path(scene_filepath:String):Void;
	/**
		If [param edited] is [code]true[/code], the object is marked as edited.
		[b]Note:[/b] This is primarily used by the editor for [Resource] based objects to track their modified state. For example, any changes to an open scene, a resource in the inspector, or an edited script will cause this method to be called with [code]true[/code]. Saving the scene, script, or resource resets the edited state by calling this method with [code]false[/code].
		[b]Note:[/b] Each call to this method increments the object's edited version. This is used to track changes in the editor and to trigger when thumbnails should be regenerated for resources.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1462101905)
	@:hash_compatibility(null)
	@:nativeName("set_object_edited")
	public static function set_object_edited(object:godot.Object, edited:Bool):Void;
	/**
		Returns [code]true[/code] if the object has been marked as edited through [method set_object_edited].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(397768994)
	@:hash_compatibility(null)
	@:nativeName("is_object_edited")
	public static function is_object_edited(object:godot.Object):Bool;
	/**
		Returns an array with the file paths of the currently opened scenes.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_open_scenes")
	public static function get_open_scenes():godot.PackedStringArray;
	/**
		Returns an array of file paths of currently unsaved scenes.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_unsaved_scenes")
	public static function get_unsaved_scenes():godot.PackedStringArray;
	/**
		Returns an array with references to the root nodes of the currently opened scenes.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_open_scene_roots")
	public static function get_open_scene_roots():Array<godot.Node>;
	/**
		Returns the edited (current) scene's root [Node].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3160264692.)
	@:hash_compatibility(null)
	@:nativeName("get_edited_scene_root")
	public static function get_edited_scene_root():godot.Node;
	/**
		Makes [param node] root of the currently opened scene. Only works if the scene is empty. If the [param node] is a scene instance, an inheriting scene will be created.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1078189570)
	@:hash_compatibility(null)
	@:nativeName("add_root_node")
	public static function add_root_node(node:godot.Node):Void;
	/**
		Saves the currently active scene. Returns either [constant OK] or [constant ERR_CANT_CREATE].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(166280745)
	@:hash_compatibility(null)
	@:nativeName("save_scene")
	public static function save_scene():godot.Error;
	/**
		Saves the currently active scene as a file at [param path].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3647332257.)
	@:hash_compatibility([1168363258])
	@:nativeName("save_scene_as")
	@:argMeta(1, ":default_value"("true"))
	#if gdscript @:argMeta(1, ":noNullPad"("true")) #end
	public static function save_scene_as(path:String, @:default_value("true") #if gdscript @:noNullPad("true") #end with_preview:Bool = true):Void;
	/**
		Saves all opened scenes in the editor.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("save_all_scenes")
	public static function save_all_scenes():Void;
	/**
		Closes the currently active scene, discarding any pending changes in the process. Returns [constant OK] on success or [constant ERR_DOES_NOT_EXIST] if there is no scene to close.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(166280745)
	@:hash_compatibility(null)
	@:nativeName("close_scene")
	public static function close_scene():godot.Error;
	/**
		Marks the current scene tab as unsaved.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("mark_scene_as_unsaved")
	public static function mark_scene_as_unsaved():Void;
	/**
		Plays the main scene.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("play_main_scene")
	public static function play_main_scene():Void;
	/**
		Plays the currently active scene.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("play_current_scene")
	public static function play_current_scene():Void;
	/**
		Plays the scene specified by its filepath.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("play_custom_scene")
	public static function play_custom_scene(scene_filepath:String):Void;
	/**
		Stops the scene that is currently playing.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("stop_playing_scene")
	public static function stop_playing_scene():Void;
	/**
		Returns [code]true[/code] if a scene is currently being played, [code]false[/code] otherwise. Paused scenes are considered as being played.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_playing_scene")
	public static function is_playing_scene():Bool;
	/**
		Returns the name of the scene that is being played. If no scene is currently being played, returns an empty string.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_playing_scene")
	public static function get_playing_scene():String;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_movie_maker_enabled")
	public static function set_movie_maker_enabled(enabled:Bool):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_movie_maker_enabled")
	public static function get_movie_maker_enabled():Bool;
}