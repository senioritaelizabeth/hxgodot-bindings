/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("KeyModifierMask") #end @:is_bitfield(true) extern enum KeyModifierMask {
	/**
		Bit mask with all bits enabled except for modifier keys. Apply it to remove modifiers.
		[codeblock]
		var keycode = KEY_A | KEY_MASK_SHIFT
		keycode = keycode & KEY_CODE_MASK
		print(keycode) # KEY_A
		[/codeblock]
	**/
	KEY_CODE_MASK();
	/**
		Bit mask with all modifier bits enabled. Apply it to isolate modifiers.
		[codeblock]
		var keycode = KEY_A | KEY_MASK_SHIFT
		keycode = keycode & KEY_MODIFIER_MASK
		print(keycode) # KEY_MASK_SHIFT
		[/codeblock]
	**/
	KEY_MODIFIER_MASK();
	/**
		Automatically remapped to [constant KEY_META] on macOS and [constant KEY_CTRL] on other platforms, this mask is never set in the actual events, and should be used for key mapping only.
	**/
	KEY_MASK_CMD_OR_CTRL();
	/**
		Shift key mask.
	**/
	KEY_MASK_SHIFT();
	/**
		Alt or Option (on macOS) key mask.
	**/
	KEY_MASK_ALT();
	/**
		Command (on macOS) or Meta/Windows key mask.
	**/
	KEY_MASK_META();
	/**
		Control key mask.
	**/
	KEY_MASK_CTRL();
	/**
		Keypad key mask.
	**/
	KEY_MASK_KPAD();
	/**
		Group Switch key mask.
	**/
	KEY_MASK_GROUP_SWITCH();
}