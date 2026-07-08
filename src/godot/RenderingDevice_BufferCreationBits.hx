/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingDevice.BufferCreationBits") #end @:is_bitfield(true) extern enum RenderingDevice_BufferCreationBits {
	/**
		Optionally, set this flag if you wish to use [method buffer_get_device_address] functionality. You must first check the GPU supports it:
		[codeblocks]
		[gdscript]
		rd = RenderingServer.get_rendering_device()
		
		if rd.has_feature(RenderingDevice.SUPPORTS_BUFFER_DEVICE_ADDRESS):
			storage_buffer = rd.storage_buffer_create(bytes.size(), bytes, RenderingDevice.STORAGE_BUFFER_USAGE_SHADER_DEVICE_ADDRESS)
			storage_buffer_address = rd.buffer_get_device_address(storage_buffer)
		[/gdscript]
		[/codeblocks]
	**/
	BUFFER_CREATION_DEVICE_ADDRESS_BIT();
	/**
		Set this flag so that it is created as storage. This is useful if Compute Shaders need access (for reading or writing) to the buffer, e.g. skeletal animations are processed in Compute Shaders which need access to vertex buffers, to be later consumed by vertex shaders as part of the regular rasterization pipeline.
	**/
	BUFFER_CREATION_AS_STORAGE_BIT();
	/**
		Allows usage of this buffer as input data for an acceleration structure build operation. You must first check that the GPU supports it:
		[codeblocks]
		[gdscript]
		rd = RenderingServer.get_rendering_device()
		
		if rd.has_feature(RenderingDevice.SUPPORTS_RAYTRACING_PIPELINE):
		    storage_buffer = rd.storage_buffer_create(bytes.size(), bytes, RenderingDevice.BUFFER_CREATION_ACCELERATION_STRUCTURE_BUILD_INPUT_READ_ONLY_BIT)
		[/gdscript]
		[/codeblocks]
	**/
	BUFFER_CREATION_ACCELERATION_STRUCTURE_BUILD_INPUT_READ_ONLY_BIT();
}