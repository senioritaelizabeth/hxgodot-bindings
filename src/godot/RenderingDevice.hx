/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[RenderingDevice] is an abstraction for working with modern low-level graphics APIs such as Vulkan. Compared to [RenderingServer] (which works with Godot's own rendering subsystems), [RenderingDevice] is much lower-level and allows working more directly with the underlying graphics APIs. [RenderingDevice] is used in Godot to provide support for several modern low-level graphics APIs while reducing the amount of code duplication required. [RenderingDevice] can also be used in your own projects to perform things that are not exposed by [RenderingServer] or high-level nodes, such as using compute shaders.
	On startup, Godot creates a global [RenderingDevice] which can be retrieved using [method RenderingServer.get_rendering_device]. This global [RenderingDevice] performs drawing to the screen.
	[b]Local RenderingDevices:[/b] Using [method RenderingServer.create_local_rendering_device], you can create "secondary" rendering devices to perform drawing and GPU compute operations on separate threads.
	[b]Note:[/b] [RenderingDevice] assumes intermediate knowledge of modern graphics APIs such as Vulkan, Direct3D 12, Metal or WebGPU. These graphics APIs are lower-level than OpenGL or Direct3D 11, requiring you to perform what was previously done by the graphics driver itself. If you have difficulty understanding the concepts used in this class, follow the [url=https://vulkan-tutorial.com/]Vulkan Tutorial[/url] or [url=https://vkguide.dev/]Vulkan Guide[/url]. It's recommended to have existing modern OpenGL or Direct3D 11 knowledge before attempting to learn a low-level graphics API.
	[b]Note:[/b] [RenderingDevice] is not available when running in headless mode or when using the Compatibility rendering method.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(false) @:api_type("core") @:is_resource(false) @:is_node(false) extern class RenderingDevice extends godot.Object {
	public function new();
	/**
		Returned by functions that return an ID if a value is invalid.
	**/
	public static var INVALID_ID : Int;
	/**
		Returned by functions that return a format ID if a value is invalid.
	**/
	public static var INVALID_FORMAT_ID : Int;
	/**
		Creates a new texture. It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method.
		[b]Note:[/b] [param data] takes an [Array] of [PackedByteArray]s. For [constant TEXTURE_TYPE_1D], [constant TEXTURE_TYPE_2D], and [constant TEXTURE_TYPE_3D] types, this array should only have one element, a [PackedByteArray] containing all the data for the texture. For [code]_ARRAY[/code] and [code]_CUBE[/code] types, the length should be the same as the number of [member RDTextureFormat.array_layers] in [param format].
		[b]Note:[/b] Not to be confused with [method RenderingServer.texture_2d_create], which creates the Godot-specific [Texture2D] resource as opposed to the graphics API's own texture type.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3709173589.)
	@:hash_compatibility([3011278298.])
	@:nativeName("texture_create")
	@:argMeta(2, ":default_value"("[]"))
	#if gdscript @:argMeta(2, ":noNullPad"("[]")) #end
	public function texture_create(format:godot.RDTextureFormat, view:godot.RDTextureView, @:default_value("[]") #if gdscript @:noNullPad("[]") #end ?data:Array<godot.PackedByteArray>):godot.RID;
	/**
		Creates a shared texture using the specified [param view] and the texture information from [param with_texture].
		This will be freed automatically when the [param with_texture] is freed.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3178156134.)
	@:hash_compatibility(null)
	@:nativeName("texture_create_shared")
	public function texture_create_shared(view:godot.RDTextureView, with_texture:godot.RID):godot.RID;
	/**
		Creates a shared texture using the specified [param view] and the texture information from [param with_texture]'s [param layer] and [param mipmap]. The number of included mipmaps from the original texture can be controlled using the [param mipmaps] parameter. Only relevant for textures with multiple layers, such as 3D textures, texture arrays and cubemaps. For single-layer textures, use [method texture_create_shared].
		For 2D textures (which only have one layer), [param layer] must be [code]0[/code].
		[b]Note:[/b] Layer slicing is only supported for 2D texture arrays, not 3D textures or cubemaps.
		This will be freed automatically when the [param with_texture] is freed.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1808971279)
	@:hash_compatibility([864132525])
	@:nativeName("texture_create_shared_from_slice")
	@:argMeta(2, ":meta"("uint32"))
	@:argMeta(3, ":meta"("uint32"))
	@:argMeta(4, ":meta"("uint32"))
	@:argMeta(4, ":default_value"("1"))
	#if gdscript @:argMeta(4, ":noNullPad"("1")) #end
	@:argMeta(5, ":default_value"("RenderingDevice.TextureSliceType.TEXTURE_SLICE_2D"))
	#if gdscript @:argMeta(5, ":noNullPad"("RenderingDevice.TextureSliceType.TEXTURE_SLICE_2D")) #end
	public function texture_create_shared_from_slice(view:godot.RDTextureView, with_texture:godot.RID, @:meta("uint32") layer:Int, @:meta("uint32") mipmap:Int, @:meta("uint32") @:default_value("1") #if gdscript @:noNullPad("1") #end mipmaps:Int = 1, @:default_value("RenderingDevice.TextureSliceType.TEXTURE_SLICE_2D") #if gdscript @:noNullPad("RenderingDevice.TextureSliceType.TEXTURE_SLICE_2D") #end slice_type:godot.RenderingDevice_TextureSliceType = godot.RenderingDevice_TextureSliceType.TEXTURE_SLICE_2D):godot.RID;
	/**
		Returns an RID for an existing [param image] ([code]VkImage[/code]) with the given [param type], [param format], [param samples], [param usage_flags], [param width], [param height], [param depth], [param layers], and [param mipmaps]. This can be used to allow Godot to render onto foreign images.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3732868568.)
	@:hash_compatibility([1397171480])
	@:nativeName("texture_create_from_extension")
	@:argMeta(4, ":meta"("uint64"))
	@:argMeta(5, ":meta"("uint64"))
	@:argMeta(6, ":meta"("uint64"))
	@:argMeta(7, ":meta"("uint64"))
	@:argMeta(8, ":meta"("uint64"))
	@:argMeta(9, ":meta"("uint64"))
	@:argMeta(9, ":default_value"("1"))
	#if gdscript @:argMeta(9, ":noNullPad"("1")) #end
	public function texture_create_from_extension(type:godot.RenderingDevice_TextureType, format:godot.RenderingDevice_DataFormat, samples:godot.RenderingDevice_TextureSamples, usage_flags:godot.RenderingDevice_TextureUsageBits, @:meta("uint64") image:Int, @:meta("uint64") width:Int, @:meta("uint64") height:Int, @:meta("uint64") depth:Int, @:meta("uint64") layers:Int, @:meta("uint64") @:default_value("1") #if gdscript @:noNullPad("1") #end mipmaps:Int = 1):godot.RID;
	/**
		Updates texture data with new data, replacing the previous data in place. The updated texture data must have the same dimensions and format. For 2D textures (which only have one layer), [param layer] must be [code]0[/code]. Returns [constant @GlobalScope.OK] if the update was successful, [constant @GlobalScope.ERR_INVALID_PARAMETER] otherwise.
		[b]Note:[/b] Updating textures is forbidden during creation of a draw or compute list.
		[b]Note:[/b] The existing [param texture] can't be updated while a draw list that uses it as part of a framebuffer is being created. Ensure the draw list is finalized (and that the color/depth texture using it is not set to [constant FINAL_ACTION_CONTINUE]) to update this texture.
		[b]Note:[/b] The existing [param texture] requires the [constant TEXTURE_USAGE_CAN_UPDATE_BIT] to be updatable.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1349464008)
	@:hash_compatibility([2096463824, 2736912341.])
	@:nativeName("texture_update")
	@:argMeta(1, ":meta"("uint32"))
	public function texture_update(texture:godot.RID, @:meta("uint32") layer:Int, data:godot.PackedByteArray):godot.Error;
	/**
		Returns the [param texture] data for the specified [param layer] as raw binary data. For 2D textures (which only have one layer), [param layer] must be [code]0[/code].
		[b]Note:[/b] [param texture] can't be retrieved while a draw list that uses it as part of a framebuffer is being created. Ensure the draw list is finalized (and that the color/depth texture using it is not set to [constant FINAL_ACTION_CONTINUE]) to retrieve this texture. Otherwise, an error is printed and an empty [PackedByteArray] is returned.
		[b]Note:[/b] [param texture] requires the [constant TEXTURE_USAGE_CAN_COPY_FROM_BIT] to be retrieved. Otherwise, an error is printed and an empty [PackedByteArray] is returned.
		[b]Note:[/b] This method will block the GPU from working until the data is retrieved. Refer to [method texture_get_data_async] for an alternative that returns the data in more performant way.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1859412099)
	@:hash_compatibility(null)
	@:nativeName("texture_get_data")
	@:argMeta(1, ":meta"("uint32"))
	public function texture_get_data(texture:godot.RID, @:meta("uint32") layer:Int):godot.PackedByteArray;
	/**
		Asynchronous version of [method texture_get_data]. RenderingDevice will call [param callback] in a certain amount of frames with the data the texture had at the time of the request.
		[b]Note:[/b] At the moment, the delay corresponds to the amount of frames specified by [member ProjectSettings.rendering/rendering_device/vsync/frame_queue_size].
		[b]Note:[/b] Downloading large textures can have a prohibitive cost for real-time even when using the asynchronous method due to hardware bandwidth limitations. When dealing with large resources, you can adjust settings such as [member ProjectSettings.rendering/rendering_device/staging_buffer/texture_download_region_size_px] and [member ProjectSettings.rendering/rendering_device/staging_buffer/block_size_kb] to improve the transfer speed at the cost of extra memory.
		[codeblock]
		func _texture_get_data_callback(array):
			value = array.decode_u32(0)
		
		...
		
		rd.texture_get_data_async(texture, 0, _texture_get_data_callback)
		[/codeblock]
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(498832090)
	@:hash_compatibility(null)
	@:nativeName("texture_get_data_async")
	@:argMeta(1, ":meta"("uint32"))
	public function texture_get_data_async(texture:godot.RID, @:meta("uint32") layer:Int, callback:godot.Callable):godot.Error;
	/**
		Returns [code]true[/code] if the specified [param format] is supported for the given [param usage_flags], [code]false[/code] otherwise.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2592520478.)
	@:hash_compatibility(null)
	@:nativeName("texture_is_format_supported_for_usage")
	public function texture_is_format_supported_for_usage(format:godot.RenderingDevice_DataFormat, usage_flags:godot.RenderingDevice_TextureUsageBits):Bool;
	/**
		Returns [code]true[/code] if the [param texture] is shared, [code]false[/code] otherwise. See [RDTextureView].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3521089500.)
	@:hash_compatibility(null)
	@:nativeName("texture_is_shared")
	public function texture_is_shared(texture:godot.RID):Bool;
	/**
		Returns [code]true[/code] if the [param texture] is valid, [code]false[/code] otherwise.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3521089500.)
	@:hash_compatibility(null)
	@:nativeName("texture_is_valid")
	public function texture_is_valid(texture:godot.RID):Bool;
	/**
		Updates the discardable property of [param texture].
		If a texture is discardable, its contents do not need to be preserved between frames. This flag is only relevant when the texture is used as target in a draw list.
		This information is used by [RenderingDevice] to figure out if a texture's contents can be discarded, eliminating unnecessary writes to memory and boosting performance.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("texture_set_discardable")
	public function texture_set_discardable(texture:godot.RID, discardable:Bool):Void;
	/**
		Returns [code]true[/code] if the [param texture] is discardable, [code]false[/code] otherwise. See [RDTextureFormat] or [method texture_set_discardable].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3521089500.)
	@:hash_compatibility(null)
	@:nativeName("texture_is_discardable")
	public function texture_is_discardable(texture:godot.RID):Bool;
	/**
		Copies the [param from_texture] to [param to_texture] with the specified [param from_pos], [param to_pos] and [param size] coordinates. For 2-dimensional textures, [param from_pos] and [param to_pos] must have a Z axis of [code]0[/code], and [param size] must have a Z axis of [code]1[/code]. Source and destination mipmaps/layers must also be specified, with these parameters being [code]0[/code] for textures without mipmaps or single-layer textures. Returns [constant @GlobalScope.OK] if the texture copy was successful or [constant @GlobalScope.ERR_INVALID_PARAMETER] otherwise.
		[b]Note:[/b] [param from_texture] texture can't be copied while a draw list that uses it as part of a framebuffer is being created. Ensure the draw list is finalized (and that the color/depth texture using it is not set to [constant FINAL_ACTION_CONTINUE]) to copy this texture.
		[b]Note:[/b] [param from_texture] texture requires the [constant TEXTURE_USAGE_CAN_COPY_FROM_BIT] to be retrieved.
		[b]Note:[/b] [param to_texture] can't be copied while a draw list that uses it as part of a framebuffer is being created. Ensure the draw list is finalized (and that the color/depth texture using it is not set to [constant FINAL_ACTION_CONTINUE]) to copy this texture.
		[b]Note:[/b] [param to_texture] requires the [constant TEXTURE_USAGE_CAN_COPY_TO_BIT] to be retrieved.
		[b]Note:[/b] [param from_texture] and [param to_texture] must be of the same type (color or depth).
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2859522160.)
	@:hash_compatibility([2339493201., 3741367532.])
	@:nativeName("texture_copy")
	@:argMeta(5, ":meta"("uint32"))
	@:argMeta(6, ":meta"("uint32"))
	@:argMeta(7, ":meta"("uint32"))
	@:argMeta(8, ":meta"("uint32"))
	public function texture_copy(from_texture:godot.RID, to_texture:godot.RID, from_pos:godot.Vector3, to_pos:godot.Vector3, size:godot.Vector3, @:meta("uint32") src_mipmap:Int, @:meta("uint32") dst_mipmap:Int, @:meta("uint32") src_layer:Int, @:meta("uint32") dst_layer:Int):godot.Error;
	/**
		Clears the specified [param texture] by replacing all of its pixels with the specified [param color]. [param base_mipmap] and [param mipmap_count] determine which mipmaps of the texture are affected by this clear operation, while [param base_layer] and [param layer_count] determine which layers of a 3D texture (or texture array) are affected by this clear operation. For 2D textures (which only have one layer by design), [param base_layer] must be [code]0[/code] and [param layer_count] must be [code]1[/code].
		[b]Note:[/b] [param texture] can't be cleared while a draw list that uses it as part of a framebuffer is being created. Ensure the draw list is finalized (and that the color/depth texture using it is not set to [constant FINAL_ACTION_CONTINUE]) to clear this texture.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3477703247.)
	@:hash_compatibility([3396867530., 3423681478.])
	@:nativeName("texture_clear")
	@:argMeta(2, ":meta"("uint32"))
	@:argMeta(3, ":meta"("uint32"))
	@:argMeta(4, ":meta"("uint32"))
	@:argMeta(5, ":meta"("uint32"))
	public function texture_clear(texture:godot.RID, color:godot.Color, @:meta("uint32") base_mipmap:Int, @:meta("uint32") mipmap_count:Int, @:meta("uint32") base_layer:Int, @:meta("uint32") layer_count:Int):godot.Error;
	/**
		Resolves the [param from_texture] texture onto [param to_texture] with multisample antialiasing enabled. This must be used when rendering a framebuffer for MSAA to work. Returns [constant @GlobalScope.OK] if successful, [constant @GlobalScope.ERR_INVALID_PARAMETER] otherwise.
		[b]Note:[/b] [param from_texture] and [param to_texture] textures must have the same dimension, format and type (color or depth).
		[b]Note:[/b] [param from_texture] can't be copied while a draw list that uses it as part of a framebuffer is being created. Ensure the draw list is finalized (and that the color/depth texture using it is not set to [constant FINAL_ACTION_CONTINUE]) to resolve this texture.
		[b]Note:[/b] [param from_texture] requires the [constant TEXTURE_USAGE_CAN_COPY_FROM_BIT] to be retrieved.
		[b]Note:[/b] [param from_texture] must be multisampled and must also be 2D (or a slice of a 3D/cubemap texture).
		[b]Note:[/b] [param to_texture] can't be copied while a draw list that uses it as part of a framebuffer is being created. Ensure the draw list is finalized (and that the color/depth texture using it is not set to [constant FINAL_ACTION_CONTINUE]) to resolve this texture.
		[b]Note:[/b] [param to_texture] texture requires the [constant TEXTURE_USAGE_CAN_COPY_TO_BIT] to be retrieved.
		[b]Note:[/b] [param to_texture] texture must [b]not[/b] be multisampled and must also be 2D (or a slice of a 3D/cubemap texture).
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3181288260.)
	@:hash_compatibility([594679454, 2126834943])
	@:nativeName("texture_resolve_multisample")
	public function texture_resolve_multisample(from_texture:godot.RID, to_texture:godot.RID):godot.Error;
	/**
		Returns the data format used to create this texture.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1374471690)
	@:hash_compatibility(null)
	@:nativeName("texture_get_format")
	public function texture_get_format(texture:godot.RID):godot.RDTextureFormat;
	/**
		Returns the internal graphics handle for this texture object. For use when communicating with third-party APIs mostly with GDExtension.
		[b]Note:[/b] This function returns a [code]uint64_t[/code] which internally maps to a [code]GLuint[/code] (OpenGL) or [code]VkImage[/code] (Vulkan).
	**/
	@:return_value_meta("uint64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3917799429.)
	@:hash_compatibility(null)
	@:nativeName("texture_get_native_handle")
	public function texture_get_native_handle(texture:godot.RID):Int;
	/**
		Creates a new framebuffer format with the specified [param attachments] and [param view_count]. Returns the new framebuffer's unique framebuffer format ID.
		If [param view_count] is greater than or equal to [code]2[/code], enables multiview which is used for VR rendering. This requires support for the Vulkan multiview extension.
	**/
	@:return_value_meta("int64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(697032759)
	@:hash_compatibility([2635475316.])
	@:nativeName("framebuffer_format_create")
	@:argMeta(1, ":meta"("uint32"))
	@:argMeta(1, ":default_value"("1"))
	#if gdscript @:argMeta(1, ":noNullPad"("1")) #end
	public function framebuffer_format_create(attachments:Array<godot.RDAttachmentFormat>, @:meta("uint32") @:default_value("1") #if gdscript @:noNullPad("1") #end view_count:Int = 1):Int;
	/**
		Creates a multipass framebuffer format with the specified [param attachments], [param passes] and [param view_count] and returns its ID. If [param view_count] is greater than or equal to [code]2[/code], enables multiview which is used for VR rendering. This requires support for the Vulkan multiview extension.
	**/
	@:return_value_meta("int64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2647479094.)
	@:hash_compatibility([1992489524])
	@:nativeName("framebuffer_format_create_multipass")
	@:argMeta(2, ":meta"("uint32"))
	@:argMeta(2, ":default_value"("1"))
	#if gdscript @:argMeta(2, ":noNullPad"("1")) #end
	public function framebuffer_format_create_multipass(attachments:Array<godot.RDAttachmentFormat>, passes:Array<godot.RDFramebufferPass>, @:meta("uint32") @:default_value("1") #if gdscript @:noNullPad("1") #end view_count:Int = 1):Int;
	/**
		Creates a new empty framebuffer format with the specified number of [param samples] and returns its ID.
	**/
	@:return_value_meta("int64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(555930169)
	@:hash_compatibility(null)
	@:nativeName("framebuffer_format_create_empty")
	@:argMeta(0, ":default_value"("RenderingDevice.TextureSamples.TEXTURE_SAMPLES_1"))
	#if gdscript @:argMeta(0, ":noNullPad"("RenderingDevice.TextureSamples.TEXTURE_SAMPLES_1")) #end
	public function framebuffer_format_create_empty(@:default_value("RenderingDevice.TextureSamples.TEXTURE_SAMPLES_1") #if gdscript @:noNullPad("RenderingDevice.TextureSamples.TEXTURE_SAMPLES_1") #end samples:godot.RenderingDevice_TextureSamples = godot.RenderingDevice_TextureSamples.TEXTURE_SAMPLES_1):Int;
	/**
		Returns the number of texture samples used for the given framebuffer [param format] ID (returned by [method framebuffer_get_format]).
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4223391010.)
	@:hash_compatibility([1036806638])
	@:nativeName("framebuffer_format_get_texture_samples")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(1, ":meta"("uint32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public function framebuffer_format_get_texture_samples(@:meta("int64") format:Int, @:meta("uint32") @:default_value("0") #if gdscript @:noNullPad("0") #end render_pass:Int = 0):godot.RenderingDevice_TextureSamples;
	/**
		Creates a new framebuffer. It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method.
		This will be freed automatically when any of the [param textures] is freed.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3284231055.)
	@:hash_compatibility([1884747791])
	@:nativeName("framebuffer_create")
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(1, ":default_value"("-1"))
	#if gdscript @:argMeta(1, ":noNullPad"("-1")) #end
	@:argMeta(2, ":meta"("uint32"))
	@:argMeta(2, ":default_value"("1"))
	#if gdscript @:argMeta(2, ":noNullPad"("1")) #end
	public function framebuffer_create(textures:Array<godot.RID>, @:meta("int64") @:default_value("-1") #if gdscript @:noNullPad("-1") #end validate_with_format:Int = -1, @:meta("uint32") @:default_value("1") #if gdscript @:noNullPad("1") #end view_count:Int = 1):godot.RID;
	/**
		Creates a new multipass framebuffer. It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method.
		This will be freed automatically when any of the [param textures] is freed.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1750306695)
	@:hash_compatibility([452534725])
	@:nativeName("framebuffer_create_multipass")
	@:argMeta(2, ":meta"("int64"))
	@:argMeta(2, ":default_value"("-1"))
	#if gdscript @:argMeta(2, ":noNullPad"("-1")) #end
	@:argMeta(3, ":meta"("uint32"))
	@:argMeta(3, ":default_value"("1"))
	#if gdscript @:argMeta(3, ":noNullPad"("1")) #end
	public function framebuffer_create_multipass(textures:Array<godot.RID>, passes:Array<godot.RDFramebufferPass>, @:meta("int64") @:default_value("-1") #if gdscript @:noNullPad("-1") #end validate_with_format:Int = -1, @:meta("uint32") @:default_value("1") #if gdscript @:noNullPad("1") #end view_count:Int = 1):godot.RID;
	/**
		Creates a new empty framebuffer. It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3058360618.)
	@:hash_compatibility([382373098])
	@:nativeName("framebuffer_create_empty")
	@:argMeta(1, ":default_value"("RenderingDevice.TextureSamples.TEXTURE_SAMPLES_1"))
	#if gdscript @:argMeta(1, ":noNullPad"("RenderingDevice.TextureSamples.TEXTURE_SAMPLES_1")) #end
	@:argMeta(2, ":meta"("int64"))
	@:argMeta(2, ":default_value"("-1"))
	#if gdscript @:argMeta(2, ":noNullPad"("-1")) #end
	public function framebuffer_create_empty(size:godot.Vector2i, @:default_value("RenderingDevice.TextureSamples.TEXTURE_SAMPLES_1") #if gdscript @:noNullPad("RenderingDevice.TextureSamples.TEXTURE_SAMPLES_1") #end samples:godot.RenderingDevice_TextureSamples = godot.RenderingDevice_TextureSamples.TEXTURE_SAMPLES_1, @:meta("int64") @:default_value("-1") #if gdscript @:noNullPad("-1") #end validate_with_format:Int = -1):godot.RID;
	/**
		Returns the format ID of the framebuffer specified by the [param framebuffer] RID. This ID is guaranteed to be unique for the same formats and does not need to be freed.
	**/
	@:return_value_meta("int64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3917799429.)
	@:hash_compatibility(null)
	@:nativeName("framebuffer_get_format")
	public function framebuffer_get_format(framebuffer:godot.RID):Int;
	/**
		Returns [code]true[/code] if the framebuffer specified by the [param framebuffer] RID is valid, [code]false[/code] otherwise.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("framebuffer_is_valid")
	public function framebuffer_is_valid(framebuffer:godot.RID):Bool;
	/**
		Creates a new sampler. It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2327892535.)
	@:hash_compatibility(null)
	@:nativeName("sampler_create")
	public function sampler_create(state:godot.RDSamplerState):godot.RID;
	/**
		Returns [code]true[/code] if implementation supports using a texture of [param format] with the given [param sampler_filter].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2247922238.)
	@:hash_compatibility(null)
	@:nativeName("sampler_is_format_supported_for_filter")
	public function sampler_is_format_supported_for_filter(format:godot.RenderingDevice_DataFormat, sampler_filter:godot.RenderingDevice_SamplerFilter):Bool;
	/**
		Creates a new vertex buffer. It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2089548973)
	@:hash_compatibility([3410049843., 3491282828.])
	@:nativeName("vertex_buffer_create")
	@:argMeta(0, ":meta"("uint32"))
	@:argMeta(1, ":default_value"("PackedByteArray()"))
	#if gdscript @:argMeta(1, ":noNullPad"("PackedByteArray()")) #end
	@:argMeta(2, ":default_value"("0"))
	#if gdscript @:argMeta(2, ":noNullPad"("0")) #end
	public function vertex_buffer_create(@:meta("uint32") size_bytes:Int, @:default_value("PackedByteArray()") #if gdscript @:noNullPad("PackedByteArray()") #end ?data:godot.PackedByteArray, @:default_value("0") #if gdscript @:noNullPad("0") #end ?creation_bits:godot.RenderingDevice_BufferCreationBits):godot.RID;
	/**
		Creates a new vertex format with the specified [param vertex_descriptions]. Returns a unique vertex format ID corresponding to the newly created vertex format.
	**/
	@:return_value_meta("int64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1242678479)
	@:hash_compatibility(null)
	@:nativeName("vertex_format_create")
	public function vertex_format_create(vertex_descriptions:Array<godot.RDVertexAttribute>):Int;
	/**
		Creates a vertex array based on the specified buffers. Optionally, [param offsets] (in bytes) may be defined for each buffer.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method.
		This will be freed automatically when any of the [param src_buffers] is freed.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3799816279.)
	@:hash_compatibility([3137892244.])
	@:nativeName("vertex_array_create")
	@:argMeta(0, ":meta"("uint32"))
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(3, ":default_value"("PackedInt64Array()"))
	#if gdscript @:argMeta(3, ":noNullPad"("PackedInt64Array()")) #end
	public function vertex_array_create(@:meta("uint32") vertex_count:Int, @:meta("int64") vertex_format:Int, src_buffers:Array<godot.RID>, @:default_value("PackedInt64Array()") #if gdscript @:noNullPad("PackedInt64Array()") #end ?offsets:godot.PackedInt64Array):godot.RID;
	/**
		Creates a new index buffer. It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2368684885.)
	@:hash_compatibility([3935920523., 975915977])
	@:nativeName("index_buffer_create")
	@:argMeta(0, ":meta"("uint32"))
	@:argMeta(2, ":default_value"("PackedByteArray()"))
	#if gdscript @:argMeta(2, ":noNullPad"("PackedByteArray()")) #end
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	@:argMeta(4, ":default_value"("0"))
	#if gdscript @:argMeta(4, ":noNullPad"("0")) #end
	public function index_buffer_create(@:meta("uint32") size_indices:Int, format:godot.RenderingDevice_IndexBufferFormat, @:default_value("PackedByteArray()") #if gdscript @:noNullPad("PackedByteArray()") #end ?data:godot.PackedByteArray, @:default_value("false") #if gdscript @:noNullPad("false") #end use_restart_indices:Bool = false, @:default_value("0") #if gdscript @:noNullPad("0") #end ?creation_bits:godot.RenderingDevice_BufferCreationBits):godot.RID;
	/**
		Creates a new index array. It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method.
		This will be freed automatically when the [param index_buffer] is freed.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2256026069.)
	@:hash_compatibility(null)
	@:nativeName("index_array_create")
	@:argMeta(1, ":meta"("uint32"))
	@:argMeta(2, ":meta"("uint32"))
	public function index_array_create(index_buffer:godot.RID, @:meta("uint32") index_offset:Int, @:meta("uint32") index_count:Int):godot.RID;
	/**
		Compiles a SPIR-V from the shader source code in [param shader_source] and returns the SPIR-V as an [RDShaderSPIRV]. This intermediate language shader is portable across different GPU models and driver versions, but cannot be run directly by GPUs until compiled into a binary shader using [method shader_compile_binary_from_spirv].
		If [param allow_cache] is [code]true[/code], make use of the shader cache generated by Godot. This avoids a potentially lengthy shader compilation step if the shader is already in cache. If [param allow_cache] is [code]false[/code], Godot's shader cache is ignored and the shader will always be recompiled.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1178973306)
	@:hash_compatibility([3459523685.])
	@:nativeName("shader_compile_spirv_from_source")
	@:argMeta(1, ":default_value"("true"))
	#if gdscript @:argMeta(1, ":noNullPad"("true")) #end
	public function shader_compile_spirv_from_source(shader_source:godot.RDShaderSource, @:default_value("true") #if gdscript @:noNullPad("true") #end allow_cache:Bool = true):godot.RDShaderSPIRV;
	/**
		Compiles a binary shader from [param spirv_data] and returns the compiled binary data as a [PackedByteArray]. This compiled shader is specific to the GPU model and driver version used; it will not work on different GPU models or even different driver versions. See also [method shader_compile_spirv_from_source].
		[param name] is an optional human-readable name that can be given to the compiled shader for organizational purposes.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(134910450)
	@:hash_compatibility([1395027180])
	@:nativeName("shader_compile_binary_from_spirv")
	@:argMeta(1, ":default_value"("\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("\"\"")) #end
	public function shader_compile_binary_from_spirv(spirv_data:godot.RDShaderSPIRV, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end name:String = "\"\""):godot.PackedByteArray;
	/**
		Creates a new shader instance from SPIR-V intermediate code. It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method. See also [method shader_compile_spirv_from_source] and [method shader_create_from_bytecode].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(342949005)
	@:hash_compatibility([3297482566.])
	@:nativeName("shader_create_from_spirv")
	@:argMeta(1, ":default_value"("\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("\"\"")) #end
	public function shader_create_from_spirv(spirv_data:godot.RDShaderSPIRV, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end name:String = "\"\""):godot.RID;
	/**
		Creates a new shader instance from a binary compiled shader. It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method. See also [method shader_compile_binary_from_spirv] and [method shader_create_from_spirv].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1687031350)
	@:hash_compatibility([3049171473., 2078349841])
	@:nativeName("shader_create_from_bytecode")
	@:argMeta(1, ":default_value"("RID()"))
	#if gdscript @:argMeta(1, ":noNullPad"("RID()")) #end
	public function shader_create_from_bytecode(binary_data:godot.PackedByteArray, @:default_value("RID()") #if gdscript @:noNullPad("RID()") #end ?placeholder_rid:godot.RID):godot.RID;
	/**
		Create a placeholder RID by allocating an RID without initializing it for use in [method shader_create_from_bytecode]. This allows you to create an RID for a shader and pass it around, but defer compiling the shader to a later time.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("shader_create_placeholder")
	public function shader_create_placeholder():godot.RID;
	/**
		Returns the internal vertex input mask. Internally, the vertex input mask is an unsigned integer consisting of the locations (specified in GLSL via. [code]layout(location = ...)[/code]) of the input variables (specified in GLSL by the [code]in[/code] keyword).
	**/
	@:return_value_meta("uint64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3917799429.)
	@:hash_compatibility(null)
	@:nativeName("shader_get_vertex_input_attribute_mask")
	public function shader_get_vertex_input_attribute_mask(shader:godot.RID):Int;
	/**
		Creates a new uniform buffer. It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2089548973)
	@:hash_compatibility([34556762, 1453158401])
	@:nativeName("uniform_buffer_create")
	@:argMeta(0, ":meta"("uint32"))
	@:argMeta(1, ":default_value"("PackedByteArray()"))
	#if gdscript @:argMeta(1, ":noNullPad"("PackedByteArray()")) #end
	@:argMeta(2, ":default_value"("0"))
	#if gdscript @:argMeta(2, ":noNullPad"("0")) #end
	public function uniform_buffer_create(@:meta("uint32") size_bytes:Int, @:default_value("PackedByteArray()") #if gdscript @:noNullPad("PackedByteArray()") #end ?data:godot.PackedByteArray, @:default_value("0") #if gdscript @:noNullPad("0") #end ?creation_bits:godot.RenderingDevice_BufferCreationBits):godot.RID;
	/**
		Creates a [url=https://vkguide.dev/docs/chapter-4/storage_buffers/]storage buffer[/url] with the specified [param data] and [param usage]. It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1609052553)
	@:hash_compatibility([2316365934., 1173156076])
	@:nativeName("storage_buffer_create")
	@:argMeta(0, ":meta"("uint32"))
	@:argMeta(1, ":default_value"("PackedByteArray()"))
	#if gdscript @:argMeta(1, ":noNullPad"("PackedByteArray()")) #end
	@:argMeta(2, ":default_value"("0"))
	#if gdscript @:argMeta(2, ":noNullPad"("0")) #end
	@:argMeta(3, ":default_value"("0"))
	#if gdscript @:argMeta(3, ":noNullPad"("0")) #end
	public function storage_buffer_create(@:meta("uint32") size_bytes:Int, @:default_value("PackedByteArray()") #if gdscript @:noNullPad("PackedByteArray()") #end ?data:godot.PackedByteArray, @:default_value("0") #if gdscript @:noNullPad("0") #end ?usage:godot.RenderingDevice_StorageBufferUsage, @:default_value("0") #if gdscript @:noNullPad("0") #end ?creation_bits:godot.RenderingDevice_BufferCreationBits):godot.RID;
	/**
		Creates a new texture buffer. It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1470338698)
	@:hash_compatibility([2344087557.])
	@:nativeName("texture_buffer_create")
	@:argMeta(0, ":meta"("uint32"))
	@:argMeta(2, ":default_value"("PackedByteArray()"))
	#if gdscript @:argMeta(2, ":noNullPad"("PackedByteArray()")) #end
	public function texture_buffer_create(@:meta("uint32") size_bytes:Int, format:godot.RenderingDevice_DataFormat, @:default_value("PackedByteArray()") #if gdscript @:noNullPad("PackedByteArray()") #end ?data:godot.PackedByteArray):godot.RID;
	/**
		Creates a new uniform set. It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method.
		This will be freed automatically when the [param shader] or any of the RIDs in the [param uniforms] is freed.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2280795797.)
	@:hash_compatibility(null)
	@:nativeName("uniform_set_create")
	@:argMeta(2, ":meta"("uint32"))
	public function uniform_set_create(uniforms:Array<godot.RDUniform>, shader:godot.RID, @:meta("uint32") shader_set:Int):godot.RID;
	/**
		Checks if the [param uniform_set] is valid, i.e. is owned.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3521089500.)
	@:hash_compatibility(null)
	@:nativeName("uniform_set_is_valid")
	public function uniform_set_is_valid(uniform_set:godot.RID):Bool;
	/**
		Copies [param size] bytes from the [param src_buffer] at [param src_offset] into [param dst_buffer] at [param dst_offset].
		Prints an error if:
		- [param size] exceeds the size of either [param src_buffer] or [param dst_buffer] at their corresponding offsets
		- a draw list is currently active (created by [method draw_list_begin])
		- a compute list is currently active (created by [method compute_list_begin])
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(864257779)
	@:hash_compatibility(null)
	@:nativeName("buffer_copy")
	@:argMeta(2, ":meta"("uint32"))
	@:argMeta(3, ":meta"("uint32"))
	@:argMeta(4, ":meta"("uint32"))
	public function buffer_copy(src_buffer:godot.RID, dst_buffer:godot.RID, @:meta("uint32") src_offset:Int, @:meta("uint32") dst_offset:Int, @:meta("uint32") size:Int):godot.Error;
	/**
		Updates a region of [param size_bytes] bytes, starting at [param offset], in the buffer, with the specified [param data].
		Prints an error if:
		- the region specified by [param offset] + [param size_bytes] exceeds the buffer
		- a draw list is currently active (created by [method draw_list_begin])
		- a compute list is currently active (created by [method compute_list_begin])
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3454956949.)
	@:hash_compatibility([3793150683., 652628289])
	@:nativeName("buffer_update")
	@:argMeta(1, ":meta"("uint32"))
	@:argMeta(2, ":meta"("uint32"))
	public function buffer_update(buffer:godot.RID, @:meta("uint32") offset:Int, @:meta("uint32") size_bytes:Int, data:godot.PackedByteArray):godot.Error;
	/**
		Clears the contents of the [param buffer], clearing [param size_bytes] bytes, starting at [param offset].
		Prints an error if:
		- the size isn't a multiple of four
		- the region specified by [param offset] + [param size_bytes] exceeds the buffer
		- a draw list is currently active (created by [method draw_list_begin])
		- a compute list is currently active (created by [method compute_list_begin])
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2452320800.)
	@:hash_compatibility([2797041220., 1645170096])
	@:nativeName("buffer_clear")
	@:argMeta(1, ":meta"("uint32"))
	@:argMeta(2, ":meta"("uint32"))
	public function buffer_clear(buffer:godot.RID, @:meta("uint32") offset:Int, @:meta("uint32") size_bytes:Int):godot.Error;
	/**
		Returns a copy of the data of the specified [param buffer], optionally [param offset_bytes] and [param size_bytes] can be set to copy only a portion of the buffer.
		[b]Note:[/b] This method will block the GPU from working until the data is retrieved. Refer to [method buffer_get_data_async] for an alternative that returns the data in more performant way.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3101830688.)
	@:hash_compatibility([125363422])
	@:nativeName("buffer_get_data")
	@:argMeta(1, ":meta"("uint32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	@:argMeta(2, ":meta"("uint32"))
	@:argMeta(2, ":default_value"("0"))
	#if gdscript @:argMeta(2, ":noNullPad"("0")) #end
	public function buffer_get_data(buffer:godot.RID, @:meta("uint32") @:default_value("0") #if gdscript @:noNullPad("0") #end offset_bytes:Int = 0, @:meta("uint32") @:default_value("0") #if gdscript @:noNullPad("0") #end size_bytes:Int = 0):godot.PackedByteArray;
	/**
		Asynchronous version of [method buffer_get_data]. RenderingDevice will call [param callback] in a certain amount of frames with the data the buffer had at the time of the request.
		[b]Note:[/b] At the moment, the delay corresponds to the amount of frames specified by [member ProjectSettings.rendering/rendering_device/vsync/frame_queue_size].
		[b]Note:[/b] Downloading large buffers can have a prohibitive cost for real-time even when using the asynchronous method due to hardware bandwidth limitations. When dealing with large resources, you can adjust settings such as [member ProjectSettings.rendering/rendering_device/staging_buffer/block_size_kb] to improve the transfer speed at the cost of extra memory.
		[codeblock]
		func _buffer_get_data_callback(array):
			value = array.decode_u32(0)
		
		...
		
		rd.buffer_get_data_async(buffer, _buffer_get_data_callback)
		[/codeblock]
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2370287848.)
	@:hash_compatibility(null)
	@:nativeName("buffer_get_data_async")
	@:argMeta(2, ":meta"("uint32"))
	@:argMeta(2, ":default_value"("0"))
	#if gdscript @:argMeta(2, ":noNullPad"("0")) #end
	@:argMeta(3, ":meta"("uint32"))
	@:argMeta(3, ":default_value"("0"))
	#if gdscript @:argMeta(3, ":noNullPad"("0")) #end
	public function buffer_get_data_async(buffer:godot.RID, callback:godot.Callable, @:meta("uint32") @:default_value("0") #if gdscript @:noNullPad("0") #end offset_bytes:Int = 0, @:meta("uint32") @:default_value("0") #if gdscript @:noNullPad("0") #end size_bytes:Int = 0):godot.Error;
	/**
		Returns the address of the given [param buffer] which can be passed to shaders in any way to access underlying data. Buffer must have been created with this feature enabled.
		[b]Note:[/b] You must check that the GPU supports this functionality by calling [method has_feature] with [constant SUPPORTS_BUFFER_DEVICE_ADDRESS] as a parameter.
	**/
	@:return_value_meta("uint64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3917799429.)
	@:hash_compatibility(null)
	@:nativeName("buffer_get_device_address")
	public function buffer_get_device_address(buffer:godot.RID):Int;
	/**
		Creates a new render pipeline. It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method.
		This will be freed automatically when the [param shader] is freed.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2385451958.)
	@:hash_compatibility([2911419500.])
	@:nativeName("render_pipeline_create")
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":meta"("int64"))
	@:argMeta(8, ":default_value"("0"))
	#if gdscript @:argMeta(8, ":noNullPad"("0")) #end
	@:argMeta(9, ":meta"("uint32"))
	@:argMeta(9, ":default_value"("0"))
	#if gdscript @:argMeta(9, ":noNullPad"("0")) #end
	@:argMeta(10, ":default_value"("Array[RDPipelineSpecializationConstant]([])"))
	#if gdscript @:argMeta(10, ":noNullPad"("[]")) #end
	public function render_pipeline_create(shader:godot.RID, @:meta("int64") framebuffer_format:Int, @:meta("int64") vertex_format:Int, primitive:godot.RenderingDevice_RenderPrimitive, rasterization_state:godot.RDPipelineRasterizationState, multisample_state:godot.RDPipelineMultisampleState, stencil_state:godot.RDPipelineDepthStencilState, color_blend_state:godot.RDPipelineColorBlendState, @:default_value("0") #if gdscript @:noNullPad("0") #end ?dynamic_state_flags:godot.RenderingDevice_PipelineDynamicStateFlags, @:meta("uint32") @:default_value("0") #if gdscript @:noNullPad("0") #end for_render_pass:Int = 0, @:default_value("Array[RDPipelineSpecializationConstant]([])") #if gdscript @:noNullPad("[]") #end ?specialization_constants:Array<godot.RDPipelineSpecializationConstant>):godot.RID;
	/**
		Returns [code]true[/code] if the render pipeline specified by the [param render_pipeline] RID is valid, [code]false[/code] otherwise.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3521089500.)
	@:hash_compatibility(null)
	@:nativeName("render_pipeline_is_valid")
	public function render_pipeline_is_valid(render_pipeline:godot.RID):Bool;
	/**
		Creates a new compute pipeline. It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method.
		This will be freed automatically when the [param shader] is freed.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1448838280)
	@:hash_compatibility([403593840])
	@:nativeName("compute_pipeline_create")
	@:argMeta(1, ":default_value"("Array[RDPipelineSpecializationConstant]([])"))
	#if gdscript @:argMeta(1, ":noNullPad"("[]")) #end
	public function compute_pipeline_create(shader:godot.RID, @:default_value("Array[RDPipelineSpecializationConstant]([])") #if gdscript @:noNullPad("[]") #end ?specialization_constants:Array<godot.RDPipelineSpecializationConstant>):godot.RID;
	/**
		Returns [code]true[/code] if the compute pipeline specified by the [param compute_pipeline] RID is valid, [code]false[/code] otherwise.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3521089500.)
	@:hash_compatibility(null)
	@:nativeName("compute_pipeline_is_valid")
	public function compute_pipeline_is_valid(compute_pipeline:godot.RID):Bool;
	/**
		Creates a new raytracing pipeline. It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method.
		Each shader must provide the required stage. All stages must use compatible pipeline layouts. The pipeline selects the required stage from each shader.
		Input order defines stable indices used by the API:
		- [param raygen_shaders] is indexed in [method raytracing_list_trace_rays].
		- [param miss_shaders] is indexed in [code]traceRayEXT[/code].
		- [param hit_groups] is indexed in [method hit_sbt_range_update].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1489129684)
	@:hash_compatibility(null)
	@:nativeName("raytracing_pipeline_create")
	@:argMeta(3, ":meta"("uint32"))
	public function raytracing_pipeline_create(raygen_shaders:Array<godot.RDPipelineShader>, miss_shaders:Array<godot.RDPipelineShader>, hit_groups:Array<godot.RDHitGroup>, @:meta("uint32") max_trace_recursion_depth:Int):godot.RID;
	/**
		Returns [code]true[/code] if the raytracing pipeline specified by the [param raytracing_pipeline] RID is valid, [code]false[/code] otherwise.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3521089500.)
	@:hash_compatibility(null)
	@:nativeName("raytracing_pipeline_is_valid")
	public function raytracing_pipeline_is_valid(raytracing_pipeline:godot.RID):Bool;
	/**
		Creates a new Bottom-Level Acceleration Structure (BLAS). It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1010940044)
	@:hash_compatibility(null)
	@:nativeName("blas_create")
	public function blas_create(geometries:Array<godot.RDAccelerationStructureGeometry>, flags:godot.RenderingDevice_AccelerationStructureFlagBits):godot.RID;
	/**
		Creates a new Top-Level Acceleration Structure (TLAS). It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(592780330)
	@:hash_compatibility(null)
	@:nativeName("tlas_create")
	@:argMeta(0, ":meta"("uint32"))
	public function tlas_create(@:meta("uint32") max_instance_count:Int, flags:godot.RenderingDevice_AccelerationStructureFlagBits):godot.RID;
	/**
		Builds the [param blas].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(813180755)
	@:hash_compatibility(null)
	@:nativeName("blas_build")
	public function blas_build(blas:godot.RID):godot.Error;
	/**
		Builds the [param tlas]. The contents of previous builds are discarded.
		Any BLAS provided through the [member RDAccelerationStructureInstance.blas] member must already have been built using the [method blas_build] method.
		The number of instances can be equal to or smaller than the maximum instance count provided in the [method tlas_create] method.
		[b]Note:[/b] Freeing or rebuilding any of the provided BLASes after this method invalidates the TLAS and requires it to be rebuilt.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(261981775)
	@:hash_compatibility(null)
	@:nativeName("tlas_build")
	public function tlas_build(tlas:godot.RID, instances:Array<godot.RDAccelerationStructureInstance>):godot.Error;
	/**
		Creates a new hit shader binding table (SBT). It can be accessed with the RID that is returned.
		Once finished with your RID, you will want to free the RID using the RenderingDevice's [method free_rid] method.
		This will be freed automatically when the [param raytracing_pipeline] is freed.
		The hit SBT resizes itself as needed. [param initial_hit_group_capacity] is used to allocate the initial backing memory.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2233757277.)
	@:hash_compatibility(null)
	@:nativeName("hit_sbt_create")
	@:argMeta(1, ":meta"("uint32"))
	public function hit_sbt_create(raytracing_pipeline:godot.RID, @:meta("uint32") initial_hit_group_capacity:Int):godot.RID;
	/**
		Sets a new [param raytracing_pipeline] for [param hit_sbt].
		The new pipeline must be a superset of the previous one. Existing hit groups must keep the same order and new hit groups should be appended to the end. This preserves existing SBT entries.
		The previous pipeline must remain valid during the call.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3181288260.)
	@:hash_compatibility(null)
	@:nativeName("hit_sbt_set_pipeline")
	public function hit_sbt_set_pipeline(hit_sbt:godot.RID, raytracing_pipeline:godot.RID):godot.Error;
	/**
		Allocates a contiguous range of SBT entries from [param hit_sbt].
		The returned value should be assigned to [member RDAccelerationStructureInstance.hit_sbt_range].
		During ray traversal, hit group index is computed as:
			(geometry index in [member RDAccelerationStructureInstance.blas])
			× (SBT stride used in [code]traceRayEXT[/code])
			+ (SBT offset used in [code]traceRayEXT[/code])
			+ (range offset)
		[param hit_group_count] must be large enough to cover all SBT entries that may be indexed by this equation. This typically corresponds to:
			(geometry count in [member RDAccelerationStructureInstance.blas])
			× (SBT stride used in [code]traceRayEXT[/code])
		The allocated range is uninitialized and must be filled using [method hit_sbt_range_update].
	**/
	@:return_value_meta("int64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722015314.)
	@:hash_compatibility(null)
	@:nativeName("hit_sbt_range_alloc")
	@:argMeta(1, ":meta"("uint32"))
	public function hit_sbt_range_alloc(hit_sbt:godot.RID, @:meta("uint32") hit_group_count:Int):Int;
	/**
		Frees a hit SBT range previously allocated with [method hit_sbt_range_alloc].
		The range must not be in use by any acceleration structure after being freed.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3804025326.)
	@:hash_compatibility(null)
	@:nativeName("hit_sbt_range_free")
	@:argMeta(1, ":meta"("int64"))
	public function hit_sbt_range_free(hit_sbt:godot.RID, @:meta("int64") range:Int):godot.Error;
	/**
		Updates the contents of a hit SBT range.
		[param hit_group_indices] specifies indices into the hit group array provided in [method raytracing_pipeline_create].
		The [param offset] parameter specifies where within the allocated range the writing begins. This allows partial updates of a range. However, the complete range must be fully initialized before it is used in a raytracing dispatch.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1332346675)
	@:hash_compatibility(null)
	@:nativeName("hit_sbt_range_update")
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":meta"("uint32"))
	public function hit_sbt_range_update(hit_sbt:godot.RID, @:meta("int64") range:Int, @:meta("uint32") offset:Int, hit_group_indices:godot.PackedInt32Array):godot.Error;
	/**
		Returns the window width matching the graphics API context for the given window ID (in pixels). Despite the parameter being named [param screen], this returns the [i]window[/i] size. See also [method screen_get_height].
		[b]Note:[/b] Only the main [RenderingDevice] returned by [method RenderingServer.get_rendering_device] has a width. If called on a local [RenderingDevice], this method prints an error and returns [constant INVALID_ID].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1591665591)
	@:hash_compatibility(null)
	@:nativeName("screen_get_width")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function screen_get_width(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end screen:Int = 0):Int;
	/**
		Returns the window height matching the graphics API context for the given window ID (in pixels). Despite the parameter being named [param screen], this returns the [i]window[/i] size. See also [method screen_get_width].
		[b]Note:[/b] Only the main [RenderingDevice] returned by [method RenderingServer.get_rendering_device] has a height. If called on a local [RenderingDevice], this method prints an error and returns [constant INVALID_ID].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1591665591)
	@:hash_compatibility(null)
	@:nativeName("screen_get_height")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function screen_get_height(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end screen:Int = 0):Int;
	/**
		Returns the framebuffer format of the given screen.
		[b]Note:[/b] Only the main [RenderingDevice] returned by [method RenderingServer.get_rendering_device] has a format. If called on a local [RenderingDevice], this method prints an error and returns [constant INVALID_ID].
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1591665591)
	@:hash_compatibility([3905245786.])
	@:nativeName("screen_get_framebuffer_format")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function screen_get_framebuffer_format(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end screen:Int = 0):Int;
	/**
		High-level variant of [method draw_list_begin], with the parameters automatically being adjusted for drawing onto the window specified by the [param screen] ID.
		[b]Note:[/b] Cannot be used with local RenderingDevices, as these don't have a screen. If called on a local RenderingDevice, [method draw_list_begin_for_screen] returns [constant INVALID_ID].
	**/
	@:return_value_meta("int64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3988079995.)
	@:hash_compatibility(null)
	@:nativeName("draw_list_begin_for_screen")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	@:argMeta(1, ":default_value"("Color(0, 0, 0, 1)"))
	#if gdscript @:argMeta(1, ":noNullPad"("Color(0, 0, 0, 1)")) #end
	public function draw_list_begin_for_screen(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end screen:Int = 0, @:default_value("Color(0, 0, 0, 1)") #if gdscript @:noNullPad("Color(0, 0, 0, 1)") #end ?clear_color:godot.Color):Int;
	/**
		Starts a list of raster drawing commands created with the [code]draw_*[/code] methods. The returned value should be passed to other [code]draw_list_*[/code] functions.
		Multiple draw lists cannot be created at the same time; you must finish the previous draw list first using [method draw_list_end].
		A simple drawing operation might look like this (code is not a complete example):
		[codeblock]
		var rd = RenderingDevice.new()
		var clear_colors = PackedColorArray([Color(0, 0, 0, 0), Color(0, 0, 0, 0), Color(0, 0, 0, 0)])
		var draw_list = rd.draw_list_begin(framebuffers[i], RenderingDevice.CLEAR_COLOR_ALL, clear_colors, true, 1.0f, true, 0, Rect2(), RenderingDevice.OPAQUE_PASS)
		
		# Draw opaque.
		rd.draw_list_bind_render_pipeline(draw_list, raster_pipeline)
		rd.draw_list_bind_uniform_set(draw_list, raster_base_uniform, 0)
		rd.draw_list_set_push_constant(draw_list, raster_push_constant, raster_push_constant.size())
		rd.draw_list_draw(draw_list, false, 1, slice_triangle_count[i] * 3)
		# Draw wire.
		rd.draw_list_bind_render_pipeline(draw_list, raster_pipeline_wire)
		rd.draw_list_bind_uniform_set(draw_list, raster_base_uniform, 0)
		rd.draw_list_set_push_constant(draw_list, raster_push_constant, raster_push_constant.size())
		rd.draw_list_draw(draw_list, false, 1, slice_triangle_count[i] * 3)
		
		rd.draw_list_end()
		[/codeblock]
		The [param draw_flags] indicates if the texture attachments of the framebuffer should be cleared or ignored. Only one of the two flags can be used for each individual attachment. Ignoring an attachment means that any contents that existed before the draw list will be completely discarded, reducing the memory bandwidth used by the render pass but producing garbage results if the pixels aren't replaced. The default behavior allows the engine to figure out the right operation to use if the texture is discardable, which can result in increased performance. See [RDTextureFormat] or [method texture_set_discardable].
		The [param breadcrumb] parameter can be an arbitrary 32-bit integer that is useful to diagnose GPU crashes. If Godot is built in dev or debug mode; when the GPU crashes Godot will dump all shaders that were being executed at the time of the crash and the breadcrumb is useful to diagnose what passes did those shaders belong to.
		It does not affect rendering behavior and can be set to 0. It is recommended to use [enum BreadcrumbMarker] enumerations for consistency but it's not required. It is also possible to use bitwise operations to add extra data. e.g.
		[codeblock]
		rd.draw_list_begin(fb[i], RenderingDevice.CLEAR_COLOR_ALL, clear_colors, true, 1.0f, true, 0, Rect2(), RenderingDevice.OPAQUE_PASS | 5)
		[/codeblock]
	**/
	@:return_value_meta("int64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1317926357)
	@:hash_compatibility([2468082605., 2686605154., 3140542288., 4252992020.])
	@:nativeName("draw_list_begin")
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	@:argMeta(2, ":default_value"("PackedColorArray()"))
	#if gdscript @:argMeta(2, ":noNullPad"("PackedColorArray()")) #end
	@:argMeta(3, ":meta"("float"))
	@:argMeta(3, ":default_value"("1.0"))
	#if gdscript @:argMeta(3, ":noNullPad"("1.0")) #end
	@:argMeta(4, ":meta"("uint32"))
	@:argMeta(4, ":default_value"("0"))
	#if gdscript @:argMeta(4, ":noNullPad"("0")) #end
	@:argMeta(5, ":default_value"("Rect2(0, 0, 0, 0)"))
	#if gdscript @:argMeta(5, ":noNullPad"("Rect2(0, 0, 0, 0)")) #end
	@:argMeta(6, ":meta"("uint32"))
	@:argMeta(6, ":default_value"("0"))
	#if gdscript @:argMeta(6, ":noNullPad"("0")) #end
	public function draw_list_begin(framebuffer:godot.RID, @:default_value("0") #if gdscript @:noNullPad("0") #end ?draw_flags:godot.RenderingDevice_DrawFlags, @:default_value("PackedColorArray()") #if gdscript @:noNullPad("PackedColorArray()") #end ?clear_color_values:godot.PackedColorArray, @:meta("float") @:default_value("1.0") #if gdscript @:noNullPad("1.0") #end clear_depth_value:Float = 1., @:meta("uint32") @:default_value("0") #if gdscript @:noNullPad("0") #end clear_stencil_value:Int = 0, @:default_value("Rect2(0, 0, 0, 0)") #if gdscript @:noNullPad("Rect2(0, 0, 0, 0)") #end ?region:godot.Rect2, @:meta("uint32") @:default_value("0") #if gdscript @:noNullPad("0") #end breadcrumb:Int = 0):Int;
	/**
		This method does nothing and always returns an empty [PackedInt64Array].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2406300660.)
	@:hash_compatibility([832527510])
	@:nativeName("draw_list_begin_split")
	@:argMeta(1, ":meta"("uint32"))
	@:argMeta(6, ":default_value"("PackedColorArray()"))
	#if gdscript @:argMeta(6, ":noNullPad"("PackedColorArray()")) #end
	@:argMeta(7, ":meta"("float"))
	@:argMeta(7, ":default_value"("1.0"))
	#if gdscript @:argMeta(7, ":noNullPad"("1.0")) #end
	@:argMeta(8, ":meta"("uint32"))
	@:argMeta(8, ":default_value"("0"))
	#if gdscript @:argMeta(8, ":noNullPad"("0")) #end
	@:argMeta(9, ":default_value"("Rect2(0, 0, 0, 0)"))
	#if gdscript @:argMeta(9, ":noNullPad"("Rect2(0, 0, 0, 0)")) #end
	@:argMeta(10, ":default_value"("Array[RID]([])"))
	#if gdscript @:argMeta(10, ":noNullPad"("[]")) #end
	public function draw_list_begin_split(framebuffer:godot.RID, @:meta("uint32") splits:Int, initial_color_action:godot.RenderingDevice_InitialAction, final_color_action:godot.RenderingDevice_FinalAction, initial_depth_action:godot.RenderingDevice_InitialAction, final_depth_action:godot.RenderingDevice_FinalAction, @:default_value("PackedColorArray()") #if gdscript @:noNullPad("PackedColorArray()") #end ?clear_color_values:godot.PackedColorArray, @:meta("float") @:default_value("1.0") #if gdscript @:noNullPad("1.0") #end clear_depth:Float = 1., @:meta("uint32") @:default_value("0") #if gdscript @:noNullPad("0") #end clear_stencil:Int = 0, @:default_value("Rect2(0, 0, 0, 0)") #if gdscript @:noNullPad("Rect2(0, 0, 0, 0)") #end ?region:godot.Rect2, @:default_value("Array[RID]([])") #if gdscript @:noNullPad("[]") #end ?storage_textures:Array<godot.RID>):godot.PackedInt64Array;
	/**
		Sets blend constants for the specified [param draw_list] to [param color]. Blend constants are used only if the graphics pipeline is created with [constant DYNAMIC_STATE_BLEND_CONSTANTS] flag set.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2878471219.)
	@:hash_compatibility(null)
	@:nativeName("draw_list_set_blend_constants")
	@:argMeta(0, ":meta"("int64"))
	public function draw_list_set_blend_constants(@:meta("int64") draw_list:Int, color:godot.Color):Void;
	/**
		Binds [param render_pipeline] to the specified [param draw_list].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4040184819.)
	@:hash_compatibility(null)
	@:nativeName("draw_list_bind_render_pipeline")
	@:argMeta(0, ":meta"("int64"))
	public function draw_list_bind_render_pipeline(@:meta("int64") draw_list:Int, render_pipeline:godot.RID):Void;
	/**
		Binds [param uniform_set] to the specified [param draw_list]. A [param set_index] must also be specified, which is an identifier starting from [code]0[/code] that must match the one expected by the draw list.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(749655778)
	@:hash_compatibility(null)
	@:nativeName("draw_list_bind_uniform_set")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(2, ":meta"("uint32"))
	public function draw_list_bind_uniform_set(@:meta("int64") draw_list:Int, uniform_set:godot.RID, @:meta("uint32") set_index:Int):Void;
	/**
		Binds [param vertex_array] to the specified [param draw_list].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4040184819.)
	@:hash_compatibility(null)
	@:nativeName("draw_list_bind_vertex_array")
	@:argMeta(0, ":meta"("int64"))
	public function draw_list_bind_vertex_array(@:meta("int64") draw_list:Int, vertex_array:godot.RID):Void;
	/**
		Binds a set of [param vertex_buffers] directly to the specified [param draw_list] using [param vertex_format] without creating a vertex array RID. Provide the number of vertices in [param vertex_count]; optional per-buffer byte [param offsets] may also be supplied.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2008628980)
	@:hash_compatibility(null)
	@:nativeName("draw_list_bind_vertex_buffers_format")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(1, ":meta"("int64"))
	@:argMeta(2, ":meta"("uint32"))
	@:argMeta(4, ":default_value"("PackedInt64Array()"))
	#if gdscript @:argMeta(4, ":noNullPad"("PackedInt64Array()")) #end
	public function draw_list_bind_vertex_buffers_format(@:meta("int64") draw_list:Int, @:meta("int64") vertex_format:Int, @:meta("uint32") vertex_count:Int, vertex_buffers:Array<godot.RID>, @:default_value("PackedInt64Array()") #if gdscript @:noNullPad("PackedInt64Array()") #end ?offsets:godot.PackedInt64Array):Void;
	/**
		Binds [param index_array] to the specified [param draw_list].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4040184819.)
	@:hash_compatibility(null)
	@:nativeName("draw_list_bind_index_array")
	@:argMeta(0, ":meta"("int64"))
	public function draw_list_bind_index_array(@:meta("int64") draw_list:Int, index_array:godot.RID):Void;
	/**
		Sets the push constant data to [param buffer] for the specified [param draw_list]. The shader determines how this binary data is used. The buffer's size in bytes must also be specified in [param size_bytes] (this can be obtained by calling the [method PackedByteArray.size] method on the passed [param buffer]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2772371345.)
	@:hash_compatibility(null)
	@:nativeName("draw_list_set_push_constant")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(2, ":meta"("uint32"))
	public function draw_list_set_push_constant(@:meta("int64") draw_list:Int, buffer:godot.PackedByteArray, @:meta("uint32") size_bytes:Int):Void;
	/**
		Submits [param draw_list] for rendering on the GPU. This is the raster equivalent to [method compute_list_dispatch].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4230067973.)
	@:hash_compatibility([3710874499.])
	@:nativeName("draw_list_draw")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(2, ":meta"("uint32"))
	@:argMeta(3, ":meta"("uint32"))
	@:argMeta(3, ":default_value"("0"))
	#if gdscript @:argMeta(3, ":noNullPad"("0")) #end
	public function draw_list_draw(@:meta("int64") draw_list:Int, use_indices:Bool, @:meta("uint32") instances:Int, @:meta("uint32") @:default_value("0") #if gdscript @:noNullPad("0") #end procedural_vertex_count:Int = 0):Void;
	/**
		Submits [param draw_list] for rendering on the GPU with the given parameters stored in the [param buffer] at [param offset]. Parameters being integers: vertex count, instance count, first vertex, first instance. And when using indices: index count, instance count, first index, vertex offset, first instance. Buffer must have been created with [constant STORAGE_BUFFER_USAGE_DISPATCH_INDIRECT] flag.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1092133571)
	@:hash_compatibility(null)
	@:nativeName("draw_list_draw_indirect")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(3, ":meta"("uint32"))
	@:argMeta(3, ":default_value"("0"))
	#if gdscript @:argMeta(3, ":noNullPad"("0")) #end
	@:argMeta(4, ":meta"("uint32"))
	@:argMeta(4, ":default_value"("1"))
	#if gdscript @:argMeta(4, ":noNullPad"("1")) #end
	@:argMeta(5, ":meta"("uint32"))
	@:argMeta(5, ":default_value"("0"))
	#if gdscript @:argMeta(5, ":noNullPad"("0")) #end
	public function draw_list_draw_indirect(@:meta("int64") draw_list:Int, use_indices:Bool, buffer:godot.RID, @:meta("uint32") @:default_value("0") #if gdscript @:noNullPad("0") #end offset:Int = 0, @:meta("uint32") @:default_value("1") #if gdscript @:noNullPad("1") #end draw_count:Int = 1, @:meta("uint32") @:default_value("0") #if gdscript @:noNullPad("0") #end stride:Int = 0):Void;
	/**
		Creates a scissor rectangle and enables it for the specified [param draw_list]. Scissor rectangles are used for clipping by discarding fragments that fall outside a specified rectangular portion of the screen. See also [method draw_list_disable_scissor].
		[b]Note:[/b] The specified [param rect] is automatically intersected with the screen's dimensions, which means it cannot exceed the screen's dimensions.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(244650101)
	@:hash_compatibility([338791288])
	@:nativeName("draw_list_enable_scissor")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(1, ":default_value"("Rect2(0, 0, 0, 0)"))
	#if gdscript @:argMeta(1, ":noNullPad"("Rect2(0, 0, 0, 0)")) #end
	public function draw_list_enable_scissor(@:meta("int64") draw_list:Int, @:default_value("Rect2(0, 0, 0, 0)") #if gdscript @:noNullPad("Rect2(0, 0, 0, 0)") #end ?rect:godot.Rect2):Void;
	/**
		Removes and disables the scissor rectangle for the specified [param draw_list]. See also [method draw_list_enable_scissor].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("draw_list_disable_scissor")
	@:argMeta(0, ":meta"("int64"))
	public function draw_list_disable_scissor(@:meta("int64") draw_list:Int):Void;
	/**
		Switches to the next draw pass.
	**/
	@:return_value_meta("int64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("draw_list_switch_to_next_pass")
	public function draw_list_switch_to_next_pass():Int;
	/**
		This method does nothing and always returns an empty [PackedInt64Array].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2865087369.)
	@:hash_compatibility(null)
	@:nativeName("draw_list_switch_to_next_pass_split")
	@:argMeta(0, ":meta"("uint32"))
	public function draw_list_switch_to_next_pass_split(@:meta("uint32") splits:Int):godot.PackedInt64Array;
	/**
		Finishes a list of raster drawing commands created with the [code]draw_*[/code] methods.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility([422991495, 3920951950.])
	@:nativeName("draw_list_end")
	public function draw_list_end():Void;
	/**
		Starts a list of compute commands created with the [code]compute_*[/code] methods. The returned value should be passed to other [code]compute_list_*[/code] functions.
		Multiple compute lists cannot be created at the same time; you must finish the previous compute list first using [method compute_list_end].
		A simple compute operation might look like this (code is not a complete example):
		[codeblock]
		var rd = RenderingDevice.new()
		var compute_list = rd.compute_list_begin()
		
		rd.compute_list_bind_compute_pipeline(compute_list, compute_shader_dilate_pipeline)
		rd.compute_list_bind_uniform_set(compute_list, compute_base_uniform_set, 0)
		rd.compute_list_bind_uniform_set(compute_list, dilate_uniform_set, 1)
		
		for i in atlas_slices:
			rd.compute_list_set_push_constant(compute_list, push_constant, push_constant.size())
			rd.compute_list_dispatch(compute_list, group_size.x, group_size.y, group_size.z)
			# No barrier, let them run all together.
		
		rd.compute_list_end()
		[/codeblock]
	**/
	@:return_value_meta("int64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility([968564752])
	@:nativeName("compute_list_begin")
	public function compute_list_begin():Int;
	/**
		Tells the GPU what compute pipeline to use when processing the compute list. If the shader has changed since the last time this function was called, Godot will unbind all descriptor sets and will re-bind them inside [method compute_list_dispatch].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4040184819.)
	@:hash_compatibility(null)
	@:nativeName("compute_list_bind_compute_pipeline")
	@:argMeta(0, ":meta"("int64"))
	public function compute_list_bind_compute_pipeline(@:meta("int64") compute_list:Int, compute_pipeline:godot.RID):Void;
	/**
		Sets the push constant data to [param buffer] for the specified [param compute_list]. The shader determines how this binary data is used. The buffer's size in bytes must also be specified in [param size_bytes] (this can be obtained by calling the [method PackedByteArray.size] method on the passed [param buffer]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2772371345.)
	@:hash_compatibility(null)
	@:nativeName("compute_list_set_push_constant")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(2, ":meta"("uint32"))
	public function compute_list_set_push_constant(@:meta("int64") compute_list:Int, buffer:godot.PackedByteArray, @:meta("uint32") size_bytes:Int):Void;
	/**
		Binds the [param uniform_set] to this [param compute_list]. Godot ensures that all textures in the uniform set have the correct Vulkan access masks. If Godot had to change access masks of textures, it will raise a Vulkan image memory barrier.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(749655778)
	@:hash_compatibility(null)
	@:nativeName("compute_list_bind_uniform_set")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(2, ":meta"("uint32"))
	public function compute_list_bind_uniform_set(@:meta("int64") compute_list:Int, uniform_set:godot.RID, @:meta("uint32") set_index:Int):Void;
	/**
		Submits the compute list for processing on the GPU. This is the compute equivalent to [method draw_list_draw].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4275841770.)
	@:hash_compatibility(null)
	@:nativeName("compute_list_dispatch")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(1, ":meta"("uint32"))
	@:argMeta(2, ":meta"("uint32"))
	@:argMeta(3, ":meta"("uint32"))
	public function compute_list_dispatch(@:meta("int64") compute_list:Int, @:meta("uint32") x_groups:Int, @:meta("uint32") y_groups:Int, @:meta("uint32") z_groups:Int):Void;
	/**
		Submits the compute list for processing on the GPU with the given group counts stored in the [param buffer] at [param offset]. Buffer must have been created with [constant STORAGE_BUFFER_USAGE_DISPATCH_INDIRECT] flag.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(749655778)
	@:hash_compatibility(null)
	@:nativeName("compute_list_dispatch_indirect")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(2, ":meta"("uint32"))
	public function compute_list_dispatch_indirect(@:meta("int64") compute_list:Int, buffer:godot.RID, @:meta("uint32") offset:Int):Void;
	/**
		Raises a Vulkan compute barrier in the specified [param compute_list].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("compute_list_add_barrier")
	@:argMeta(0, ":meta"("int64"))
	public function compute_list_add_barrier(@:meta("int64") compute_list:Int):Void;
	/**
		Finishes a list of compute commands created with the [code]compute_*[/code] methods.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility([422991495, 3920951950.])
	@:nativeName("compute_list_end")
	public function compute_list_end():Void;
	/**
		Starts a list of raytracing commands. The returned value should be passed to other [code]raytracing_list_*[/code] functions.
		Multiple raytracing lists cannot be created at the same time; you must finish the previous raytracing list first using [method raytracing_list_end].
		A simple raytracing operation might look like this (code is not a complete example):
		[codeblocks]
		[gdscript]
		var rd = RenderingDevice.new()
		assert(rd.has_feature(RenderingDevice.SUPPORTS_RAYTRACING_PIPELINE))
		
		# Create a BLAS for a mesh.
		var geometry = RDAccelerationStructureGeometry.new()
		geometry.flags = RenderingDevice.ACCELERATION_STRUCTURE_GEOMETRY_OPAQUE_BIT
		geometry.vertex_buffer = vertex_buffer
		geometry.vertex_stride = 12
		geometry.vertex_format = RenderingDevice.DATA_FORMAT_R32G32B32_SFLOAT
		geometry.vertex_count = 3
		geometry.index_buffer = index_buffer
		geometry.index_count = 3
		geometries.push_back(geometry)
		
		blas = rd.blas_create([geometry], 0)
		
		# Create TLAS.
		tlas = rd.tlas_create(1, 0)
		
		# Build acceleration structures.
		rd.blas_build(blas)
		
		var instance = RDAccelerationStructureInstance.new()
		instance.blas = blas
		
		instance.hit_sbt_range = rd.hit_sbt_range_alloc(hit_sbt, 1)
		rd.hit_sbt_range_update(hit_sbt, instance.hit_sbt_range, 0, [0])
		
		rd.tlas_build(tlas, [instance])
		
		var raylist = rd.raytracing_list_begin()
		
		# Bind pipeline and uniforms.
		rd.raytracing_list_bind_raytracing_pipeline(raylist, raytracing_pipeline)
		rd.raytracing_list_bind_uniform_set(raylist, uniform_set, 0)
		
		# Trace rays.
		var width = get_viewport().size.x
		var height = get_viewport().size.y
		rd.raytracing_list_trace_rays(raylist, 0, hit_sbt, width, height, 1)
		
		rd.raytracing_list_end()
		[/gdscript]
		[/codeblocks]
	**/
	@:return_value_meta("int64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("raytracing_list_begin")
	public function raytracing_list_begin():Int;
	/**
		Binds [param raytracing_pipeline] to the specified [param raytracing_list].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4040184819.)
	@:hash_compatibility(null)
	@:nativeName("raytracing_list_bind_raytracing_pipeline")
	@:argMeta(0, ":meta"("int64"))
	public function raytracing_list_bind_raytracing_pipeline(@:meta("int64") raytracing_list:Int, raytracing_pipeline:godot.RID):Void;
	/**
		Sets the push constant data to [param buffer] for the specified [param raytracing_list]. The shader determines how this binary data is used. The buffer's size in bytes must also be specified in [param size_bytes] (this can be obtained by calling the [method PackedByteArray.size] method on the passed [param buffer]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2772371345.)
	@:hash_compatibility(null)
	@:nativeName("raytracing_list_set_push_constant")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(2, ":meta"("uint32"))
	public function raytracing_list_set_push_constant(@:meta("int64") raytracing_list:Int, buffer:godot.PackedByteArray, @:meta("uint32") size_bytes:Int):Void;
	/**
		Binds the [param uniform_set] to this [param raytracing_list].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(749655778)
	@:hash_compatibility(null)
	@:nativeName("raytracing_list_bind_uniform_set")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(2, ":meta"("uint32"))
	public function raytracing_list_bind_uniform_set(@:meta("int64") raytracing_list:Int, uniform_set:godot.RID, @:meta("uint32") set_index:Int):Void;
	/**
		Initializes a raytracing dispatch for [param raytracing_list], launching [param width] × [param height] × [param depth] rays.
		[param raygen_shader_index] selects the ray generation shader from the pipeline bound with [method raytracing_list_bind_raytracing_pipeline].
		[param hit_sbt] must use the same pipeline bound to [param raytracing_list].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2559472681.)
	@:hash_compatibility(null)
	@:nativeName("raytracing_list_trace_rays")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(1, ":meta"("uint32"))
	@:argMeta(3, ":meta"("uint32"))
	@:argMeta(4, ":meta"("uint32"))
	@:argMeta(5, ":meta"("uint32"))
	public function raytracing_list_trace_rays(@:meta("int64") raytracing_list:Int, @:meta("uint32") raygen_shader_index:Int, hit_sbt:godot.RID, @:meta("uint32") width:Int, @:meta("uint32") height:Int, @:meta("uint32") depth:Int):Void;
	/**
		Finishes a list of raytracing commands created with the [code]raytracing_*[/code] methods.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("raytracing_list_end")
	public function raytracing_list_end():Void;
	/**
		Tries to free an object in the RenderingDevice. To avoid memory leaks, this should be called after using an object as memory management does not occur automatically when using RenderingDevice directly.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("free_rid")
	public function free_rid(rid:godot.RID):Void;
	/**
		Creates a timestamp marker with the specified [param name]. This is used for performance reporting with the [method get_captured_timestamp_cpu_time], [method get_captured_timestamp_gpu_time] and [method get_captured_timestamp_name] methods.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("capture_timestamp")
	public function capture_timestamp(name:String):Void;
	/**
		Returns the total number of timestamps (rendering steps) available for profiling.
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_captured_timestamps_count")
	public function get_captured_timestamps_count():Int;
	/**
		Returns the index of the last frame rendered that has rendering timestamps available for querying.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_captured_timestamps_frame")
	public function get_captured_timestamps_frame():Int;
	/**
		Returns the timestamp in GPU time for the rendering step specified by [param index] (in microseconds since the engine started). See also [method get_captured_timestamp_cpu_time] and [method capture_timestamp].
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_captured_timestamp_gpu_time")
	@:argMeta(0, ":meta"("uint32"))
	public function get_captured_timestamp_gpu_time(@:meta("uint32") index:Int):Int;
	/**
		Returns the timestamp in CPU time for the rendering step specified by [param index] (in microseconds since the engine started). See also [method get_captured_timestamp_gpu_time] and [method capture_timestamp].
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_captured_timestamp_cpu_time")
	@:argMeta(0, ":meta"("uint32"))
	public function get_captured_timestamp_cpu_time(@:meta("uint32") index:Int):Int;
	/**
		Returns the timestamp's name for the rendering step specified by [param index]. See also [method capture_timestamp].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_captured_timestamp_name")
	@:argMeta(0, ":meta"("uint32"))
	public function get_captured_timestamp_name(@:meta("uint32") index:Int):String;
	/**
		Returns [code]true[/code] if the [param feature] is supported by the GPU.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1772728326)
	@:hash_compatibility(null)
	@:nativeName("has_feature")
	public function has_feature(feature:godot.RenderingDevice_Features):Bool;
	/**
		Returns the value of the specified [param limit]. This limit varies depending on the current graphics hardware (and sometimes the driver version). If the given limit is exceeded, rendering errors will occur.
		Limits for various graphics hardware can be found in the [url=https://vulkan.gpuinfo.org/]Vulkan Hardware Database[/url].
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1559202131)
	@:hash_compatibility(null)
	@:nativeName("limit_get")
	public function limit_get(limit:godot.RenderingDevice_Limit):Int;
	/**
		Returns the frame count kept by the graphics API. Higher values result in higher input lag, but with more consistent throughput. For the main [RenderingDevice], frames are cycled (usually 3 with triple-buffered V-Sync enabled). However, local [RenderingDevice]s only have 1 frame.
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_frame_delay")
	public function get_frame_delay():Int;
	/**
		Pushes the frame setup and draw command buffers then marks the local device as currently processing (which allows calling [method sync]).
		[b]Note:[/b] Only available in local RenderingDevices.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("submit")
	public function submit():Void;
	/**
		Forces a synchronization between the CPU and GPU, which may be required in certain cases. Only call this when needed, as CPU-GPU synchronization has a performance cost.
		[b]Note:[/b] Only available in local RenderingDevices.
		[b]Note:[/b] [method sync] can only be called after a [method submit].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("sync")
	public function sync():Void;
	/**
		This method does nothing.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3718155691.)
	@:hash_compatibility([266666049])
	@:nativeName("barrier")
	@:argMeta(0, ":default_value"("32767"))
	#if gdscript @:argMeta(0, ":noNullPad"("32767")) #end
	@:argMeta(1, ":default_value"("32767"))
	#if gdscript @:argMeta(1, ":noNullPad"("32767")) #end
	public function barrier(@:default_value("32767") #if gdscript @:noNullPad("32767") #end ?from:godot.RenderingDevice_BarrierMask, @:default_value("32767") #if gdscript @:noNullPad("32767") #end ?to:godot.RenderingDevice_BarrierMask):Void;
	/**
		This method does nothing.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("full_barrier")
	public function full_barrier():Void;
	/**
		Create a new local [RenderingDevice]. This is most useful for performing compute operations on the GPU independently from the rest of the engine.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2846302423.)
	@:hash_compatibility(null)
	@:nativeName("create_local_device")
	public function create_local_device():godot.RenderingDevice;
	/**
		Sets the resource name for [param id] to [param name]. This is used for debugging with third-party tools such as [url=https://renderdoc.org/]RenderDoc[/url].
		The following types of resources can be named: texture, sampler, vertex buffer, index buffer, uniform buffer, texture buffer, storage buffer, uniform set buffer, shader, render pipeline and compute pipeline. Framebuffers cannot be named. Attempting to name an incompatible resource type will print an error.
		[b]Note:[/b] Resource names are only set when the engine runs in verbose mode ([method OS.is_stdout_verbose] = [code]true[/code]), or when using an engine build compiled with the [code]dev_mode=yes[/code] SCons option. The graphics driver must also support the [code]VK_EXT_DEBUG_UTILS_EXTENSION_NAME[/code] Vulkan extension for named resources to work.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2726140452.)
	@:hash_compatibility(null)
	@:nativeName("set_resource_name")
	public function set_resource_name(id:godot.RID, name:String):Void;
	/**
		Create a command buffer debug label region that can be displayed in third-party tools such as [url=https://renderdoc.org/]RenderDoc[/url]. All regions must be ended with a [method draw_command_end_label] call. When viewed from the linear series of submissions to a single queue, calls to [method draw_command_begin_label] and [method draw_command_end_label] must be matched and balanced.
		The [code]VK_EXT_DEBUG_UTILS_EXTENSION_NAME[/code] Vulkan extension must be available and enabled for command buffer debug label region to work. See also [method draw_command_end_label].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1636512886)
	@:hash_compatibility(null)
	@:nativeName("draw_command_begin_label")
	public function draw_command_begin_label(name:String, color:godot.Color):Void;
	/**
		This method does nothing.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1636512886)
	@:hash_compatibility(null)
	@:nativeName("draw_command_insert_label")
	public function draw_command_insert_label(name:String, color:godot.Color):Void;
	/**
		Ends the command buffer debug label region started by a [method draw_command_begin_label] call.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("draw_command_end_label")
	public function draw_command_end_label():Void;
	/**
		Returns the vendor of the video adapter (e.g. "NVIDIA Corporation"). Equivalent to [method RenderingServer.get_video_adapter_vendor]. See also [method get_device_name].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_device_vendor_name")
	public function get_device_vendor_name():String;
	/**
		Returns the name of the video adapter (e.g. "GeForce GTX 1080/PCIe/SSE2"). Equivalent to [method RenderingServer.get_video_adapter_name]. See also [method get_device_vendor_name].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_device_name")
	public function get_device_name():String;
	/**
		Returns the universally unique identifier for the pipeline cache. This is used to cache shader files on disk, which avoids shader recompilations on subsequent engine runs. This UUID varies depending on the graphics card model, but also the driver version. Therefore, updating graphics drivers will invalidate the shader cache.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_device_pipeline_cache_uuid")
	public function get_device_pipeline_cache_uuid():String;
	/**
		Returns the memory usage in bytes corresponding to the given [param type]. When using Vulkan, these statistics are calculated by [url=https://github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator]Vulkan Memory Allocator[/url].
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(251690689)
	@:hash_compatibility(null)
	@:nativeName("get_memory_usage")
	public function get_memory_usage(type:godot.RenderingDevice_MemoryType):Int;
	/**
		Returns the unique identifier of the driver [param resource] for the specified [param rid]. Some driver resource types ignore the specified [param rid]. [param index] is always ignored but must be specified anyway.
	**/
	@:return_value_meta("uint64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(501815484)
	@:hash_compatibility(null)
	@:nativeName("get_driver_resource")
	@:argMeta(2, ":meta"("uint64"))
	public function get_driver_resource(resource:godot.RenderingDevice_DriverResource, rid:godot.RID, @:meta("uint64") index:Int):Int;
	/**
		Returns a string with a performance report from the past frame. Updates every frame.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_perf_report")
	public function get_perf_report():String;
	/**
		Returns string report in CSV format using the following methods:
		- [method get_tracked_object_name]
		- [method get_tracked_object_type_count]
		- [method get_driver_total_memory]
		- [method get_driver_allocation_count]
		- [method get_driver_memory_by_object_type]
		- [method get_driver_allocs_by_object_type]
		- [method get_device_total_memory]
		- [method get_device_allocation_count]
		- [method get_device_memory_by_object_type]
		- [method get_device_allocs_by_object_type]
		This is only used by Vulkan in debug builds. Godot must also be started with the [code]--extra-gpu-memory-tracking[/code] [url=$DOCS_URL/tutorials/editor/command_line_tutorial.html]command line argument[/url].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_driver_and_device_memory_report")
	public function get_driver_and_device_memory_report():String;
	/**
		Returns the name of the type of object for the given [param type_index]. This value must be in range [code][0; get_tracked_object_type_count - 1][/code]. If [method get_tracked_object_type_count] is 0, then type argument is ignored and always returns the same string.
		The return value is important because it gives meaning to the types passed to [method get_driver_memory_by_object_type], [method get_driver_allocs_by_object_type], [method get_device_memory_by_object_type], and [method get_device_allocs_by_object_type]. Examples of strings it can return (not exhaustive):
		- DEVICE_MEMORY
		- PIPELINE_CACHE
		- SWAPCHAIN_KHR
		- COMMAND_POOL
		Thus if e.g. [code]get_tracked_object_name(5)[/code] returns "COMMAND_POOL", then [code]get_device_memory_by_object_type(5)[/code] returns the bytes used by the GPU for command pools.
		This is only used by Vulkan in debug builds. Godot must also be started with the [code]--extra-gpu-memory-tracking[/code] [url=$DOCS_URL/tutorials/editor/command_line_tutorial.html]command line argument[/url].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_tracked_object_name")
	@:argMeta(0, ":meta"("uint32"))
	public function get_tracked_object_name(@:meta("uint32") type_index:Int):String;
	/**
		Returns how many types of trackable objects there are.
		This is only used by Vulkan in debug builds. Godot must also be started with the [code]--extra-gpu-memory-tracking[/code] [url=$DOCS_URL/tutorials/editor/command_line_tutorial.html]command line argument[/url].
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_tracked_object_type_count")
	public function get_tracked_object_type_count():Int;
	/**
		Returns how much bytes the GPU driver is using for internal driver structures.
		This is only used by Vulkan in debug builds and can return 0 when this information is not tracked or unknown.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_driver_total_memory")
	public function get_driver_total_memory():Int;
	/**
		Returns how many allocations the GPU driver has performed for internal driver structures.
		This is only used by Vulkan in debug builds and can return 0 when this information is not tracked or unknown.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_driver_allocation_count")
	public function get_driver_allocation_count():Int;
	/**
		Same as [method get_driver_total_memory] but filtered for a given object type.
		The type argument must be in range [code][0; get_tracked_object_type_count - 1][/code]. If [method get_tracked_object_type_count] is 0, then type argument is ignored and always returns 0.
		This is only used by Vulkan in debug builds and can return 0 when this information is not tracked or unknown.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_driver_memory_by_object_type")
	@:argMeta(0, ":meta"("uint32"))
	public function get_driver_memory_by_object_type(@:meta("uint32") type:Int):Int;
	/**
		Same as [method get_driver_allocation_count] but filtered for a given object type.
		The type argument must be in range [code][0; get_tracked_object_type_count - 1][/code]. If [method get_tracked_object_type_count] is 0, then type argument is ignored and always returns 0.
		This is only used by Vulkan in debug builds and can return 0 when this information is not tracked or unknown.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_driver_allocs_by_object_type")
	@:argMeta(0, ":meta"("uint32"))
	public function get_driver_allocs_by_object_type(@:meta("uint32") type:Int):Int;
	/**
		Returns how much bytes the GPU is using.
		This is only used by Vulkan in debug builds and can return 0 when this information is not tracked or unknown.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_device_total_memory")
	public function get_device_total_memory():Int;
	/**
		Returns how many allocations the GPU has performed for internal driver structures.
		This is only used by Vulkan in debug builds and can return 0 when this information is not tracked or unknown.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_device_allocation_count")
	public function get_device_allocation_count():Int;
	/**
		Same as [method get_device_total_memory] but filtered for a given object type.
		The type argument must be in range [code][0; get_tracked_object_type_count - 1][/code]. If [method get_tracked_object_type_count] is 0, then type argument is ignored and always returns 0.
		This is only used by Vulkan in debug builds and can return 0 when this information is not tracked or unknown.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_device_memory_by_object_type")
	@:argMeta(0, ":meta"("uint32"))
	public function get_device_memory_by_object_type(@:meta("uint32") type:Int):Int;
	/**
		Same as [method get_device_allocation_count] but filtered for a given object type.
		The type argument must be in range [code][0; get_tracked_object_type_count - 1][/code]. If [method get_tracked_object_type_count] is 0, then type argument is ignored and always returns 0.
		This is only used by Vulkan in debug builds and can return 0 when this information is not tracked or unknown.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_device_allocs_by_object_type")
	@:argMeta(0, ":meta"("uint32"))
	public function get_device_allocs_by_object_type(@:meta("uint32") type:Int):Int;
}