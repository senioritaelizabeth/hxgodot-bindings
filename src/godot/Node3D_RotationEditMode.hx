/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Node3D.RotationEditMode") #end @:is_bitfield(false) extern enum Node3D_RotationEditMode {
	/**
		The rotation is edited using a [Vector3] in [url=https://en.wikipedia.org/wiki/Euler_angles]Euler angles[/url].
	**/
	ROTATION_EDIT_MODE_EULER();
	/**
		The rotation is edited using a [Quaternion].
	**/
	ROTATION_EDIT_MODE_QUATERNION();
	/**
		The rotation is edited using a [Basis]. In this mode, the raw [member basis]'s axes can be freely modified, but the [member scale] property is not available.
	**/
	ROTATION_EDIT_MODE_BASIS();
}