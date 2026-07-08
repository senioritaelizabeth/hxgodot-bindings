/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The visibility mask allows us to black out the part of the render result that is invisible due to lens distortion.
	As this is rendered first, it prevents fragments with expensive lighting calculations to be processed as they are discarded through z-checking.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class OpenXRVisibilityMask extends godot.VisualInstance3D {
	public function new();
}