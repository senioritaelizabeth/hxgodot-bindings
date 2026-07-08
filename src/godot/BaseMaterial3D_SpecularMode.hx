/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("BaseMaterial3D.SpecularMode") #end @:is_bitfield(false) extern enum BaseMaterial3D_SpecularMode {
	/**
		Default specular blob.
		[b]Note:[/b] Forward+ uses multiscattering for more accurate reflections, although the impact of multiscattering is more noticeable on rough metallic surfaces than on smooth, non-metallic surfaces.
		[b]Note:[/b] Mobile and Compatibility don't perform multiscattering for performance reasons. Instead, they perform single scattering, which means rough metallic surfaces may look slightly darker than intended.
	**/
	SPECULAR_SCHLICK_GGX();
	/**
		Toon blob which changes size based on roughness.
	**/
	SPECULAR_TOON();
	/**
		No specular blob. This is slightly faster to render than other specular modes.
	**/
	SPECULAR_DISABLED();
}