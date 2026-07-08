/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A 3D heightmap shape, intended for use in physics to provide a shape for a [CollisionShape3D]. This type is most commonly used for terrain with vertices placed in a fixed-width grid.
	The heightmap is represented as a 2D grid of height values, which represent the position of grid points on the Y axis. Grid points are spaced 1 unit apart on the X and Z axes, and the grid is centered on the origin of the [CollisionShape3D] node. Internally, each grid square is divided into two triangles.
	Due to the nature of the heightmap, it cannot be used to model overhangs or caves, which would require multiple vertices at the same vertical location. Holes can be punched through the collision by assigning [constant @GDScript.NAN] to the height of the desired vertices (this is supported in both GodotPhysics3D and Jolt Physics). You could then insert meshes with their own separate collision to provide overhangs, caves, and so on.
	[b]Performance:[/b] [HeightMapShape3D] is faster to check collisions against than [ConcavePolygonShape3D], but it is significantly slower than primitive shapes like [BoxShape3D].
	A heightmap collision shape can also be built by using an [Image] reference:
	[codeblocks]
	[gdscript]
	var heightmap_texture = ResourceLoader.load("res://heightmap_image.exr")
	var heightmap_image = heightmap_texture.get_image()
	heightmap_image.convert(Image.FORMAT_RF)
	
	var height_min = 0.0
	var height_max = 10.0
	
	update_map_data_from_image(heightmap_image, height_min, height_max)
	[/gdscript]
	[/codeblocks]
	[b]Note:[/b] If you need to use a spacing different than 1 unit, you can adjust the [member Node3D.scale] of the shape. However, keep in mind that GodotPhysics3D does not support non-uniform scaling: you'll need to scale the Y axis by the same amount as the X and Z axes, which means the values in [member map_data] will need to be pre-scaled by the inverse of that scale. Also note that GodotPhysics3D does not support scaling at all for dynamic bodies (that is, non-frozen [RigidBody3D] nodes); to use a scaled [HeightMapShape3D] with those, you will need to use Jolt Physics.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class HeightMapShape3D extends godot.Shape3D {
	public function new();
#if use_properties
	/**
		Number of vertices in the width of the heightmap. Changing this will resize the [member map_data].
	**/
	@:index(null)
	@:getter("get_map_width")
	@:setter("set_map_width")
	public var map_width(get, set) : Int;
#else

	/**
		Number of vertices in the width of the heightmap. Changing this will resize the [member map_data].
	**/
	@:index(null)
	@:getter("get_map_width")
	@:setter("set_map_width")
	public var map_width : Int;
#end
#if use_properties
	/**
		Number of vertices in the depth of the heightmap. Changing this will resize the [member map_data].
	**/
	@:index(null)
	@:getter("get_map_depth")
	@:setter("set_map_depth")
	public var map_depth(get, set) : Int;
#else

	/**
		Number of vertices in the depth of the heightmap. Changing this will resize the [member map_data].
	**/
	@:index(null)
	@:getter("get_map_depth")
	@:setter("set_map_depth")
	public var map_depth : Int;
#end
#if use_properties
	/**
		Heightmap data. The array's size must be equal to [member map_width] multiplied by [member map_depth].
	**/
	@:index(null)
	@:getter("get_map_data")
	@:setter("set_map_data")
	@:reassignOnSubfieldEdit(set_map_data_impl)
	public var map_data(get, set) : godot.PackedFloat32Array;
#else

	/**
		Heightmap data. The array's size must be equal to [member map_width] multiplied by [member map_depth].
	**/
	@:index(null)
	@:getter("get_map_data")
	@:setter("set_map_data")
	public var map_data : godot.PackedFloat32Array;
#end
#if use_properties
	public extern inline function set_map_width(v: Int): Int {
		set_map_width_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_map_width")
	@:native("set_map_width")
	@:argMeta(0, ":meta"("int32"))
	public function set_map_width_impl(@:meta("int32") width:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_map_width")
	@:argMeta(0, ":meta"("int32"))
	public function set_map_width(@:meta("int32") width:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_map_width")
	public function get_map_width():Int;
#if use_properties
	public extern inline function set_map_depth(v: Int): Int {
		set_map_depth_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_map_depth")
	@:native("set_map_depth")
	@:argMeta(0, ":meta"("int32"))
	public function set_map_depth_impl(@:meta("int32") height:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_map_depth")
	@:argMeta(0, ":meta"("int32"))
	public function set_map_depth(@:meta("int32") height:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_map_depth")
	public function get_map_depth():Int;
#if use_properties
	public extern inline function set_map_data(v: godot.PackedFloat32Array): godot.PackedFloat32Array {
		set_map_data_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2899603908.)
	@:hash_compatibility(null)
	@:nativeName("set_map_data")
	@:native("set_map_data")
	public function set_map_data_impl(data:godot.PackedFloat32Array):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2899603908.)
	@:hash_compatibility(null)
	@:nativeName("set_map_data")
	public function set_map_data(data:godot.PackedFloat32Array):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(675695659)
	@:hash_compatibility(null)
	@:nativeName("get_map_data")
	public function get_map_data():godot.PackedFloat32Array;
	/**
		Returns the smallest height value found in [member map_data]. Recalculates only when [member map_data] changes.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_min_height")
	public function get_min_height():Float;
	/**
		Returns the largest height value found in [member map_data]. Recalculates only when [member map_data] changes.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_max_height")
	public function get_max_height():Float;
	/**
		Updates [member map_data] with data read from an [Image] reference. Automatically resizes heightmap [member map_width] and [member map_depth] to fit the full image width and height.
		The image needs to be in either [constant Image.FORMAT_RF] (32 bit), [constant Image.FORMAT_RH] (16 bit), or [constant Image.FORMAT_R8] (8 bit).
		Each image pixel is read in as a float on the range from [code]0.0[/code] (black pixel) to [code]1.0[/code] (white pixel). This range value gets remapped to [param height_min] and [param height_max] to form the final height value.
		[b]Note:[/b] Using a heightmap with 16-bit or 32-bit data, stored in EXR or HDR format is recommended. Using 8-bit height data, or a format like PNG that Godot imports as 8-bit, will result in a terraced terrain.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2636652979.)
	@:hash_compatibility(null)
	@:nativeName("update_map_data_from_image")
	@:argMeta(1, ":meta"("float"))
	@:argMeta(2, ":meta"("float"))
	public function update_map_data_from_image(image:godot.Image, @:meta("float") height_min:Float, @:meta("float") height_max:Float):Void;
}