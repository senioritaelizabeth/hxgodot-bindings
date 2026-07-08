/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	GLTFBufferView is a data structure representing a glTF [code]bufferView[/code] that would be found in the [code]"bufferViews"[/code] array. A buffer is a blob of binary data. A buffer view is a slice of a buffer that can be used to identify and extract data from the buffer.
	Most custom uses of buffers only need to use the [member buffer], [member byte_length], and [member byte_offset]. The [member byte_stride] and [member indices] properties are for more advanced use cases such as interleaved mesh data encoded for the GPU.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class GLTFBufferView extends godot.Resource {
	public function new();
#if use_properties
	/**
		The index of the buffer this buffer view is referencing. If [code]-1[/code], this buffer view is not referencing any buffer.
	**/
	@:index(null)
	@:getter("get_buffer")
	@:setter("set_buffer")
	public var buffer(get, set) : Int;
#else

	/**
		The index of the buffer this buffer view is referencing. If [code]-1[/code], this buffer view is not referencing any buffer.
	**/
	@:index(null)
	@:getter("get_buffer")
	@:setter("set_buffer")
	public var buffer : Int;
#end
#if use_properties
	/**
		The offset, in bytes, from the start of the buffer to the start of this buffer view.
	**/
	@:index(null)
	@:getter("get_byte_offset")
	@:setter("set_byte_offset")
	public var byte_offset(get, set) : Int;
#else

	/**
		The offset, in bytes, from the start of the buffer to the start of this buffer view.
	**/
	@:index(null)
	@:getter("get_byte_offset")
	@:setter("set_byte_offset")
	public var byte_offset : Int;
#end
#if use_properties
	/**
		The length, in bytes, of this buffer view. If [code]0[/code], this buffer view is empty.
	**/
	@:index(null)
	@:getter("get_byte_length")
	@:setter("set_byte_length")
	public var byte_length(get, set) : Int;
#else

	/**
		The length, in bytes, of this buffer view. If [code]0[/code], this buffer view is empty.
	**/
	@:index(null)
	@:getter("get_byte_length")
	@:setter("set_byte_length")
	public var byte_length : Int;
#end
#if use_properties
	/**
		The stride, in bytes, between interleaved data. If [code]-1[/code], this buffer view is not interleaved.
	**/
	@:index(null)
	@:getter("get_byte_stride")
	@:setter("set_byte_stride")
	public var byte_stride(get, set) : Int;
#else

	/**
		The stride, in bytes, between interleaved data. If [code]-1[/code], this buffer view is not interleaved.
	**/
	@:index(null)
	@:getter("get_byte_stride")
	@:setter("set_byte_stride")
	public var byte_stride : Int;
#end
#if use_properties
	/**
		[code]true[/code] if the GLTFBufferView's OpenGL GPU buffer type is an [code]ELEMENT_ARRAY_BUFFER[/code] used for vertex indices (integer constant [code]34963[/code]). [code]false[/code] if the buffer type is any other value. See [url=https://github.com/KhronosGroup/glTF-Tutorials/blob/master/gltfTutorial/gltfTutorial_005_BuffersBufferViewsAccessors.md]Buffers, BufferViews, and Accessors[/url] for possible values. This property is set on import and used on export.
	**/
	@:index(null)
	@:getter("get_indices")
	@:setter("set_indices")
	public var indices(get, set) : Bool;
#else

	/**
		[code]true[/code] if the GLTFBufferView's OpenGL GPU buffer type is an [code]ELEMENT_ARRAY_BUFFER[/code] used for vertex indices (integer constant [code]34963[/code]). [code]false[/code] if the buffer type is any other value. See [url=https://github.com/KhronosGroup/glTF-Tutorials/blob/master/gltfTutorial/gltfTutorial_005_BuffersBufferViewsAccessors.md]Buffers, BufferViews, and Accessors[/url] for possible values. This property is set on import and used on export.
	**/
	@:index(null)
	@:getter("get_indices")
	@:setter("set_indices")
	public var indices : Bool;
#end
#if use_properties
	/**
		[code]true[/code] if the GLTFBufferView's OpenGL GPU buffer type is an [code]ARRAY_BUFFER[/code] used for vertex attributes (integer constant [code]34962[/code]). [code]false[/code] if the buffer type is any other value. See [url=https://github.com/KhronosGroup/glTF-Tutorials/blob/master/gltfTutorial/gltfTutorial_005_BuffersBufferViewsAccessors.md]Buffers, BufferViews, and Accessors[/url] for possible values. This property is set on import and used on export.
	**/
	@:index(null)
	@:getter("get_vertex_attributes")
	@:setter("set_vertex_attributes")
	public var vertex_attributes(get, set) : Bool;
#else

	/**
		[code]true[/code] if the GLTFBufferView's OpenGL GPU buffer type is an [code]ARRAY_BUFFER[/code] used for vertex attributes (integer constant [code]34962[/code]). [code]false[/code] if the buffer type is any other value. See [url=https://github.com/KhronosGroup/glTF-Tutorials/blob/master/gltfTutorial/gltfTutorial_005_BuffersBufferViewsAccessors.md]Buffers, BufferViews, and Accessors[/url] for possible values. This property is set on import and used on export.
	**/
	@:index(null)
	@:getter("get_vertex_attributes")
	@:setter("set_vertex_attributes")
	public var vertex_attributes : Bool;
#end
	/**
		Loads the buffer view data from the buffer referenced by this buffer view in the given [GLTFState]. Interleaved data with a byte stride is not yet supported by this method. The data is returned as a [PackedByteArray].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3945446907.)
	@:hash_compatibility(null)
	@:nativeName("load_buffer_view_data")
	public function load_buffer_view_data(state:godot.GLTFState):godot.PackedByteArray;
	/**
		Creates a new GLTFBufferView instance by parsing the given [Dictionary].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2594413512.)
	@:hash_compatibility(null)
	@:nativeName("from_dictionary")
	public static function from_dictionary(dictionary:godot.Dictionary):godot.GLTFBufferView;
	/**
		Serializes this GLTFBufferView instance into a [Dictionary].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3102165223.)
	@:hash_compatibility(null)
	@:nativeName("to_dictionary")
	public function to_dictionary():godot.Dictionary;
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility([2455072627.])
	@:nativeName("get_buffer")
	public function get_buffer():Int;
#if use_properties
	public extern inline function set_buffer(v: Int): Int {
		set_buffer_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_buffer")
	@:native("set_buffer")
	@:argMeta(0, ":meta"("int32"))
	public function set_buffer_impl(@:meta("int32") buffer:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_buffer")
	@:argMeta(0, ":meta"("int32"))
	public function set_buffer(@:meta("int32") buffer:Int):Void;

#end
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility([2455072627.])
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
	@:argMeta(0, ":meta"("int64"))
	public function set_byte_offset_impl(@:meta("int64") byte_offset:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_byte_offset")
	@:argMeta(0, ":meta"("int64"))
	public function set_byte_offset(@:meta("int64") byte_offset:Int):Void;

#end
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility([2455072627.])
	@:nativeName("get_byte_length")
	public function get_byte_length():Int;
#if use_properties
	public extern inline function set_byte_length(v: Int): Int {
		set_byte_length_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_byte_length")
	@:native("set_byte_length")
	@:argMeta(0, ":meta"("int64"))
	public function set_byte_length_impl(@:meta("int64") byte_length:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_byte_length")
	@:argMeta(0, ":meta"("int64"))
	public function set_byte_length(@:meta("int64") byte_length:Int):Void;

#end
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility([2455072627.])
	@:nativeName("get_byte_stride")
	public function get_byte_stride():Int;
#if use_properties
	public extern inline function set_byte_stride(v: Int): Int {
		set_byte_stride_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_byte_stride")
	@:native("set_byte_stride")
	@:argMeta(0, ":meta"("int64"))
	public function set_byte_stride_impl(@:meta("int64") byte_stride:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_byte_stride")
	@:argMeta(0, ":meta"("int64"))
	public function set_byte_stride(@:meta("int64") byte_stride:Int):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility([2240911060.])
	@:nativeName("get_indices")
	public function get_indices():Bool;
#if use_properties
	public extern inline function set_indices(v: Bool): Bool {
		set_indices_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_indices")
	@:native("set_indices")
	public function set_indices_impl(indices:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_indices")
	public function set_indices(indices:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_vertex_attributes")
	public function get_vertex_attributes():Bool;
#if use_properties
	public extern inline function set_vertex_attributes(v: Bool): Bool {
		set_vertex_attributes_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_vertex_attributes")
	@:native("set_vertex_attributes")
	public function set_vertex_attributes_impl(is_attributes:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_vertex_attributes")
	public function set_vertex_attributes(is_attributes:Bool):Void;

#end
}