/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("CopyTransformModifier3D.AxisFlag") #end @:is_bitfield(true) extern enum CopyTransformModifier3D_AxisFlag {
	/**
		If set, allows to process the X-axis.
	**/
	AXIS_FLAG_X();
	/**
		If set, allows to process the Y-axis.
	**/
	AXIS_FLAG_Y();
	/**
		If set, allows to process the Z-axis.
	**/
	AXIS_FLAG_Z();
	/**
		If set, allows to process the all axes.
	**/
	AXIS_FLAG_ALL();
}