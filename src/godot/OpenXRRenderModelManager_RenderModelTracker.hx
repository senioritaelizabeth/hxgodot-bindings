/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRRenderModelManager.RenderModelTracker") #end @:is_bitfield(false) extern enum OpenXRRenderModelManager_RenderModelTracker {
	/**
		All active render models are shown regardless of what tracker they relate to.
	**/
	RENDER_MODEL_TRACKER_ANY();
	/**
		Only active render models are shown that are not related to any tracker we manage.
	**/
	RENDER_MODEL_TRACKER_NONE_SET();
	/**
		Only active render models are shown that are related to the left hand tracker.
	**/
	RENDER_MODEL_TRACKER_LEFT_HAND();
	/**
		Only active render models are shown that are related to the right hand tracker.
	**/
	RENDER_MODEL_TRACKER_RIGHT_HAND();
}