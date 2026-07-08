/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("BaseMaterial3D.DepthTest") #end @:is_bitfield(false) extern enum BaseMaterial3D_DepthTest {
	/**
		Depth test will discard the pixel if it is behind other pixels.
	**/
	DEPTH_TEST_DEFAULT();
	/**
		Depth test will discard the pixel if it is in front of other pixels. Useful for stencil effects.
	**/
	DEPTH_TEST_INVERTED();
}