/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingServer.TextureDrawableFormat") #end @:is_bitfield(false) extern enum RenderingServer_TextureDrawableFormat {
	/**
		OpenGL texture format RGBA with four components, each with a bitdepth of 8.
	**/
	TEXTURE_DRAWABLE_FORMAT_RGBA8();
	/**
		OpenGL texture format RGBA with four components, each with a bitdepth of 8.
		When drawn to, an sRGB to linear color space conversion is performed.
	**/
	TEXTURE_DRAWABLE_FORMAT_RGBA8_SRGB();
	/**
		OpenGL texture format GL_RGBA16F where there are four components, each a 16-bit "half-precision" floating-point value.
	**/
	TEXTURE_DRAWABLE_FORMAT_RGBAH();
	/**
		OpenGL texture format GL_RGBA32F where there are four components, each a 32-bit floating-point value.
	**/
	TEXTURE_DRAWABLE_FORMAT_RGBAF();
}