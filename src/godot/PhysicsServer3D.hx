/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	PhysicsServer3D is the server responsible for all 3D physics. It can directly create and manipulate all physics objects:
	- A [i]space[/i] is a self-contained world for a physics simulation. It contains bodies, areas, and joints. Its state can be queried for collision and intersection information, and several parameters of the simulation can be modified.
	- A [i]shape[/i] is a geometric shape such as a sphere, a box, a cylinder, or a polygon. It can be used for collision detection by adding it to a body/area, possibly with an extra transformation relative to the body/area's origin. Bodies/areas can have multiple (transformed) shapes added to them, and a single shape can be added to bodies/areas multiple times with different local transformations.
	- A [i]body[/i] is a physical object which can be in static, kinematic, or rigid mode. Its state (such as position and velocity) can be queried and updated. A force integration callback can be set to customize the body's physics.
	- An [i]area[/i] is a region in space which can be used to detect bodies and areas entering and exiting it. A body monitoring callback can be set to report entering/exiting body shapes, and similarly an area monitoring callback can be set. Gravity and damping can be overridden within the area by setting area parameters.
	- A [i]joint[/i] is a constraint, either between two bodies or on one body relative to a point. Parameters such as the joint bias and the rest length of a spring joint can be adjusted.
	Physics objects in [PhysicsServer3D] may be created and manipulated independently; they do not have to be tied to nodes in the scene tree.
	[b]Note:[/b] All the 3D physics nodes use the physics server internally. Adding a physics node to the scene tree will cause a corresponding physics object to be created in the physics server. A rigid body node registers a callback that updates the node's transform with the transform of the respective body object in the physics server (every physics update). An area node registers a callback to inform the area node about overlaps with the respective area object in the physics server. The raycast node queries the direct state of the relevant space in the physics server.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(false) @:api_type("core") @:is_resource(false) @:is_node(false) extern class PhysicsServer3D extends godot.Object {
	/**
		Creates a 3D world boundary shape in the physics server, and returns the [RID] that identifies it. Use [method shape_set_data] to set the shape's normal direction and distance properties.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("world_boundary_shape_create")
	public static function world_boundary_shape_create():godot.RID;
	/**
		Creates a 3D separation ray shape in the physics server, and returns the [RID] that identifies it. Use [method shape_set_data] to set the shape's [code]length[/code] and [code]slide_on_slope[/code] properties.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("separation_ray_shape_create")
	public static function separation_ray_shape_create():godot.RID;
	/**
		Creates a 3D sphere shape in the physics server, and returns the [RID] that identifies it. Use [method shape_set_data] to set the sphere's radius.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("sphere_shape_create")
	public static function sphere_shape_create():godot.RID;
	/**
		Creates a 3D box shape in the physics server, and returns the [RID] that identifies it. Use [method shape_set_data] to set the box's half-extents.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("box_shape_create")
	public static function box_shape_create():godot.RID;
	/**
		Creates a 3D capsule shape in the physics server, and returns the [RID] that identifies it. Use [method shape_set_data] to set the capsule's height and radius.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("capsule_shape_create")
	public static function capsule_shape_create():godot.RID;
	/**
		Creates a 3D cylinder shape in the physics server, and returns the [RID] that identifies it. Use [method shape_set_data] to set the cylinder's height and radius.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("cylinder_shape_create")
	public static function cylinder_shape_create():godot.RID;
	/**
		Creates a 3D convex polygon shape in the physics server, and returns the [RID] that identifies it. Use [method shape_set_data] to set the convex polygon's points.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("convex_polygon_shape_create")
	public static function convex_polygon_shape_create():godot.RID;
	/**
		Creates a 3D concave polygon shape in the physics server, and returns the [RID] that identifies it. Use [method shape_set_data] to set the concave polygon's triangles.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("concave_polygon_shape_create")
	public static function concave_polygon_shape_create():godot.RID;
	/**
		Creates a 3D heightmap shape in the physics server, and returns the [RID] that identifies it. Use [method shape_set_data] to set the heightmap's data.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("heightmap_shape_create")
	public static function heightmap_shape_create():godot.RID;
	/**
		Creates a custom shape in the physics server, and returns the [RID] that identifies it. Use [method shape_set_data] to set the shape's data.
		[b]Note:[/b] Custom shapes are not supported by the built-in physics servers, so calling this method always produces an error when using Godot Physics or Jolt Physics. Custom physics servers implemented as GDExtensions may support a custom shape.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("custom_shape_create")
	public static function custom_shape_create():godot.RID;
	/**
		Sets the shape data that configures the shape. The [param data] to be passed depends on the shape's type (see [method shape_get_type]):
		- [constant SHAPE_WORLD_BOUNDARY]: a [Plane],
		- [constant SHAPE_SEPARATION_RAY]: a dictionary containing the key [code]"length"[/code] with a [float] value and the key [code]"slide_on_slope"[/code] with a [bool] value,
		- [constant SHAPE_SPHERE]: a [float] that is the radius of the sphere,
		- [constant SHAPE_BOX]: a [Vector3] containing the half-extents of the box,
		- [constant SHAPE_CAPSULE]: a dictionary containing the keys [code]"height"[/code] and [code]"radius"[/code] with [float] values,
		- [constant SHAPE_CYLINDER]: a dictionary containing the keys [code]"height"[/code] and [code]"radius"[/code] with [float] values,
		- [constant SHAPE_CONVEX_POLYGON]: a [PackedVector3Array] of points defining a convex polygon (the shape will be the convex hull of the points),
		- [constant SHAPE_CONCAVE_POLYGON]: a dictionary containing the key [code]"faces"[/code] with a [PackedVector3Array] value (with a length divisible by 3, so that each 3-tuple of points forms a face) and the key [code]"backface_collision"[/code] with a [bool] value,
		- [constant SHAPE_HEIGHTMAP]: a dictionary containing the keys [code]"width"[/code] and [code]"depth"[/code] with [int] values, and the key [code]"heights"[/code] with a value that is a packed array of [float]s of length [code]width * depth[/code] (that is a [PackedFloat32Array], or a [PackedFloat64Array] if Godot was compiled with the [code]precision=double[/code] option), and optionally the keys [code]"min_height"[/code] and [code]"max_height"[/code] with [float] values,
		- [constant SHAPE_SOFT_BODY]: the input [param data] is ignored and this method has no effect,
		- [constant SHAPE_CUSTOM]: the input [param data] is interpreted by a custom physics server, if it supports custom shapes.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3175752987.)
	@:hash_compatibility(null)
	@:nativeName("shape_set_data")
	public static function shape_set_data(shape:godot.RID, data:Dynamic):Void;
	/**
		Sets the collision margin for the shape.
		[b]Note:[/b] This is not used in Godot Physics.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("shape_set_margin")
	@:argMeta(1, ":meta"("float"))
	public static function shape_set_margin(shape:godot.RID, @:meta("float") margin:Float):Void;
	/**
		Returns the shape's type.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3418923367.)
	@:hash_compatibility(null)
	@:nativeName("shape_get_type")
	public static function shape_get_type(shape:godot.RID):godot.PhysicsServer3D_ShapeType;
	/**
		Returns the shape data that configures the shape, such as the half-extents of a box or the triangles of a concave (trimesh) shape. See [method shape_set_data] for the precise format of this data in each case.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4171304767.)
	@:hash_compatibility(null)
	@:nativeName("shape_get_data")
	public static function shape_get_data(shape:godot.RID):Dynamic;
	/**
		Returns the collision margin for the shape.
		[b]Note:[/b] This is not used in Godot Physics, so will always return [code]0[/code].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("shape_get_margin")
	public static function shape_get_margin(shape:godot.RID):Float;
	/**
		Creates a space. A space is a collection of parameters for the physics engine that can be assigned to an area or a body. It can be assigned to an area with [method area_set_space], or to a body with [method body_set_space].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("space_create")
	public static function space_create():godot.RID;
	/**
		Marks a space as active. It will not have an effect, unless it is assigned to an area or body.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("space_set_active")
	public static function space_set_active(space:godot.RID, active:Bool):Void;
	/**
		Returns whether the space is active.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("space_is_active")
	public static function space_is_active(space:godot.RID):Bool;
	/**
		Sets the value for a space parameter. A list of available parameters is on the [enum SpaceParameter] constants.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2406017470.)
	@:hash_compatibility(null)
	@:nativeName("space_set_param")
	@:argMeta(2, ":meta"("float"))
	public static function space_set_param(space:godot.RID, param:godot.PhysicsServer3D_SpaceParameter, @:meta("float") value:Float):Void;
	/**
		Returns the value of a space parameter.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1523206731)
	@:hash_compatibility(null)
	@:nativeName("space_get_param")
	public static function space_get_param(space:godot.RID, param:godot.PhysicsServer3D_SpaceParameter):Float;
	/**
		Returns the state of a space, a [PhysicsDirectSpaceState3D]. This object can be used to make collision/intersection queries.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2048616813)
	@:hash_compatibility(null)
	@:nativeName("space_get_direct_state")
	public static function space_get_direct_state(space:godot.RID):godot.PhysicsDirectSpaceState3D;
	/**
		Creates a 3D area object in the physics server, and returns the [RID] that identifies it. The default settings for the created area include a collision layer and mask set to [code]1[/code], and [code]monitorable[/code] set to [code]false[/code].
		Use [method area_add_shape] to add shapes to it, use [method area_set_transform] to set its transform, and use [method area_set_space] to add the area to a space. If you want the area to be detectable use [method area_set_monitorable].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("area_create")
	public static function area_create():godot.RID;
	/**
		Assigns a space to the area.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("area_set_space")
	public static function area_set_space(area:godot.RID, space:godot.RID):Void;
	/**
		Returns the space assigned to the area.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3814569979.)
	@:hash_compatibility(null)
	@:nativeName("area_get_space")
	public static function area_get_space(area:godot.RID):godot.RID;
	/**
		Adds a shape to the area, along with a transform matrix. Shapes are usually referenced by their index, so you should track which shape has a given index.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3711419014.)
	@:hash_compatibility([4040559639.])
	@:nativeName("area_add_shape")
	@:argMeta(2, ":default_value"("Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0)"))
	#if gdscript @:argMeta(2, ":noNullPad"("Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0)")) #end
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	public static function area_add_shape(area:godot.RID, shape:godot.RID, @:default_value("Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0)") #if gdscript @:noNullPad("Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0)") #end ?transform:godot.Transform3D, @:default_value("false") #if gdscript @:noNullPad("false") #end disabled:Bool = false):Void;
	/**
		Substitutes a given area shape by another. The old shape is selected by its index, the new one by its [RID].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2310537182.)
	@:hash_compatibility(null)
	@:nativeName("area_set_shape")
	@:argMeta(1, ":meta"("int32"))
	public static function area_set_shape(area:godot.RID, @:meta("int32") shape_idx:Int, shape:godot.RID):Void;
	/**
		Sets the transform matrix for an area shape.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(675327471)
	@:hash_compatibility(null)
	@:nativeName("area_set_shape_transform")
	@:argMeta(1, ":meta"("int32"))
	public static function area_set_shape_transform(area:godot.RID, @:meta("int32") shape_idx:Int, transform:godot.Transform3D):Void;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2658558584.)
	@:hash_compatibility(null)
	@:nativeName("area_set_shape_disabled")
	@:argMeta(1, ":meta"("int32"))
	public static function area_set_shape_disabled(area:godot.RID, @:meta("int32") shape_idx:Int, disabled:Bool):Void;
	/**
		Returns the number of shapes assigned to an area.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("area_get_shape_count")
	public static function area_get_shape_count(area:godot.RID):Int;
	/**
		Returns the [RID] of the nth shape of an area.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1066463050)
	@:hash_compatibility(null)
	@:nativeName("area_get_shape")
	@:argMeta(1, ":meta"("int32"))
	public static function area_get_shape(area:godot.RID, @:meta("int32") shape_idx:Int):godot.RID;
	/**
		Returns the transform matrix of a shape within an area.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1050775521)
	@:hash_compatibility(null)
	@:nativeName("area_get_shape_transform")
	@:argMeta(1, ":meta"("int32"))
	public static function area_get_shape_transform(area:godot.RID, @:meta("int32") shape_idx:Int):godot.Transform3D;
	/**
		Removes a shape from an area. It does not delete the shape, so it can be reassigned later.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("area_remove_shape")
	@:argMeta(1, ":meta"("int32"))
	public static function area_remove_shape(area:godot.RID, @:meta("int32") shape_idx:Int):Void;
	/**
		Removes all shapes from an area. It does not delete the shapes, so they can be reassigned later.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("area_clear_shapes")
	public static function area_clear_shapes(area:godot.RID):Void;
	/**
		Assigns the area to one or many physics layers.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("area_set_collision_layer")
	@:argMeta(1, ":meta"("uint32"))
	public static function area_set_collision_layer(area:godot.RID, @:meta("uint32") layer:Int):Void;
	/**
		Returns the physics layer or layers an area belongs to.
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("area_get_collision_layer")
	public static function area_get_collision_layer(area:godot.RID):Int;
	/**
		Sets which physics layers the area will monitor.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("area_set_collision_mask")
	@:argMeta(1, ":meta"("uint32"))
	public static function area_set_collision_mask(area:godot.RID, @:meta("uint32") mask:Int):Void;
	/**
		Returns the physics layer or layers an area can contact with.
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("area_get_collision_mask")
	public static function area_get_collision_mask(area:godot.RID):Int;
	/**
		Sets the value for an area parameter. A list of available parameters is on the [enum AreaParameter] constants.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2980114638.)
	@:hash_compatibility(null)
	@:nativeName("area_set_param")
	public static function area_set_param(area:godot.RID, param:godot.PhysicsServer3D_AreaParameter, value:Dynamic):Void;
	/**
		Sets the transform matrix for an area.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3935195649.)
	@:hash_compatibility(null)
	@:nativeName("area_set_transform")
	public static function area_set_transform(area:godot.RID, transform:godot.Transform3D):Void;
	/**
		Returns an area parameter value. A list of available parameters is on the [enum AreaParameter] constants.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(890056067)
	@:hash_compatibility(null)
	@:nativeName("area_get_param")
	public static function area_get_param(area:godot.RID, param:godot.PhysicsServer3D_AreaParameter):Dynamic;
	/**
		Returns the transform matrix for an area.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1128465797)
	@:hash_compatibility(null)
	@:nativeName("area_get_transform")
	public static function area_get_transform(area:godot.RID):godot.Transform3D;
	/**
		Assigns the area to a descendant of [Object], so it can exist in the node tree.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("area_attach_object_instance_id")
	@:argMeta(1, ":meta"("uint64"))
	public static function area_attach_object_instance_id(area:godot.RID, @:meta("uint64") id:Int):Void;
	/**
		Gets the instance ID of the object the area is assigned to.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("area_get_object_instance_id")
	public static function area_get_object_instance_id(area:godot.RID):Int;
	/**
		Sets the area's body monitor callback. This callback will be called when any other (shape of a) body enters or exits (a shape of) the given area, and must take the following five parameters:
		1. an integer [code]status[/code]: either [constant AREA_BODY_ADDED] or [constant AREA_BODY_REMOVED] depending on whether the other body shape entered or exited the area,
		2. an [RID] [code]body_rid[/code]: the [RID] of the body that entered or exited the area,
		3. an integer [code]instance_id[/code]: the [code]ObjectID[/code] attached to the body,
		4. an integer [code]body_shape_idx[/code]: the index of the shape of the body that entered or exited the area,
		5. an integer [code]self_shape_idx[/code]: the index of the shape of the area where the body entered or exited.
		By counting (or keeping track of) the shapes that enter and exit, it can be determined if a body (with all its shapes) is entering for the first time or exiting for the last time.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3379118538.)
	@:hash_compatibility(null)
	@:nativeName("area_set_monitor_callback")
	public static function area_set_monitor_callback(area:godot.RID, callback:godot.Callable):Void;
	/**
		Sets the area's area monitor callback. This callback will be called when any other (shape of an) area enters or exits (a shape of) the given area, and must take the following five parameters:
		1. an integer [code]status[/code]: either [constant AREA_BODY_ADDED] or [constant AREA_BODY_REMOVED] depending on whether the other area's shape entered or exited the area,
		2. an [RID] [code]area_rid[/code]: the [RID] of the other area that entered or exited the area,
		3. an integer [code]instance_id[/code]: the [code]ObjectID[/code] attached to the other area,
		4. an integer [code]area_shape_idx[/code]: the index of the shape of the other area that entered or exited the area,
		5. an integer [code]self_shape_idx[/code]: the index of the shape of the area where the other area entered or exited.
		By counting (or keeping track of) the shapes that enter and exit, it can be determined if an area (with all its shapes) is entering for the first time or exiting for the last time.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3379118538.)
	@:hash_compatibility(null)
	@:nativeName("area_set_area_monitor_callback")
	public static function area_set_area_monitor_callback(area:godot.RID, callback:godot.Callable):Void;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("area_set_monitorable")
	public static function area_set_monitorable(area:godot.RID, monitorable:Bool):Void;
	/**
		Sets object pickable with rays.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("area_set_ray_pickable")
	public static function area_set_ray_pickable(area:godot.RID, enable:Bool):Void;
	/**
		Creates a 3D body object in the physics server, and returns the [RID] that identifies it. The default settings for the created area include a collision layer and mask set to [code]1[/code], and body mode set to [constant BODY_MODE_RIGID].
		Use [method body_add_shape] to add shapes to it, use [method body_set_state] to set its transform, and use [method body_set_space] to add the body to a space.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("body_create")
	public static function body_create():godot.RID;
	/**
		Assigns a space to the body (see [method space_create]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("body_set_space")
	public static function body_set_space(body:godot.RID, space:godot.RID):Void;
	/**
		Returns the [RID] of the space assigned to a body.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3814569979.)
	@:hash_compatibility(null)
	@:nativeName("body_get_space")
	public static function body_get_space(body:godot.RID):godot.RID;
	/**
		Sets the body mode.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(606803466)
	@:hash_compatibility(null)
	@:nativeName("body_set_mode")
	public static function body_set_mode(body:godot.RID, mode:godot.PhysicsServer3D_BodyMode):Void;
	/**
		Returns the body mode.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2488819728.)
	@:hash_compatibility(null)
	@:nativeName("body_get_mode")
	public static function body_get_mode(body:godot.RID):godot.PhysicsServer3D_BodyMode;
	/**
		Sets the physics layer or layers a body belongs to.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("body_set_collision_layer")
	@:argMeta(1, ":meta"("uint32"))
	public static function body_set_collision_layer(body:godot.RID, @:meta("uint32") layer:Int):Void;
	/**
		Returns the physics layer or layers a body belongs to.
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("body_get_collision_layer")
	public static function body_get_collision_layer(body:godot.RID):Int;
	/**
		Sets the physics layer or layers a body can collide with.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("body_set_collision_mask")
	@:argMeta(1, ":meta"("uint32"))
	public static function body_set_collision_mask(body:godot.RID, @:meta("uint32") mask:Int):Void;
	/**
		Returns the physics layer or layers a body can collide with.
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("body_get_collision_mask")
	public static function body_get_collision_mask(body:godot.RID):Int;
	/**
		Sets the body's collision priority.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("body_set_collision_priority")
	@:argMeta(1, ":meta"("float"))
	public static function body_set_collision_priority(body:godot.RID, @:meta("float") priority:Float):Void;
	/**
		Returns the body's collision priority.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("body_get_collision_priority")
	public static function body_get_collision_priority(body:godot.RID):Float;
	/**
		Adds a shape to the body, along with a transform matrix. Shapes are usually referenced by their index, so you should track which shape has a given index.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3711419014.)
	@:hash_compatibility([4040559639.])
	@:nativeName("body_add_shape")
	@:argMeta(2, ":default_value"("Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0)"))
	#if gdscript @:argMeta(2, ":noNullPad"("Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0)")) #end
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	public static function body_add_shape(body:godot.RID, shape:godot.RID, @:default_value("Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0)") #if gdscript @:noNullPad("Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0)") #end ?transform:godot.Transform3D, @:default_value("false") #if gdscript @:noNullPad("false") #end disabled:Bool = false):Void;
	/**
		Substitutes a given body shape by another. The old shape is selected by its index, the new one by its [RID].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2310537182.)
	@:hash_compatibility(null)
	@:nativeName("body_set_shape")
	@:argMeta(1, ":meta"("int32"))
	public static function body_set_shape(body:godot.RID, @:meta("int32") shape_idx:Int, shape:godot.RID):Void;
	/**
		Sets the transform matrix for a body shape.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(675327471)
	@:hash_compatibility(null)
	@:nativeName("body_set_shape_transform")
	@:argMeta(1, ":meta"("int32"))
	public static function body_set_shape_transform(body:godot.RID, @:meta("int32") shape_idx:Int, transform:godot.Transform3D):Void;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2658558584.)
	@:hash_compatibility(null)
	@:nativeName("body_set_shape_disabled")
	@:argMeta(1, ":meta"("int32"))
	public static function body_set_shape_disabled(body:godot.RID, @:meta("int32") shape_idx:Int, disabled:Bool):Void;
	/**
		Returns the number of shapes assigned to a body.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("body_get_shape_count")
	public static function body_get_shape_count(body:godot.RID):Int;
	/**
		Returns the [RID] of the nth shape of a body.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1066463050)
	@:hash_compatibility(null)
	@:nativeName("body_get_shape")
	@:argMeta(1, ":meta"("int32"))
	public static function body_get_shape(body:godot.RID, @:meta("int32") shape_idx:Int):godot.RID;
	/**
		Returns the transform matrix of a body shape.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1050775521)
	@:hash_compatibility(null)
	@:nativeName("body_get_shape_transform")
	@:argMeta(1, ":meta"("int32"))
	public static function body_get_shape_transform(body:godot.RID, @:meta("int32") shape_idx:Int):godot.Transform3D;
	/**
		Removes a shape from a body. The shape is not deleted, so it can be reused afterwards.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("body_remove_shape")
	@:argMeta(1, ":meta"("int32"))
	public static function body_remove_shape(body:godot.RID, @:meta("int32") shape_idx:Int):Void;
	/**
		Removes all shapes from a body.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("body_clear_shapes")
	public static function body_clear_shapes(body:godot.RID):Void;
	/**
		Assigns the area to a descendant of [Object], so it can exist in the node tree.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("body_attach_object_instance_id")
	@:argMeta(1, ":meta"("uint64"))
	public static function body_attach_object_instance_id(body:godot.RID, @:meta("uint64") id:Int):Void;
	/**
		Gets the instance ID of the object the area is assigned to.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("body_get_object_instance_id")
	public static function body_get_object_instance_id(body:godot.RID):Int;
	/**
		If [code]true[/code], the continuous collision detection mode is enabled.
		Continuous collision detection tries to predict where a moving body will collide, instead of moving it and correcting its movement if it collided.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("body_set_enable_continuous_collision_detection")
	public static function body_set_enable_continuous_collision_detection(body:godot.RID, enable:Bool):Void;
	/**
		If [code]true[/code], the continuous collision detection mode is enabled.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("body_is_continuous_collision_detection_enabled")
	public static function body_is_continuous_collision_detection_enabled(body:godot.RID):Bool;
	/**
		Sets a body parameter. A list of available parameters is on the [enum BodyParameter] constants.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(910941953)
	@:hash_compatibility(null)
	@:nativeName("body_set_param")
	public static function body_set_param(body:godot.RID, param:godot.PhysicsServer3D_BodyParameter, value:Dynamic):Void;
	/**
		Returns the value of a body parameter. A list of available parameters is on the [enum BodyParameter] constants.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3385027841.)
	@:hash_compatibility(null)
	@:nativeName("body_get_param")
	public static function body_get_param(body:godot.RID, param:godot.PhysicsServer3D_BodyParameter):Dynamic;
	/**
		Restores the default inertia and center of mass based on shapes to cancel any custom values previously set using [method body_set_param].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("body_reset_mass_properties")
	public static function body_reset_mass_properties(body:godot.RID):Void;
	/**
		Sets a body state.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(599977762)
	@:hash_compatibility(null)
	@:nativeName("body_set_state")
	public static function body_set_state(body:godot.RID, state:godot.PhysicsServer3D_BodyState, value:Dynamic):Void;
	/**
		Returns a body state.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1850449534)
	@:hash_compatibility(null)
	@:nativeName("body_get_state")
	public static function body_get_state(body:godot.RID, state:godot.PhysicsServer3D_BodyState):Dynamic;
	/**
		Applies a directional impulse without affecting rotation.
		An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent force. For this reason, it should only be used when simulating one-time impacts (use the "_force" functions otherwise).
		This is equivalent to using [method body_apply_impulse] at the body's center of mass.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("body_apply_central_impulse")
	public static function body_apply_central_impulse(body:godot.RID, impulse:godot.Vector3):Void;
	/**
		Applies a positioned impulse to the body.
		An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent force. For this reason, it should only be used when simulating one-time impacts (use the "_force" functions otherwise).
		[param position] is the offset from the body origin in global coordinates.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(390416203)
	@:hash_compatibility([110375048])
	@:nativeName("body_apply_impulse")
	@:argMeta(2, ":default_value"("Vector3(0, 0, 0)"))
	#if gdscript @:argMeta(2, ":noNullPad"("Vector3(0, 0, 0)")) #end
	public static function body_apply_impulse(body:godot.RID, impulse:godot.Vector3, @:default_value("Vector3(0, 0, 0)") #if gdscript @:noNullPad("Vector3(0, 0, 0)") #end ?position:godot.Vector3):Void;
	/**
		Applies a rotational impulse to the body without affecting the position.
		An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent force. For this reason, it should only be used when simulating one-time impacts (use the "_force" functions otherwise).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("body_apply_torque_impulse")
	public static function body_apply_torque_impulse(body:godot.RID, impulse:godot.Vector3):Void;
	/**
		Applies a directional force without affecting rotation. A force is time dependent and meant to be applied every physics update.
		This is equivalent to using [method body_apply_force] at the body's center of mass.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("body_apply_central_force")
	public static function body_apply_central_force(body:godot.RID, force:godot.Vector3):Void;
	/**
		Applies a positioned force to the body. A force is time dependent and meant to be applied every physics update.
		[param position] is the offset from the body origin in global coordinates.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(390416203)
	@:hash_compatibility([110375048])
	@:nativeName("body_apply_force")
	@:argMeta(2, ":default_value"("Vector3(0, 0, 0)"))
	#if gdscript @:argMeta(2, ":noNullPad"("Vector3(0, 0, 0)")) #end
	public static function body_apply_force(body:godot.RID, force:godot.Vector3, @:default_value("Vector3(0, 0, 0)") #if gdscript @:noNullPad("Vector3(0, 0, 0)") #end ?position:godot.Vector3):Void;
	/**
		Applies a rotational force without affecting position. A force is time dependent and meant to be applied every physics update.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("body_apply_torque")
	public static function body_apply_torque(body:godot.RID, torque:godot.Vector3):Void;
	/**
		Adds a constant directional force without affecting rotation that keeps being applied over time until cleared with [code]body_set_constant_force(body, Vector3(0, 0, 0))[/code].
		This is equivalent to using [method body_add_constant_force] at the body's center of mass.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("body_add_constant_central_force")
	public static function body_add_constant_central_force(body:godot.RID, force:godot.Vector3):Void;
	/**
		Adds a constant positioned force to the body that keeps being applied over time until cleared with [code]body_set_constant_force(body, Vector3(0, 0, 0))[/code].
		[param position] is the offset from the body origin in global coordinates.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(390416203)
	@:hash_compatibility([110375048])
	@:nativeName("body_add_constant_force")
	@:argMeta(2, ":default_value"("Vector3(0, 0, 0)"))
	#if gdscript @:argMeta(2, ":noNullPad"("Vector3(0, 0, 0)")) #end
	public static function body_add_constant_force(body:godot.RID, force:godot.Vector3, @:default_value("Vector3(0, 0, 0)") #if gdscript @:noNullPad("Vector3(0, 0, 0)") #end ?position:godot.Vector3):Void;
	/**
		Adds a constant rotational force without affecting position that keeps being applied over time until cleared with [code]body_set_constant_torque(body, Vector3(0, 0, 0))[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("body_add_constant_torque")
	public static function body_add_constant_torque(body:godot.RID, torque:godot.Vector3):Void;
	/**
		Sets the body's total constant positional forces applied during each physics update.
		See [method body_add_constant_force] and [method body_add_constant_central_force].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("body_set_constant_force")
	public static function body_set_constant_force(body:godot.RID, force:godot.Vector3):Void;
	/**
		Returns the body's total constant positional forces applied during each physics update.
		See [method body_add_constant_force] and [method body_add_constant_central_force].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(531438156)
	@:hash_compatibility(null)
	@:nativeName("body_get_constant_force")
	public static function body_get_constant_force(body:godot.RID):godot.Vector3;
	/**
		Sets the body's total constant rotational forces applied during each physics update.
		See [method body_add_constant_torque].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("body_set_constant_torque")
	public static function body_set_constant_torque(body:godot.RID, torque:godot.Vector3):Void;
	/**
		Returns the body's total constant rotational forces applied during each physics update.
		See [method body_add_constant_torque].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(531438156)
	@:hash_compatibility(null)
	@:nativeName("body_get_constant_torque")
	public static function body_get_constant_torque(body:godot.RID):godot.Vector3;
	/**
		Sets an axis velocity. The velocity in the given vector axis will be set as the given vector length. This is useful for jumping behavior.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("body_set_axis_velocity")
	public static function body_set_axis_velocity(body:godot.RID, axis_velocity:godot.Vector3):Void;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2020836892)
	@:hash_compatibility(null)
	@:nativeName("body_set_axis_lock")
	public static function body_set_axis_lock(body:godot.RID, axis:godot.PhysicsServer3D_BodyAxis, lock:Bool):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(587853580)
	@:hash_compatibility(null)
	@:nativeName("body_is_axis_locked")
	public static function body_is_axis_locked(body:godot.RID, axis:godot.PhysicsServer3D_BodyAxis):Bool;
	/**
		Adds a body to the list of bodies exempt from collisions.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("body_add_collision_exception")
	public static function body_add_collision_exception(body:godot.RID, excepted_body:godot.RID):Void;
	/**
		Removes a body from the list of bodies exempt from collisions.
		Continuous collision detection tries to predict where a moving body will collide, instead of moving it and correcting its movement if it collided.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("body_remove_collision_exception")
	public static function body_remove_collision_exception(body:godot.RID, excepted_body:godot.RID):Void;
	/**
		Sets the maximum contacts to report. Bodies can keep a log of the contacts with other bodies. This is enabled by setting the maximum number of contacts reported to a number greater than 0.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("body_set_max_contacts_reported")
	@:argMeta(1, ":meta"("int32"))
	public static function body_set_max_contacts_reported(body:godot.RID, @:meta("int32") amount:Int):Void;
	/**
		Returns the maximum contacts that can be reported. See [method body_set_max_contacts_reported].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("body_get_max_contacts_reported")
	public static function body_get_max_contacts_reported(body:godot.RID):Int;
	/**
		Sets whether the body omits the standard force integration. If [param enable] is [code]true[/code], the body will not automatically use applied forces, torques, and damping to update the body's linear and angular velocity. In this case, [method body_set_force_integration_callback] can be used to manually update the linear and angular velocity instead.
		This method is called when the property [member RigidBody3D.custom_integrator] is set.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("body_set_omit_force_integration")
	public static function body_set_omit_force_integration(body:godot.RID, enable:Bool):Void;
	/**
		Returns [code]true[/code] if the body is omitting the standard force integration. See [method body_set_omit_force_integration].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("body_is_omitting_force_integration")
	public static function body_is_omitting_force_integration(body:godot.RID):Bool;
	/**
		Sets the body's state synchronization callback function to [param callable]. Use an empty [Callable] ([code skip-lint]Callable()[/code]) to clear the callback.
		The function [param callable] will be called every physics frame, assuming that the body was active during the previous physics tick, and can be used to fetch the latest state from the physics server.
		The function [param callable] must take the following parameters:
		1. [code]state[/code]: a [PhysicsDirectBodyState3D], used to retrieve the body's state.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3379118538.)
	@:hash_compatibility(null)
	@:nativeName("body_set_state_sync_callback")
	public static function body_set_state_sync_callback(body:godot.RID, callable:godot.Callable):Void;
	/**
		Sets the body's custom force integration callback function to [param callable]. Use an empty [Callable] ([code skip-lint]Callable()[/code]) to clear the custom callback.
		The function [param callable] will be called every physics tick, before the standard force integration (see [method body_set_omit_force_integration]). It can be used for example to update the body's linear and angular velocity based on contact with other bodies.
		If [param userdata] is not [code]null[/code], the function [param callable] must take the following two parameters:
		1. [code]state[/code]: a [PhysicsDirectBodyState3D], used to retrieve and modify the body's state,
		2. [code skip-lint]userdata[/code]: a [Variant]; its value will be the [param userdata] passed into this method.
		If [param userdata] is [code]null[/code], then [param callable] must take only the [code]state[/code] parameter.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3059434249.)
	@:hash_compatibility(null)
	@:nativeName("body_set_force_integration_callback")
	@:argMeta(2, ":default_value"("null"))
	#if gdscript @:argMeta(2, ":noNullPad"("null")) #end
	public static function body_set_force_integration_callback(body:godot.RID, callable:godot.Callable, @:default_value("null") #if gdscript @:noNullPad("null") #end userdata:Dynamic = null):Void;
	/**
		Sets the body pickable with rays if [param enable] is set.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("body_set_ray_pickable")
	public static function body_set_ray_pickable(body:godot.RID, enable:Bool):Void;
	/**
		Returns [code]true[/code] if a collision would result from moving along a motion vector from a given point in space. [PhysicsTestMotionParameters3D] is passed to set motion parameters. [PhysicsTestMotionResult3D] can be passed to return additional information.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1944921792)
	@:hash_compatibility(null)
	@:nativeName("body_test_motion")
	@:argMeta(1, ":meta"("required"))
	@:argMeta(2, ":default_value"("null"))
	#if gdscript @:argMeta(2, ":noNullPad"("null")) #end
	public static function body_test_motion(body:godot.RID, @:meta("required") parameters:godot.PhysicsTestMotionParameters3D, @:default_value("null") #if gdscript @:noNullPad("null") #end result:godot.PhysicsTestMotionResult3D = null):Bool;
	/**
		Returns the [PhysicsDirectBodyState3D] of the body. Returns [code]null[/code] if the body is destroyed or removed from the physics space.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3029727957.)
	@:hash_compatibility(null)
	@:nativeName("body_get_direct_state")
	public static function body_get_direct_state(body:godot.RID):godot.PhysicsDirectBodyState3D;
	/**
		Creates a new soft body and returns its internal [RID].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("soft_body_create")
	public static function soft_body_create():godot.RID;
	/**
		Requests that the physics server updates the rendering server with the latest positions of the given soft body's points through the [param rendering_server_handler] interface.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2218179753.)
	@:hash_compatibility(null)
	@:nativeName("soft_body_update_rendering_server")
	@:argMeta(1, ":meta"("required"))
	public static function soft_body_update_rendering_server(body:godot.RID, @:meta("required") rendering_server_handler:godot.PhysicsServer3DRenderingServerHandler):Void;
	/**
		Assigns a space to the given soft body (see [method space_create]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("soft_body_set_space")
	public static function soft_body_set_space(body:godot.RID, space:godot.RID):Void;
	/**
		Returns the [RID] of the space assigned to the given soft body.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3814569979.)
	@:hash_compatibility(null)
	@:nativeName("soft_body_get_space")
	public static function soft_body_get_space(body:godot.RID):godot.RID;
	/**
		Sets the mesh of the given soft body.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("soft_body_set_mesh")
	public static function soft_body_set_mesh(body:godot.RID, mesh:godot.RID):Void;
	/**
		Returns the bounds of the given soft body in global coordinates.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(974181306)
	@:hash_compatibility(null)
	@:nativeName("soft_body_get_bounds")
	public static function soft_body_get_bounds(body:godot.RID):godot.AABB;
	/**
		Sets the physics layer or layers the given soft body belongs to.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("soft_body_set_collision_layer")
	@:argMeta(1, ":meta"("uint32"))
	public static function soft_body_set_collision_layer(body:godot.RID, @:meta("uint32") layer:Int):Void;
	/**
		Returns the physics layer or layers that the given soft body belongs to.
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("soft_body_get_collision_layer")
	public static function soft_body_get_collision_layer(body:godot.RID):Int;
	/**
		Sets the physics layer or layers the given soft body can collide with.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("soft_body_set_collision_mask")
	@:argMeta(1, ":meta"("uint32"))
	public static function soft_body_set_collision_mask(body:godot.RID, @:meta("uint32") mask:Int):Void;
	/**
		Returns the physics layer or layers that the given soft body can collide with.
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("soft_body_get_collision_mask")
	public static function soft_body_get_collision_mask(body:godot.RID):Int;
	/**
		Adds the given body to the list of bodies exempt from collisions.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("soft_body_add_collision_exception")
	public static function soft_body_add_collision_exception(body:godot.RID, body_b:godot.RID):Void;
	/**
		Removes the given body from the list of bodies exempt from collisions.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("soft_body_remove_collision_exception")
	public static function soft_body_remove_collision_exception(body:godot.RID, body_b:godot.RID):Void;
	/**
		Sets the given body state for the given body.
		[b]Note:[/b] Godot's default physics implementation does not support [constant BODY_STATE_LINEAR_VELOCITY], [constant BODY_STATE_ANGULAR_VELOCITY], [constant BODY_STATE_SLEEPING], or [constant BODY_STATE_CAN_SLEEP].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(599977762)
	@:hash_compatibility(null)
	@:nativeName("soft_body_set_state")
	public static function soft_body_set_state(body:godot.RID, state:godot.PhysicsServer3D_BodyState, variant:Dynamic):Void;
	/**
		Returns the given soft body state.
		[b]Note:[/b] Godot's default physics implementation does not support [constant BODY_STATE_LINEAR_VELOCITY], [constant BODY_STATE_ANGULAR_VELOCITY], [constant BODY_STATE_SLEEPING], or [constant BODY_STATE_CAN_SLEEP].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1850449534)
	@:hash_compatibility(null)
	@:nativeName("soft_body_get_state")
	public static function soft_body_get_state(body:godot.RID, state:godot.PhysicsServer3D_BodyState):Dynamic;
	/**
		Sets the global transform of the given soft body.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3935195649.)
	@:hash_compatibility(null)
	@:nativeName("soft_body_set_transform")
	public static function soft_body_set_transform(body:godot.RID, transform:godot.Transform3D):Void;
	/**
		Sets whether the given soft body will be pickable when using object picking.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("soft_body_set_ray_pickable")
	public static function soft_body_set_ray_pickable(body:godot.RID, enable:Bool):Void;
	/**
		Sets the simulation precision of the given soft body. Increasing this value will improve the resulting simulation, but can affect performance. Use with care.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("soft_body_set_simulation_precision")
	@:argMeta(1, ":meta"("int32"))
	public static function soft_body_set_simulation_precision(body:godot.RID, @:meta("int32") simulation_precision:Int):Void;
	/**
		Returns the simulation precision of the given soft body.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("soft_body_get_simulation_precision")
	public static function soft_body_get_simulation_precision(body:godot.RID):Int;
	/**
		Sets the total mass for the given soft body.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("soft_body_set_total_mass")
	@:argMeta(1, ":meta"("float"))
	public static function soft_body_set_total_mass(body:godot.RID, @:meta("float") total_mass:Float):Void;
	/**
		Returns the total mass assigned to the given soft body.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("soft_body_get_total_mass")
	public static function soft_body_get_total_mass(body:godot.RID):Float;
	/**
		Sets the linear stiffness of the given soft body. Higher values will result in a stiffer body, while lower values will increase the body's ability to bend. The value can be between [code]0.0[/code] and [code]1.0[/code] (inclusive).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("soft_body_set_linear_stiffness")
	@:argMeta(1, ":meta"("float"))
	public static function soft_body_set_linear_stiffness(body:godot.RID, @:meta("float") stiffness:Float):Void;
	/**
		Returns the linear stiffness of the given soft body.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("soft_body_get_linear_stiffness")
	public static function soft_body_get_linear_stiffness(body:godot.RID):Float;
	/**
		Sets the shrinking factor of the given soft body.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("soft_body_set_shrinking_factor")
	@:argMeta(1, ":meta"("float"))
	public static function soft_body_set_shrinking_factor(body:godot.RID, @:meta("float") shrinking_factor:Float):Void;
	/**
		Returns the shrinking factor of the given soft body.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("soft_body_get_shrinking_factor")
	public static function soft_body_get_shrinking_factor(body:godot.RID):Float;
	/**
		Sets the pressure coefficient of the given soft body. Simulates pressure build-up from inside this body. Higher values increase the strength of this effect.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("soft_body_set_pressure_coefficient")
	@:argMeta(1, ":meta"("float"))
	public static function soft_body_set_pressure_coefficient(body:godot.RID, @:meta("float") pressure_coefficient:Float):Void;
	/**
		Returns the pressure coefficient of the given soft body.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("soft_body_get_pressure_coefficient")
	public static function soft_body_get_pressure_coefficient(body:godot.RID):Float;
	/**
		Sets the damping coefficient of the given soft body. Higher values will slow down the body more noticeably when forces are applied.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("soft_body_set_damping_coefficient")
	@:argMeta(1, ":meta"("float"))
	public static function soft_body_set_damping_coefficient(body:godot.RID, @:meta("float") damping_coefficient:Float):Void;
	/**
		Returns the damping coefficient of the given soft body.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("soft_body_get_damping_coefficient")
	public static function soft_body_get_damping_coefficient(body:godot.RID):Float;
	/**
		Sets the drag coefficient of the given soft body. Higher values increase this body's air resistance.
		[b]Note:[/b] This value is currently unused by Godot's default physics implementation.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("soft_body_set_drag_coefficient")
	@:argMeta(1, ":meta"("float"))
	public static function soft_body_set_drag_coefficient(body:godot.RID, @:meta("float") drag_coefficient:Float):Void;
	/**
		Returns the drag coefficient of the given soft body.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("soft_body_get_drag_coefficient")
	public static function soft_body_get_drag_coefficient(body:godot.RID):Float;
	/**
		Moves the given soft body point to a position in global coordinates.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(831953689)
	@:hash_compatibility(null)
	@:nativeName("soft_body_move_point")
	@:argMeta(1, ":meta"("int32"))
	public static function soft_body_move_point(body:godot.RID, @:meta("int32") point_index:Int, global_position:godot.Vector3):Void;
	/**
		Returns the current position of the given soft body point in global coordinates.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3440143363.)
	@:hash_compatibility(null)
	@:nativeName("soft_body_get_point_global_position")
	@:argMeta(1, ":meta"("int32"))
	public static function soft_body_get_point_global_position(body:godot.RID, @:meta("int32") point_index:Int):godot.Vector3;
	/**
		Unpins all points of the given soft body.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("soft_body_remove_all_pinned_points")
	public static function soft_body_remove_all_pinned_points(body:godot.RID):Void;
	/**
		Pins or unpins the given soft body point based on the value of [param pin].
		[b]Note:[/b] Pinning a point effectively makes it kinematic, preventing it from being affected by forces, but you can still move it using [method soft_body_move_point].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2658558584.)
	@:hash_compatibility(null)
	@:nativeName("soft_body_pin_point")
	@:argMeta(1, ":meta"("int32"))
	public static function soft_body_pin_point(body:godot.RID, @:meta("int32") point_index:Int, pin:Bool):Void;
	/**
		Returns whether the given soft body point is pinned.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3120086654.)
	@:hash_compatibility(null)
	@:nativeName("soft_body_is_point_pinned")
	@:argMeta(1, ":meta"("int32"))
	public static function soft_body_is_point_pinned(body:godot.RID, @:meta("int32") point_index:Int):Bool;
	/**
		Applies an impulse to a point.
		An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent force. For this reason, it should only be used when simulating one-time impacts (use the "_force" functions otherwise).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(831953689)
	@:hash_compatibility(null)
	@:nativeName("soft_body_apply_point_impulse")
	@:argMeta(1, ":meta"("int32"))
	public static function soft_body_apply_point_impulse(body:godot.RID, @:meta("int32") point_index:Int, impulse:godot.Vector3):Void;
	/**
		Applies a force to a point. A force is time dependent and meant to be applied every physics update.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(831953689)
	@:hash_compatibility(null)
	@:nativeName("soft_body_apply_point_force")
	@:argMeta(1, ":meta"("int32"))
	public static function soft_body_apply_point_force(body:godot.RID, @:meta("int32") point_index:Int, force:godot.Vector3):Void;
	/**
		Distributes and applies an impulse to all points.
		An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent force. For this reason, it should only be used when simulating one-time impacts (use the "_force" functions otherwise).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("soft_body_apply_central_impulse")
	public static function soft_body_apply_central_impulse(body:godot.RID, impulse:godot.Vector3):Void;
	/**
		Distributes and applies a force to all points. A force is time dependent and meant to be applied every physics update.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("soft_body_apply_central_force")
	public static function soft_body_apply_central_force(body:godot.RID, force:godot.Vector3):Void;
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("joint_create")
	public static function joint_create():godot.RID;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("joint_clear")
	public static function joint_clear(joint:godot.RID):Void;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4280171926.)
	@:hash_compatibility(null)
	@:nativeName("joint_make_pin")
	public static function joint_make_pin(joint:godot.RID, body_A:godot.RID, local_A:godot.Vector3, body_B:godot.RID, local_B:godot.Vector3):Void;
	/**
		Sets a pin joint parameter.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(810685294)
	@:hash_compatibility(null)
	@:nativeName("pin_joint_set_param")
	@:argMeta(2, ":meta"("float"))
	public static function pin_joint_set_param(joint:godot.RID, param:godot.PhysicsServer3D_PinJointParam, @:meta("float") value:Float):Void;
	/**
		Gets a pin joint parameter.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2817972347.)
	@:hash_compatibility(null)
	@:nativeName("pin_joint_get_param")
	public static function pin_joint_get_param(joint:godot.RID, param:godot.PhysicsServer3D_PinJointParam):Float;
	/**
		Sets position of the joint in the local space of body a of the joint.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("pin_joint_set_local_a")
	public static function pin_joint_set_local_a(joint:godot.RID, local_A:godot.Vector3):Void;
	/**
		Returns position of the joint in the local space of body a of the joint.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(531438156)
	@:hash_compatibility(null)
	@:nativeName("pin_joint_get_local_a")
	public static function pin_joint_get_local_a(joint:godot.RID):godot.Vector3;
	/**
		Sets position of the joint in the local space of body b of the joint.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3227306858.)
	@:hash_compatibility(null)
	@:nativeName("pin_joint_set_local_b")
	public static function pin_joint_set_local_b(joint:godot.RID, local_B:godot.Vector3):Void;
	/**
		Returns position of the joint in the local space of body b of the joint.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(531438156)
	@:hash_compatibility(null)
	@:nativeName("pin_joint_get_local_b")
	public static function pin_joint_get_local_b(joint:godot.RID):godot.Vector3;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1684107643)
	@:hash_compatibility(null)
	@:nativeName("joint_make_hinge")
	public static function joint_make_hinge(joint:godot.RID, body_A:godot.RID, hinge_A:godot.Transform3D, body_B:godot.RID, hinge_B:godot.Transform3D):Void;
	/**
		Sets a hinge joint parameter.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3165502333.)
	@:hash_compatibility(null)
	@:nativeName("hinge_joint_set_param")
	@:argMeta(2, ":meta"("float"))
	public static function hinge_joint_set_param(joint:godot.RID, param:godot.PhysicsServer3D_HingeJointParam, @:meta("float") value:Float):Void;
	/**
		Gets a hinge joint parameter.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2129207581)
	@:hash_compatibility(null)
	@:nativeName("hinge_joint_get_param")
	public static function hinge_joint_get_param(joint:godot.RID, param:godot.PhysicsServer3D_HingeJointParam):Float;
	/**
		Sets a hinge joint flag.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1601626188)
	@:hash_compatibility(null)
	@:nativeName("hinge_joint_set_flag")
	public static function hinge_joint_set_flag(joint:godot.RID, flag:godot.PhysicsServer3D_HingeJointFlag, enabled:Bool):Void;
	/**
		Gets a hinge joint flag.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4165147865.)
	@:hash_compatibility(null)
	@:nativeName("hinge_joint_get_flag")
	public static function hinge_joint_get_flag(joint:godot.RID, flag:godot.PhysicsServer3D_HingeJointFlag):Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1684107643)
	@:hash_compatibility(null)
	@:nativeName("joint_make_slider")
	public static function joint_make_slider(joint:godot.RID, body_A:godot.RID, local_ref_A:godot.Transform3D, body_B:godot.RID, local_ref_B:godot.Transform3D):Void;
	/**
		Gets a slider joint parameter.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2264833593.)
	@:hash_compatibility(null)
	@:nativeName("slider_joint_set_param")
	@:argMeta(2, ":meta"("float"))
	public static function slider_joint_set_param(joint:godot.RID, param:godot.PhysicsServer3D_SliderJointParam, @:meta("float") value:Float):Void;
	/**
		Gets a slider joint parameter.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3498644957.)
	@:hash_compatibility(null)
	@:nativeName("slider_joint_get_param")
	public static function slider_joint_get_param(joint:godot.RID, param:godot.PhysicsServer3D_SliderJointParam):Float;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1684107643)
	@:hash_compatibility(null)
	@:nativeName("joint_make_cone_twist")
	public static function joint_make_cone_twist(joint:godot.RID, body_A:godot.RID, local_ref_A:godot.Transform3D, body_B:godot.RID, local_ref_B:godot.Transform3D):Void;
	/**
		Sets a cone twist joint parameter.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(808587618)
	@:hash_compatibility(null)
	@:nativeName("cone_twist_joint_set_param")
	@:argMeta(2, ":meta"("float"))
	public static function cone_twist_joint_set_param(joint:godot.RID, param:godot.PhysicsServer3D_ConeTwistJointParam, @:meta("float") value:Float):Void;
	/**
		Gets a cone twist joint parameter.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1134789658)
	@:hash_compatibility(null)
	@:nativeName("cone_twist_joint_get_param")
	public static function cone_twist_joint_get_param(joint:godot.RID, param:godot.PhysicsServer3D_ConeTwistJointParam):Float;
	/**
		Returns the type of the Joint3D.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4290791900.)
	@:hash_compatibility(null)
	@:nativeName("joint_get_type")
	public static function joint_get_type(joint:godot.RID):godot.PhysicsServer3D_JointType;
	/**
		Sets the priority value of the Joint3D.
		[b]Note:[/b] Only supported when using GodotPhysics3D. This method has no effect when using Jolt Physics, as it does not support joint solver priority.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("joint_set_solver_priority")
	@:argMeta(1, ":meta"("int32"))
	public static function joint_set_solver_priority(joint:godot.RID, @:meta("int32") priority:Int):Void;
	/**
		Gets the priority value of the Joint3D.
		[b]Note:[/b] Only supported when using GodotPhysics3D. This method always returns [code]1[/code] when using Jolt Physics, as it does not support joint solver priority.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("joint_get_solver_priority")
	public static function joint_get_solver_priority(joint:godot.RID):Int;
	/**
		Sets whether the bodies attached to the [Joint3D] will collide with each other.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("joint_disable_collisions_between_bodies")
	public static function joint_disable_collisions_between_bodies(joint:godot.RID, disable:Bool):Void;
	/**
		Returns whether the bodies attached to the [Joint3D] will collide with each other.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("joint_is_disabled_collisions_between_bodies")
	public static function joint_is_disabled_collisions_between_bodies(joint:godot.RID):Bool;
	/**
		Make the joint a generic six degrees of freedom (6DOF) joint. Use [method generic_6dof_joint_set_flag] and [method generic_6dof_joint_set_param] to set the joint's flags and parameters respectively.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1684107643)
	@:hash_compatibility(null)
	@:nativeName("joint_make_generic_6dof")
	public static function joint_make_generic_6dof(joint:godot.RID, body_A:godot.RID, local_ref_A:godot.Transform3D, body_B:godot.RID, local_ref_B:godot.Transform3D):Void;
	/**
		Sets the value of a given generic 6DOF joint parameter.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2600081391.)
	@:hash_compatibility(null)
	@:nativeName("generic_6dof_joint_set_param")
	@:argMeta(3, ":meta"("float"))
	public static function generic_6dof_joint_set_param(joint:godot.RID, axis:godot.Vector3_Axis, param:godot.PhysicsServer3D_G6DOFJointAxisParam, @:meta("float") value:Float):Void;
	/**
		Returns the value of a generic 6DOF joint parameter.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(467122058)
	@:hash_compatibility(null)
	@:nativeName("generic_6dof_joint_get_param")
	public static function generic_6dof_joint_get_param(joint:godot.RID, axis:godot.Vector3_Axis, param:godot.PhysicsServer3D_G6DOFJointAxisParam):Float;
	/**
		Sets the value of a given generic 6DOF joint flag.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3570926903.)
	@:hash_compatibility(null)
	@:nativeName("generic_6dof_joint_set_flag")
	public static function generic_6dof_joint_set_flag(joint:godot.RID, axis:godot.Vector3_Axis, flag:godot.PhysicsServer3D_G6DOFJointAxisFlag, enable:Bool):Void;
	/**
		Returns the value of a generic 6DOF joint flag.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4158090196.)
	@:hash_compatibility(null)
	@:nativeName("generic_6dof_joint_get_flag")
	public static function generic_6dof_joint_get_flag(joint:godot.RID, axis:godot.Vector3_Axis, flag:godot.PhysicsServer3D_G6DOFJointAxisFlag):Bool;
	/**
		Destroys any of the objects created by PhysicsServer3D. If the [RID] passed is not one of the objects that can be created by PhysicsServer3D, an error will be sent to the console.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("free_rid")
	public static function free_rid(rid:godot.RID):Void;
	/**
		Activates or deactivates the 3D physics engine.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_active")
	public static function set_active(active:Bool):Void;
	/**
		Returns the value of a physics engine state specified by [param process_info].
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1332958745)
	@:hash_compatibility(null)
	@:nativeName("get_process_info")
	public static function get_process_info(process_info:godot.PhysicsServer3D_ProcessInfo):Int;
}