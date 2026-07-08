/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("BaseMaterial3D.StencilFlags") #end @:is_bitfield(false) extern enum BaseMaterial3D_StencilFlags {
	/**
		The material will only be rendered where it passes a stencil comparison with existing stencil buffer values.
	**/
	STENCIL_FLAG_READ();
	/**
		The material will write the reference value to the stencil buffer where it passes the depth test.
	**/
	STENCIL_FLAG_WRITE();
	/**
		The material will write the reference value to the stencil buffer where it fails the depth test.
	**/
	STENCIL_FLAG_WRITE_DEPTH_FAIL();
}