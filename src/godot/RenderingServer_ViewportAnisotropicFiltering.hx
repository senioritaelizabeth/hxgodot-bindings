/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingServer.ViewportAnisotropicFiltering") #end @:is_bitfield(false) extern enum RenderingServer_ViewportAnisotropicFiltering {
	/**
		Anisotropic filtering is disabled.
	**/
	VIEWPORT_ANISOTROPY_DISABLED();
	/**
		Use 2× anisotropic filtering.
	**/
	VIEWPORT_ANISOTROPY_2X();
	/**
		Use 4× anisotropic filtering. This is the default value.
	**/
	VIEWPORT_ANISOTROPY_4X();
	/**
		Use 8× anisotropic filtering.
	**/
	VIEWPORT_ANISOTROPY_8X();
	/**
		Use 16× anisotropic filtering.
	**/
	VIEWPORT_ANISOTROPY_16X();
	/**
		Represents the size of the [enum ViewportAnisotropicFiltering] enum.
	**/
	VIEWPORT_ANISOTROPY_MAX();
}