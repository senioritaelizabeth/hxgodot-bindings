/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("CanvasItem.TextureRepeat") #end @:is_bitfield(false) extern enum CanvasItem_TextureRepeat {
	/**
		The [CanvasItem] will inherit the repeat mode from its parent.
	**/
	TEXTURE_REPEAT_PARENT_NODE();
	/**
		The texture does not repeat. Sampling the texture outside its extents will result in "stretching" of the edge pixels. You can avoid this by ensuring a 1-pixel fully transparent border on each side of the texture.
	**/
	TEXTURE_REPEAT_DISABLED();
	/**
		The texture repeats when exceeding the texture's size.
	**/
	TEXTURE_REPEAT_ENABLED();
	/**
		The texture repeats when the exceeding the texture's size in a "2×2 tiled mode". Repeated textures at even positions are mirrored.
	**/
	TEXTURE_REPEAT_MIRROR();
	/**
		Represents the size of the [enum TextureRepeat] enum.
	**/
	TEXTURE_REPEAT_MAX();
}