/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("NavigationPolygon.SamplePartitionType") #end @:is_bitfield(false) extern enum NavigationPolygon_SamplePartitionType {
	/**
		Convex partitioning that results in a navigation mesh with convex polygons.
	**/
	SAMPLE_PARTITION_CONVEX_PARTITION();
	/**
		Triangulation partitioning that results in a navigation mesh with triangle polygons.
	**/
	SAMPLE_PARTITION_TRIANGULATE();
	/**
		Represents the size of the [enum SamplePartitionType] enum.
	**/
	SAMPLE_PARTITION_MAX();
}