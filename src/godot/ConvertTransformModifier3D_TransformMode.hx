/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("ConvertTransformModifier3D.TransformMode") #end @:is_bitfield(false) extern enum ConvertTransformModifier3D_TransformMode {
	/**
		Convert with position. Transfer the difference.
	**/
	TRANSFORM_MODE_POSITION();
	/**
		Convert with rotation. The angle is the roll for the specified axis.
	**/
	TRANSFORM_MODE_ROTATION();
	/**
		Convert with scale. Transfers the ratio, not the difference.
	**/
	TRANSFORM_MODE_SCALE();
}