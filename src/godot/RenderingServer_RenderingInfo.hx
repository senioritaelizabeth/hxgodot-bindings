/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingServer.RenderingInfo") #end @:is_bitfield(false) extern enum RenderingServer_RenderingInfo {
	/**
		Number of objects rendered in the current 3D scene. This varies depending on camera position and rotation.
	**/
	RENDERING_INFO_TOTAL_OBJECTS_IN_FRAME();
	/**
		Number of points, lines, or triangles rendered in the current 3D scene. This varies depending on camera position and rotation.
	**/
	RENDERING_INFO_TOTAL_PRIMITIVES_IN_FRAME();
	/**
		Number of draw calls performed to render in the current 3D scene. This varies depending on camera position and rotation.
	**/
	RENDERING_INFO_TOTAL_DRAW_CALLS_IN_FRAME();
	/**
		Texture memory used (in bytes).
	**/
	RENDERING_INFO_TEXTURE_MEM_USED();
	/**
		Buffer memory used (in bytes). This includes vertex data, uniform buffers, and many miscellaneous buffer types used internally.
	**/
	RENDERING_INFO_BUFFER_MEM_USED();
	/**
		Video memory used (in bytes). When using the Forward+ or Mobile renderers, this is always greater than the sum of [constant RENDERING_INFO_TEXTURE_MEM_USED] and [constant RENDERING_INFO_BUFFER_MEM_USED], since there is miscellaneous data not accounted for by those two metrics. When using the Compatibility renderer, this is equal to the sum of [constant RENDERING_INFO_TEXTURE_MEM_USED] and [constant RENDERING_INFO_BUFFER_MEM_USED].
	**/
	RENDERING_INFO_VIDEO_MEM_USED();
	/**
		Number of pipeline compilations that were triggered by the 2D canvas renderer.
	**/
	RENDERING_INFO_PIPELINE_COMPILATIONS_CANVAS();
	/**
		Number of pipeline compilations that were triggered by loading meshes. These compilations will show up as longer loading times the first time a user runs the game and the pipeline is required.
	**/
	RENDERING_INFO_PIPELINE_COMPILATIONS_MESH();
	/**
		Number of pipeline compilations that were triggered by building the surface cache before rendering the scene. These compilations will show up as a stutter when loading an scene the first time a user runs the game and the pipeline is required.
	**/
	RENDERING_INFO_PIPELINE_COMPILATIONS_SURFACE();
	/**
		Number of pipeline compilations that were triggered while drawing the scene. These compilations will show up as stutters during gameplay the first time a user runs the game and the pipeline is required.
	**/
	RENDERING_INFO_PIPELINE_COMPILATIONS_DRAW();
	/**
		Number of pipeline compilations that were triggered to optimize the current scene. These compilations are done in the background and should not cause any stutters whatsoever.
	**/
	RENDERING_INFO_PIPELINE_COMPILATIONS_SPECIALIZATION();
}