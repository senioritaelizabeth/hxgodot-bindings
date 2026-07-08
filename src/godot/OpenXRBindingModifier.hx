/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Binding modifier base class. Subclasses implement various modifiers that alter how an OpenXR runtime processes inputs.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(false) @:api_type("core") @:is_resource(true) @:is_node(false) extern class OpenXRBindingModifier extends godot.Resource {
	public function new();
	/**
		Return the description of this class that is used for the title bar of the binding modifier editor.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("_get_description")
	public function _get_description():String;
	/**
		Returns the data that is sent to OpenXR when submitting the suggested interacting bindings this modifier is a part of.
		[b]Note:[/b] This must be data compatible with an [code]XrBindingModificationBaseHeaderKHR[/code] structure.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2115431945)
	@:hash_compatibility(null)
	@:nativeName("_get_ip_modification")
	public function _get_ip_modification():godot.PackedByteArray;
}