/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("BaseMaterial3D.StencilCompare") #end @:is_bitfield(false) extern enum BaseMaterial3D_StencilCompare {
	/**
		Always passes the stencil test.
	**/
	STENCIL_COMPARE_ALWAYS();
	/**
		Passes the stencil test when the reference value is less than the existing stencil value.
	**/
	STENCIL_COMPARE_LESS();
	/**
		Passes the stencil test when the reference value is equal to the existing stencil value.
	**/
	STENCIL_COMPARE_EQUAL();
	/**
		Passes the stencil test when the reference value is less than or equal to the existing stencil value.
	**/
	STENCIL_COMPARE_LESS_OR_EQUAL();
	/**
		Passes the stencil test when the reference value is greater than the existing stencil value.
	**/
	STENCIL_COMPARE_GREATER();
	/**
		Passes the stencil test when the reference value is not equal to the existing stencil value.
	**/
	STENCIL_COMPARE_NOT_EQUAL();
	/**
		Passes the stencil test when the reference value is greater than or equal to the existing stencil value.
	**/
	STENCIL_COMPARE_GREATER_OR_EQUAL();
}