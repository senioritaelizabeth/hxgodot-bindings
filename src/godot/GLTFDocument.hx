/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	GLTFDocument supports reading data from a glTF file, buffer, or Godot scene. This data can then be written to the filesystem, buffer, or used to create a Godot scene.
	All of the data in a glTF scene is stored in the [GLTFState] class. GLTFDocument processes state objects, but does not contain any scene data itself. GLTFDocument has member variables to store export configuration settings such as the image format, but is otherwise stateless. Multiple scenes can be processed with the same settings using the same GLTFDocument object and different [GLTFState] objects.
	GLTFDocument can be extended with arbitrary functionality by extending the [GLTFDocumentExtension] class and registering it with GLTFDocument via [method register_gltf_document_extension]. This allows for custom data to be imported and exported.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class GLTFDocument extends godot.Resource {
	public function new();
#if use_properties
	/**
		The user-friendly name of the export image format. This is used when exporting the glTF file, including writing to a file and writing to a byte array.
		By default, Godot allows the following options: "None", "PNG", "JPEG", "Lossless WebP", and "Lossy WebP". Support for more image formats can be added in [GLTFDocumentExtension] classes. A single extension class can provide multiple options for the specific format to use, or even an option that uses multiple formats at once.
	**/
	@:index(null)
	@:getter("get_image_format")
	@:setter("set_image_format")
	@:reassignOnSubfieldEdit(set_image_format_impl)
	public var image_format(get, set) : String;
#else

	/**
		The user-friendly name of the export image format. This is used when exporting the glTF file, including writing to a file and writing to a byte array.
		By default, Godot allows the following options: "None", "PNG", "JPEG", "Lossless WebP", and "Lossy WebP". Support for more image formats can be added in [GLTFDocumentExtension] classes. A single extension class can provide multiple options for the specific format to use, or even an option that uses multiple formats at once.
	**/
	@:index(null)
	@:getter("get_image_format")
	@:setter("set_image_format")
	public var image_format : String;
#end
#if use_properties
	/**
		If [member image_format] is a lossy image format, this determines the lossy quality of the image. On a range of [code]0.0[/code] to [code]1.0[/code], where [code]0.0[/code] is the lowest quality and [code]1.0[/code] is the highest quality. A lossy quality of [code]1.0[/code] is not the same as lossless.
	**/
	@:index(null)
	@:getter("get_lossy_quality")
	@:setter("set_lossy_quality")
	public var lossy_quality(get, set) : Float;
#else

	/**
		If [member image_format] is a lossy image format, this determines the lossy quality of the image. On a range of [code]0.0[/code] to [code]1.0[/code], where [code]0.0[/code] is the lowest quality and [code]1.0[/code] is the highest quality. A lossy quality of [code]1.0[/code] is not the same as lossless.
	**/
	@:index(null)
	@:getter("get_lossy_quality")
	@:setter("set_lossy_quality")
	public var lossy_quality : Float;
#end
#if use_properties
	/**
		The user-friendly name of the fallback image format. This is used when exporting the glTF file, including writing to a file and writing to a byte array.
		This property may only be one of "None", "PNG", or "JPEG", and is only used when the [member image_format] is not one of "None", "PNG", or "JPEG". If having multiple extension image formats is desired, that can be done using a [GLTFDocumentExtension] class - this property only covers the use case of providing a base glTF fallback image when using a custom image format.
	**/
	@:index(null)
	@:getter("get_fallback_image_format")
	@:setter("set_fallback_image_format")
	@:reassignOnSubfieldEdit(set_fallback_image_format_impl)
	public var fallback_image_format(get, set) : String;
#else

	/**
		The user-friendly name of the fallback image format. This is used when exporting the glTF file, including writing to a file and writing to a byte array.
		This property may only be one of "None", "PNG", or "JPEG", and is only used when the [member image_format] is not one of "None", "PNG", or "JPEG". If having multiple extension image formats is desired, that can be done using a [GLTFDocumentExtension] class - this property only covers the use case of providing a base glTF fallback image when using a custom image format.
	**/
	@:index(null)
	@:getter("get_fallback_image_format")
	@:setter("set_fallback_image_format")
	public var fallback_image_format : String;
#end
#if use_properties
	/**
		The quality of the fallback image, if any. For PNG files, this downscales the image on both dimensions by this factor. For JPEG files, this is the lossy quality of the image. A low value is recommended, since including multiple high quality images in a glTF file defeats the file size gains of using a more efficient image format.
	**/
	@:index(null)
	@:getter("get_fallback_image_quality")
	@:setter("set_fallback_image_quality")
	public var fallback_image_quality(get, set) : Float;
#else

	/**
		The quality of the fallback image, if any. For PNG files, this downscales the image on both dimensions by this factor. For JPEG files, this is the lossy quality of the image. A low value is recommended, since including multiple high quality images in a glTF file defeats the file size gains of using a more efficient image format.
	**/
	@:index(null)
	@:getter("get_fallback_image_quality")
	@:setter("set_fallback_image_quality")
	public var fallback_image_quality : Float;
#end
#if !use_properties
	/**
		How to process the root node during export. The default and recommended value is [constant ROOT_NODE_MODE_SINGLE_ROOT].
		[b]Note:[/b] Regardless of how the glTF file is exported, when importing, the root node type and name can be overridden in the scene import settings tab.
	**/
	@:index(null)
	@:getter("get_root_node_mode")
	@:setter("set_root_node_mode")
	public var root_node_mode : Int;
#end
#if !use_properties
	/**
		How to handle texture maps during import. The default and recommended value is [constant TEXTURE_MAP_MODE_REMAP_TO_STANDARD_MATERIAL], which automatically remaps from glTF's flexible texture map system to the more specific texture map slots in Godot's [StandardMaterial3D] class. Alternatively, [constant TEXTURE_MAP_MODE_DO_NOT_REMAP] can be used to preserve the original texture maps from the glTF file, which may be desirable if using the glTF file with custom shaders, but may not display correctly with Godot's built-in materials.
	**/
	@:index(null)
	@:getter("get_texture_map_mode")
	@:setter("set_texture_map_mode")
	public var texture_map_mode : Int;
#end
#if !use_properties
	/**
		How to deal with node visibility during export. This setting does nothing if all nodes are visible. The default and recommended value is [constant VISIBILITY_MODE_INCLUDE_REQUIRED], which uses the [code]KHR_node_visibility[/code] extension.
	**/
	@:index(null)
	@:getter("get_visibility_mode")
	@:setter("set_visibility_mode")
	public var visibility_mode : Int;
#end
#if use_properties
	public extern inline function set_image_format(v: String): String {
		set_image_format_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_image_format")
	@:native("set_image_format")
	public function set_image_format_impl(image_format:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_image_format")
	public function set_image_format(image_format:String):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_image_format")
	public function get_image_format():String;
#if use_properties
	public extern inline function set_lossy_quality(v: Float): Float {
		set_lossy_quality_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_lossy_quality")
	@:native("set_lossy_quality")
	@:argMeta(0, ":meta"("float"))
	public function set_lossy_quality_impl(@:meta("float") lossy_quality:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_lossy_quality")
	@:argMeta(0, ":meta"("float"))
	public function set_lossy_quality(@:meta("float") lossy_quality:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_lossy_quality")
	public function get_lossy_quality():Float;
#if use_properties
	public extern inline function set_fallback_image_format(v: String): String {
		set_fallback_image_format_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_fallback_image_format")
	@:native("set_fallback_image_format")
	public function set_fallback_image_format_impl(fallback_image_format:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_fallback_image_format")
	public function set_fallback_image_format(fallback_image_format:String):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_fallback_image_format")
	public function get_fallback_image_format():String;
#if use_properties
	public extern inline function set_fallback_image_quality(v: Float): Float {
		set_fallback_image_quality_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_fallback_image_quality")
	@:native("set_fallback_image_quality")
	@:argMeta(0, ":meta"("float"))
	public function set_fallback_image_quality_impl(@:meta("float") fallback_image_quality:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_fallback_image_quality")
	@:argMeta(0, ":meta"("float"))
	public function set_fallback_image_quality(@:meta("float") fallback_image_quality:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_fallback_image_quality")
	public function get_fallback_image_quality():Float;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(463633402)
	@:hash_compatibility(null)
	@:nativeName("set_root_node_mode")
	public function set_root_node_mode(root_node_mode:godot.GLTFDocument_RootNodeMode):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(948057992)
	@:hash_compatibility(null)
	@:nativeName("get_root_node_mode")
	public function get_root_node_mode():godot.GLTFDocument_RootNodeMode;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3144426102.)
	@:hash_compatibility(null)
	@:nativeName("set_texture_map_mode")
	public function set_texture_map_mode(texture_map_mode:godot.GLTFDocument_TextureMapMode):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2113256994)
	@:hash_compatibility(null)
	@:nativeName("get_texture_map_mode")
	public function get_texture_map_mode():godot.GLTFDocument_TextureMapMode;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2803579218.)
	@:hash_compatibility(null)
	@:nativeName("set_visibility_mode")
	public function set_visibility_mode(visibility_mode:godot.GLTFDocument_VisibilityMode):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3885445962.)
	@:hash_compatibility(null)
	@:nativeName("get_visibility_mode")
	public function get_visibility_mode():godot.GLTFDocument_VisibilityMode;
	/**
		Takes a path to a glTF file and imports the data at that file path to the given [GLTFState] object through the [param state] parameter.
		[b]Note:[/b] The [param base_path] tells [method append_from_file] where to find dependencies and can be empty.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866380864)
	@:hash_compatibility([1862991421])
	@:nativeName("append_from_file")
	@:argMeta(2, ":meta"("uint32"))
	@:argMeta(2, ":default_value"("0"))
	#if gdscript @:argMeta(2, ":noNullPad"("0")) #end
	@:argMeta(3, ":default_value"("\"\""))
	#if gdscript @:argMeta(3, ":noNullPad"("\"\"")) #end
	public function append_from_file(path:String, state:godot.GLTFState, @:meta("uint32") @:default_value("0") #if gdscript @:noNullPad("0") #end flags:Int = 0, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end base_path:String = "\"\""):godot.Error;
	/**
		Takes a [PackedByteArray] defining a glTF and imports the data to the given [GLTFState] object through the [param state] parameter.
		[b]Note:[/b] The [param base_path] tells [method append_from_buffer] where to find dependencies and can be empty.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1616081266)
	@:hash_compatibility([2818062664.])
	@:nativeName("append_from_buffer")
	@:argMeta(3, ":meta"("uint32"))
	@:argMeta(3, ":default_value"("0"))
	#if gdscript @:argMeta(3, ":noNullPad"("0")) #end
	public function append_from_buffer(bytes:godot.PackedByteArray, base_path:String, state:godot.GLTFState, @:meta("uint32") @:default_value("0") #if gdscript @:noNullPad("0") #end flags:Int = 0):godot.Error;
	/**
		Takes a Godot Engine scene node and exports it and its descendants to the given [GLTFState] object through the [param state] parameter.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1622574258)
	@:hash_compatibility([374125375])
	@:nativeName("append_from_scene")
	@:argMeta(2, ":meta"("uint32"))
	@:argMeta(2, ":default_value"("0"))
	#if gdscript @:argMeta(2, ":noNullPad"("0")) #end
	public function append_from_scene(node:godot.Node, state:godot.GLTFState, @:meta("uint32") @:default_value("0") #if gdscript @:noNullPad("0") #end flags:Int = 0):godot.Error;
	/**
		Takes a [GLTFState] object through the [param state] parameter and returns a Godot Engine scene node.
		The [param bake_fps] parameter overrides the bake_fps in [param state].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(596118388)
	@:hash_compatibility([2770277081.])
	@:nativeName("generate_scene")
	@:argMeta(1, ":meta"("float"))
	@:argMeta(1, ":default_value"("30"))
	#if gdscript @:argMeta(1, ":noNullPad"("30")) #end
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	@:argMeta(3, ":default_value"("true"))
	#if gdscript @:argMeta(3, ":noNullPad"("true")) #end
	public function generate_scene(state:godot.GLTFState, @:meta("float") @:default_value("30") #if gdscript @:noNullPad("30") #end bake_fps:Float = 30., @:default_value("false") #if gdscript @:noNullPad("false") #end trimming:Bool = false, @:default_value("true") #if gdscript @:noNullPad("true") #end remove_immutable_tracks:Bool = true):godot.Node;
	/**
		Takes a [GLTFState] object through the [param state] parameter and returns a glTF [PackedByteArray].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(741783455)
	@:hash_compatibility(null)
	@:nativeName("generate_buffer")
	public function generate_buffer(state:godot.GLTFState):godot.PackedByteArray;
	/**
		Takes a [GLTFState] object through the [param state] parameter and writes a glTF file to the filesystem.
		[b]Note:[/b] The extension of the glTF file determines if it is a .glb binary file or a .gltf text file.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1784551478)
	@:hash_compatibility(null)
	@:nativeName("write_to_filesystem")
	public function write_to_filesystem(state:godot.GLTFState, path:String):godot.Error;
	/**
		Determines a mapping between the given glTF Object Model [param json_pointer] and the corresponding Godot node path(s) in the generated Godot scene. The details of this mapping are returned in a [GLTFObjectModelProperty] object. Additional mappings can be supplied via the [method GLTFDocumentExtension._export_object_model_property] callback method.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1206708632)
	@:hash_compatibility(null)
	@:nativeName("import_object_model_property")
	public static function import_object_model_property(state:godot.GLTFState, json_pointer:String):godot.GLTFObjectModelProperty;
	/**
		Determines a mapping between the given Godot [param node_path] and the corresponding glTF Object Model JSON pointer(s) in the generated glTF file. The details of this mapping are returned in a [GLTFObjectModelProperty] object. Additional mappings can be supplied via the [method GLTFDocumentExtension._import_object_model_property] callback method.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(314209806)
	@:hash_compatibility(null)
	@:nativeName("export_object_model_property")
	@:argMeta(3, ":meta"("int32"))
	public static function export_object_model_property(state:godot.GLTFState, node_path:godot.NodePath, godot_node:godot.Node, @:meta("int32") gltf_node_index:Int):godot.GLTFObjectModelProperty;
	/**
		Registers the given [GLTFDocumentExtension] instance with GLTFDocument. If [param first_priority] is [code]true[/code], this extension will be run first. Otherwise, it will be run last.
		[b]Note:[/b] Like GLTFDocument itself, all GLTFDocumentExtension classes must be stateless in order to function properly. If you need to store data, use the [code]set_additional_data[/code] and [code]get_additional_data[/code] methods in [GLTFState] or [GLTFNode].
	**/
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3752678331.)
	@:hash_compatibility(null)
	@:nativeName("register_gltf_document_extension")
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	public static function register_gltf_document_extension(extension:godot.GLTFDocumentExtension, @:default_value("false") #if gdscript @:noNullPad("false") #end first_priority:Bool = false):Void;
	/**
		Unregisters the given [GLTFDocumentExtension] instance.
	**/
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2684415758.)
	@:hash_compatibility(null)
	@:nativeName("unregister_gltf_document_extension")
	public static function unregister_gltf_document_extension(extension:godot.GLTFDocumentExtension):Void;
	/**
		Returns a list of all support glTF extensions, including extensions supported directly by the engine, and extensions supported by user plugins registering [GLTFDocumentExtension] classes.
		[b]Note:[/b] If this method is run before a GLTFDocumentExtension is registered, its extensions won't be included in the list. Be sure to only run this method after all extensions are registered. If you run this when the engine starts, consider waiting a frame before calling this method to ensure all extensions are registered.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2981934095.)
	@:hash_compatibility(null)
	@:nativeName("get_supported_gltf_extensions")
	public static function get_supported_gltf_extensions():godot.PackedStringArray;
}