/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This class handles the OpenXR marker tracking spatial entity extension.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class OpenXRSpatialMarkerTrackingCapability extends godot.OpenXRExtensionWrapper {
	public function new();
	/**
		Returns [code]true[/code] if QR code marker tracking is supported by the current device.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_qrcode_supported")
	public function is_qrcode_supported():Bool;
	/**
		Returns [code]true[/code] if micro QR code marker tracking is supported by the current device.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_micro_qrcode_supported")
	public function is_micro_qrcode_supported():Bool;
	/**
		Returns [code]true[/code] if Aruco marker tracking is supported by the current device.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_aruco_supported")
	public function is_aruco_supported():Bool;
	/**
		Returns [code]true[/code] if April tag marker tracking is supported by the current device.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_april_tag_supported")
	public function is_april_tag_supported():Bool;
}