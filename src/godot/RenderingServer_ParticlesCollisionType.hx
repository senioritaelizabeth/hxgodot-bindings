/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingServer.ParticlesCollisionType") #end @:is_bitfield(false) extern enum RenderingServer_ParticlesCollisionType {
	/**
		Sphere attractor type for [GPUParticles3D] (see [GPUParticlesAttractorSphere3D]).
	**/
	PARTICLES_COLLISION_TYPE_SPHERE_ATTRACT();
	/**
		Box attractor type for [GPUParticles3D] (see [GPUParticlesAttractorBox3D]).
	**/
	PARTICLES_COLLISION_TYPE_BOX_ATTRACT();
	/**
		Vector field attractor type for [GPUParticles3D] (see [GPUParticlesAttractorVectorField3D]).
	**/
	PARTICLES_COLLISION_TYPE_VECTOR_FIELD_ATTRACT();
	/**
		Sphere collision type for [GPUParticles3D] (see [GPUParticlesCollisionSphere3D]).
	**/
	PARTICLES_COLLISION_TYPE_SPHERE_COLLIDE();
	/**
		Box collision type for [GPUParticles3D] (see [GPUParticlesCollisionBox3D]).
	**/
	PARTICLES_COLLISION_TYPE_BOX_COLLIDE();
	/**
		Signed distance field collision type for [GPUParticles3D] (see [GPUParticlesCollisionSDF3D]).
	**/
	PARTICLES_COLLISION_TYPE_SDF_COLLIDE();
	/**
		Heightfield collision type for [GPUParticles3D] (see [GPUParticlesCollisionHeightField3D]).
	**/
	PARTICLES_COLLISION_TYPE_HEIGHTFIELD_COLLIDE();
}