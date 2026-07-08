/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("PhysicalBone3D.JointType") #end @:is_bitfield(false) extern enum PhysicalBone3D_JointType {
	/**
		No joint is applied to the PhysicsBone3D.
	**/
	JOINT_TYPE_NONE();
	/**
		A pin joint is applied to the PhysicsBone3D.
	**/
	JOINT_TYPE_PIN();
	/**
		A cone joint is applied to the PhysicsBone3D.
	**/
	JOINT_TYPE_CONE();
	/**
		A hinge joint is applied to the PhysicsBone3D.
	**/
	JOINT_TYPE_HINGE();
	/**
		A slider joint is applied to the PhysicsBone3D.
	**/
	JOINT_TYPE_SLIDER();
	/**
		A 6 degrees of freedom joint is applied to the PhysicsBone3D.
	**/
	JOINT_TYPE_6DOF();
}