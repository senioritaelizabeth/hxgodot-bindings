/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRSpatialComponentPlaneSemanticLabelList.PlaneSemanticLabel") #end @:is_bitfield(false) extern enum OpenXRSpatialComponentPlaneSemanticLabelList_PlaneSemanticLabel {
	/**
		Uncategorized plane.
	**/
	PLANE_SEMANTIC_LABEL_UNCATEGORIZED();
	/**
		Plane represents a floor.
	**/
	PLANE_SEMANTIC_LABEL_FLOOR();
	/**
		Plane represents a wall.
	**/
	PLANE_SEMANTIC_LABEL_WALL();
	/**
		Plane represents a ceiling.
	**/
	PLANE_SEMANTIC_LABEL_CEILING();
	/**
		Plane represents the surface of a table.
	**/
	PLANE_SEMANTIC_LABEL_TABLE();
}