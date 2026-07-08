/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Control.LayoutDirection") #end @:is_bitfield(false) extern enum Control_LayoutDirection {
	/**
		Automatic layout direction, determined from the parent control layout direction.
	**/
	LAYOUT_DIRECTION_INHERITED();
	/**
		Automatic layout direction, determined from the current locale. Right-to-left layout direction is automatically used for languages that require it such as Arabic and Hebrew, but only if a valid translation file is loaded for the given language (unless said language is configured as a fallback in [member ProjectSettings.internationalization/locale/fallback]). For all other languages (or if no valid translation file is found by Godot), left-to-right layout direction is used. If using [TextServerFallback] ([member ProjectSettings.internationalization/rendering/text_driver]), left-to-right layout direction is always used regardless of the language. Right-to-left layout direction can also be forced using [member ProjectSettings.internationalization/rendering/force_right_to_left_layout_direction].
	**/
	LAYOUT_DIRECTION_APPLICATION_LOCALE();
	/**
		Left-to-right layout direction.
	**/
	LAYOUT_DIRECTION_LTR();
	/**
		Right-to-left layout direction.
	**/
	LAYOUT_DIRECTION_RTL();
	/**
		Automatic layout direction, determined from the system locale. Right-to-left layout direction is automatically used for languages that require it such as Arabic and Hebrew, but only if a valid translation file is loaded for the given language.. For all other languages (or if no valid translation file is found by Godot), left-to-right layout direction is used. If using [TextServerFallback] ([member ProjectSettings.internationalization/rendering/text_driver]), left-to-right layout direction is always used regardless of the language.
	**/
	LAYOUT_DIRECTION_SYSTEM_LOCALE();
	/**
		Represents the size of the [enum LayoutDirection] enum.
	**/
	LAYOUT_DIRECTION_MAX();
	LAYOUT_DIRECTION_LOCALE();
}