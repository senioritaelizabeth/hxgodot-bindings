/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	GLTFAccessor is a data structure representing a glTF [code]accessor[/code] that would be found in the [code]"accessors"[/code] array. A buffer is a blob of binary data. A buffer view is a slice of a buffer. An accessor is a typed interpretation of the data in a buffer view.
	Most custom data stored in glTF does not need accessors, only buffer views (see [GLTFBufferView]). Accessors are for more advanced use cases such as interleaved mesh data encoded for the GPU.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class GLTFAccessor extends godot.Resource {
	public function new();
#if use_properties
	/**
		The index of the buffer view this accessor is referencing. If [code]-1[/code], this accessor is not referencing any buffer view.
	**/
	@:index(null)
	@:getter("get_buffer_view")
	@:setter("set_buffer_view")
	public var buffer_view(get, set) : Int;
#else

	/**
		The index of the buffer view this accessor is referencing. If [code]-1[/code], this accessor is not referencing any buffer view.
	**/
	@:index(null)
	@:getter("get_buffer_view")
	@:setter("set_buffer_view")
	public var buffer_view : Int;
#end
#if use_properties
	/**
		The offset relative to the start of the buffer view in bytes.
	**/
	@:index(null)
	@:getter("get_byte_offset")
	@:setter("set_byte_offset")
	public var byte_offset(get, set) : Int;
#else

	/**
		The offset relative to the start of the buffer view in bytes.
	**/
	@:index(null)
	@:getter("get_byte_offset")
	@:setter("set_byte_offset")
	public var byte_offset : Int;
#end
#if use_properties
	/**
		The glTF component type as an enum. See [enum GLTFComponentType] for possible values. Within the core glTF specification, a value of 5125 or "UNSIGNED_INT" must not be used for any accessor that is not referenced by mesh.primitive.indices.
	**/
	@:index(null)
	@:getter("get_component_type")
	@:setter("set_component_type")
	public var component_type(get, set) : Int;
#else

	/**
		The glTF component type as an enum. See [enum GLTFComponentType] for possible values. Within the core glTF specification, a value of 5125 or "UNSIGNED_INT" must not be used for any accessor that is not referenced by mesh.primitive.indices.
	**/
	@:index(null)
	@:getter("get_component_type")
	@:setter("set_component_type")
	public var component_type : Int;
#end
#if use_properties
	/**
		Specifies whether integer data values are normalized before usage.
	**/
	@:index(null)
	@:getter("get_normalized")
	@:setter("set_normalized")
	public var normalized(get, set) : Bool;
#else

	/**
		Specifies whether integer data values are normalized before usage.
	**/
	@:index(null)
	@:getter("get_normalized")
	@:setter("set_normalized")
	public var normalized : Bool;
#end
#if use_properties
	/**
		The number of elements referenced by this accessor.
	**/
	@:index(null)
	@:getter("get_count")
	@:setter("set_count")
	public var count(get, set) : Int;
#else

	/**
		The number of elements referenced by this accessor.
	**/
	@:index(null)
	@:getter("get_count")
	@:setter("set_count")
	public var count : Int;
#end
#if !use_properties
	/**
		The glTF accessor type as an enum. Possible values are 0 for "SCALAR", 1 for "VEC2", 2 for "VEC3", 3 for "VEC4", 4 for "MAT2", 5 for "MAT3", and 6 for "MAT4".
	**/
	@:index(null)
	@:getter("get_accessor_type")
	@:setter("set_accessor_type")
	public var accessor_type : Int;
#end
#if use_properties
	/**
		The glTF accessor type as an enum. Use [member accessor_type] instead.
	**/
	@:index(null)
	@:getter("get_type")
	@:setter("set_type")
	public var type(get, set) : Int;
#else

	/**
		The glTF accessor type as an enum. Use [member accessor_type] instead.
	**/
	@:index(null)
	@:getter("get_type")
	@:setter("set_type")
	public var type : Int;
#end
#if use_properties
	/**
		Minimum value of each component in this accessor.
	**/
	@:index(null)
	@:getter("get_min")
	@:setter("set_min")
	@:reassignOnSubfieldEdit(set_min_impl)
	public var min(get, set) : godot.PackedFloat64Array;
#else

	/**
		Minimum value of each component in this accessor.
	**/
	@:index(null)
	@:getter("get_min")
	@:setter("set_min")
	public var min : godot.PackedFloat64Array;
#end
#if use_properties
	/**
		Maximum value of each component in this accessor.
	**/
	@:index(null)
	@:getter("get_max")
	@:setter("set_max")
	@:reassignOnSubfieldEdit(set_max_impl)
	public var max(get, set) : godot.PackedFloat64Array;
#else

	/**
		Maximum value of each component in this accessor.
	**/
	@:index(null)
	@:getter("get_max")
	@:setter("set_max")
	public var max : godot.PackedFloat64Array;
#end
#if use_properties
	/**
		Number of deviating accessor values stored in the sparse array.
	**/
	@:index(null)
	@:getter("get_sparse_count")
	@:setter("set_sparse_count")
	public var sparse_count(get, set) : Int;
#else

	/**
		Number of deviating accessor values stored in the sparse array.
	**/
	@:index(null)
	@:getter("get_sparse_count")
	@:setter("set_sparse_count")
	public var sparse_count : Int;
#end
#if use_properties
	/**
		The index of the buffer view with sparse indices. The referenced buffer view MUST NOT have its target or byteStride properties defined. The buffer view and the optional byteOffset MUST be aligned to the componentType byte length.
	**/
	@:index(null)
	@:getter("get_sparse_indices_buffer_view")
	@:setter("set_sparse_indices_buffer_view")
	public var sparse_indices_buffer_view(get, set) : Int;
#else

	/**
		The index of the buffer view with sparse indices. The referenced buffer view MUST NOT have its target or byteStride properties defined. The buffer view and the optional byteOffset MUST be aligned to the componentType byte length.
	**/
	@:index(null)
	@:getter("get_sparse_indices_buffer_view")
	@:setter("set_sparse_indices_buffer_view")
	public var sparse_indices_buffer_view : Int;
#end
#if use_properties
	/**
		The offset relative to the start of the buffer view in bytes.
	**/
	@:index(null)
	@:getter("get_sparse_indices_byte_offset")
	@:setter("set_sparse_indices_byte_offset")
	public var sparse_indices_byte_offset(get, set) : Int;
#else

	/**
		The offset relative to the start of the buffer view in bytes.
	**/
	@:index(null)
	@:getter("get_sparse_indices_byte_offset")
	@:setter("set_sparse_indices_byte_offset")
	public var sparse_indices_byte_offset : Int;
#end
#if use_properties
	/**
		The indices component data type as an enum. Possible values are 5121 for "UNSIGNED_BYTE", 5123 for "UNSIGNED_SHORT", and 5125 for "UNSIGNED_INT".
	**/
	@:index(null)
	@:getter("get_sparse_indices_component_type")
	@:setter("set_sparse_indices_component_type")
	public var sparse_indices_component_type(get, set) : Int;
#else

	/**
		The indices component data type as an enum. Possible values are 5121 for "UNSIGNED_BYTE", 5123 for "UNSIGNED_SHORT", and 5125 for "UNSIGNED_INT".
	**/
	@:index(null)
	@:getter("get_sparse_indices_component_type")
	@:setter("set_sparse_indices_component_type")
	public var sparse_indices_component_type : Int;
#end
#if use_properties
	/**
		The index of the bufferView with sparse values. The referenced buffer view MUST NOT have its target or byteStride properties defined.
	**/
	@:index(null)
	@:getter("get_sparse_values_buffer_view")
	@:setter("set_sparse_values_buffer_view")
	public var sparse_values_buffer_view(get, set) : Int;
#else

	/**
		The index of the bufferView with sparse values. The referenced buffer view MUST NOT have its target or byteStride properties defined.
	**/
	@:index(null)
	@:getter("get_sparse_values_buffer_view")
	@:setter("set_sparse_values_buffer_view")
	public var sparse_values_buffer_view : Int;
#end
#if use_properties
	/**
		The offset relative to the start of the bufferView in bytes.
	**/
	@:index(null)
	@:getter("get_sparse_values_byte_offset")
	@:setter("set_sparse_values_byte_offset")
	public var sparse_values_byte_offset(get, set) : Int;
#else

	/**
		The offset relative to the start of the bufferView in bytes.
	**/
	@:index(null)
	@:getter("get_sparse_values_byte_offset")
	@:setter("set_sparse_values_byte_offset")
	public var sparse_values_byte_offset : Int;
#end
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_buffer_view")
	public function get_buffer_view():Int;
#if use_properties
	public extern inline function set_buffer_view(v: Int): Int {
		set_buffer_view_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_buffer_view")
	@:native("set_buffer_view")
	@:argMeta(0, ":meta"("int32"))
	public function set_buffer_view_impl(@:meta("int32") buffer_view:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_buffer_view")
	@:argMeta(0, ":meta"("int32"))
	public function set_buffer_view(@:meta("int32") buffer_view:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_byte_offset")
	public function get_byte_offset():Int;
#if use_properties
	public extern inline function set_byte_offset(v: Int): Int {
		set_byte_offset_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_byte_offset")
	@:native("set_byte_offset")
	@:argMeta(0, ":meta"("int32"))
	public function set_byte_offset_impl(@:meta("int32") byte_offset:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_byte_offset")
	@:argMeta(0, ":meta"("int32"))
	public function set_byte_offset(@:meta("int32") byte_offset:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_component_type")
	public function get_component_type():Int;
#if use_properties
	public extern inline function set_component_type(v: Int): Int {
		set_component_type_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_component_type")
	@:native("set_component_type")
	@:argMeta(0, ":meta"("int32"))
	public function set_component_type_impl(@:meta("int32") component_type:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_component_type")
	@:argMeta(0, ":meta"("int32"))
	public function set_component_type(@:meta("int32") component_type:Int):Void;

#end
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("get_normalized")
	public function get_normalized():Bool;
#if use_properties
	public extern inline function set_normalized(v: Bool): Bool {
		set_normalized_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_normalized")
	@:native("set_normalized")
	public function set_normalized_impl(normalized:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_normalized")
	public function set_normalized(normalized:Bool):Void;

#end
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_count")
	public function get_count():Int;
#if use_properties
	public extern inline function set_count(v: Int): Int {
		set_count_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_count")
	@:native("set_count")
	@:argMeta(0, ":meta"("int32"))
	public function set_count_impl(@:meta("int32") count:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_count")
	@:argMeta(0, ":meta"("int32"))
	public function set_count(@:meta("int32") count:Int):Void;

#end
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(679305214)
	@:hash_compatibility(null)
	@:nativeName("get_accessor_type")
	public function get_accessor_type():godot.GLTFAccessor_GLTFAccessorType;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2347728198.)
	@:hash_compatibility(null)
	@:nativeName("set_accessor_type")
	public function set_accessor_type(accessor_type:godot.GLTFAccessor_GLTFAccessorType):Void;
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_type")
	public function get_type():Int;
#if use_properties
	public extern inline function set_type(v: Int): Int {
		set_type_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_type")
	@:native("set_type")
	@:argMeta(0, ":meta"("int32"))
	public function set_type_impl(@:meta("int32") type:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_type")
	@:argMeta(0, ":meta"("int32"))
	public function set_type(@:meta("int32") type:Int):Void;

#end
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(148677866)
	@:hash_compatibility(null)
	@:nativeName("get_min")
	public function get_min():godot.PackedFloat64Array;
#if use_properties
	public extern inline function set_min(v: godot.PackedFloat64Array): godot.PackedFloat64Array {
		set_min_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2576592201.)
	@:hash_compatibility(null)
	@:nativeName("set_min")
	@:native("set_min")
	public function set_min_impl(min:godot.PackedFloat64Array):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2576592201.)
	@:hash_compatibility(null)
	@:nativeName("set_min")
	public function set_min(min:godot.PackedFloat64Array):Void;

#end
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(148677866)
	@:hash_compatibility(null)
	@:nativeName("get_max")
	public function get_max():godot.PackedFloat64Array;
#if use_properties
	public extern inline function set_max(v: godot.PackedFloat64Array): godot.PackedFloat64Array {
		set_max_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2576592201.)
	@:hash_compatibility(null)
	@:nativeName("set_max")
	@:native("set_max")
	public function set_max_impl(max:godot.PackedFloat64Array):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2576592201.)
	@:hash_compatibility(null)
	@:nativeName("set_max")
	public function set_max(max:godot.PackedFloat64Array):Void;

#end
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_sparse_count")
	public function get_sparse_count():Int;
#if use_properties
	public extern inline function set_sparse_count(v: Int): Int {
		set_sparse_count_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_sparse_count")
	@:native("set_sparse_count")
	@:argMeta(0, ":meta"("int32"))
	public function set_sparse_count_impl(@:meta("int32") sparse_count:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_sparse_count")
	@:argMeta(0, ":meta"("int32"))
	public function set_sparse_count(@:meta("int32") sparse_count:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_sparse_indices_buffer_view")
	public function get_sparse_indices_buffer_view():Int;
#if use_properties
	public extern inline function set_sparse_indices_buffer_view(v: Int): Int {
		set_sparse_indices_buffer_view_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_sparse_indices_buffer_view")
	@:native("set_sparse_indices_buffer_view")
	@:argMeta(0, ":meta"("int32"))
	public function set_sparse_indices_buffer_view_impl(@:meta("int32") sparse_indices_buffer_view:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_sparse_indices_buffer_view")
	@:argMeta(0, ":meta"("int32"))
	public function set_sparse_indices_buffer_view(@:meta("int32") sparse_indices_buffer_view:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_sparse_indices_byte_offset")
	public function get_sparse_indices_byte_offset():Int;
#if use_properties
	public extern inline function set_sparse_indices_byte_offset(v: Int): Int {
		set_sparse_indices_byte_offset_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_sparse_indices_byte_offset")
	@:native("set_sparse_indices_byte_offset")
	@:argMeta(0, ":meta"("int32"))
	public function set_sparse_indices_byte_offset_impl(@:meta("int32") sparse_indices_byte_offset:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_sparse_indices_byte_offset")
	@:argMeta(0, ":meta"("int32"))
	public function set_sparse_indices_byte_offset(@:meta("int32") sparse_indices_byte_offset:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_sparse_indices_component_type")
	public function get_sparse_indices_component_type():Int;
#if use_properties
	public extern inline function set_sparse_indices_component_type(v: Int): Int {
		set_sparse_indices_component_type_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_sparse_indices_component_type")
	@:native("set_sparse_indices_component_type")
	@:argMeta(0, ":meta"("int32"))
	public function set_sparse_indices_component_type_impl(@:meta("int32") sparse_indices_component_type:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_sparse_indices_component_type")
	@:argMeta(0, ":meta"("int32"))
	public function set_sparse_indices_component_type(@:meta("int32") sparse_indices_component_type:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_sparse_values_buffer_view")
	public function get_sparse_values_buffer_view():Int;
#if use_properties
	public extern inline function set_sparse_values_buffer_view(v: Int): Int {
		set_sparse_values_buffer_view_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_sparse_values_buffer_view")
	@:native("set_sparse_values_buffer_view")
	@:argMeta(0, ":meta"("int32"))
	public function set_sparse_values_buffer_view_impl(@:meta("int32") sparse_values_buffer_view:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_sparse_values_buffer_view")
	@:argMeta(0, ":meta"("int32"))
	public function set_sparse_values_buffer_view(@:meta("int32") sparse_values_buffer_view:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_sparse_values_byte_offset")
	public function get_sparse_values_byte_offset():Int;
#if use_properties
	public extern inline function set_sparse_values_byte_offset(v: Int): Int {
		set_sparse_values_byte_offset_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_sparse_values_byte_offset")
	@:native("set_sparse_values_byte_offset")
	@:argMeta(0, ":meta"("int32"))
	public function set_sparse_values_byte_offset_impl(@:meta("int32") sparse_values_byte_offset:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_sparse_values_byte_offset")
	@:argMeta(0, ":meta"("int32"))
	public function set_sparse_values_byte_offset(@:meta("int32") sparse_values_byte_offset:Int):Void;

#end
}