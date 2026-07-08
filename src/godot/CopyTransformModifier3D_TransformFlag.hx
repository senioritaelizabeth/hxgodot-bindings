/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("CopyTransformModifier3D.TransformFlag") #end @:is_bitfield(true) extern enum CopyTransformModifier3D_TransformFlag {
	/**
		If set, allows to copy the position.
	**/
	TRANSFORM_FLAG_POSITION();
	/**
		If set, allows to copy the rotation.
	**/
	TRANSFORM_FLAG_ROTATION();
	/**
		If set, allows to copy the scale.
	**/
	TRANSFORM_FLAG_SCALE();
	/**
		If set, allows to copy the position/rotation/scale.
	**/
	TRANSFORM_FLAG_ALL();
}