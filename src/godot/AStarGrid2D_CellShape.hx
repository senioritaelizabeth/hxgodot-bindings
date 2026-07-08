/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("AStarGrid2D.CellShape") #end @:is_bitfield(false) extern enum AStarGrid2D_CellShape {
	/**
		Rectangular cell shape.
	**/
	CELL_SHAPE_SQUARE();
	/**
		Diamond cell shape (for isometric look). Cell coordinates layout where the horizontal axis goes up-right, and the vertical one goes down-right.
	**/
	CELL_SHAPE_ISOMETRIC_RIGHT();
	/**
		Diamond cell shape (for isometric look). Cell coordinates layout where the horizontal axis goes down-right, and the vertical one goes down-left.
	**/
	CELL_SHAPE_ISOMETRIC_DOWN();
	/**
		Represents the size of the [enum CellShape] enum.
	**/
	CELL_SHAPE_MAX();
}