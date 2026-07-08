/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingServer.ParticlesTransformAlignCustomSrc") #end @:is_bitfield(false) extern enum RenderingServer_ParticlesTransformAlignCustomSrc {
	/**
		Do not read from CUSTOM when performing billboarding.
	**/
	PARTICLES_ALIGN_CHANNEL_FILTER_DISABLED();
	/**
		Read from [code]CUSTOM.x[/code] when performing billboarding and use it as an angle, in radians.
	**/
	PARTICLES_ALIGN_CHANNEL_FILTER_X();
	/**
		Read from [code]CUSTOM.y[/code] when performing billboarding and use it as an angle, in radians.
	**/
	PARTICLES_ALIGN_CHANNEL_FILTER_Y();
	/**
		Read from [code]CUSTOM.z[/code] when performing billboarding and use it as an angle, in radians.
	**/
	PARTICLES_ALIGN_CHANNEL_FILTER_Z();
	/**
		Read from [code]CUSTOM.w[/code] when performing billboarding and use it as an angle, in radians.
	**/
	PARTICLES_ALIGN_CHANNEL_FILTER_W();
}