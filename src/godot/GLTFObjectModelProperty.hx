/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	GLTFObjectModelProperty defines a mapping between a property in the glTF object model and a NodePath in the Godot scene tree. This can be used to animate properties in a glTF file using the [code]KHR_animation_pointer[/code] extension, or to access them through an engine-agnostic script such as a behavior graph as defined by the [code]KHR_interactivity[/code] extension.
	The glTF property is identified by JSON pointer(s) stored in [member json_pointers], while the Godot property it maps to is defined by [member node_paths]. In most cases [member json_pointers] and [member node_paths] will each only have one item, but in some cases a single glTF JSON pointer will map to multiple Godot properties, or a single Godot property will be mapped to multiple glTF JSON pointers, or it might be a many-to-many relationship.
	[Expression] objects can be used to define conversions between the data, such as when glTF defines an angle in radians and Godot uses degrees. The [member object_model_type] property defines the type of data stored in the glTF file as defined by the object model, see [enum GLTFObjectModelType] for possible values.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class GLTFObjectModelProperty extends godot.RefCounted {
	public function new();
#if use_properties
	/**
		If set, this [Expression] will be used to convert the property value from the glTF object model to the value expected by the Godot property. This is useful when the glTF object model uses a different unit system, or when the data needs to be transformed in some way. If [code]null[/code], the value will be copied as-is.
	**/
	@:index(null)
	@:getter("get_gltf_to_godot_expression")
	@:setter("set_gltf_to_godot_expression")
	public var gltf_to_godot_expression(get, set) : godot.Expression;
#else

	/**
		If set, this [Expression] will be used to convert the property value from the glTF object model to the value expected by the Godot property. This is useful when the glTF object model uses a different unit system, or when the data needs to be transformed in some way. If [code]null[/code], the value will be copied as-is.
	**/
	@:index(null)
	@:getter("get_gltf_to_godot_expression")
	@:setter("set_gltf_to_godot_expression")
	public var gltf_to_godot_expression : godot.Expression;
#end
#if use_properties
	/**
		If set, this [Expression] will be used to convert the property value from the Godot property to the value expected by the glTF object model. This is useful when the glTF object model uses a different unit system, or when the data needs to be transformed in some way. If [code]null[/code], the value will be copied as-is.
	**/
	@:index(null)
	@:getter("get_godot_to_gltf_expression")
	@:setter("set_godot_to_gltf_expression")
	public var godot_to_gltf_expression(get, set) : godot.Expression;
#else

	/**
		If set, this [Expression] will be used to convert the property value from the Godot property to the value expected by the glTF object model. This is useful when the glTF object model uses a different unit system, or when the data needs to be transformed in some way. If [code]null[/code], the value will be copied as-is.
	**/
	@:index(null)
	@:getter("get_godot_to_gltf_expression")
	@:setter("set_godot_to_gltf_expression")
	public var godot_to_gltf_expression : godot.Expression;
#end
#if !use_properties
	/**
		An array of [NodePath]s that point to a property, or multiple properties, in the Godot scene tree. On import, this will either be set by [GLTFDocument], or by a [GLTFDocumentExtension] class. For simple cases, use [method append_path_to_property] to add properties to this array.
		In most cases [member node_paths] will only have one item, but in some cases a single glTF JSON pointer will map to multiple Godot properties. For example, a [GLTFCamera] or [GLTFLight] used on multiple glTF nodes will be represented by multiple Godot nodes.
	**/
	@:index(null)
	@:getter("get_node_paths")
	@:setter("set_node_paths")
	public var node_paths : GodotArray;
#end
#if !use_properties
	/**
		The type of data stored in the glTF file as defined by the object model. This is a superset of the available accessor types, and determines the accessor type. See [enum GLTFObjectModelType] for possible values.
	**/
	@:index(null)
	@:getter("get_object_model_type")
	@:setter("set_object_model_type")
	public var object_model_type : Int;
#end
#if !use_properties
	/**
		The glTF object model JSON pointers used to identify the property in the glTF object model. In most cases, there will be only one item in this array, but niche cases may require multiple pointers. The items are themselves arrays which represent the JSON pointer split into its components.
	**/
	@:index(null)
	@:getter("get_json_pointers")
	@:setter("set_json_pointers")
	public var json_pointers : godot.PackedStringArray;
#end
#if !use_properties
	/**
		The type of data stored in the Godot property. This is the type of the property that the [member node_paths] point to.
	**/
	@:index(null)
	@:getter("get_variant_type")
	@:setter("set_variant_type")
	public var variant_type : Int;
#end
	/**
		Appends a [NodePath] to [member node_paths]. This can be used by [GLTFDocumentExtension] classes to define how a glTF object model property maps to a Godot property, or multiple Godot properties. Prefer using [method append_path_to_property] for simple cases. Be sure to also call [method set_types] once (the order does not matter).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1348162250)
	@:hash_compatibility(null)
	@:nativeName("append_node_path")
	public function append_node_path(node_path:godot.NodePath):Void;
	/**
		High-level wrapper over [method append_node_path] that handles the most common cases. It constructs a new [NodePath] using [param node_path] as a base and appends [param prop_name] to the subpath. Be sure to also call [method set_types] once (the order does not matter).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1331931644)
	@:hash_compatibility(null)
	@:nativeName("append_path_to_property")
	public function append_path_to_property(node_path:godot.NodePath, prop_name:godot.StringName):Void;
	/**
		The GLTF accessor type associated with this property's [member object_model_type]. See [member GLTFAccessor.accessor_type] for possible values, and see [enum GLTFObjectModelType] for how the object model type maps to accessor types.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1998183368)
	@:hash_compatibility(null)
	@:nativeName("get_accessor_type")
	public function get_accessor_type():godot.GLTFAccessor_GLTFAccessorType;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240072449.)
	@:hash_compatibility(null)
	@:nativeName("get_gltf_to_godot_expression")
	public function get_gltf_to_godot_expression():godot.Expression;
#if use_properties
	public extern inline function set_gltf_to_godot_expression(v: godot.Expression): godot.Expression {
		set_gltf_to_godot_expression_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1815845073)
	@:hash_compatibility(null)
	@:nativeName("set_gltf_to_godot_expression")
	@:native("set_gltf_to_godot_expression")
	public function set_gltf_to_godot_expression_impl(gltf_to_godot_expr:godot.Expression):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1815845073)
	@:hash_compatibility(null)
	@:nativeName("set_gltf_to_godot_expression")
	public function set_gltf_to_godot_expression(gltf_to_godot_expr:godot.Expression):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240072449.)
	@:hash_compatibility(null)
	@:nativeName("get_godot_to_gltf_expression")
	public function get_godot_to_gltf_expression():godot.Expression;
#if use_properties
	public extern inline function set_godot_to_gltf_expression(v: godot.Expression): godot.Expression {
		set_godot_to_gltf_expression_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1815845073)
	@:hash_compatibility(null)
	@:nativeName("set_godot_to_gltf_expression")
	@:native("set_godot_to_gltf_expression")
	public function set_godot_to_gltf_expression_impl(godot_to_gltf_expr:godot.Expression):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1815845073)
	@:hash_compatibility(null)
	@:nativeName("set_godot_to_gltf_expression")
	public function set_godot_to_gltf_expression(godot_to_gltf_expr:godot.Expression):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_node_paths")
	public function get_node_paths():Array<godot.NodePath>;
	/**
		Returns [code]true[/code] if [member node_paths] is not empty. This is used during import to determine if a [GLTFObjectModelProperty] can handle converting a glTF object model property to a Godot property.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("has_node_paths")
	public function has_node_paths():Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("set_node_paths")
	public function set_node_paths(node_paths:Array<godot.NodePath>):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1094778507)
	@:hash_compatibility(null)
	@:nativeName("get_object_model_type")
	public function get_object_model_type():godot.GLTFObjectModelProperty_GLTFObjectModelType;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4108684086.)
	@:hash_compatibility(null)
	@:nativeName("set_object_model_type")
	public function set_object_model_type(type:godot.GLTFObjectModelProperty_GLTFObjectModelType):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_json_pointers")
	public function get_json_pointers():Array<godot.PackedStringArray>;
	/**
		Returns [code]true[/code] if [member json_pointers] is not empty. This is used during export to determine if a [GLTFObjectModelProperty] can handle converting a Godot property to a glTF object model property.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("has_json_pointers")
	public function has_json_pointers():Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("set_json_pointers")
	public function set_json_pointers(json_pointers:Array<godot.PackedStringArray>):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3416842102.)
	@:hash_compatibility(null)
	@:nativeName("get_variant_type")
	public function get_variant_type():godot.Variant_Type;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2887708385.)
	@:hash_compatibility(null)
	@:nativeName("set_variant_type")
	public function set_variant_type(variant_type:godot.Variant_Type):Void;
	/**
		Sets the [member variant_type] and [member object_model_type] properties. This is a convenience method to set both properties at once, since they are almost always known at the same time. This method should be called once. Calling it again with the same values will have no effect.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4150728237.)
	@:hash_compatibility(null)
	@:nativeName("set_types")
	public function set_types(variant_type:godot.Variant_Type, obj_model_type:godot.GLTFObjectModelProperty_GLTFObjectModelType):Void;
}