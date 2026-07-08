/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingServer.ParticlesTransformAlign") #end @:is_bitfield(false) extern enum RenderingServer_ParticlesTransformAlign {
	/**
		Do not align particle transforms relative to the camera or velocity.
	**/
	PARTICLES_TRANSFORM_ALIGN_DISABLED();
	/**
		Align each particle's Z axis to face the camera.
	**/
	PARTICLES_TRANSFORM_ALIGN_Z_BILLBOARD();
	/**
		Align each particle's Y axis to the velocity vector.
	**/
	PARTICLES_TRANSFORM_ALIGN_Y_TO_VELOCITY();
	/**
		Align each particle's Z axis to face the camera and Y axis to the velocity vector.
	**/
	PARTICLES_TRANSFORM_ALIGN_Z_BILLBOARD_Y_TO_VELOCITY();
	/**
		Billboard each particles around a local axis.
	**/
	PARTICLES_TRANSFORM_ALIGN_LOCAL_BILLBOARD();
}