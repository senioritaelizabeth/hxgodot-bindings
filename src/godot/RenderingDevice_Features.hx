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
}