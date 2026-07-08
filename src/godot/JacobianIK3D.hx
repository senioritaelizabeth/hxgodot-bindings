/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[JacobianIK3D] calculates rotations for all joints simultaneously, producing natural and smooth movement. It is particularly suited for biological animations.
	The resulting twist around the forward vector will always be kept from the previous pose.
	[b]Note:[/b] It converges more slowly than other IK solvers, leading to gentler and less immediate tracking of targets.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class JacobianIK3D extends godot.IterateIK3D {
	public function new();
}