/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRAPIExtension.OpenXRAlphaBlendModeSupport") #end @:is_bitfield(false) extern enum OpenXRAPIExtension_OpenXRAlphaBlendModeSupport {
	/**
		Means that [constant XRInterface.XR_ENV_BLEND_MODE_ALPHA_BLEND] isn't supported at all.
	**/
	OPENXR_ALPHA_BLEND_MODE_SUPPORT_NONE();
	/**
		Means that [constant XRInterface.XR_ENV_BLEND_MODE_ALPHA_BLEND] is really supported.
	**/
	OPENXR_ALPHA_BLEND_MODE_SUPPORT_REAL();
	/**
		Means that [constant XRInterface.XR_ENV_BLEND_MODE_ALPHA_BLEND] is emulated.
	**/
	OPENXR_ALPHA_BLEND_MODE_SUPPORT_EMULATING();
}