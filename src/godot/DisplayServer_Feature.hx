/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("DisplayServer.Feature") #end @:is_bitfield(false) extern enum DisplayServer_Feature {
	/**
		Display server supports global menu. This allows the application to display its menu items in the operating system's top bar. [b]macOS[/b]
	**/
	FEATURE_GLOBAL_MENU();
	/**
		Display server supports multiple windows that can be moved outside of the main window. [b]Windows, macOS, Linux (X11)[/b]
	**/
	FEATURE_SUBWINDOWS();
	/**
		Display server supports touchscreen input. [b]Windows, Linux (X11/Wayland), Android, iOS, Web[/b]
	**/
	FEATURE_TOUCHSCREEN();
	/**
		Display server supports mouse input. [b]Windows, macOS, Linux (X11/Wayland), Android, Web[/b]
	**/
	FEATURE_MOUSE();
	/**
		Display server supports warping mouse coordinates to keep the mouse cursor constrained within an area, but looping when one of the edges is reached. [b]Windows, macOS, Linux (X11/Wayland)[/b]
	**/
	FEATURE_MOUSE_WARP();
	/**
		Display server supports setting and getting clipboard data. See also [constant FEATURE_CLIPBOARD_PRIMARY]. [b]Windows, macOS, Linux (X11/Wayland), Android, iOS, Web[/b]
	**/
	FEATURE_CLIPBOARD();
	/**
		Display server supports popping up a virtual keyboard when requested to input text without a physical keyboard. [b]Android, iOS, Web[/b]
	**/
	FEATURE_VIRTUAL_KEYBOARD();
	/**
		Display server supports setting the mouse cursor shape to be different from the default. [b]Windows, macOS, Linux (X11/Wayland), Android, Web[/b]
	**/
	FEATURE_CURSOR_SHAPE();
	/**
		Display server supports setting the mouse cursor shape to a custom image. [b]Windows, macOS, Linux (X11/Wayland), Web[/b]
	**/
	FEATURE_CUSTOM_CURSOR_SHAPE();
	/**
		Display server supports spawning text dialogs using the operating system's native look-and-feel. See [method dialog_show]. [b]Windows, macOS[/b]
	**/
	FEATURE_NATIVE_DIALOG();
	/**
		Display server supports [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url], which is commonly used for inputting Chinese/Japanese/Korean text. This is handled by the operating system, rather than by Godot. [b]Windows, macOS, Linux (X11)[/b]
	**/
	FEATURE_IME();
	/**
		Display server supports windows can use per-pixel transparency to make windows behind them partially or fully visible. [b]Windows, macOS, Linux (X11/Wayland), Android[/b]
	**/
	FEATURE_WINDOW_TRANSPARENCY();
	/**
		Display server supports querying the operating system's display scale factor. This allows automatically detecting the hiDPI display [i]reliably[/i], instead of guessing based on the screen resolution and the display's reported DPI (which might be unreliable due to broken monitor EDID). [b]Windows, Linux (Wayland), macOS[/b]
	**/
	FEATURE_HIDPI();
	/**
		Display server supports changing the window icon (usually displayed in the top-left corner). [b]Windows, macOS, Linux (X11/Wayland)[/b]
		[b]Note:[/b] Use on Wayland requires the compositor to implement the [url=https://wayland.app/protocols/xdg-toplevel-icon-v1#xdg_toplevel_icon_v1]xdg_toplevel_icon_v1[/url] protocol, which not all compositors do. See [url=https://wayland.app/protocols/xdg-toplevel-icon-v1#compositor-support]xdg_toplevel_icon_v1#compositor-support[/url] for more information on individual compositor support.
	**/
	FEATURE_ICON();
	/**
		Display server supports changing the window icon (usually displayed in the top-left corner). [b]Windows, macOS[/b]
	**/
	FEATURE_NATIVE_ICON();
	/**
		Display server supports changing the screen orientation. [b]Android, iOS[/b]
	**/
	FEATURE_ORIENTATION();
	/**
		Display server supports V-Sync status can be changed from the default (which is forced to be enabled platforms not supporting this feature). [b]Windows, macOS, Linux (X11/Wayland)[/b]
	**/
	FEATURE_SWAP_BUFFERS();
	/**
		Display server supports Primary clipboard can be used. This is a different clipboard from [constant FEATURE_CLIPBOARD]. [b]Linux (X11/Wayland)[/b]
	**/
	FEATURE_CLIPBOARD_PRIMARY();
	/**
		Display server supports text-to-speech. See [code]tts_*[/code] methods. [b]Windows, macOS, Linux (X11/Wayland), Android, iOS, Web[/b]
	**/
	FEATURE_TEXT_TO_SPEECH();
	/**
		Display server supports expanding window content to the title. See [constant WINDOW_FLAG_EXTEND_TO_TITLE]. [b]macOS[/b]
	**/
	FEATURE_EXTEND_TO_TITLE();
	/**
		Display server supports reading screen pixels. See [method screen_get_pixel].
	**/
	FEATURE_SCREEN_CAPTURE();
	/**
		Display server supports application status indicators.
	**/
	FEATURE_STATUS_INDICATOR();
	/**
		Display server supports native help system search callbacks. See [method help_set_search_callbacks].
	**/
	FEATURE_NATIVE_HELP();
	/**
		Display server supports spawning text input dialogs using the operating system's native look-and-feel. See [method dialog_input_text]. [b]Windows, macOS[/b]
	**/
	FEATURE_NATIVE_DIALOG_INPUT();
	/**
		Display server supports spawning dialogs for selecting files or directories using the operating system's native look-and-feel. See [method file_dialog_show]. [b]Windows, macOS, Linux (X11/Wayland), Android[/b]
	**/
	FEATURE_NATIVE_DIALOG_FILE();
	/**
		The display server supports all features of [constant FEATURE_NATIVE_DIALOG_FILE], with the added functionality of Options and native dialog file access to [code]res://[/code] and [code]user://[/code] paths. See [method file_dialog_show] and [method file_dialog_with_options_show]. [b]Windows, macOS, Linux (X11/Wayland)[/b]
	**/
	FEATURE_NATIVE_DIALOG_FILE_EXTRA();
	/**
		The display server supports initiating window drag and resize operations on demand. See [method window_start_drag] and [method window_start_resize].
	**/
	FEATURE_WINDOW_DRAG();
	/**
		Display server supports [constant WINDOW_FLAG_EXCLUDE_FROM_CAPTURE] window flag. [b]Windows, macOS[/b]
	**/
	FEATURE_SCREEN_EXCLUDE_FROM_CAPTURE();
	/**
		Display server supports embedding a window from another process. [b]Windows, Linux (X11), macOS[/b]
	**/
	FEATURE_WINDOW_EMBEDDING();
	/**
		Native file selection dialog supports MIME types as filters.
	**/
	FEATURE_NATIVE_DIALOG_FILE_MIME();
	/**
		Display server supports system emoji and symbol picker. [b]Windows, macOS[/b]
	**/
	FEATURE_EMOJI_AND_SYMBOL_PICKER();
	/**
		Display server supports native color picker. [b]Linux (X11/Wayland)[/b]
	**/
	FEATURE_NATIVE_COLOR_PICKER();
	/**
		Display server automatically fits popups according to the screen boundaries. Window nodes should not attempt to do that themselves.
	**/
	FEATURE_SELF_FITTING_WINDOWS();
	/**
		Display server supports interaction with screen reader or Braille display. [b]Linux (X11/Wayland), macOS, Windows[/b]
	**/
	FEATURE_ACCESSIBILITY_SCREEN_READER();
	/**
		Display server supports HDR output. [b]Linux (Wayland), macOS, iOS, visionOS, Windows[/b]
	**/
	FEATURE_HDR_OUTPUT();
	/**
		Display server supports putting the application in picture-in-picture mode. [b]Android[/b]
	**/
	FEATURE_PIP_MODE();
}