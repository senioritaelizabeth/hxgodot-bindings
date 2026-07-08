/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("KeyLocation") #end @:is_bitfield(false) extern enum KeyLocation {
	/**
		Used for keys which only appear once, or when a comparison doesn't need to differentiate the [code]LEFT[/code] and [code]RIGHT[/code] versions.
		For example, when using [method InputEvent.is_match], an event which has [constant KEY_LOCATION_UNSPECIFIED] will match any [enum KeyLocation] on the passed event.
	**/
	KEY_LOCATION_UNSPECIFIED();
	/**
		A key which is to the left of its twin.
	**/
	KEY_LOCATION_LEFT();
	/**
		A key which is to the right of its twin.
	**/
	KEY_LOCATION_RIGHT();
}