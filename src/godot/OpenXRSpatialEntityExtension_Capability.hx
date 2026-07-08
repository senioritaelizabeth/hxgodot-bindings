/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRSpatialEntityExtension.Capability") #end @:is_bitfield(false) extern enum OpenXRSpatialEntityExtension_Capability {
	/**
		Plane tracking capability.
	**/
	CAPABILITY_PLANE_TRACKING();
	/**
		QR code based marker tracking capability.
	**/
	CAPABILITY_MARKER_TRACKING_QR_CODE();
	/**
		Micro QR code based marker tracking capability.
	**/
	CAPABILITY_MARKER_TRACKING_MICRO_QR_CODE();
	/**
		Aruco marker based marker tracking capability.
	**/
	CAPABILITY_MARKER_TRACKING_ARUCO_MARKER();
	/**
		April tag based marker tracking capability.
	**/
	CAPABILITY_MARKER_TRACKING_APRIL_TAG();
	/**
		Anchor capability.
	**/
	CAPABILITY_ANCHOR();
}