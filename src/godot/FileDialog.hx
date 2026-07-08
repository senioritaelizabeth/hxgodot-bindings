/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[FileDialog] is a preset dialog used to choose files and directories in the filesystem. It supports filter masks. [FileDialog] automatically sets its window title according to the [member file_mode]. If you want to use a custom title, disable this by setting [member mode_overrides_title] to [code]false[/code].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class FileDialog extends godot.ConfirmationDialog {
	public function new();
#if use_properties
	/**
		If [code]true[/code], changing the [member file_mode] property will set the window title accordingly (e.g. setting [member file_mode] to [constant FILE_MODE_OPEN_FILE] will change the window title to "Open a File").
	**/
	@:index(null)
	@:getter("is_mode_overriding_title")
	@:setter("set_mode_overrides_title")
	public var mode_overrides_title(get, set) : Bool;
#else

	/**
		If [code]true[/code], changing the [member file_mode] property will set the window title accordingly (e.g. setting [member file_mode] to [constant FILE_MODE_OPEN_FILE] will change the window title to "Open a File").
	**/
	@:index(null)
	@:getter("is_mode_overriding_title")
	@:setter("set_mode_overrides_title")
	public var mode_overrides_title : Bool;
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
#if !use_properties
	/**
		The file system access scope. See [enum Access] constants.
		[b]Warning:[/b] In Web builds, FileDialog cannot access the host file system. In sandboxed Linux and macOS environments, [member use_native_dialog] is automatically used to allow limited access to host file system.
	**/
	@:index(null)
	@:getter("get_access")
	@:setter("set_access")
	public var access : Int;
#end
#if use_properties
	/**
		If non-empty, the given sub-folder will be "root" of this [FileDialog], i.e. user won't be able to go to its parent directory.
		[b]Note:[/b] This property is ignored by native file dialogs.
	**/
	@:index(null)
	@:getter("get_root_subfolder")
	@:setter("set_root_subfolder")
	@:reassignOnSubfieldEdit(set_root_subfolder_impl)
	public var root_subfolder(get, set) : String;
#else

	/**
		If non-empty, the given sub-folder will be "root" of this [FileDialog], i.e. user won't be able to go to its parent directory.
		[b]Note:[/b] This property is ignored by native file dialogs.
	**/
	@:index(null)
	@:getter("get_root_subfolder")
	@:setter("set_root_subfolder")
	public var root_subfolder : String;
#end
#if use_properties
	/**
		The available file type filters. Each filter string in the array should be formatted like this: [code]*.png,*.jpg,*.jpeg;Image Files;image/png,image/jpeg[/code]. The description text of the filter is optional and can be omitted. Both file extensions and MIME type should be always set.
		[b]Note:[/b] Embedded file dialog and Windows file dialog support only file extensions, while Android, Linux, and macOS file dialogs also support MIME types.
	**/
	@:index(null)
	@:getter("get_filters")
	@:setter("set_filters")
	@:reassignOnSubfieldEdit(set_filters_impl)
	public var filters(get, set) : godot.PackedStringArray;
#else

	/**
		The available file type filters. Each filter string in the array should be formatted like this: [code]*.png,*.jpg,*.jpeg;Image Files;image/png,image/jpeg[/code]. The description text of the filter is optional and can be omitted. Both file extensions and MIME type should be always set.
		[b]Note:[/b] Embedded file dialog and Windows file dialog support only file extensions, while Android, Linux, and macOS file dialogs also support MIME types.
	**/
	@:index(null)
	@:getter("get_filters")
	@:setter("set_filters")
	public var filters : godot.PackedStringArray;
#end
#if use_properties
	/**
		The filter for file names (case-insensitive). When set to a non-empty string, only files that contains the substring will be shown. [member filename_filter] can be edited by the user with the filter button at the top of the file dialog.
		See also [member filters], which should be used to restrict the file types that can be selected instead of [member filename_filter] which is meant to be set by the user.
	**/
	@:index(null)
	@:getter("get_filename_filter")
	@:setter("set_filename_filter")
	@:reassignOnSubfieldEdit(set_filename_filter_impl)
	public var filename_filter(get, set) : String;
#else

	/**
		The filter for file names (case-insensitive). When set to a non-empty string, only files that contains the substring will be shown. [member filename_filter] can be edited by the user with the filter button at the top of the file dialog.
		See also [member filters], which should be used to restrict the file types that can be selected instead of [member filename_filter] which is meant to be set by the user.
	**/
	@:index(null)
	@:getter("get_filename_filter")
	@:setter("set_filename_filter")
	public var filename_filter : String;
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
		If [code]true[/code], the dialog will show hidden files.
		[b]Note:[/b] This property is ignored by native file dialogs on Android and Linux.
	**/
	@:index(null)
	@:getter("is_showing_hidden_files")
	@:setter("set_show_hidden_files")
	public var show_hidden_files(get, set) : Bool;
#else

	/**
		If [code]true[/code], the dialog will show hidden files.
		[b]Note:[/b] This property is ignored by native file dialogs on Android and Linux.
	**/
	@:index(null)
	@:getter("is_showing_hidden_files")
	@:setter("set_show_hidden_files")
	public var show_hidden_files : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], and if supported by the current [DisplayServer], OS native dialog will be used instead of custom one.
		[b]Note:[/b] On Android, it is only supported when using [constant ACCESS_FILESYSTEM]. For access mode [constant ACCESS_RESOURCES] and [constant ACCESS_USERDATA], the system will fall back to custom FileDialog.
		[b]Note:[/b] On Linux and macOS, sandboxed apps always use native dialogs to access the host file system.
		[b]Note:[/b] On macOS, sandboxed apps will save security-scoped bookmarks to retain access to the opened folders across multiple sessions. Use [method OS.get_granted_permissions] to get a list of saved bookmarks.
		[b]Note:[/b] Native dialogs are isolated from the base process, file dialog properties can't be modified once the dialog is shown.
	**/
	@:index(null)
	@:getter("get_use_native_dialog")
	@:setter("set_use_native_dialog")
	public var use_native_dialog(get, set) : Bool;
