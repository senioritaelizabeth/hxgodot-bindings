/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingServer.MultimeshPhysicsInterpolationQuality") #end @:is_bitfield(false) extern enum RenderingServer_MultimeshPhysicsInterpolationQuality {
	/**
		MultiMesh physics interpolation favors speed over quality.
	**/
	MULTIMESH_INTERP_QUALITY_FAST();
	/**
		MultiMesh physics interpolation favors quality over speed.
	**/
	MULTIMESH_INTERP_QUALITY_HIGH();
}