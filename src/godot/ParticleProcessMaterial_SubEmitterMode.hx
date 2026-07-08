/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("ParticleProcessMaterial.SubEmitterMode") #end @:is_bitfield(false) extern enum ParticleProcessMaterial_SubEmitterMode {
	/**
		The subemitter is disabled.
	**/
	SUB_EMITTER_DISABLED();
	/**
		The submitter is emitted on the constant interval defined by [member sub_emitter_frequency].
	**/
	SUB_EMITTER_CONSTANT();
	/**
		The subemitter is emitted at the end of the particle's lifetime.
	**/
	SUB_EMITTER_AT_END();
	/**
		The subemitter is emitted when the particle collides.
	**/
	SUB_EMITTER_AT_COLLISION();
	/**
		The subemitter is emitted when the particle spawns.
	**/
	SUB_EMITTER_AT_START();
	/**
		Represents the size of the [enum SubEmitterMode] enum.
	**/
	SUB_EMITTER_MAX();
}