#else

	/**
		If [code]true[/code], and if supported by the current [DisplayServer], OS native dialog will be used instead of custom one.
		[b]Note:[/b] On Android, it is only supported when using [constant ACCESS_FILESYSTEM]. For access mode [constant ACCESS_RESOURCES] and [constant ACCESS_USERDATA], the system will fall back to custom FileDialog.
		[b]Note:[/b] On Linux and macOS, sandboxed apps always use native dialogs to access the host file system.
		[b]Note:[/b] On macOS, sandboxed apps will save security-scoped bookmarks to retain access to the opened folders across multiple sessions. Use [method OS.get_granted_permissions] to get a list of saved bookmarks.
		[b]Note:[/b] Native dialogs are isolated from the base process, file dialog properties can't be modified once the dialog is shown.
	**/
	@:index(null)
	@:getter("get_use_native_dialog")
	@:setter("set_use_native_dialog")
	public var use_native_dialog : Bool;
#end
#if use_properties
	/**
		The current working directory of the file dialog.
		[b]Note:[/b] For native file dialogs, this property is only treated as a hint and may not be respected by specific OS implementations.
	**/
	@:index(null)
	@:getter("get_current_dir")
	@:setter("set_current_dir")
	@:reassignOnSubfieldEdit(set_current_dir_impl)
	public var current_dir(get, set) : String;
#else

	/**
		The current working directory of the file dialog.
		[b]Note:[/b] For native file dialogs, this property is only treated as a hint and may not be respected by specific OS implementations.
	**/
	@:index(null)
	@:getter("get_current_dir")
	@:setter("set_current_dir")
	public var current_dir : String;
#end
#if use_properties
	/**
		The currently selected file of the file dialog.
	**/
	@:index(null)
	@:getter("get_current_file")
	@:setter("set_current_file")
	@:reassignOnSubfieldEdit(set_current_file_impl)
	public var current_file(get, set) : String;
#else

	/**
		The currently selected file of the file dialog.
	**/
	@:index(null)
	@:getter("get_current_file")
	@:setter("set_current_file")
	public var current_file : String;
