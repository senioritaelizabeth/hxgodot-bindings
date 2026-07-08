/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Base class for [Texture2DArray], [Cubemap] and [CubemapArray]. Cannot be used directly, but contains all the functions necessary for accessing the derived resource types. See also [Texture3D].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(false) @:api_type("core") @:is_resource(true) @:is_node(false) extern class ImageTextureLayered extends godot.TextureLayered {
	public function new();
	/**
		Creates an [ImageTextureLayered] from an array of [Image]s. See [method Image.create] for the expected data format. The first image decides the width, height, image format and mipmapping setting. The other images [i]must[/i] have the same width, height, image format and mipmapping setting.
		Each [Image] represents one [code]layer[/code].
		[codeblock]
		# Fill in an array of Images with different colors.
		var images = []
		const LAYERS = 6
		for i in LAYERS:
		    var image = Image.create_empty(128, 128, false, Image.FORMAT_RGB8)
		    if i % 3 == 0:
		        image.fill(Color.RED)
		    elif i % 3 == 1:
		        image.fill(Color.GREEN)
		    else:
		        image.fill(Color.BLUE)
		    images.push_back(image)
		
		# Create and save a 2D texture array. The array of images must have at least 1 Image.
		var texture_2d_array = Texture2DArray.new()
		texture_2d_array.create_from_images(images)
		ResourceSaver.save(texture_2d_array, "res://texture_2d_array.res", ResourceSaver.FLAG_COMPRESS)
		
		# Create and save a cubemap. The array of images must have exactly 6 Images.
		# The cubemap's images are specified in this order: X+, X-, Y+, Y-, Z+, Z-
		# (in Godot's coordinate system, so Y+ is "up" and Z- is "forward").
		var cubemap = Cubemap.new()
		cubemap.create_from_images(images)
		ResourceSaver.save(cubemap, "res://cubemap.res", ResourceSaver.FLAG_COMPRESS)
		
		# Create and save a cubemap array. The array of images must have a multiple of 6 Images.
		# Each cubemap's images are specified in this order: X+, X-, Y+, Y-, Z+, Z-
		# (in Godot's coordinate system, so Y+ is "up" and Z- is "forward").
		var cubemap_array = CubemapArray.new()
		cubemap_array.create_from_images(images)
		ResourceSaver.save(cubemap_array, "res://cubemap_array.res", ResourceSaver.FLAG_COMPRESS)
		[/codeblock]
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2785773503.)
	@:hash_compatibility(null)
	@:nativeName("create_from_images")
	public function create_from_images(images:Array<godot.Image>):godot.Error;
	/**
		Replaces the existing [Image] data at the given [param layer] with this new image.
		The given [Image] must have the same width, height, image format, and mipmapping flag as the rest of the referenced images.
		If the image format is unsupported, it will be decompressed and converted to a similar and supported [enum Image.Format].
		The update is immediate: it's synchronized with drawing.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3331733361.)
	@:hash_compatibility(null)
	@:nativeName("update_layer")
	@:argMeta(1, ":meta"("int32"))
	public function update_layer(image:godot.Image, @:meta("int32") layer:Int):Void;
}