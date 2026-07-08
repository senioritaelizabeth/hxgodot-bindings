/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingDevice.UniformType") #end @:is_bitfield(false) extern enum RenderingDevice_UniformType {
	/**
		Sampler uniform.
	**/
	UNIFORM_TYPE_SAMPLER();
	/**
		Sampler uniform with a texture.
	**/
	UNIFORM_TYPE_SAMPLER_WITH_TEXTURE();
	/**
		Texture uniform.
	**/
	UNIFORM_TYPE_TEXTURE();
	/**
		Image uniform.
	**/
	UNIFORM_TYPE_IMAGE();
	/**
		Texture buffer uniform.
	**/
	UNIFORM_TYPE_TEXTURE_BUFFER();
	/**
		Sampler uniform with a texture buffer.
	**/
	UNIFORM_TYPE_SAMPLER_WITH_TEXTURE_BUFFER();
	/**
		Image buffer uniform.
	**/
	UNIFORM_TYPE_IMAGE_BUFFER();
	/**
		Uniform buffer uniform.
	**/
	UNIFORM_TYPE_UNIFORM_BUFFER();
	/**
		[url=https://vkguide.dev/docs/chapter-4/storage_buffers/]Storage buffer[/url] uniform.
	**/
	UNIFORM_TYPE_STORAGE_BUFFER();
	/**
		Input attachment uniform.
	**/
	UNIFORM_TYPE_INPUT_ATTACHMENT();
	/**
		Same as UNIFORM_TYPE_UNIFORM_BUFFER but for buffers created with BUFFER_CREATION_DYNAMIC_PERSISTENT_BIT.
		[b]Note:[/b] This flag is not available to GD users due to being too dangerous (i.e. wrong usage can result in visual glitches).
		It's exposed in case GD users receive a buffer created with such flag from Godot.
	**/
	UNIFORM_TYPE_UNIFORM_BUFFER_DYNAMIC();
	/**
		Same as UNIFORM_TYPE_STORAGE_BUFFER but for buffers created with BUFFER_CREATION_DYNAMIC_PERSISTENT_BIT.
		[b]Note:[/b] This flag is not available to GD users due to being too dangerous (i.e. wrong usage can result in visual glitches).
		It's exposed in case GD users receive a buffer created with such flag from Godot.
	**/
	UNIFORM_TYPE_STORAGE_BUFFER_DYNAMIC();
	/**
		Acceleration structure uniform.
	**/
	UNIFORM_TYPE_ACCELERATION_STRUCTURE();
	/**
		Represents the size of the [enum UniformType] enum.
	**/
	UNIFORM_TYPE_MAX();
}