#end
#if use_properties
	/**
		The currently selected file path of the file dialog.
	**/
	@:index(null)
	@:getter("get_current_path")
	@:setter("set_current_path")
	@:reassignOnSubfieldEdit(set_current_path_impl)
	public var current_path(get, set) : String;
#else

	/**
		The currently selected file path of the file dialog.
	**/
	@:index(null)
	@:getter("get_current_path")
	@:setter("set_current_path")
	public var current_path : String;
#end
	/**
		Clear all the added filters in the dialog.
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
		Adds a comma-delimited file name [param filter] option to the [FileDialog] with an optional [param description], which restricts what files can be picked.
		A [param filter] should be of the form [code]"filename.extension"[/code], where filename and extension can be [code]*[/code] to match any string. Filters starting with [code].[/code] (i.e. empty filenames) are not allowed.
		For example, a [param filter] of [code]"*.png, *.jpg"[/code] and a [param description] of [code]"Images"[/code] results in filter text "Images (*.png, *.jpg)".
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
#if use_properties
	public extern inline function set_filename_filter(v: String): String {
		set_filename_filter_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_filename_filter")
	@:native("set_filename_filter")
	public function set_filename_filter_impl(filter:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_filename_filter")
	public function set_filename_filter(filter:String):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_filename_filter")
	public function get_filename_filter():String;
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
#if use_properties
	public extern inline function set_mode_overrides_title(v: Bool): Bool {
		set_mode_overrides_title_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_mode_overrides_title")
	@:native("set_mode_overrides_title")
	public function set_mode_overrides_title_impl(_override:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_mode_overrides_title")
	public function set_mode_overrides_title(_override:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_mode_overriding_title")
	@:native("is_mode_overriding_title")
	public function get_mode_overrides_title():Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3654936397.)
	@:hash_compatibility(null)
	@:nativeName("set_file_mode")
	public function set_file_mode(mode:godot.FileDialog_FileMode):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4074825319.)
	@:hash_compatibility(null)
	@:nativeName("get_file_mode")
	public function get_file_mode():godot.FileDialog_FileMode;
	/**
		Returns the vertical box container of the dialog, custom controls can be added to it.
		[b]Warning:[/b] This is a required internal node, removing and freeing it may cause a crash. If you wish to hide it or any of its children, use their [member CanvasItem.visible] property.
		[b]Note:[/b] Changes to this node are ignored by native file dialogs, use [method add_option] to add custom elements to the dialog instead.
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
	@:hash(4104413466.)
	@:hash_compatibility(null)
	@:nativeName("set_access")
	public function set_access(access:godot.FileDialog_Access):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3344081076.)
	@:hash_compatibility(null)
	@:nativeName("get_access")
	public function get_access():godot.FileDialog_Access;
#if use_properties
	public extern inline function set_root_subfolder(v: String): String {
		set_root_subfolder_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_root_subfolder")
	@:native("set_root_subfolder")
	public function set_root_subfolder_impl(dir:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_root_subfolder")
	public function set_root_subfolder(dir:String):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_root_subfolder")
	public function get_root_subfolder():String;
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
#if use_properties
	public extern inline function set_use_native_dialog(v: Bool): Bool {
		set_use_native_dialog_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_use_native_dialog")
	@:native("set_use_native_dialog")
	public function set_use_native_dialog_impl(native:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_use_native_dialog")
	public function set_use_native_dialog(native:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_use_native_dialog")
	public function get_use_native_dialog():Bool;
	/**
		Clear all currently selected items in the dialog.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("deselect_all")
	public function deselect_all():Void;
	/**
		Invalidate and update the current dialog content list.
		[b]Note:[/b] This method does nothing on native file dialogs.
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
		
		Emitted when the user selects a file by double-clicking it or pressing the [b]OK[/b] button.
	**/
	@:signal
	@:nativeName("file_selected")
	@:signal_arg(0, "path", "String")
	public var file_selected : godot.Signal;
	/**
		Signal arguments: (paths: PackedStringArray)
		
		Emitted when the user selects multiple files.
	**/
	@:signal
	@:nativeName("files_selected")
	@:signal_arg(0, "paths", "PackedStringArray")
	public var files_selected : godot.Signal;
	/**
		Signal arguments: (dir: String)
		
		Emitted when the user selects a directory.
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