/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OS.StdHandleType") #end @:is_bitfield(false) extern enum OS_StdHandleType {
	/**
		Standard I/O device is invalid. No data can be received from or sent to these standard I/O devices.
	**/
	STD_HANDLE_INVALID();
	/**
		Standard I/O device is a console. This typically occurs when Godot is run from a terminal with no redirection. This is also used for all standard I/O devices when running Godot from the editor, at least on desktop platforms.
	**/
	STD_HANDLE_CONSOLE();
	/**
		Standard I/O device is a regular file. This typically occurs with redirection from a terminal, e.g. [code]godot > stdout.txt[/code], [code]godot < stdin.txt[/code] or [code]godot > stdout_stderr.txt 2>&1[/code].
	**/
	STD_HANDLE_FILE();
	/**
		Standard I/O device is a FIFO/pipe. This typically occurs with pipe usage from a terminal, e.g. [code]echo "Hello" | godot[/code].
	**/
	STD_HANDLE_PIPE();
	/**
		Standard I/O device type is unknown.
	**/
	STD_HANDLE_UNKNOWN();
}