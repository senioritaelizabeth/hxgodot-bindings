/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Represents the configuration of an export preset, as created by the editor's export dialog. An [EditorExportPreset] instance is intended to be used a read-only configuration passed to the [EditorExportPlatform] methods when exporting the project.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(false) @:api_type("editor") @:is_resource(true) @:is_node(false) extern class EditorExportPreset extends godot.RefCounted {
	public function new();
	/**
		Returns [code]true[/code] if the preset has the property named [param property].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("has")
	public function has(property:godot.StringName):Bool;
	/**
		Returns array of files to export.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_files_to_export")
	public function get_files_to_export():godot.PackedStringArray;
	/**
		Returns a dictionary of files selected in the "Resources" tab of the export dialog. The dictionary's keys are file paths, and its values are the corresponding export modes: [code]"strip"[/code], [code]"keep"[/code], or [code]"remove"[/code]. See also [method get_file_export_mode].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3102165223.)
	@:hash_compatibility(null)
	@:nativeName("get_customized_files")
	public function get_customized_files():godot.Dictionary;
	/**
		Returns the number of files selected in the "Resources" tab of the export dialog.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_customized_files_count")
	public function get_customized_files_count():Int;
	/**
		Returns [code]true[/code] if the file at the specified [param path] will be exported.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2323990056.)
	@:hash_compatibility(null)
	@:nativeName("has_export_file")
	public function has_export_file(path:String):Bool;
	/**
		Returns file export mode for the specified file.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(407825436)
	@:hash_compatibility(null)
	@:nativeName("get_file_export_mode")
	@:argMeta(1, ":default_value"("EditorExportPreset.FileExportMode.MODE_FILE_NOT_CUSTOMIZED"))
	#if gdscript @:argMeta(1, ":noNullPad"("EditorExportPreset.FileExportMode.MODE_FILE_NOT_CUSTOMIZED")) #end
	public function get_file_export_mode(path:String, @:default_value("EditorExportPreset.FileExportMode.MODE_FILE_NOT_CUSTOMIZED") #if gdscript @:noNullPad("EditorExportPreset.FileExportMode.MODE_FILE_NOT_CUSTOMIZED") #end _default:godot.EditorExportPreset_FileExportMode = godot.EditorExportPreset_FileExportMode.MODE_FILE_NOT_CUSTOMIZED):godot.EditorExportPreset_FileExportMode;
	/**
		Returns the value of the setting identified by [param name] using export preset feature tag overrides instead of current OS features.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2138907829)
	@:hash_compatibility(null)
	@:nativeName("get_project_setting")
	public function get_project_setting(name:godot.StringName):Dynamic;
	/**
		Returns this export preset's name.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_preset_name")
	public function get_preset_name():String;
	/**
		Returns [code]true[/code] if the "Runnable" toggle is enabled in the export dialog.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_runnable")
	public function is_runnable():Bool;
	/**
		Returns [code]true[/code] if the "Advanced" toggle is enabled in the export dialog.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("are_advanced_options_enabled")
	public function are_advanced_options_enabled():Bool;
	/**
		Returns [code]true[/code] if the dedicated server export mode is selected in the export dialog.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_dedicated_server")
	public function is_dedicated_server():Bool;
	/**
		Returns export file filter mode selected in the "Resources" tab of the export dialog.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4227045696.)
	@:hash_compatibility(null)
	@:nativeName("get_export_filter")
	public function get_export_filter():godot.EditorExportPreset_ExportFilter;
	/**
		Returns file filters to include during export.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_include_filter")
	public function get_include_filter():String;
	/**
		Returns file filters to exclude during export.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_exclude_filter")
	public function get_exclude_filter():String;
	/**
		Returns a comma-separated list of custom features added to this preset, as a string. See [url=$DOCS_URL/tutorials/export/feature_tags.html]Feature tags[/url] in the documentation for more information.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_custom_features")
	public function get_custom_features():String;
	/**
		Returns the list of packs on which to base a patch export on.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_patches")
	public function get_patches():godot.PackedStringArray;
	/**
		Returns export target path.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_export_path")
	public function get_export_path():String;
	/**
		Returns file filters to include during PCK encryption.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_encryption_in_filter")
	public function get_encryption_in_filter():String;
	/**
		Returns file filters to exclude during PCK encryption.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_encryption_ex_filter")
	public function get_encryption_ex_filter():String;
	/**
		Returns [code]true[/code] if PCK encryption is enabled in the export dialog.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_encrypt_pck")
	public function get_encrypt_pck():Bool;
	/**
		Returns [code]true[/code] if PCK directory encryption is enabled in the export dialog.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_encrypt_directory")
	public function get_encrypt_directory():Bool;
	/**
		Returns PCK encryption key.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_encryption_key")
	public function get_encryption_key():String;
	/**
		Returns the export mode used by GDScript files. [code]0[/code] for "Text", [code]1[/code] for "Binary tokens", and [code]2[/code] for "Compressed binary tokens (smaller files)".
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2835358398.)
	@:hash_compatibility([3905245786.])
	@:nativeName("get_script_export_mode")
	public function get_script_export_mode():godot.EditorExportPreset_ScriptExportMode;
	/**
		Returns export option value or value of environment variable if it is set.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(389838787)
	@:hash_compatibility(null)
	@:nativeName("get_or_env")
	public function get_or_env(name:godot.StringName, env_var:String):Dynamic;
	/**
		Returns the preset's version number, or fall back to the [member ProjectSettings.application/config/version] project setting if set to an empty string.
		If [param windows_version] is [code]true[/code], formats the returned version number to be compatible with Windows executable metadata.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1132184663)
	@:hash_compatibility(null)
	@:nativeName("get_version")
	public function get_version(name:godot.StringName, windows_version:Bool):String;
}