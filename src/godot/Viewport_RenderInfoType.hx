/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Viewport.RenderInfoType") #end @:is_bitfield(false) extern enum Viewport_RenderInfoType {
	/**
		Visible render pass (excluding shadows).
	**/
	RENDER_INFO_TYPE_VISIBLE();
	/**
		Shadow render pass. Objects will be rendered several times depending on the number of amounts of lights with shadows and the number of directional shadow splits.
	**/
	RENDER_INFO_TYPE_SHADOW();
	/**
		Canvas item rendering. This includes all 2D rendering.
	**/
	RENDER_INFO_TYPE_CANVAS();
	/**
		Represents the size of the [enum RenderInfoType] enum.
	**/
	RENDER_INFO_TYPE_MAX();
}