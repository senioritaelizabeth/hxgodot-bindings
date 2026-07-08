/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Native image datatype. Contains image data which can be converted to an [ImageTexture] and provides commonly used [i]image processing[/i] methods. The maximum width and height for an [Image] are [constant MAX_WIDTH] and [constant MAX_HEIGHT].
	An [Image] cannot be assigned to a texture property of an object directly (such as [member Sprite2D.texture]), and has to be converted manually to an [ImageTexture] first.
	[b]Note:[/b] Methods that modify the image data cannot be used on VRAM-compressed images. Use [method decompress] to convert the image to an uncompressed format first.
	[b]Note:[/b] The maximum image size is 16384×16384 pixels due to graphics hardware limitations. Larger images may fail to import.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class Image extends godot.Resource {
	public function new();
	/**
		The maximal width allowed for [Image] resources.
	**/
	public static var MAX_WIDTH : Int;
	/**
		The maximal height allowed for [Image] resources.
	**/
	public static var MAX_HEIGHT : Int;
#if !use_properties
	/**
		Holds all the image's color data in a given format. See [enum Format] constants.
	**/
	@:index(null)
	@:getter("_get_data")
	@:setter("_set_data")
	public var data : godot.Dictionary;
#end
	/**
		Returns the image's width.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_width")
	public function get_width():Int;
	/**
		Returns the image's height.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_height")
	public function get_height():Int;
	/**
		Returns the image's size (width and height).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3690982128.)
	@:hash_compatibility(null)
	@:nativeName("get_size")
	public function get_size():godot.Vector2i;
	/**
		Returns [code]true[/code] if the image has generated mipmaps.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("has_mipmaps")
	public function has_mipmaps():Bool;
	/**
		Returns this image's format.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3847873762.)
	@:hash_compatibility(null)
	@:nativeName("get_format")
	public function get_format():godot.Image_Format;
	/**
		Returns a copy of the image's raw data.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2362200018.)
	@:hash_compatibility(null)
	@:nativeName("get_data")
	public function get_data():godot.PackedByteArray;
	/**
		Returns size (in bytes) of the image's raw data.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_data_size")
	public function get_data_size():Int;
	/**
		Converts this image's format to the given [param format].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2120693146)
	@:hash_compatibility(null)
	@:nativeName("convert")
	public function convert(format:godot.Image_Format):Void;
	/**
		Returns the number of mipmap levels or 0 if the image has no mipmaps. The largest main level image is not counted as a mipmap level by this method, so if you want to include it you can add 1 to this count.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_mipmap_count")
	public function get_mipmap_count():Int;
	/**
		Returns the offset where the image's mipmap with index [param mipmap] is stored in the [member data] dictionary.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_mipmap_offset")
	@:argMeta(0, ":meta"("int32"))
	public function get_mipmap_offset(@:meta("int32") mipmap:Int):Int;
	/**
		Resizes the image to the nearest power of 2 for the width and height. If [param square] is [code]true[/code], sets width and height to be the same. New pixels are calculated using the [param interpolation] mode defined via [enum Interpolation] constants.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4189212329.)
	@:hash_compatibility(null)
	@:nativeName("resize_to_po2")
	@:argMeta(0, ":default_value"("false"))
	#if gdscript @:argMeta(0, ":noNullPad"("false")) #end
	@:argMeta(1, ":default_value"("Image.Interpolation.INTERPOLATE_BILINEAR"))
	#if gdscript @:argMeta(1, ":noNullPad"("Image.Interpolation.INTERPOLATE_BILINEAR")) #end
	public function resize_to_po2(@:default_value("false") #if gdscript @:noNullPad("false") #end square:Bool = false, @:default_value("Image.Interpolation.INTERPOLATE_BILINEAR") #if gdscript @:noNullPad("Image.Interpolation.INTERPOLATE_BILINEAR") #end interpolation:godot.Image_Interpolation = godot.Image_Interpolation.INTERPOLATE_BILINEAR):Void;
	/**
		Resizes the image to the given [param width] and [param height]. New pixels are calculated using the [param interpolation] mode defined via [enum Interpolation] constants.
		[b]Note:[/b] If the image's format is [constant FORMAT_RGBA4444], [constant FORMAT_RGB565], or [constant FORMAT_RGBE9995], it will be temporarily converted to either [constant FORMAT_RGBA8] or [constant FORMAT_RGBAH]. This can affect the quality of the resized image.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(994498151)
	@:hash_compatibility([2461393748.])
	@:nativeName("resize")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":default_value"("Image.Interpolation.INTERPOLATE_BILINEAR"))
	#if gdscript @:argMeta(2, ":noNullPad"("Image.Interpolation.INTERPOLATE_BILINEAR")) #end
	public function resize(@:meta("int32") width:Int, @:meta("int32") height:Int, @:default_value("Image.Interpolation.INTERPOLATE_BILINEAR") #if gdscript @:noNullPad("Image.Interpolation.INTERPOLATE_BILINEAR") #end interpolation:godot.Image_Interpolation = godot.Image_Interpolation.INTERPOLATE_BILINEAR):Void;
	/**
		Shrinks the image by a factor of 2 on each axis (this divides the pixel count by 4).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("shrink_x2")
	public function shrink_x2():Void;
	/**
		Crops the image to the given [param width] and [param height]. If the specified size is larger than the current size, the extra area is filled with black pixels.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("crop")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function crop(@:meta("int32") width:Int, @:meta("int32") height:Int):Void;
	/**
		Flips the image horizontally.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("flip_x")
	public function flip_x():Void;
	/**
		Flips the image vertically.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("flip_y")
	public function flip_y():Void;
	/**
		Generates mipmaps for the image. Mipmaps are precalculated lower-resolution copies of the image that are automatically used if the image needs to be scaled down when rendered. They help improve image quality and performance when rendering. This method returns an error if the image is compressed, in a custom format, or if the image's width/height is [code]0[/code]. Enabling [param renormalize] when generating mipmaps for normal map textures will make sure all resulting vector values are normalized.
		It is possible to check if the image has mipmaps by calling [method has_mipmaps] or [method get_mipmap_count]. Calling [method generate_mipmaps] on an image that already has mipmaps will replace existing mipmaps in the image.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1633102583)
	@:hash_compatibility(null)
	@:nativeName("generate_mipmaps")
	@:argMeta(0, ":default_value"("false"))
	#if gdscript @:argMeta(0, ":noNullPad"("false")) #end
	public function generate_mipmaps(@:default_value("false") #if gdscript @:noNullPad("false") #end renormalize:Bool = false):godot.Error;
	/**
		Removes the image's mipmaps.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_mipmaps")
	public function clear_mipmaps():Void;
	/**
		Creates an empty image of the given size and format. If [param use_mipmaps] is [code]true[/code], generates mipmaps for this image (see [method generate_mipmaps]).
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(986942177)
	@:hash_compatibility(null)
	@:nativeName("create")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public static function create(@:meta("int32") width:Int, @:meta("int32") height:Int, use_mipmaps:Bool, format:godot.Image_Format):godot.Image;
	/**
		Creates an empty image of the given size and format. If [param use_mipmaps] is [code]true[/code], generates mipmaps for this image (see [method generate_mipmaps]).
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(986942177)
	@:hash_compatibility(null)
	@:nativeName("create_empty")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public static function create_empty(@:meta("int32") width:Int, @:meta("int32") height:Int, use_mipmaps:Bool, format:godot.Image_Format):godot.Image;
	/**
		Creates a new image of the given size and format. Fills the image with the given raw data. If [param use_mipmaps] is [code]true[/code], loads the mipmaps for this image from [param data]. See [method generate_mipmaps].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(299398494)
	@:hash_compatibility(null)
	@:nativeName("create_from_data")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public static function create_from_data(@:meta("int32") width:Int, @:meta("int32") height:Int, use_mipmaps:Bool, format:godot.Image_Format, data:godot.PackedByteArray):godot.Image;
	/**
		Overwrites data of an existing [Image]. Non-static equivalent of [method create_from_data].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2740482212.)
	@:hash_compatibility(null)
	@:nativeName("set_data")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_data(@:meta("int32") width:Int, @:meta("int32") height:Int, use_mipmaps:Bool, format:godot.Image_Format, data:godot.PackedByteArray):Void;
	/**
		Returns [code]true[/code] if the image has no data.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_empty")
	public function is_empty():Bool;
	/**
		Loads an image from file [param path]. See [url=$DOCS_URL/tutorials/assets_pipeline/importing_images.html#supported-image-formats]Supported image formats[/url] for a list of supported image formats and limitations.
		[b]Warning:[/b] This method should only be used in the editor or in cases when you need to load external images at run-time, such as images located at the [code]user://[/code] directory, and may not work in exported projects.
		See also [ImageTexture] description for usage examples.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(166001499)
	@:hash_compatibility(null)
	@:nativeName("load")
	public function load(path:String):godot.Error;
	/**
		Creates a new [Image] and loads data from the specified file.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(736337515)
	@:hash_compatibility(null)
	@:nativeName("load_from_file")
	public static function load_from_file(path:String):godot.Image;
	/**
		Saves the image as a PNG file to the file at [param path].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2113323047)
	@:hash_compatibility(null)
	@:nativeName("save_png")
	public function save_png(path:String):godot.Error;
	/**
		Saves the image as a PNG file to a byte array.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2362200018.)
	@:hash_compatibility(null)
	@:nativeName("save_png_to_buffer")
	public function save_png_to_buffer():godot.PackedByteArray;
	/**
		Saves the image as a JPEG file to [param path] with the specified [param quality] between [code]0.01[/code] and [code]1.0[/code] (inclusive). Higher [param quality] values result in better-looking output at the cost of larger file sizes. Recommended [param quality] values are between [code]0.75[/code] and [code]0.90[/code]. Even at quality [code]1.00[/code], JPEG compression remains lossy.
		[b]Note:[/b] JPEG does not save an alpha channel. If the [Image] contains an alpha channel, the image will still be saved, but the resulting JPEG file won't contain the alpha channel.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2800019068.)
	@:hash_compatibility([578836491])
	@:nativeName("save_jpg")
	@:argMeta(1, ":meta"("float"))
	@:argMeta(1, ":default_value"("0.75"))
	#if gdscript @:argMeta(1, ":noNullPad"("0.75")) #end
	public function save_jpg(path:String, @:meta("float") @:default_value("0.75") #if gdscript @:noNullPad("0.75") #end quality:Float = 0.75):godot.Error;
	/**
		Saves the image as a JPEG file to a byte array with the specified [param quality] between [code]0.01[/code] and [code]1.0[/code] (inclusive). Higher [param quality] values result in better-looking output at the cost of larger byte array sizes (and therefore memory usage). Recommended [param quality] values are between [code]0.75[/code] and [code]0.90[/code]. Even at quality [code]1.00[/code], JPEG compression remains lossy.
		[b]Note:[/b] JPEG does not save an alpha channel. If the [Image] contains an alpha channel, the image will still be saved, but the resulting byte array won't contain the alpha channel.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(592235273)
	@:hash_compatibility(null)
	@:nativeName("save_jpg_to_buffer")
	@:argMeta(0, ":meta"("float"))
	@:argMeta(0, ":default_value"("0.75"))
	#if gdscript @:argMeta(0, ":noNullPad"("0.75")) #end
	public function save_jpg_to_buffer(@:meta("float") @:default_value("0.75") #if gdscript @:noNullPad("0.75") #end quality:Float = 0.75):godot.PackedByteArray;
	/**
		Saves the image as an EXR file to [param path]. If [param grayscale] is [code]true[/code] and the image has only one channel, it will be saved explicitly as monochrome rather than one red channel. Set [param color_image] to [code]true[/code] when saving a color image, such as a screenshot. Negative values will be included when [param color_image] is [code]false[/code], which may be useful for saving raw floating point data such as a lightmap that includes negative light information. Color component values in the resulting EXR file will not exceed [param max_linear_value] if [param max_linear_value] is not negative. This function will return [constant ERR_UNAVAILABLE] if Godot was compiled without the TinyEXR module.
		When saving screenshots of a project that uses HDR output, use [method Window.get_output_max_linear_value] for [param max_linear_value].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2018602448)
	@:hash_compatibility([3108122999.])
	@:nativeName("save_exr")
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	@:argMeta(3, ":meta"("float"))
	@:argMeta(3, ":default_value"("-1.0"))
	#if gdscript @:argMeta(3, ":noNullPad"("-1.0")) #end
	public function save_exr(path:String, @:default_value("false") #if gdscript @:noNullPad("false") #end grayscale:Bool = false, @:default_value("false") #if gdscript @:noNullPad("false") #end color_image:Bool = false, @:meta("float") @:default_value("-1.0") #if gdscript @:noNullPad("-1.0") #end max_linear_value:Float = -1.):godot.Error;
	/**
		Saves the image as an EXR file to a byte array. If [param grayscale] is [code]true[/code] and the image has only one channel, it will be saved explicitly as monochrome rather than one red channel. Set [param color_image] to [code]true[/code] when saving a color image, such as a screenshot. Negative values will be included when [param color_image] is [code]false[/code], which may be useful for saving raw floating point data such as a lightmap that includes negative light information. Color component values in the resulting EXR file will not exceed [param max_linear_value] if [param max_linear_value] is not negative. This function will return an empty byte array if Godot was compiled without the TinyEXR module.
		When saving screenshots of a project that uses HDR output, use [method Window.get_output_max_linear_value] for [param max_linear_value].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1477518536)
	@:hash_compatibility([3178917920.])
	@:nativeName("save_exr_to_buffer")
	@:argMeta(0, ":default_value"("false"))
	#if gdscript @:argMeta(0, ":noNullPad"("false")) #end
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	@:argMeta(2, ":meta"("float"))
	@:argMeta(2, ":default_value"("-1.0"))
	#if gdscript @:argMeta(2, ":noNullPad"("-1.0")) #end
	public function save_exr_to_buffer(@:default_value("false") #if gdscript @:noNullPad("false") #end grayscale:Bool = false, @:default_value("false") #if gdscript @:noNullPad("false") #end color_image:Bool = false, @:meta("float") @:default_value("-1.0") #if gdscript @:noNullPad("-1.0") #end max_linear_value:Float = -1.):godot.PackedByteArray;
	/**
		Saves the image as a DDS (DirectDraw Surface) file to [param path]. DDS is a container format that can store textures in various compression formats, such as DXT1, DXT5, or BC7. This function will return [constant ERR_UNAVAILABLE] if Godot was compiled without the DDS module.
		[b]Note:[/b] The DDS module may be disabled in certain builds, which means [method save_dds] will return [constant ERR_UNAVAILABLE] when it is called from an exported project.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2113323047)
	@:hash_compatibility(null)
	@:nativeName("save_dds")
	public function save_dds(path:String):godot.Error;
	/**
		Saves the image as a DDS (DirectDraw Surface) file to a byte array. DDS is a container format that can store textures in various compression formats, such as DXT1, DXT5, or BC7. This function will return an empty byte array if Godot was compiled without the DDS module.
		[b]Note:[/b] The DDS module may be disabled in certain builds, which means [method save_dds_to_buffer] will return an empty byte array when it is called from an exported project.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2362200018.)
	@:hash_compatibility(null)
	@:nativeName("save_dds_to_buffer")
	public function save_dds_to_buffer():godot.PackedByteArray;
	/**
		Saves the image as a WebP (Web Picture) file to the file at [param path]. By default it will save lossless. If [param lossy] is [code]true[/code], the image will be saved lossy, using the [param quality] setting between [code]0.0[/code] and [code]1.0[/code] (inclusive). Lossless WebP offers more efficient compression than PNG.
		[b]Note:[/b] The WebP format is limited to a size of 16383×16383 pixels, while PNG can save larger images.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2781156876.)
	@:hash_compatibility([3594949219.])
	@:nativeName("save_webp")
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	@:argMeta(2, ":meta"("float"))
	@:argMeta(2, ":default_value"("0.75"))
	#if gdscript @:argMeta(2, ":noNullPad"("0.75")) #end
	public function save_webp(path:String, @:default_value("false") #if gdscript @:noNullPad("false") #end lossy:Bool = false, @:meta("float") @:default_value("0.75") #if gdscript @:noNullPad("0.75") #end quality:Float = 0.75):godot.Error;
	/**
		Saves the image as a WebP (Web Picture) file to a byte array. By default it will save lossless. If [param lossy] is [code]true[/code], the image will be saved lossy, using the [param quality] setting between [code]0.0[/code] and [code]1.0[/code] (inclusive). Lossless WebP offers more efficient compression than PNG.
		[b]Note:[/b] The WebP format is limited to a size of 16383×16383 pixels, while PNG can save larger images.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1214628238)
	@:hash_compatibility(null)
	@:nativeName("save_webp_to_buffer")
	@:argMeta(0, ":default_value"("false"))
	#if gdscript @:argMeta(0, ":noNullPad"("false")) #end
	@:argMeta(1, ":meta"("float"))
	@:argMeta(1, ":default_value"("0.75"))
	#if gdscript @:argMeta(1, ":noNullPad"("0.75")) #end
	public function save_webp_to_buffer(@:default_value("false") #if gdscript @:noNullPad("false") #end lossy:Bool = false, @:meta("float") @:default_value("0.75") #if gdscript @:noNullPad("0.75") #end quality:Float = 0.75):godot.PackedByteArray;
	/**
		Returns [constant ALPHA_BLEND] if the image has data for alpha values. Returns [constant ALPHA_BIT] if all the alpha values are stored in a single bit. Returns [constant ALPHA_NONE] if no data for alpha values is found.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2030116505)
	@:hash_compatibility(null)
	@:nativeName("detect_alpha")
	public function detect_alpha():godot.Image_AlphaMode;
	/**
		Returns [code]true[/code] if all the image's pixels have an alpha value of 0. Returns [code]false[/code] if any pixel has an alpha value higher than 0.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_invisible")
	public function is_invisible():Bool;
	/**
		Returns the color channels used by this image. If the image is compressed, the original [param source] must be specified.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2703139984.)
	@:hash_compatibility(null)
	@:nativeName("detect_used_channels")
	@:argMeta(0, ":default_value"("Image.CompressSource.COMPRESS_SOURCE_GENERIC"))
	#if gdscript @:argMeta(0, ":noNullPad"("Image.CompressSource.COMPRESS_SOURCE_GENERIC")) #end
	public function detect_used_channels(@:default_value("Image.CompressSource.COMPRESS_SOURCE_GENERIC") #if gdscript @:noNullPad("Image.CompressSource.COMPRESS_SOURCE_GENERIC") #end source:godot.Image_CompressSource = godot.Image_CompressSource.COMPRESS_SOURCE_GENERIC):godot.Image_UsedChannels;
	/**
		Compresses the image with a VRAM-compressed format to use less memory. Can not directly access pixel data while the image is compressed. Returns error if the chosen compression mode is not available.
		The [param source] parameter helps to pick the best compression method for DXT and ETC2 formats. It is ignored for ASTC compression.
		The [param astc_format] parameter is only taken into account when using ASTC compression; it is ignored for all other formats.
		[b]Note:[/b] [method compress] is only supported in editor builds. When run in an exported project, this method always returns [constant ERR_UNAVAILABLE].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2975424957.)
	@:hash_compatibility([4094210332.])
	@:nativeName("compress")
	@:argMeta(1, ":default_value"("Image.CompressSource.COMPRESS_SOURCE_GENERIC"))
	#if gdscript @:argMeta(1, ":noNullPad"("Image.CompressSource.COMPRESS_SOURCE_GENERIC")) #end
	@:argMeta(2, ":default_value"("Image.ASTCFormat.ASTC_FORMAT_4x4"))
	#if gdscript @:argMeta(2, ":noNullPad"("Image.ASTCFormat.ASTC_FORMAT_4x4")) #end
	public function compress(mode:godot.Image_CompressMode, @:default_value("Image.CompressSource.COMPRESS_SOURCE_GENERIC") #if gdscript @:noNullPad("Image.CompressSource.COMPRESS_SOURCE_GENERIC") #end source:godot.Image_CompressSource = godot.Image_CompressSource.COMPRESS_SOURCE_GENERIC, @:default_value("Image.ASTCFormat.ASTC_FORMAT_4x4") #if gdscript @:noNullPad("Image.ASTCFormat.ASTC_FORMAT_4x4") #end astc_format:godot.Image_ASTCFormat = godot.Image_ASTCFormat.ASTC_FORMAT_4x4):godot.Error;
	/**
		Compresses the image with a VRAM-compressed format to use less memory. Can not directly access pixel data while the image is compressed. Returns error if the chosen compression mode is not available.
		This is an alternative to [method compress] that lets the user supply the channels used in order for the compressor to pick the best DXT and ETC2 formats. For other formats (non DXT or ETC2), this argument is ignored.
		The [param astc_format] parameter is only taken into account when using ASTC compression; it is ignored for all other formats.
		[b]Note:[/b] [method compress_from_channels] is only supported in editor builds. When run in an exported project, this method always returns [constant ERR_UNAVAILABLE].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4212890953.)
	@:hash_compatibility([279105990])
	@:nativeName("compress_from_channels")
	@:argMeta(2, ":default_value"("Image.ASTCFormat.ASTC_FORMAT_4x4"))
	#if gdscript @:argMeta(2, ":noNullPad"("Image.ASTCFormat.ASTC_FORMAT_4x4")) #end
	public function compress_from_channels(mode:godot.Image_CompressMode, channels:godot.Image_UsedChannels, @:default_value("Image.ASTCFormat.ASTC_FORMAT_4x4") #if gdscript @:noNullPad("Image.ASTCFormat.ASTC_FORMAT_4x4") #end astc_format:godot.Image_ASTCFormat = godot.Image_ASTCFormat.ASTC_FORMAT_4x4):godot.Error;
	/**
		Decompresses the image if it is VRAM-compressed in a supported format. This increases memory utilization, but allows modifying the image. Returns [constant OK] if the format is supported, otherwise [constant ERR_UNAVAILABLE]. All VRAM-compressed formats supported by Godot can be decompressed with this method, except [constant FORMAT_ETC2_R11S], [constant FORMAT_ETC2_RG11S], and [constant FORMAT_ETC2_RGB8A1].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(166280745)
	@:hash_compatibility(null)
	@:nativeName("decompress")
	public function decompress():godot.Error;
	/**
		Returns [code]true[/code] if the image is compressed.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_compressed")
	public function is_compressed():Bool;
	/**
		Rotates the image in the specified [param direction] by [code]90[/code] degrees. The width and height of the image must be greater than [code]1[/code]. If the width and height are not equal, the image will be resized.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1901204267)
	@:hash_compatibility(null)
	@:nativeName("rotate_90")
	public function rotate_90(direction:godot.ClockDirection):Void;
	/**
		Rotates the image by [code]180[/code] degrees. The width and height of the image must be greater than [code]1[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("rotate_180")
	public function rotate_180():Void;
	/**
		Blends low-alpha pixels with nearby pixels.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("fix_alpha_edges")
	public function fix_alpha_edges():Void;
	/**
		Multiplies color values with alpha values. Resulting color values for a pixel are [code](color * alpha)/256[/code]. See also [member CanvasItemMaterial.blend_mode].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("premultiply_alpha")
	public function premultiply_alpha():Void;
	/**
		Converts the raw data from nonlinear sRGB encoding to linear encoding using a lookup table. Only works on images with [constant FORMAT_RGB8] or [constant FORMAT_RGBA8] formats.
		[b]Note:[/b] The 8-bit formats required by this method are not suitable for storing linearly encoded values; a significant amount of color information will be lost in darker values. To maintain image quality, this method should not be used.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("srgb_to_linear")
	public function srgb_to_linear():Void;
	/**
		Converts the entire image from linear encoding to nonlinear sRGB encoding by using a lookup table. Only works on images with [constant FORMAT_RGB8] or [constant FORMAT_RGBA8] formats.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("linear_to_srgb")
	public function linear_to_srgb():Void;
	/**
		Converts the image's data to represent coordinates on a 3D plane. This is used when the image represents a normal map. A normal map can add lots of detail to a 3D surface without increasing the polygon count.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("normal_map_to_xy")
	public function normal_map_to_xy():Void;
	/**
		Converts a standard linear RGBE (Red Green Blue Exponent) image to an image that uses nonlinear sRGB encoding.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(564927088)
	@:hash_compatibility(null)
	@:nativeName("rgbe_to_srgb")
	public function rgbe_to_srgb():godot.Image;
	/**
		Converts a bump map to a normal map. A bump map provides a height offset per-pixel, while a normal map provides a normal direction per pixel.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3423495036.)
	@:hash_compatibility(null)
	@:nativeName("bump_map_to_normal_map")
	@:argMeta(0, ":meta"("float"))
	@:argMeta(0, ":default_value"("1.0"))
	#if gdscript @:argMeta(0, ":noNullPad"("1.0")) #end
	public function bump_map_to_normal_map(@:meta("float") @:default_value("1.0") #if gdscript @:noNullPad("1.0") #end bump_scale:Float = 1.):Void;
	/**
		Compute image metrics on the current image and the compared image. This can be used to calculate the similarity between two images.
		The dictionary contains [code]max[/code], [code]mean[/code], [code]mean_squared[/code], [code]root_mean_squared[/code] and [code]peak_snr[/code].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3080961247.)
	@:hash_compatibility(null)
	@:nativeName("compute_image_metrics")
	public function compute_image_metrics(compared_image:godot.Image, use_luma:Bool):godot.Dictionary;
	/**
		Copies [param src_rect] from [param src] image to this image at coordinates [param dst], clipped accordingly to both image bounds. This image and [param src] image [b]must[/b] have the same format. [param src_rect] with non-positive size is treated as empty.
		[b]Note:[/b] The alpha channel data in [param src] will overwrite the corresponding data in this image at the target position. To blend alpha channels, use [method blend_rect] instead.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2903928755.)
	@:hash_compatibility(null)
	@:nativeName("blit_rect")
	public function blit_rect(src:godot.Image, src_rect:godot.Rect2i, dst:godot.Vector2i):Void;
	/**
		Blits [param src_rect] area from [param src] image to this image at the coordinates given by [param dst], clipped accordingly to both image bounds. [param src] pixel is copied onto [param dst] if the corresponding [param mask] pixel's alpha value is not 0. This image and [param src] image [b]must[/b] have the same format. [param src] image and [param mask] image [b]must[/b] have the same size (width and height) but they can have different formats. [param src_rect] with non-positive size is treated as empty.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3383581145.)
	@:hash_compatibility(null)
	@:nativeName("blit_rect_mask")
	public function blit_rect_mask(src:godot.Image, mask:godot.Image, src_rect:godot.Rect2i, dst:godot.Vector2i):Void;
	/**
		Alpha-blends [param src_rect] from [param src] image to this image at coordinates [param dst], clipped accordingly to both image bounds. This image and [param src] image [b]must[/b] have the same format. [param src_rect] with non-positive size is treated as empty.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2903928755.)
	@:hash_compatibility(null)
	@:nativeName("blend_rect")
	public function blend_rect(src:godot.Image, src_rect:godot.Rect2i, dst:godot.Vector2i):Void;
	/**
		Alpha-blends [param src_rect] from [param src] image to this image using [param mask] image at coordinates [param dst], clipped accordingly to both image bounds. Alpha channels are required for both [param src] and [param mask]. [param dst] pixels and [param src] pixels will blend if the corresponding mask pixel's alpha value is not 0. This image and [param src] image [b]must[/b] have the same format. [param src] image and [param mask] image [b]must[/b] have the same size (width and height) but they can have different formats. [param src_rect] with non-positive size is treated as empty.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3383581145.)
	@:hash_compatibility(null)
	@:nativeName("blend_rect_mask")
	public function blend_rect_mask(src:godot.Image, mask:godot.Image, src_rect:godot.Rect2i, dst:godot.Vector2i):Void;
	/**
		Fills the image with [param color].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2920490490.)
	@:hash_compatibility(null)
	@:nativeName("fill")
	public function fill(color:godot.Color):Void;
	/**
		Fills [param rect] with [param color].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(514693913)
	@:hash_compatibility(null)
	@:nativeName("fill_rect")
	public function fill_rect(rect:godot.Rect2i, color:godot.Color):Void;
	/**
		Returns a [Rect2i] enclosing the visible portion of the image, considering each pixel with a non-zero alpha channel as visible.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(410525958)
	@:hash_compatibility(null)
	@:nativeName("get_used_rect")
	public function get_used_rect():godot.Rect2i;
	/**
		Returns a new [Image] that is a copy of this [Image]'s area specified with [param region].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2601441065.)
	@:hash_compatibility(null)
	@:nativeName("get_region")
	public function get_region(region:godot.Rect2i):godot.Image;
	/**
		Copies [param src] image to this image.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(532598488)
	@:hash_compatibility(null)
	@:nativeName("copy_from")
	public function copy_from(src:godot.Image):Void;
	/**
		Returns the color of the pixel at [param point].
		This is the same as [method get_pixel], but with a [Vector2i] argument instead of two integer arguments.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1532707496)
	@:hash_compatibility(null)
	@:nativeName("get_pixelv")
	public function get_pixelv(point:godot.Vector2i):godot.Color;
	/**
		Returns the color of the pixel at [code](x, y)[/code].
		This is the same as [method get_pixelv], but with two integer arguments instead of a [Vector2i] argument.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2165839948.)
	@:hash_compatibility(null)
	@:nativeName("get_pixel")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_pixel(@:meta("int32") x:Int, @:meta("int32") y:Int):godot.Color;
	/**
		Sets the [Color] of the pixel at [param point] to [param color].
		[codeblocks]
		[gdscript]
		var img_width = 10
		var img_height = 5
		var img = Image.create(img_width, img_height, false, Image.FORMAT_RGBA8)
		
		img.set_pixelv(Vector2i(1, 2), Color.RED) # Sets the color at (1, 2) to red.
		[/gdscript]
		[csharp]
		int imgWidth = 10;
		int imgHeight = 5;
		var img = Image.Create(imgWidth, imgHeight, false, Image.Format.Rgba8);
		
		img.SetPixelv(new Vector2I(1, 2), Colors.Red); // Sets the color at (1, 2) to red.
		[/csharp]
		[/codeblocks]
		This is the same as [method set_pixel], but with a [Vector2i] argument instead of two integer arguments.
		[b]Note:[/b] Depending on the image's format, the color set here may be clamped or lose precision. Do not assume the color returned by [method get_pixelv] to be identical to the one set here; any comparisons will likely need to use an approximation like [method Color.is_equal_approx].
		[b]Note:[/b] On grayscale image formats, only the red channel of [param color] is used (and alpha if relevant). The green and blue channels are ignored.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(287851464)
	@:hash_compatibility(null)
	@:nativeName("set_pixelv")
	public function set_pixelv(point:godot.Vector2i, color:godot.Color):Void;
	/**
		Sets the [Color] of the pixel at [code](x, y)[/code] to [param color].
		[codeblocks]
		[gdscript]
		var img_width = 10
		var img_height = 5
		var img = Image.create(img_width, img_height, false, Image.FORMAT_RGBA8)
		
		img.set_pixel(1, 2, Color.RED) # Sets the color at (1, 2) to red.
		[/gdscript]
		[csharp]
		int imgWidth = 10;
		int imgHeight = 5;
		var img = Image.Create(imgWidth, imgHeight, false, Image.Format.Rgba8);
		
		img.SetPixel(1, 2, Colors.Red); // Sets the color at (1, 2) to red.
		[/csharp]
		[/codeblocks]
		This is the same as [method set_pixelv], but with a two integer arguments instead of a [Vector2i] argument.
		[b]Note:[/b] Depending on the image's format, the color set here may be clamped or lose precision. Do not assume the color returned by [method get_pixel] to be identical to the one set here; any comparisons will likely need to use an approximation like [method Color.is_equal_approx].
		[b]Note:[/b] On grayscale image formats, only the red channel of [param color] is used (and alpha if relevant). The green and blue channels are ignored.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3733378741.)
	@:hash_compatibility(null)
	@:nativeName("set_pixel")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_pixel(@:meta("int32") x:Int, @:meta("int32") y:Int, color:godot.Color):Void;
	/**
		Adjusts this image's [param brightness], [param contrast], and [param saturation] by the given values. Does not work if the image is compressed (see [method is_compressed]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2385087082.)
	@:hash_compatibility(null)
	@:nativeName("adjust_bcs")
	@:argMeta(0, ":meta"("float"))
	@:argMeta(1, ":meta"("float"))
	@:argMeta(2, ":meta"("float"))
	public function adjust_bcs(@:meta("float") brightness:Float, @:meta("float") contrast:Float, @:meta("float") saturation:Float):Void;
	/**
		Loads an image from the binary contents of a PNG file.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(680677267)
	@:hash_compatibility(null)
	@:nativeName("load_png_from_buffer")
	public function load_png_from_buffer(buffer:godot.PackedByteArray):godot.Error;
	/**
		Loads an image from the binary contents of a JPEG file.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(680677267)
	@:hash_compatibility(null)
	@:nativeName("load_jpg_from_buffer")
	public function load_jpg_from_buffer(buffer:godot.PackedByteArray):godot.Error;
	/**
		Loads an image from the binary contents of a WebP file.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(680677267)
	@:hash_compatibility(null)
	@:nativeName("load_webp_from_buffer")
	public function load_webp_from_buffer(buffer:godot.PackedByteArray):godot.Error;
	/**
		Loads an image from the binary contents of a TGA file.
		[b]Note:[/b] This method is only available in engine builds with the TGA module enabled. By default, the TGA module is enabled, but it can be disabled at build-time using the [code]module_tga_enabled=no[/code] SCons option.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(680677267)
	@:hash_compatibility(null)
	@:nativeName("load_tga_from_buffer")
	public function load_tga_from_buffer(buffer:godot.PackedByteArray):godot.Error;
	/**
		Loads an image from the binary contents of a BMP file.
		[b]Note:[/b] Godot's BMP module doesn't support 16-bit per pixel images. Only 1-bit, 4-bit, 8-bit, 24-bit, and 32-bit per pixel images are supported.
		[b]Note:[/b] This method is only available in engine builds with the BMP module enabled. By default, the BMP module is enabled, but it can be disabled at build-time using the [code]module_bmp_enabled=no[/code] SCons option.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(680677267)
	@:hash_compatibility(null)
	@:nativeName("load_bmp_from_buffer")
	public function load_bmp_from_buffer(buffer:godot.PackedByteArray):godot.Error;
	/**
		Loads an image from the binary contents of a [url=https://github.com/KhronosGroup/KTX-Software]KTX[/url] file. Unlike most image formats, KTX can store VRAM-compressed data and embed mipmaps.
		[b]Note:[/b] Godot's libktx implementation only supports 2D images. Cubemaps, texture arrays, and de-padding are not supported.
		[b]Note:[/b] This method is only available in engine builds with the KTX module enabled. By default, the KTX module is enabled, but it can be disabled at build-time using the [code]module_ktx_enabled=no[/code] SCons option.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(680677267)
	@:hash_compatibility(null)
	@:nativeName("load_ktx_from_buffer")
	public function load_ktx_from_buffer(buffer:godot.PackedByteArray):godot.Error;
	/**
		Loads an image from the binary contents of a DDS file.
		[b]Note:[/b] This method is only available in engine builds with the DDS module enabled. By default, the DDS module is enabled, but it can be disabled at build-time using the [code]module_dds_enabled=no[/code] SCons option.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(680677267)
	@:hash_compatibility(null)
	@:nativeName("load_dds_from_buffer")
	public function load_dds_from_buffer(buffer:godot.PackedByteArray):godot.Error;
	/**
		Loads an image from the binary contents of an OpenEXR file.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(680677267)
	@:hash_compatibility(null)
	@:nativeName("load_exr_from_buffer")
	public function load_exr_from_buffer(buffer:godot.PackedByteArray):godot.Error;
	/**
		Loads an image from the UTF-8 binary contents of an [b]uncompressed[/b] SVG file ([b].svg[/b]).
		[b]Note:[/b] Beware when using compressed SVG files (like [b].svgz[/b]), they need to be [code]decompressed[/code] before loading.
		[b]Note:[/b] This method is only available in engine builds with the SVG module enabled. By default, the SVG module is enabled, but it can be disabled at build-time using the [code]module_svg_enabled=no[/code] SCons option.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(311853421)
	@:hash_compatibility([1822513750])
	@:nativeName("load_svg_from_buffer")
	@:argMeta(1, ":meta"("float"))
	@:argMeta(1, ":default_value"("1.0"))
	#if gdscript @:argMeta(1, ":noNullPad"("1.0")) #end
	public function load_svg_from_buffer(buffer:godot.PackedByteArray, @:meta("float") @:default_value("1.0") #if gdscript @:noNullPad("1.0") #end scale:Float = 1.):godot.Error;
	/**
		Loads an image from the string contents of an SVG file ([b].svg[/b]).
		[b]Note:[/b] This method is only available in engine builds with the SVG module enabled. By default, the SVG module is enabled, but it can be disabled at build-time using the [code]module_svg_enabled=no[/code] SCons option.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3254053600.)
	@:hash_compatibility([1461766635])
	@:nativeName("load_svg_from_string")
	@:argMeta(1, ":meta"("float"))
	@:argMeta(1, ":default_value"("1.0"))
	#if gdscript @:argMeta(1, ":noNullPad"("1.0")) #end
	public function load_svg_from_string(svg_str:String, @:meta("float") @:default_value("1.0") #if gdscript @:noNullPad("1.0") #end scale:Float = 1.):godot.Error;
}