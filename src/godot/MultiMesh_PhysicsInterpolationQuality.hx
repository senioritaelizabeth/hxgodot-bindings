/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("MultiMesh.PhysicsInterpolationQuality") #end @:is_bitfield(false) extern enum MultiMesh_PhysicsInterpolationQuality {
	/**
		Always interpolate using Basis lerping, which can produce warping artifacts in some situations.
	**/
	INTERP_QUALITY_FAST();
	/**
		Attempt to interpolate using Basis slerping (spherical linear interpolation) where possible, otherwise fall back to lerping.
	**/
	INTERP_QUALITY_HIGH();
}