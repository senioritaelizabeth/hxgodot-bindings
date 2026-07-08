/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingServer.CompositorEffectCallbackType") #end @:is_bitfield(false) extern enum RenderingServer_CompositorEffectCallbackType {
	/**
		The callback is called before our opaque rendering pass, but after depth prepass (if applicable).
	**/
	COMPOSITOR_EFFECT_CALLBACK_TYPE_PRE_OPAQUE();
	/**
		The callback is called after our opaque rendering pass, but before our sky is rendered.
	**/
	COMPOSITOR_EFFECT_CALLBACK_TYPE_POST_OPAQUE();
	/**
		The callback is called after our sky is rendered, but before our back buffers are created (and if enabled, before subsurface scattering and/or screen space reflections).
	**/
	COMPOSITOR_EFFECT_CALLBACK_TYPE_POST_SKY();
	/**
		The callback is called before our transparent rendering pass, but after our sky is rendered and we've created our back buffers.
	**/
	COMPOSITOR_EFFECT_CALLBACK_TYPE_PRE_TRANSPARENT();
	/**
		The callback is called after our transparent rendering pass, but before any built-in post-processing effects and output to our render target.
	**/
	COMPOSITOR_EFFECT_CALLBACK_TYPE_POST_TRANSPARENT();
	COMPOSITOR_EFFECT_CALLBACK_TYPE_ANY();
}