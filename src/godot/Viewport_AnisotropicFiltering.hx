/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Viewport.AnisotropicFiltering") #end @:is_bitfield(false) extern enum Viewport_AnisotropicFiltering {
	/**
		Anisotropic filtering is disabled.
	**/
	ANISOTROPY_DISABLED();
	/**
		Use 2× anisotropic filtering.
	**/
	ANISOTROPY_2X();
	/**
		Use 4× anisotropic filtering. This is the default value.
	**/
	ANISOTROPY_4X();
	/**
		Use 8× anisotropic filtering.
	**/
	ANISOTROPY_8X();
	/**
		Use 16× anisotropic filtering.
	**/
	ANISOTROPY_16X();
	/**
		Represents the size of the [enum AnisotropicFiltering] enum.
	**/
	ANISOTROPY_MAX();
}