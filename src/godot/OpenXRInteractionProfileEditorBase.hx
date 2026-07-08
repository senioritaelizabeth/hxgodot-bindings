/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This is a base class for interaction profile editors used by the OpenXR action map editor. It can be used to create bespoke editors for specific interaction profiles.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(false) @:api_type("editor") @:is_resource(false) @:is_node(true) extern class OpenXRInteractionProfileEditorBase extends godot.HBoxContainer {
	public function new();
	/**
		Setup this editor for the provided [param action_map] and [param interaction_profile].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(421962938)
	@:hash_compatibility(null)
	@:nativeName("setup")
	public function setup(action_map:godot.OpenXRActionMap, interaction_profile:godot.OpenXRInteractionProfile):Void;
}