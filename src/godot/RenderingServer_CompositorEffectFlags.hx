/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingServer.CompositorEffectFlags") #end @:is_bitfield(false) extern enum RenderingServer_CompositorEffectFlags {
	/**
		The rendering effect requires the color buffer to be resolved if MSAA is enabled.
	**/
	COMPOSITOR_EFFECT_FLAG_ACCESS_RESOLVED_COLOR();
	/**
		The rendering effect requires the depth buffer to be resolved if MSAA is enabled.
	**/
	COMPOSITOR_EFFECT_FLAG_ACCESS_RESOLVED_DEPTH();
	/**
		The rendering effect requires motion vectors to be produced.
	**/
	COMPOSITOR_EFFECT_FLAG_NEEDS_MOTION_VECTORS();
	/**
		The rendering effect requires normals and roughness g-buffer to be produced (Forward+ only).
	**/
	COMPOSITOR_EFFECT_FLAG_NEEDS_ROUGHNESS();
	/**
		The rendering effect requires specular data to be separated out (Forward+ only).
	**/
	COMPOSITOR_EFFECT_FLAG_NEEDS_SEPARATE_SPECULAR();
}