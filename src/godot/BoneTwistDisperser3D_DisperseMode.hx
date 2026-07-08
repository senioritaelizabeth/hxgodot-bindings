/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("BoneTwistDisperser3D.DisperseMode") #end @:is_bitfield(false) extern enum BoneTwistDisperser3D_DisperseMode {
	/**
		Assign amounts so that they monotonically increase from [code]0.0[/code] to [code]1.0[/code], ensuring all weights are equal. For example, with five joints, the amounts would be [code]0.2[/code], [code]0.4[/code], [code]0.6[/code], [code]0.8[/code], and [code]1.0[/code] starting from the root bone.
	**/
	DISPERSE_MODE_EVEN();
	/**
		Assign amounts so that they monotonically increase from [code]0.0[/code] to [code]1.0[/code], based on the length of the bones between joint segments. See also [method set_weight_position].
	**/
	DISPERSE_MODE_WEIGHTED();
	/**
		You can assign arbitrary amounts to the joint list. See also [method set_joint_twist_amount].
		When [method is_end_bone_extended] is [code]false[/code], a child of the reference bone exists solely to determine the twist axis, so its custom amount has absolutely no effect at all.
	**/
	DISPERSE_MODE_CUSTOM();
}