/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[EditorFileDialog] is an enhanced version of [FileDialog] available only to editor plugins. Additional features include list of favorited/recent files and the ability to see files as thumbnails grid instead of list.
	Unlike [FileDialog], [EditorFileDialog] does not have a property for using native dialogs. Instead, native dialogs can be enabled globally via the [member EditorSettings.interface/editor/use_native_file_dialogs] editor setting. They are also enabled automatically when running in sandbox (e.g. on macOS).
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("editor") @:is_resource(false) @:is_node(true) extern class EditorFileDialog extends godot.ConfirmationDialog {
	public function new();
#if !use_properties
	/**
		The location from which the user may select a file, including [code]res://[/code], [code]user://[/code], and the local file system.
	**/
	@:index(null)
	@:getter("get_access")
	@:setter("set_access")
	public var access : Int;
#end
#if !use_properties
	/**
		The view format in which the [EditorFileDialog] displays resources to the user.
	**/
	@:index(null)
	@:getter("get_display_mode")
	@:setter("set_display_mode")
	public var display_mode : Int;
#end
#if !use_properties
	/**
		The dialog's open or save mode, which affects the selection behavior. See [enum FileMode].
	**/
	@:index(null)
	@:getter("get_file_mode")
	@:setter("set_file_mode")
	public var file_mode : Int;
#end
#if use_properties
	/**
		The currently occupied directory.
	**/
	@:index(null)
	@:getter("get_current_dir")
	@:setter("set_current_dir")
	@:reassignOnSubfieldEdit(set_current_dir_impl)
	public var current_dir(get, set) : String;
#else

	/**
		The currently occupied directory.
	**/
	@:index(null)
	@:getter("get_current_dir")
	@:setter("set_current_dir")
	public var current_dir : String;
#end
#if use_properties
	/**
		The currently selected file.
	**/
	@:index(null)
	@:getter("get_current_file")
	@:setter("set_current_file")
	@:reassignOnSubfieldEdit(set_current_file_impl)
	public var current_file(get, set) : String;
#else

	/**
		The currently selected file.
	**/
	@:index(null)
	@:getter("get_current_file")
	@:setter("set_current_file")
	public var current_file : String;
#end
#if use_properties
	/**
		The file system path in the address bar.
	**/
	@:index(null)
	@:getter("get_current_path")
	@:setter("set_current_path")
	@:reassignOnSubfieldEdit(set_current_path_impl)
	public var current_path(get, set) : String;
#else

	/**
		The file system path in the address bar.
	**/
	@:index(null)
	@:getter("get_current_path")
	@:setter("set_current_path")
	public var current_path : String;
#end
#if use_properties
	/**
		The available file type filters. For example, this shows only [code].png[/code] and [code].gd[/code] files: [code]set_filters(PackedStringArray(["*.png ; PNG Images","*.gd ; GDScript Files"]))[/code]. Multiple file types can also be specified in a single filter. [code]"*.png, *.jpg, *.jpeg ; Supported Images"[/code] will show both PNG and JPEG files when selected.
	**/
	@:index(null)
	@:getter("get_filters")
	@:setter("set_filters")
	@:reassignOnSubfieldEdit(set_filters_impl)
	public var filters(get, set) : godot.PackedStringArray;
#else

	/**
		The available file type filters. For example, this shows only [code].png[/code] and [code].gd[/code] files: [code]set_filters(PackedStringArray(["*.png ; PNG Images","*.gd ; GDScript Files"]))[/code]. Multiple file types can also be specified in a single filter. [code]"*.png, *.jpg, *.jpeg ; Supported Images"[/code] will show both PNG and JPEG files when selected.
	**/
	@:index(null)
	@:getter("get_filters")
	@:setter("set_filters")
	public var filters : godot.PackedStringArray;
#end
#if use_properties
	/**
		The number of additional [OptionButton]s and [CheckBox]es in the dialog.
	**/
	@:index(null)
	@:getter("get_option_count")
	@:setter("set_option_count")
	public var option_count(get, set) : Int;
#else

	/**
		The number of additional [OptionButton]s and [CheckBox]es in the dialog.
	**/
	@:index(null)
	@:getter("get_option_count")
	@:setter("set_option_count")
	public var option_count : Int;
#end
#if use_properties
	/**
		If [code]true[/code], hidden files and directories will be visible in the [EditorFileDialog]. This property is synchronized with [member EditorSettings.filesystem/file_dialog/show_hidden_files].
	**/
	@:index(null)
	@:getter("is_showing_hidden_files")
	@:setter("set_show_hidden_files")
	public var show_hidden_files(get, set) : Bool;
#else

	/**
		If [code]true[/code], hidden files and directories will be visible in the [EditorFileDialog]. This property is synchronized with [member EditorSettings.filesystem/file_dialog/show_hidden_files].
	**/
	@:index(null)
	@:getter("is_showing_hidden_files")
	@:setter("set_show_hidden_files")
	public var show_hidden_files : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the [EditorFileDialog] will not warn the user before overwriting files.
	**/
	@:index(null)
	@:getter("is_overwrite_warning_disabled")
	@:setter("set_disable_overwrite_warning")
	public var disable_overwrite_warning(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [EditorFileDialog] will not warn the user before overwriting files.
	**/
	@:index(null)
	@:getter("is_overwrite_warning_disabled")
	@:setter("set_disable_overwrite_warning")
	public var disable_overwrite_warning : Bool;
#end
	/**
		Removes all filters except for "All Files (*.*)".
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_filters")
	public function clear_filters():Void;
	/**
		Adds a comma-delimited file name [param filter] option to the [EditorFileDialog] with an optional [param description], which restricts what files can be picked.
		A [param filter] should be of the form [code]"filename.extension"[/code], where filename and extension can be [code]*[/code] to match any string. Filters starting with [code].[/code] (i.e. empty filenames) are not allowed.
		For example, a [param filter] of [code]"*.tscn, *.scn"[/code] and a [param description] of [code]"Scenes"[/code] results in filter text "Scenes (*.tscn, *.scn)".
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3388804757.)
	@:hash_compatibility([233059325])
	@:nativeName("add_filter")
	@:argMeta(1, ":default_value"("\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("\"\"")) #end
	public function add_filter(filter:String, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end description:String = "\"\""):Void;
#if use_properties
	public extern inline function set_filters(v: godot.PackedStringArray): godot.PackedStringArray {
		set_filters_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4015028928.)
	@:hash_compatibility(null)
	@:nativeName("set_filters")
	@:native("set_filters")
	public function set_filters_impl(filters:godot.PackedStringArray):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4015028928.)
	@:hash_compatibility(null)
	@:nativeName("set_filters")
	public function set_filters(filters:godot.PackedStringArray):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_filters")
	public function get_filters():godot.PackedStringArray;
	/**
		Returns the name of the [OptionButton] or [CheckBox] with index [param option].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_option_name")
	@:argMeta(0, ":meta"("int32"))
	public function get_option_name(@:meta("int32") option:Int):String;
	/**
		Returns an array of values of the [OptionButton] with index [param option].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(647634434)
	@:hash_compatibility(null)
	@:nativeName("get_option_values")
	@:argMeta(0, ":meta"("int32"))
	public function get_option_values(@:meta("int32") option:Int):godot.PackedStringArray;
	/**
		Returns the default value index of the [OptionButton] or [CheckBox] with index [param option].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_option_default")
	@:argMeta(0, ":meta"("int32"))
	public function get_option_default(@:meta("int32") option:Int):Int;
	/**
		Sets the name of the [OptionButton] or [CheckBox] with index [param option].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(501894301)
	@:hash_compatibility(null)
	@:nativeName("set_option_name")
	@:argMeta(0, ":meta"("int32"))
	public function set_option_name(@:meta("int32") option:Int, name:String):Void;
	/**
		Sets the option values of the [OptionButton] with index [param option].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3353661094.)
	@:hash_compatibility(null)
	@:nativeName("set_option_values")
	@:argMeta(0, ":meta"("int32"))
	public function set_option_values(@:meta("int32") option:Int, values:godot.PackedStringArray):Void;
	/**
		Sets the default value index of the [OptionButton] or [CheckBox] with index [param option].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("set_option_default")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_option_default(@:meta("int32") option:Int, @:meta("int32") default_value_index:Int):Void;
#if use_properties
	public extern inline function set_option_count(v: Int): Int {
		set_option_count_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_option_count")
	@:native("set_option_count")
	@:argMeta(0, ":meta"("int32"))
	public function set_option_count_impl(@:meta("int32") count:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_option_count")
	@:argMeta(0, ":meta"("int32"))
	public function set_option_count(@:meta("int32") count:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_option_count")
	public function get_option_count():Int;
	/**
		Adds an additional [OptionButton] to the file dialog. If [param values] is empty, a [CheckBox] is added instead.
		[param default_value_index] should be an index of the value in the [param values]. If [param values] is empty it should be either [code]1[/code] (checked), or [code]0[/code] (unchecked).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(149592325)
	@:hash_compatibility(null)
	@:nativeName("add_option")
	@:argMeta(2, ":meta"("int32"))
	public function add_option(name:String, values:godot.PackedStringArray, @:meta("int32") default_value_index:Int):Void;
	/**
		Returns a [Dictionary] with the selected values of the additional [OptionButton]s and/or [CheckBox]es. [Dictionary] keys are names and values are selected value indices.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3102165223.)
	@:hash_compatibility(null)
	@:nativeName("get_selected_options")
	public function get_selected_options():godot.Dictionary;
	/**
		Clear the filter for file names.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_filename_filter")
	public function clear_filename_filter():Void;
	/**
		Sets the value of the filter for file names.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_filename_filter")
	public function set_filename_filter(filter:String):Void;
	/**
		Returns the value of the filter for file names.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_filename_filter")
	public function get_filename_filter():String;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_current_dir")
	public function get_current_dir():String;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_current_file")
	public function get_current_file():String;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_current_path")
	public function get_current_path():String;
#if use_properties
	public extern inline function set_current_dir(v: String): String {
		set_current_dir_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_current_dir")
	@:native("set_current_dir")
	public function set_current_dir_impl(dir:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_current_dir")
	public function set_current_dir(dir:String):Void;

#end
#if use_properties
	public extern inline function set_current_file(v: String): String {
		set_current_file_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_current_file")
	@:native("set_current_file")
	public function set_current_file_impl(file:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_current_file")
	public function set_current_file(file:String):Void;

#end
#if use_properties
	public extern inline function set_current_path(v: String): String {
		set_current_path_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_current_path")
	@:native("set_current_path")
	public function set_current_path_impl(path:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_current_path")
	public function set_current_path(path:String):Void;

#end
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(274150415)
	@:hash_compatibility(null)
	@:nativeName("set_file_mode")
	public function set_file_mode(mode:godot.EditorFileDialog_FileMode):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2681044145.)
	@:hash_compatibility(null)
	@:nativeName("get_file_mode")
	public function get_file_mode():godot.EditorFileDialog_FileMode;
	/**
		Returns the [VBoxContainer] used to display the file system.
		[b]Warning:[/b] This is a required internal node, removing and freeing it may cause a crash. If you wish to hide it or any of its children, use their [member CanvasItem.visible] property.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(915758477)
	@:hash_compatibility(null)
	@:nativeName("get_vbox")
	public function get_vbox():godot.VBoxContainer;
	/**
		Returns the LineEdit for the selected file.
		[b]Warning:[/b] This is a required internal node, removing and freeing it may cause a crash. If you wish to hide it or any of its children, use their [member CanvasItem.visible] property.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4071694264.)
	@:hash_compatibility(null)
	@:nativeName("get_line_edit")
	public function get_line_edit():godot.LineEdit;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3882893764.)
	@:hash_compatibility(null)
	@:nativeName("set_access")
	public function set_access(access:godot.EditorFileDialog_Access):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(778734016)
	@:hash_compatibility(null)
	@:nativeName("get_access")
	public function get_access():godot.EditorFileDialog_Access;
#if use_properties
	public extern inline function set_show_hidden_files(v: Bool): Bool {
		set_show_hidden_files_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_show_hidden_files")
	@:native("set_show_hidden_files")
	public function set_show_hidden_files_impl(show:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_show_hidden_files")
	public function set_show_hidden_files(show:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_showing_hidden_files")
	@:native("is_showing_hidden_files")
	public function get_show_hidden_files():Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3049004050.)
	@:hash_compatibility(null)
	@:nativeName("set_display_mode")
	public function set_display_mode(mode:godot.EditorFileDialog_DisplayMode):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3517174669.)
	@:hash_compatibility(null)
	@:nativeName("get_display_mode")
	public function get_display_mode():godot.EditorFileDialog_DisplayMode;
#if use_properties
	public extern inline function set_disable_overwrite_warning(v: Bool): Bool {
		set_disable_overwrite_warning_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_disable_overwrite_warning")
	@:native("set_disable_overwrite_warning")
	public function set_disable_overwrite_warning_impl(disable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_disable_overwrite_warning")
	public function set_disable_overwrite_warning(disable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_overwrite_warning_disabled")
	@:native("is_overwrite_warning_disabled")
	public function get_disable_overwrite_warning():Bool;
	/**
		Adds the given [param menu] to the side of the file dialog with the given [param title] text on top. Only one side menu is allowed.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(402368861)
	@:hash_compatibility(null)
	@:nativeName("add_side_menu")
	@:argMeta(1, ":default_value"("\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("\"\"")) #end
	public function add_side_menu(menu:godot.Control, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end title:String = "\"\""):Void;
	/**
		Shows the [EditorFileDialog] at the default size and position for file dialogs in the editor, and selects the file name if there is a current file.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("popup_file_dialog")
	public function popup_file_dialog():Void;
	/**
		Notify the [EditorFileDialog] that its view of the data is no longer accurate. Updates the view contents on next view update.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("invalidate")
	public function invalidate():Void;
	/**
		Signal arguments: (path: String)
		
		Emitted when a file is selected.
	**/
	@:signal
	@:nativeName("file_selected")
	@:signal_arg(0, "path", "String")
	public var file_selected : godot.Signal;
	/**
		Signal arguments: (paths: PackedStringArray)
		
		Emitted when multiple files are selected.
	**/
	@:signal
	@:nativeName("files_selected")
	@:signal_arg(0, "paths", "PackedStringArray")
	public var files_selected : godot.Signal;
	/**
		Signal arguments: (dir: String)
		
		Emitted when a directory is selected.
	**/
	@:signal
	@:nativeName("dir_selected")
	@:signal_arg(0, "dir", "String")
	public var dir_selected : godot.Signal;
	/**
		Signal arguments: (filter: String)
		
		Emitted when the filter for file names changes.
	**/
	@:signal
	@:nativeName("filename_filter_changed")
	@:signal_arg(0, "filter", "String")
	public var filename_filter_changed : godot.Signal;
}