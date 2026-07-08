/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRCompositionLayer.Wrap") #end @:is_bitfield(false) extern enum OpenXRCompositionLayer_Wrap {
	/**
		Clamp the texture to its specified border color.
	**/
	WRAP_CLAMP_TO_BORDER();
	/**
		Clamp the texture to its edge color.
	**/
	WRAP_CLAMP_TO_EDGE();
	/**
		Repeat the texture infinitely.
	**/
	WRAP_REPEAT();
	/**
		Repeat the texture infinitely, mirroring it on each repeat.
	**/
	WRAP_MIRRORED_REPEAT();
	/**
		Mirror the texture once and then clamp the texture to its edge color.
		[b]Note:[/b] This wrap mode is not available in the Compatibility renderer.
	**/
	WRAP_MIRROR_CLAMP_TO_EDGE();
}