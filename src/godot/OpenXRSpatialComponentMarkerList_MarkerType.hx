/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRSpatialComponentMarkerList.MarkerType") #end @:is_bitfield(false) extern enum OpenXRSpatialComponentMarkerList_MarkerType {
	/**
		Unknown or unset marker type.
	**/
	MARKER_TYPE_UNKNOWN();
	/**
		Marker based on a QR code.
	**/
	MARKER_TYPE_QRCODE();
	/**
		Marker based on a micro QR code.
	**/
	MARKER_TYPE_MICRO_QRCODE();
	/**
		Marker based on an Aruco code.
	**/
	MARKER_TYPE_ARUCO();
	/**
		Marker based on an April Tag.
	**/
	MARKER_TYPE_APRIL_TAG();
	/**
		Maximum value for this enum.
	**/
	MARKER_TYPE_MAX();
}