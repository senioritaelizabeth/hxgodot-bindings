/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Node.PhysicsInterpolationMode") #end @:is_bitfield(false) extern enum Node_PhysicsInterpolationMode {
	/**
		Inherits [member physics_interpolation_mode] from the node's parent. This is the default for any newly created node.
	**/
	PHYSICS_INTERPOLATION_MODE_INHERIT();
	/**
		Enables physics interpolation for this node and for children set to [constant PHYSICS_INTERPOLATION_MODE_INHERIT]. This is the default for the root node.
	**/
	PHYSICS_INTERPOLATION_MODE_ON();
	/**
		Disables physics interpolation for this node and for children set to [constant PHYSICS_INTERPOLATION_MODE_INHERIT].
	**/
	PHYSICS_INTERPOLATION_MODE_OFF();
}