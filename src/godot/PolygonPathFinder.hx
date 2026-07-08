/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class PolygonPathFinder extends godot.Resource {
	public function new();
#if !use_properties
	@:index(null)
	@:getter("_get_data")
	@:setter("_set_data")
	public var data : godot.Dictionary;
#end
	/**
		Sets up [PolygonPathFinder] with an array of points that define the vertices of the polygon, and an array of indices that determine the edges of the polygon.
		The length of [param connections] must be even, returns an error if odd.
		[codeblocks]
		[gdscript]
		var polygon_path_finder = PolygonPathFinder.new()
		var points = [Vector2(0.0, 0.0), Vector2(1.0, 0.0), Vector2(0.0, 1.0)]
		var connections = [0, 1, 1, 2, 2, 0]
		polygon_path_finder.setup(points, connections)
		[/gdscript]
		[csharp]
		var polygonPathFinder = new PolygonPathFinder();
		Vector2[] points =
		[
		    new Vector2(0.0f, 0.0f),
		    new Vector2(1.0f, 0.0f),
		    new Vector2(0.0f, 1.0f)
		];
		int[] connections = [0, 1, 1, 2, 2, 0];
		polygonPathFinder.Setup(points, connections);
		[/csharp]
		[/codeblocks]
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3251786936.)
	@:hash_compatibility(null)
	@:nativeName("setup")
	public function setup(points:godot.PackedVector2Array, connections:godot.PackedInt32Array):Void;
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1562168077)
	@:hash_compatibility(null)
	@:nativeName("find_path")
	public function find_path(from:godot.Vector2, to:godot.Vector2):godot.PackedVector2Array;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3932192302.)
	@:hash_compatibility(null)
	@:nativeName("get_intersections")
	public function get_intersections(from:godot.Vector2, to:godot.Vector2):godot.PackedVector2Array;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2656412154.)
	@:hash_compatibility(null)
	@:nativeName("get_closest_point")
	public function get_closest_point(point:godot.Vector2):godot.Vector2;
	/**
		Returns [code]true[/code] if [param point] falls inside the polygon area.
		[codeblocks]
		[gdscript]
		var polygon_path_finder = PolygonPathFinder.new()
		var points = [Vector2(0.0, 0.0), Vector2(1.0, 0.0), Vector2(0.0, 1.0)]
		var connections = [0, 1, 1, 2, 2, 0]
		polygon_path_finder.setup(points, connections)
		print(polygon_path_finder.is_point_inside(Vector2(0.2, 0.2))) # Prints true
		print(polygon_path_finder.is_point_inside(Vector2(1.0, 1.0))) # Prints false
		[/gdscript]
		[csharp]
		var polygonPathFinder = new PolygonPathFinder();
		Vector2[] points =
		[
		    new Vector2(0.0f, 0.0f),
		    new Vector2(1.0f, 0.0f),
		    new Vector2(0.0f, 1.0f)
		];
		int[] connections = [0, 1, 1, 2, 2, 0];
		polygonPathFinder.Setup(points, connections);
		GD.Print(polygonPathFinder.IsPointInside(new Vector2(0.2f, 0.2f))); // Prints True
		GD.Print(polygonPathFinder.IsPointInside(new Vector2(1.0f, 1.0f))); // Prints False
		[/csharp]
		[/codeblocks]
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(556197845)
	@:hash_compatibility(null)
	@:nativeName("is_point_inside")
	public function is_point_inside(point:godot.Vector2):Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_point_penalty")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_point_penalty(@:meta("int32") idx:Int, @:meta("float") penalty:Float):Void;
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_point_penalty")
	@:argMeta(0, ":meta"("int32"))
	public function get_point_penalty(@:meta("int32") idx:Int):Float;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1639390495)
	@:hash_compatibility(null)
	@:nativeName("get_bounds")
	public function get_bounds():godot.Rect2;
}