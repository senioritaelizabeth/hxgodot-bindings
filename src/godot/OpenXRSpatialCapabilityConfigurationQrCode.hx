/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Configuration header for micro QR code markers. Pass this to [method OpenXRSpatialEntityExtension.create_spatial_context] to create a spatial context that can detect micro QR code markers.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class OpenXRSpatialCapabilityConfigurationQrCode extends godot.OpenXRSpatialCapabilityConfigurationBaseHeader {
	public function new();
	/**
		Returns the components enabled by this configuration.
		[b]Note:[/b] Only valid after this configuration was used to create a spatial context.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(235988956)
	@:hash_compatibility(null)
	@:nativeName("get_enabled_components")
	public function get_enabled_components():godot.PackedInt64Array;
}