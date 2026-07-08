/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingServer.EnvironmentGlowBlendMode") #end @:is_bitfield(false) extern enum RenderingServer_EnvironmentGlowBlendMode {
	/**
		Adds the glow effect to the scene.
	**/
	ENV_GLOW_BLEND_MODE_ADDITIVE();
	/**
		Adds the glow effect to the scene after modifying the glow influence based on the scene value; dark values will be highly influenced by glow and bright values will not be influenced by glow. This approach avoids bright values becoming overly bright from the glow effect. [member Environment.tonemap_white] is used to determine the maximum scene value where the glow should have no influence. When [member Environment.tonemap_mode] is set to [constant Environment.TONE_MAPPER_LINEAR] and [member Viewport.use_hdr_2d] is [code]true[/code], the parent window's [method Window.get_output_max_linear_value] will be used as the maximum scene value.
	**/
	ENV_GLOW_BLEND_MODE_SCREEN();
	/**
		Adds the glow effect to the tonemapped image after modifying the glow influence based on the image value; dark values and bright values will not be influenced by glow and mid-range values will be highly influenced by glow. This approach avoids bright values becoming overly bright from the glow effect. The glow will have the largest influence on image values of [code]0.25[/code] and will have no influence when applied to image values greater than [code]1.0[/code].
		[b]Note:[/b] This blend mode does not support HDR output because expects a maximum output value of [code]1.0[/code]. It is recommended to use a different blend mode when rendering to an HDR screen.
	**/
	ENV_GLOW_BLEND_MODE_SOFTLIGHT();
	/**
		Replaces all pixels' color by the glow effect. This can be used to simulate a full-screen blur effect by tweaking the glow parameters to match the original image's brightness or to preview glow configuration in the editor.
	**/
	ENV_GLOW_BLEND_MODE_REPLACE();
	/**
		Mixes the glow image with the scene image. Best used with [member Environment.glow_bloom] to avoid darkening the scene.
	**/
	ENV_GLOW_BLEND_MODE_MIX();
}