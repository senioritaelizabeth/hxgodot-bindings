/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("XRInterface.VRSTextureFormat") #end @:is_bitfield(false) extern enum XRInterface_VRSTextureFormat {
	/**
		The texture format is the same as returned by [method XRVRS.make_vrs_texture].
	**/
	XR_VRS_TEXTURE_FORMAT_UNIFIED();
	/**
		The texture format is the same as expected by the Vulkan [code]VK_KHR_fragment_shading_rate[/code] extension.
	**/
	XR_VRS_TEXTURE_FORMAT_FRAGMENT_SHADING_RATE();
	/**
		The texture format is the same as expected by the Vulkan [code]VK_EXT_fragment_density_map[/code] extension.
	**/
	XR_VRS_TEXTURE_FORMAT_FRAGMENT_DENSITY_MAP();
}