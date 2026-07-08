/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	External [EditorExportPlatform] implementations should inherit from this class.
	To use [EditorExportPlatform], register it using the [method EditorPlugin.add_export_platform] method first.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("editor") @:is_resource(true) @:is_node(false) extern class EditorExportPlatformExtension extends godot.EditorExportPlatform {
	public function new();
	/**
		[b]Required.[/b]
		Returns array of platform specific features for the specified [param preset].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1387456631)
	@:hash_compatibility(null)
	@:nativeName("_get_preset_features")
	public function _get_preset_features(preset:godot.EditorExportPreset):godot.PackedStringArray;
	/**
		[b]Optional.[/b]
		Returns [code]true[/code] if specified file is a valid executable (native executable or script) for the target platform.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3927539163.)
	@:hash_compatibility(null)
	@:nativeName("_is_executable")
	public function _is_executable(path:String):Bool;
	/**
		[b]Optional.[/b]
		Returns a property list, as an [Array] of dictionaries. Each [Dictionary] must at least contain the [code]name: StringName[/code] and [code]type: Variant.Type[/code] entries.
		Additionally, the following keys are supported:
		- [code]hint: PropertyHint[/code]
		- [code]hint_string: String[/code]
		- [code]usage: PropertyUsageFlags[/code]
		- [code]class_name: StringName[/code]
		- [code]default_value: Variant[/code], default value of the property.
		- [code]update_visibility: bool[/code], if set to [code]true[/code], [method _get_export_option_visibility] is called for each property when this property is changed.
		- [code]required: bool[/code], if set to [code]true[/code], this property warnings are critical, and should be resolved to make export possible. This value is a hint for the [method _has_valid_export_configuration] implementation, and not used by the engine directly.
		See also [method Object._get_property_list].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("_get_export_options")
	public function _get_export_options():Array<godot.Dictionary>;
	/**
		[b]Optional.[/b]
		Returns [code]true[/code] if export options list is changed and presets should be updated.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("_should_update_export_options")
	public function _should_update_export_options():Bool;
	/**
		[b]Optional.[/b]
		Validates [param option] and returns visibility for the specified [param preset]. Default implementation return [code]true[/code] for all options.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(969350244)
	@:hash_compatibility(null)
	@:nativeName("_get_export_option_visibility")
	public function _get_export_option_visibility(preset:godot.EditorExportPreset, option:String):Bool;
	/**
		[b]Optional.[/b]
		Validates [param option] and returns warning message for the specified [param preset]. Default implementation return empty string for all options.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(805886795)
	@:hash_compatibility(null)
	@:nativeName("_get_export_option_warning")
	public function _get_export_option_warning(preset:godot.EditorExportPreset, option:godot.StringName):String;
	/**
		[b]Required.[/b]
		Returns target OS name.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("_get_os_name")
	public function _get_os_name():String;
	/**
		[b]Required.[/b]
		Returns export platform name.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("_get_name")
	public function _get_name():String;
	/**
		[b]Required.[/b]
		Returns platform logo displayed in the export dialog, logo should be 32x32 adjusted to the current editor scale, see [method EditorInterface.get_editor_scale].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3635182373.)
	@:hash_compatibility(null)
	@:nativeName("_get_logo")
	public function _get_logo():godot.Texture2D;
	/**
		[b]Optional.[/b]
		Returns [code]true[/code] if one-click deploy options are changed and editor interface should be updated.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("_poll_export")
	public function _poll_export():Bool;
	/**
		[b]Optional.[/b]
		Returns number one-click deploy devices (or other one-click option displayed in the menu).
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("_get_options_count")
	public function _get_options_count():Int;
	/**
		[b]Optional.[/b]
		Returns tooltip of the one-click deploy menu button.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("_get_options_tooltip")
	public function _get_options_tooltip():String;
	/**
		[b]Optional.[/b]
		Returns one-click deploy menu item icon for the specified [param device], icon should be 16x16 adjusted to the current editor scale, see [method EditorInterface.get_editor_scale].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3991065292.)
	@:hash_compatibility(null)
	@:nativeName("_get_option_icon")
	@:argMeta(0, ":meta"("int32"))
	public function _get_option_icon(@:meta("int32") device:Int):godot.ImageTexture;
	/**
		[b]Optional.[/b]
		Returns one-click deploy menu item label for the specified [param device].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("_get_option_label")
	@:argMeta(0, ":meta"("int32"))
	public function _get_option_label(@:meta("int32") device:Int):String;
	/**
		[b]Optional.[/b]
		Returns one-click deploy menu item tooltip for the specified [param device].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("_get_option_tooltip")
	@:argMeta(0, ":meta"("int32"))
	public function _get_option_tooltip(@:meta("int32") device:Int):String;
	/**
		[b]Optional.[/b]
		Returns device architecture for one-click deploy.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("_get_device_architecture")
	@:argMeta(0, ":meta"("int32"))
	public function _get_device_architecture(@:meta("int32") device:Int):String;
	/**
		[b]Optional.[/b]
		Called by the editor before platform is unregistered.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_cleanup")
	public function _cleanup():Void;
	/**
		[b]Optional.[/b]
		This method is called when [param device] one-click deploy menu option is selected.
		Implementation should export project to a temporary location, upload and run it on the specific [param device], or perform another action associated with the menu item.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1726914928)
	@:hash_compatibility(null)
	@:nativeName("_run")
	@:argMeta(1, ":meta"("int32"))
	public function _run(preset:godot.EditorExportPreset, @:meta("int32") device:Int, debug_flags:godot.EditorExportPlatform_DebugFlags):godot.Error;
	/**
		[b]Optional.[/b]
		Returns icon of the one-click deploy menu button, icon should be 16x16 adjusted to the current editor scale, see [method EditorInterface.get_editor_scale].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3635182373.)
	@:hash_compatibility(null)
	@:nativeName("_get_run_icon")
	public function _get_run_icon():godot.Texture2D;
	/**
		[b]Optional.[/b]
		Returns [code]true[/code], if specified [param preset] is valid and can be exported. Use [method set_config_error] and [method set_config_missing_templates] to set error details.
		Usual implementation can call [method _has_valid_export_configuration] and [method _has_valid_project_configuration] to determine if export is possible.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(493961987)
	@:hash_compatibility(null)
	@:nativeName("_can_export")
	public function _can_export(preset:godot.EditorExportPreset, debug:Bool):Bool;
	/**
		[b]Required.[/b]
		Returns [code]true[/code] if export configuration is valid.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(493961987)
	@:hash_compatibility(null)
	@:nativeName("_has_valid_export_configuration")
	public function _has_valid_export_configuration(preset:godot.EditorExportPreset, debug:Bool):Bool;
	/**
		[b]Required.[/b]
		Returns [code]true[/code] if project configuration is valid.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3117166915.)
	@:hash_compatibility(null)
	@:nativeName("_has_valid_project_configuration")
	public function _has_valid_project_configuration(preset:godot.EditorExportPreset):Bool;
	/**
		[b]Required.[/b]
		Returns array of supported binary extensions for the full project export.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1387456631)
	@:hash_compatibility(null)
	@:nativeName("_get_binary_extensions")
	public function _get_binary_extensions(preset:godot.EditorExportPreset):godot.PackedStringArray;
	/**
		[b]Required.[/b]
		Creates a full project at [param path] for the specified [param preset].
		This method is called when "Export" button is pressed in the export dialog.
		This method implementation can call [method EditorExportPlatform.save_pack] or [method EditorExportPlatform.save_zip] to use default PCK/ZIP export process, or calls [method EditorExportPlatform.export_project_files] and implement custom callback for processing each exported file.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1328957260)
	@:hash_compatibility(null)
	@:nativeName("_export_project")
	public function _export_project(preset:godot.EditorExportPreset, debug:Bool, path:String, flags:godot.EditorExportPlatform_DebugFlags):godot.Error;
	/**
		[b]Optional.[/b]
		Creates a PCK archive at [param path] for the specified [param preset].
		This method is called when "Export PCK/ZIP" button is pressed in the export dialog, with "Export as Patch" disabled, and PCK is selected as a file type.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1328957260)
	@:hash_compatibility(null)
	@:nativeName("_export_pack")
	public function _export_pack(preset:godot.EditorExportPreset, debug:Bool, path:String, flags:godot.EditorExportPlatform_DebugFlags):godot.Error;
	/**
		[b]Optional.[/b]
		Create a ZIP archive at [param path] for the specified [param preset].
		This method is called when "Export PCK/ZIP" button is pressed in the export dialog, with "Export as Patch" disabled, and ZIP is selected as a file type.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1328957260)
	@:hash_compatibility(null)
	@:nativeName("_export_zip")
	public function _export_zip(preset:godot.EditorExportPreset, debug:Bool, path:String, flags:godot.EditorExportPlatform_DebugFlags):godot.Error;
	/**
		[b]Optional.[/b]
		Creates a patch PCK archive at [param path] for the specified [param preset], containing only the files that have changed since the last patch.
		This method is called when "Export PCK/ZIP" button is pressed in the export dialog, with "Export as Patch" enabled, and PCK is selected as a file type.
		[b]Note:[/b] The patches provided in [param patches] have already been loaded when this method is called and are merely provided as context. When empty the patches defined in the export preset have been loaded instead.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(454765315)
	@:hash_compatibility(null)
	@:nativeName("_export_pack_patch")
	public function _export_pack_patch(preset:godot.EditorExportPreset, debug:Bool, path:String, patches:godot.PackedStringArray, flags:godot.EditorExportPlatform_DebugFlags):godot.Error;
	/**
		[b]Optional.[/b]
		Create a ZIP archive at [param path] for the specified [param preset], containing only the files that have changed since the last patch.
		This method is called when "Export PCK/ZIP" button is pressed in the export dialog, with "Export as Patch" enabled, and ZIP is selected as a file type.
		[b]Note:[/b] The patches provided in [param patches] have already been loaded when this method is called and are merely provided as context. When empty the patches defined in the export preset have been loaded instead.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(454765315)
	@:hash_compatibility(null)
	@:nativeName("_export_zip_patch")
	public function _export_zip_patch(preset:godot.EditorExportPreset, debug:Bool, path:String, patches:godot.PackedStringArray, flags:godot.EditorExportPlatform_DebugFlags):godot.Error;
	/**
		[b]Required.[/b]
		Returns array of platform specific features.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("_get_platform_features")
	public function _get_platform_features():godot.PackedStringArray;
	/**
		[b]Optional.[/b]
		Returns protocol used for remote debugging. Default implementation return [code]tcp://[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("_get_debug_protocol")
	public function _get_debug_protocol():String;
	/**
		Sets current configuration error message text. This method should be called only from the [method _can_export], [method _has_valid_export_configuration], or [method _has_valid_project_configuration] implementations.
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3089850668.)
	@:hash_compatibility(null)
	@:nativeName("set_config_error")
	public function set_config_error(error_text:String):Void;
	/**
		Returns current configuration error message text. This method should be called only from the [method _can_export], [method _has_valid_export_configuration], or [method _has_valid_project_configuration] implementations.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_config_error")
	public function get_config_error():String;
	/**
		Set to [code]true[/code] is export templates are missing from the current configuration. This method should be called only from the [method _can_export], [method _has_valid_export_configuration], or [method _has_valid_project_configuration] implementations.
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1695273946)
	@:hash_compatibility(null)
	@:nativeName("set_config_missing_templates")
	public function set_config_missing_templates(missing_templates:Bool):Void;
	/**
		Returns [code]true[/code] is export templates are missing from the current configuration. This method should be called only from the [method _can_export], [method _has_valid_export_configuration], or [method _has_valid_project_configuration] implementations.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_config_missing_templates")
	public function get_config_missing_templates():Bool;
}