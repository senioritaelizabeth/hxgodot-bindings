/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("PhysicsServer3D.ShapeType") #end @:is_bitfield(false) extern enum PhysicsServer3D_ShapeType {
	/**
		Constant for creating a world boundary shape (used by the [WorldBoundaryShape3D] resource).
	**/
	SHAPE_WORLD_BOUNDARY();
	/**
		Constant for creating a separation ray shape (used by the [SeparationRayShape3D] resource).
	**/
	SHAPE_SEPARATION_RAY();
	/**
		Constant for creating a sphere shape (used by the [SphereShape3D] resource).
	**/
	SHAPE_SPHERE();
	/**
		Constant for creating a box shape (used by the [BoxShape3D] resource).
	**/
	SHAPE_BOX();
	/**
		Constant for creating a capsule shape (used by the [CapsuleShape3D] resource).
	**/
	SHAPE_CAPSULE();
	/**
		Constant for creating a cylinder shape (used by the [CylinderShape3D] resource).
	**/
	SHAPE_CYLINDER();
	/**
		Constant for creating a convex polygon shape (used by the [ConvexPolygonShape3D] resource).
	**/
	SHAPE_CONVEX_POLYGON();
	/**
		Constant for creating a concave polygon (trimesh) shape (used by the [ConcavePolygonShape3D] resource).
	**/
	SHAPE_CONCAVE_POLYGON();
	/**
		Constant for creating a heightmap shape (used by the [HeightMapShape3D] resource).
	**/
	SHAPE_HEIGHTMAP();
	/**
		Constant used internally for a soft body shape. Any attempt to create this kind of shape results in an error.
	**/
	SHAPE_SOFT_BODY();
	/**
		Constant used internally for a custom shape. Any attempt to create this kind of shape results in an error when using Godot Physics or Jolt Physics.
	**/
	SHAPE_CUSTOM();
}