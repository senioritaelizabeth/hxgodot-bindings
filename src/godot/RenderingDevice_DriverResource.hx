/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingDevice.DriverResource") #end @:is_bitfield(false) extern enum RenderingDevice_DriverResource {
	/**
		Specific device object based on a physical device ([code]rid[/code] parameter is ignored).
		- Vulkan: Vulkan device driver resource ([code]VkDevice[/code]).
		- D3D12: D3D12 device driver resource ([code]ID3D12Device[/code]).
		- Metal: Metal device driver resource ([code]MTLDevice[/code]).
	**/
	DRIVER_RESOURCE_LOGICAL_DEVICE();
	/**
		Physical device the specific logical device is based on ([code]rid[/code] parameter is ignored).
		- Vulkan: [code]VkPhysicalDevice[/code].
		- D3D12: [code]IDXGIAdapter[/code].
	**/
	DRIVER_RESOURCE_PHYSICAL_DEVICE();
	/**
		Top-most graphics API entry object ([code]rid[/code] parameter is ignored).
		- Vulkan: [code]VkInstance[/code].
	**/
	DRIVER_RESOURCE_TOPMOST_OBJECT();
	/**
		The main graphics-compute command queue ([code]rid[/code] parameter is ignored).
		- Vulkan: [code]VkQueue[/code].
		- D3D12: [code]ID3D12CommandQueue[/code].
		- Metal: [code]MTLCommandQueue[/code].
	**/
	DRIVER_RESOURCE_COMMAND_QUEUE();
	/**
		The specific family the main queue belongs to ([code]rid[/code] parameter is ignored).
		- Vulkan: The queue family index, a [code]uint32_t[/code].
	**/
	DRIVER_RESOURCE_QUEUE_FAMILY();
	/**
		- Vulkan: [code]VkImage[/code].
		- D3D12: [code]ID3D12Resource[/code].
	**/
	DRIVER_RESOURCE_TEXTURE();
	/**
		The view of an owned or shared texture.
		- Vulkan: [code]VkImageView[/code].
		- D3D12: [code]ID3D12Resource[/code].
	**/
	DRIVER_RESOURCE_TEXTURE_VIEW();
	/**
		The native id of the data format of the texture.
		- Vulkan: [code]VkFormat[/code].
		- D3D12: [code]DXGI_FORMAT[/code].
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
		- D3D12: [code]ID3D12Resource[/code].
	**/
	DRIVER_RESOURCE_BUFFER();
	/**
		- Vulkan: [code]VkPipeline[/code].
		- Metal: [code]MTLComputePipelineState[/code].
	**/
	DRIVER_RESOURCE_COMPUTE_PIPELINE();
	/**
		- Vulkan: [code]VkPipeline[/code].
		- Metal: [code]MTLRenderPipelineState[/code].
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