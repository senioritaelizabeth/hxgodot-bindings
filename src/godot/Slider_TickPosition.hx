/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Slider.TickPosition") #end @:is_bitfield(false) extern enum Slider_TickPosition {
	/**
		Places the ticks at the bottom of the [HSlider], or right of the [VSlider].
	**/
	TICK_POSITION_BOTTOM_RIGHT();
	/**
		Places the ticks at the top of the [HSlider], or left of the [VSlider].
	**/
	TICK_POSITION_TOP_LEFT();
	/**
		Places the ticks at the both sides of the slider.
	**/
	TICK_POSITION_BOTH();
	/**
		Places the ticks at the center of the slider.
	**/
	TICK_POSITION_CENTER();
}