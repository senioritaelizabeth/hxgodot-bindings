/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("RenderingDevice.BreadcrumbMarker") #end @:is_bitfield(false) extern enum RenderingDevice_BreadcrumbMarker {
	/**
		No breadcrumb marker will be added.
	**/
	NONE();
	/**
		During a GPU crash in dev or debug mode, Godot's error message will include [code]"REFLECTION_PROBES"[/code] for added context as to when the crash occurred.
	**/
	REFLECTION_PROBES();
	/**
		During a GPU crash in dev or debug mode, Godot's error message will include [code]"SKY_PASS"[/code] for added context as to when the crash occurred.
	**/
	SKY_PASS();
	/**
		During a GPU crash in dev or debug mode, Godot's error message will include [code]"LIGHTMAPPER_PASS"[/code] for added context as to when the crash occurred.
	**/
	LIGHTMAPPER_PASS();
	/**
		During a GPU crash in dev or debug mode, Godot's error message will include [code]"SHADOW_PASS_DIRECTIONAL"[/code] for added context as to when the crash occurred.
	**/
	SHADOW_PASS_DIRECTIONAL();
	/**
		During a GPU crash in dev or debug mode, Godot's error message will include [code]"SHADOW_PASS_CUBE"[/code] for added context as to when the crash occurred.
	**/
	SHADOW_PASS_CUBE();
	/**
		During a GPU crash in dev or debug mode, Godot's error message will include [code]"OPAQUE_PASS"[/code] for added context as to when the crash occurred.
	**/
	OPAQUE_PASS();
	/**
		During a GPU crash in dev or debug mode, Godot's error message will include [code]"ALPHA_PASS"[/code] for added context as to when the crash occurred.
	**/
	ALPHA_PASS();
	/**
		During a GPU crash in dev or debug mode, Godot's error message will include [code]"TRANSPARENT_PASS"[/code] for added context as to when the crash occurred.
	**/
	TRANSPARENT_PASS();
	/**
		During a GPU crash in dev or debug mode, Godot's error message will include [code]"POST_PROCESSING_PASS"[/code] for added context as to when the crash occurred.
	**/
	POST_PROCESSING_PASS();
	/**
		During a GPU crash in dev or debug mode, Godot's error message will include [code]"BLIT_PASS"[/code] for added context as to when the crash occurred.
	**/
	BLIT_PASS();
	/**
		During a GPU crash in dev or debug mode, Godot's error message will include [code]"UI_PASS"[/code] for added context as to when the crash occurred.
	**/
	UI_PASS();
	/**
		During a GPU crash in dev or debug mode, Godot's error message will include [code]"DEBUG_PASS"[/code] for added context as to when the crash occurred.
	**/
	DEBUG_PASS();
}