/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingDevice.DriverResource") #end @:is_bitfield(false) extern enum RenderingDevice_DriverResource {
	/**
		Specific device object based on a physical device.
		- Vulkan: Vulkan device driver resource ([code]VkDevice[/code]). ([code]rid[/code] argument doesn't apply.)
	**/
	DRIVER_RESOURCE_LOGICAL_DEVICE();
	/**
		Physical device the specific logical device is based on.
		- Vulkan: [code]VkDevice[/code]. ([code]rid[/code] argument doesn't apply.)
	**/
	DRIVER_RESOURCE_PHYSICAL_DEVICE();
	/**
		Top-most graphics API entry object.
		- Vulkan: [code]VkInstance[/code]. ([code]rid[/code] argument doesn't apply.)
	**/
	DRIVER_RESOURCE_TOPMOST_OBJECT();
	/**
		The main graphics-compute command queue.
		- Vulkan: [code]VkQueue[/code]. ([code]rid[/code] argument doesn't apply.)
	**/
	DRIVER_RESOURCE_COMMAND_QUEUE();
	/**
		The specific family the main queue belongs to.
		- Vulkan: the queue family index, an [code]uint32_t[/code]. ([code]rid[/code] argument doesn't apply.)
	**/
	DRIVER_RESOURCE_QUEUE_FAMILY();
	/**
		- Vulkan: [code]VkImage[/code].
	**/
	DRIVER_RESOURCE_TEXTURE();
	/**
		The view of an owned or shared texture.
		- Vulkan: [code]VkImageView[/code].
	**/
	DRIVER_RESOURCE_TEXTURE_VIEW();
	/**
		The native id of the data format of the texture.
		- Vulkan: [code]VkFormat[/code].
	**/
	DRIVER_RESOURCE_TEXTURE_DATA_FORMAT();
	/**
		- Vulkan: [code]VkSampler[/code].
	**/
	DRIVER_RESOURCE_SAMPLER();
	/**
		- Vulkan: [code]VkDescriptorSet[/code].
	**/
	DRIVER_RESOURCE_UNIFORM_SET();
	/**
		Buffer of any kind of (storage, vertex, etc.).
		- Vulkan: [code]VkBuffer[/code].
	**/
	DRIVER_RESOURCE_BUFFER();
	/**
		- Vulkan: [code]VkPipeline[/code].
	**/
	DRIVER_RESOURCE_COMPUTE_PIPELINE();
	/**
		- Vulkan: [code]VkPipeline[/code].
	**/
	DRIVER_RESOURCE_RENDER_PIPELINE();
	DRIVER_RESOURCE_VULKAN_DEVICE();
	DRIVER_RESOURCE_VULKAN_PHYSICAL_DEVICE();
	DRIVER_RESOURCE_VULKAN_INSTANCE();
	DRIVER_RESOURCE_VULKAN_QUEUE();
	DRIVER_RESOURCE_VULKAN_QUEUE_FAMILY_INDEX();
	DRIVER_RESOURCE_VULKAN_IMAGE();
	DRIVER_RESOURCE_VULKAN_IMAGE_VIEW();
	DRIVER_RESOURCE_VULKAN_IMAGE_NATIVE_TEXTURE_FORMAT();
	DRIVER_RESOURCE_VULKAN_SAMPLER();
	DRIVER_RESOURCE_VULKAN_DESCRIPTOR_SET();
	DRIVER_RESOURCE_VULKAN_BUFFER();
	DRIVER_RESOURCE_VULKAN_COMPUTE_PIPELINE();
	DRIVER_RESOURCE_VULKAN_RENDER_PIPELINE();
}