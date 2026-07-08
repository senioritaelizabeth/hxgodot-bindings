/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("EditorExportPlatform.ExportMessageType") #end @:is_bitfield(false) extern enum EditorExportPlatform_ExportMessageType {
	/**
		Invalid message type used as the default value when no type is specified.
	**/
	EXPORT_MESSAGE_NONE();
	/**
		Message type for informational messages that have no effect on the export.
	**/
	EXPORT_MESSAGE_INFO();
	/**
		Message type for warning messages that should be addressed but still allow to complete the export.
	**/
	EXPORT_MESSAGE_WARNING();
	/**
		Message type for error messages that must be addressed and fail the export.
	**/
	EXPORT_MESSAGE_ERROR();
}