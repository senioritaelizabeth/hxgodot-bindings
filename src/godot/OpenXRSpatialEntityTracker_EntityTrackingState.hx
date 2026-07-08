/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRSpatialEntityTracker.EntityTrackingState") #end @:is_bitfield(false) extern enum OpenXRSpatialEntityTracker_EntityTrackingState {
	/**
		This anchor has stopped tracking.
	**/
	ENTITY_TRACKING_STATE_STOPPED();
	/**
		Tracking is currently paused.
	**/
	ENTITY_TRACKING_STATE_PAUSED();
	/**
		This anchor is currently being tracked.
	**/
	ENTITY_TRACKING_STATE_TRACKING();
}