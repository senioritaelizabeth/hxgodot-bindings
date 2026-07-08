/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingServer.PipelineSource") #end @:is_bitfield(false) extern enum RenderingServer_PipelineSource {
	/**
		Pipeline compilation that was triggered by the 2D canvas renderer.
	**/
	PIPELINE_SOURCE_CANVAS();
	/**
		Pipeline compilation that was triggered by loading a mesh.
	**/
	PIPELINE_SOURCE_MESH();
	/**
		Pipeline compilation that was triggered by building the surface cache before rendering the scene.
	**/
	PIPELINE_SOURCE_SURFACE();
	/**
		Pipeline compilation that was triggered while drawing the scene.
	**/
	PIPELINE_SOURCE_DRAW();
	/**
		Pipeline compilation that was triggered to optimize the current scene.
	**/
	PIPELINE_SOURCE_SPECIALIZATION();
	/**
		Represents the size of the [enum PipelineSource] enum.
	**/
	PIPELINE_SOURCE_MAX();
}