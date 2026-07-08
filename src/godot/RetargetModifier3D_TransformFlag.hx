/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RetargetModifier3D.TransformFlag") #end @:is_bitfield(true) extern enum RetargetModifier3D_TransformFlag {
	/**
		If set, allows to retarget the position.
	**/
	TRANSFORM_FLAG_POSITION();
	/**
		If set, allows to retarget the rotation.
	**/
	TRANSFORM_FLAG_ROTATION();
	/**
		If set, allows to retarget the scale.
	**/
	TRANSFORM_FLAG_SCALE();
	/**
		If set, allows to retarget the position/rotation/scale.
	**/
	TRANSFORM_FLAG_ALL();
}