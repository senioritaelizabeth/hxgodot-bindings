/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("BaseMaterial3D.StencilMode") #end @:is_bitfield(false) extern enum BaseMaterial3D_StencilMode {
	/**
		Disables stencil operations.
	**/
	STENCIL_MODE_DISABLED();
	/**
		Stencil preset which applies an outline to the object.
		[b]Note:[/b] Requires a [member Material.next_pass] material which will be automatically applied. Any manual changes made to [member Material.next_pass] will be lost when the stencil properties are modified or the scene is reloaded. To safely apply a [member Material.next_pass] material on a material that uses stencil presets, use [member GeometryInstance3D.material_overlay] instead.
	**/
	STENCIL_MODE_OUTLINE();
	/**
		Stencil preset which shows a silhouette of the object behind walls.
		[b]Note:[/b] Requires a [member Material.next_pass] material which will be automatically applied. Any manual changes made to [member Material.next_pass] will be lost when the stencil properties are modified or the scene is reloaded. To safely apply a [member Material.next_pass] material on a material that uses stencil presets, use [member GeometryInstance3D.material_overlay] instead.
	**/
	STENCIL_MODE_XRAY();
	/**
		Enables stencil operations without a preset.
	**/
	STENCIL_MODE_CUSTOM();
}