/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Viewport.DebugDraw") #end @:is_bitfield(false) extern enum Viewport_DebugDraw {
	/**
		Objects are displayed normally.
	**/
	DEBUG_DRAW_DISABLED();
	/**
		Objects are displayed without light information.
	**/
	DEBUG_DRAW_UNSHADED();
	/**
		Objects are displayed without textures and only with lighting information.
	**/
	DEBUG_DRAW_LIGHTING();
	/**
		Objects are displayed semi-transparent with additive blending so you can see where they are drawing over top of one another. A higher overdraw means you are wasting performance on drawing pixels that are being hidden behind others.
	**/
	DEBUG_DRAW_OVERDRAW();
	/**
		Objects are displayed as wireframe models.
		[b]Note:[/b] [method RenderingServer.set_debug_generate_wireframes] must be called before loading any meshes for wireframes to be visible when using the Compatibility renderer.
	**/
	DEBUG_DRAW_WIREFRAME();
	/**
		Objects are displayed without lighting information and their textures replaced by normal mapping.
	**/
	DEBUG_DRAW_NORMAL_BUFFER();
	/**
		Objects are displayed with only the albedo value from [VoxelGI]s.
	**/
	DEBUG_DRAW_VOXEL_GI_ALBEDO();
	/**
		Objects are displayed with only the lighting value from [VoxelGI]s.
	**/
	DEBUG_DRAW_VOXEL_GI_LIGHTING();
	/**
		Objects are displayed with only the emission color from [VoxelGI]s.
	**/
	DEBUG_DRAW_VOXEL_GI_EMISSION();
	/**
		Draws the shadow atlas that stores shadows from [OmniLight3D]s and [SpotLight3D]s in the upper left quadrant of the [Viewport].
	**/
	DEBUG_DRAW_SHADOW_ATLAS();
	/**
		Draws the shadow atlas that stores shadows from [DirectionalLight3D]s in the upper left quadrant of the [Viewport].
	**/
	DEBUG_DRAW_DIRECTIONAL_SHADOW_ATLAS();
	/**
		Draws the scene luminance buffer (if available) in the upper left quadrant of the [Viewport].
	**/
	DEBUG_DRAW_SCENE_LUMINANCE();
	/**
		Draws the screen-space ambient occlusion texture instead of the scene so that you can clearly see how it is affecting objects. In order for this display mode to work, you must have [member Environment.ssao_enabled] set in your [WorldEnvironment].
	**/
	DEBUG_DRAW_SSAO();
	/**
		Draws the screen-space indirect lighting texture instead of the scene so that you can clearly see how it is affecting objects. In order for this display mode to work, you must have [member Environment.ssil_enabled] set in your [WorldEnvironment].
	**/
	DEBUG_DRAW_SSIL();
	/**
		Colors each PSSM split for the [DirectionalLight3D]s in the scene a different color so you can see where the splits are. In order, they will be colored red, green, blue, and yellow.
	**/
	DEBUG_DRAW_PSSM_SPLITS();
	/**
		Draws the decal atlas used by [Decal]s and light projector textures in the upper left quadrant of the [Viewport].
	**/
	DEBUG_DRAW_DECAL_ATLAS();
	/**
		Draws the cascades used to render signed distance field global illumination (SDFGI).
		Does nothing if the current environment's [member Environment.sdfgi_enabled] is [code]false[/code] or SDFGI is not supported on the platform.
	**/
	DEBUG_DRAW_SDFGI();
	/**
		Draws the probes used for signed distance field global illumination (SDFGI).
		Does nothing if the current environment's [member Environment.sdfgi_enabled] is [code]false[/code] or SDFGI is not supported on the platform.
	**/
	DEBUG_DRAW_SDFGI_PROBES();
	/**
		Draws the buffer used for global illumination (GI).
	**/
	DEBUG_DRAW_GI_BUFFER();
	/**
		Draws all of the objects at their highest polycount, without low level of detail (LOD).
	**/
	DEBUG_DRAW_DISABLE_LOD();
	/**
		Draws the cluster used by [OmniLight3D] nodes to optimize light rendering.
	**/
	DEBUG_DRAW_CLUSTER_OMNI_LIGHTS();
	/**
		Draws the cluster used by [SpotLight3D] nodes to optimize light rendering.
	**/
	DEBUG_DRAW_CLUSTER_SPOT_LIGHTS();
	/**
		Draws the cluster used by [Decal] nodes to optimize decal rendering.
	**/
	DEBUG_DRAW_CLUSTER_DECALS();
	/**
		Draws the cluster used by [ReflectionProbe] nodes to optimize decal rendering.
	**/
	DEBUG_DRAW_CLUSTER_REFLECTION_PROBES();
	/**
		Draws the buffer used for occlusion culling.
	**/
	DEBUG_DRAW_OCCLUDERS();
	/**
		Draws vector lines over the viewport to indicate the movement of pixels between frames.
	**/
	DEBUG_DRAW_MOTION_VECTORS();
	/**
		Draws the internal resolution buffer of the scene before post-processing is applied.
	**/
	DEBUG_DRAW_INTERNAL_BUFFER();
}