/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OS.RenderingDriver") #end @:is_bitfield(false) extern enum OS_RenderingDriver {
	/**
		The Vulkan rendering driver. It requires Vulkan 1.0 support and automatically uses features from Vulkan 1.1, 1.2, and 1.3 if available.
	**/
	RENDERING_DRIVER_VULKAN();
	/**
		The OpenGL 3 rendering driver. It uses OpenGL 3.3 Core Profile on desktop platforms, OpenGL ES 3.0 on mobile devices, and WebGL 2.0 on Web.
	**/
	RENDERING_DRIVER_OPENGL3();
	/**
		The Direct3D 12 rendering driver. It requires the 12_0 feature level and Shader Model 6.0 support.
	**/
	RENDERING_DRIVER_D3D12();
	/**
		The Metal rendering driver.
	**/
	RENDERING_DRIVER_METAL();
}