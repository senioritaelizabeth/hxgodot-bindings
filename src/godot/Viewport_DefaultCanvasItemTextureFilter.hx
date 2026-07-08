/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Viewport.DefaultCanvasItemTextureFilter") #end @:is_bitfield(false) extern enum Viewport_DefaultCanvasItemTextureFilter {
	/**
		The texture filter reads from the nearest pixel only. This makes the texture look pixelated from up close, and grainy from a distance (due to mipmaps not being sampled).
	**/
	DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST();
	/**
		The texture filter blends between the nearest 4 pixels. This makes the texture look smooth from up close, and grainy from a distance (due to mipmaps not being sampled).
	**/
	DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_LINEAR();
	/**
		The texture filter blends between the nearest 4 pixels and between the nearest 2 mipmaps (or uses the nearest mipmap if [member ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter] is [code]true[/code]). This makes the texture look smooth from up close, and smooth from a distance.
		Use this for non-pixel art textures that may be viewed at a low scale (e.g. due to [Camera2D] zoom or sprite scaling), as mipmaps are important to smooth out pixels that are smaller than on-screen pixels.
	**/
	DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_LINEAR_WITH_MIPMAPS();
	/**
		The texture filter reads from the nearest pixel and blends between the nearest 2 mipmaps (or uses the nearest mipmap if [member ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter] is [code]true[/code]). This makes the texture look pixelated from up close, and smooth from a distance.
		Use this for non-pixel art textures that may be viewed at a low scale (e.g. due to [Camera2D] zoom or sprite scaling), as mipmaps are important to smooth out pixels that are smaller than on-screen pixels.
	**/
	DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST_WITH_MIPMAPS();
	/**
		The [Viewport] will inherit the filter from its parent [CanvasItem] or [Viewport].
	**/
	DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_PARENT_NODE();
	/**
		Represents the size of the [enum DefaultCanvasItemTextureFilter] enum.
	**/
	DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_MAX();
}