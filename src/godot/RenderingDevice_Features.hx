/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingDevice.Features") #end @:is_bitfield(false) extern enum RenderingDevice_Features {
	/**
		Support for MetalFX spatial upscaling.
	**/
	SUPPORTS_METALFX_SPATIAL();
	/**
		Support for MetalFX temporal upscaling.
	**/
	SUPPORTS_METALFX_TEMPORAL();
	/**
		Features support for buffer device address extension.
	**/
	SUPPORTS_BUFFER_DEVICE_ADDRESS();
	/**
		Support for 32-bit image atomic operations.
	**/
	SUPPORTS_IMAGE_ATOMIC_32_BIT();
	/**
		Support for ray query extension.
		
		[b]Note:[/b] This is currently only supported when using Vulkan. This is not supported on macOS and iOS (even on hardware supporting raytracing) due to MoltenVK limitations.
	**/
	SUPPORTS_RAY_QUERY();
	/**
		Support for raytracing pipeline extension.
		
		[b]Note:[/b] This is currently only supported when using Vulkan. This is not supported on macOS and iOS (even on hardware supporting raytracing) due to MoltenVK limitations.
	**/
	SUPPORTS_RAYTRACING_PIPELINE();
	/**
		Support for high dynamic range (HDR) output.
	**/
	SUPPORTS_HDR_OUTPUT();
}