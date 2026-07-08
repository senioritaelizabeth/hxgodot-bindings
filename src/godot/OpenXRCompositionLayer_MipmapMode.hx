/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRCompositionLayer.MipmapMode") #end @:is_bitfield(false) extern enum OpenXRCompositionLayer_MipmapMode {
	/**
		Disable mipmapping.
		[b]Note:[/b] Mipmapping can only be disabled in the Compatibility renderer.
	**/
	MIPMAP_MODE_DISABLED();
	/**
		Use the mipmap of the nearest resolution.
	**/
	MIPMAP_MODE_NEAREST();
	/**
		Use linear interpolation of the two mipmaps of the nearest resolution.
	**/
	MIPMAP_MODE_LINEAR();
}