/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("CanvasItem.ClipChildrenMode") #end @:is_bitfield(false) extern enum CanvasItem_ClipChildrenMode {
	/**
		Children are drawn over this node and are not clipped.
	**/
	CLIP_CHILDREN_DISABLED();
	/**
		This node is used as a mask and is [b]not[/b] drawn. The mask is based on this node's alpha channel: Opaque pixels are kept, transparent pixels are discarded, and semi-transparent pixels are blended in according to their opacity. Children are clipped to this node's drawn area.
	**/
	CLIP_CHILDREN_ONLY();
	/**
		This node is used as a mask and is also drawn. The mask is based on this node's alpha channel: Opaque pixels are kept, transparent pixels are discarded, and semi-transparent pixels are blended in according to their opacity. Children are clipped to the parent's drawn area.
	**/
	CLIP_CHILDREN_AND_DRAW();
	/**
		Represents the size of the [enum ClipChildrenMode] enum.
	**/
	CLIP_CHILDREN_MAX();
}