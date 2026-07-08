/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("CanvasItem.OversamplingWithScale") #end @:is_bitfield(false) extern enum CanvasItem_OversamplingWithScale {
	/**
		The [CanvasItem] will inherit the oversampling mode from its parent.
	**/
	OVERSAMPLING_WITH_SCALE_PARENT_NODE();
	/**
		The oversampling is not affected by [CanvasItem] scale, and is equal to the [Viewport] oversampling.
	**/
	OVERSAMPLING_WITH_SCALE_DISABLED();
	/**
		The oversampling is a product of [CanvasItem] scale and [Viewport] oversampling.
	**/
	OVERSAMPLING_WITH_SCALE_ENABLED();
	/**
		Represents the size of the [enum OversamplingWithScale] enum.
	**/
	OVERSAMPLING_WITH_SCALE_MAX();
}