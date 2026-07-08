/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRSpatialComponentPlaneAlignmentList.PlaneAlignment") #end @:is_bitfield(false) extern enum OpenXRSpatialComponentPlaneAlignmentList_PlaneAlignment {
	/**
		Plane is facing upward.
	**/
	PLANE_ALIGNMENT_HORIZONTAL_UPWARD();
	/**
		Plane is facing downwards.
	**/
	PLANE_ALIGNMENT_HORIZONTAL_DOWNWARD();
	/**
		Plane is vertically aligned.
	**/
	PLANE_ALIGNMENT_VERTICAL();
	/**
		Plane has an arbitrary alignment.
	**/
	PLANE_ALIGNMENT_ARBITRARY();
}