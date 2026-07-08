/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This is the default binding modifier editor used in the OpenXR action map.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("editor") @:is_resource(false) @:is_node(true) extern class OpenXRBindingModifierEditor extends godot.PanelContainer {
	public function new();
	/**
		Returns the [OpenXRBindingModifier] currently being edited.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2930765082.)
	@:hash_compatibility(null)
	@:nativeName("get_binding_modifier")
	public function get_binding_modifier():godot.OpenXRBindingModifier;
	/**
		Setup this editor for the provided [param action_map] and [param binding_modifier].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1284787389)
	@:hash_compatibility(null)
	@:nativeName("setup")
	public function setup(action_map:godot.OpenXRActionMap, binding_modifier:godot.OpenXRBindingModifier):Void;
	/**
		Signal arguments: (binding_modifier_editor: Object)
		
		Signal emitted when the user presses the delete binding modifier button for this modifier.
	**/
	@:signal
	@:nativeName("binding_modifier_removed")
	@:signal_arg(0, "binding_modifier_editor", "Object")
	public var binding_modifier_removed : godot.Signal;
}