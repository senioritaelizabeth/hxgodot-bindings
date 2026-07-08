/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRSpatialAnchorCapability.PersistenceScope") #end @:is_bitfield(false) extern enum OpenXRSpatialAnchorCapability_PersistenceScope {
	/**
		Provides the application with read-only access (i.e. application cannot modify this scope) to spatial entities persisted and managed by the system. The application can use the UUID in the persistence component for this scope to correlate entities across spatial contexts and device reboots.
	**/
	PERSISTENCE_SCOPE_SYSTEM_MANAGED();
	/**
		Persistence operations and data access is limited to spatial anchors, on the same device, for the same user and same app (using [method persist_anchor] and [method unpersist_anchor] functions)
	**/
	PERSISTENCE_SCOPE_LOCAL_ANCHORS();
}