/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Window.Flags") #end @:is_bitfield(false) extern enum Window_Flags {
	/**
		The window can't be resized by dragging its resize grip. It's still possible to resize the window using [member size]. This flag is ignored for full screen windows. Set with [member unresizable].
		[b]Note:[/b] This flag is implemented on Linux (X11), macOS, Windows, and embedded windows.
	**/
	FLAG_RESIZE_DISABLED();
	/**
		The window do not have native title bar and other decorations. This flag is ignored for full-screen windows. Set with [member borderless].
		[b]Note:[/b] This flag is implemented on Linux (X11/Wayland), macOS, Windows, and embedded windows.
	**/
	FLAG_BORDERLESS();
	/**
		The window is floating on top of all other windows. This flag is ignored for full-screen windows. Set with [member always_on_top].
		[b]Note:[/b] This flag is implemented on Linux (X11), macOS, Windows, and embedded windows.
	**/
	FLAG_ALWAYS_ON_TOP();
	/**
		The window background can be transparent. Set with [member transparent].
		[b]Note:[/b] This flag has no effect if either [member ProjectSettings.display/window/per_pixel_transparency/allowed], or the window's [member Viewport.transparent_bg] is set to [code]false[/code].
		[b]Note:[/b] Transparency support is implemented on Linux (X11/Wayland), macOS, Windows, and embedded windows.
	**/
	FLAG_TRANSPARENT();
	/**
		The window can't be focused. No-focus window will ignore all input, except mouse clicks. Set with [member unfocusable].
		[b]Note:[/b] This flag is implemented on Linux (X11), macOS, Windows, and embedded windows.
	**/
	FLAG_NO_FOCUS();
	/**
		Window is part of menu or [OptionButton] dropdown. This flag can't be changed when the window is visible. An active popup window will exclusively receive all input, without stealing focus from its parent. Popup windows are automatically closed when uses click outside it, or when an application is switched. Popup window must have transient parent set (see [member transient]).
		[b]Note:[/b] This flag is implemented on Linux (X11/Wayland), macOS, Windows, and embedded [Popup] windows.
	**/
	FLAG_POPUP();
	/**
		Window content is expanded to the full size of the window. Unlike borderless window, the frame is left intact and can be used to resize the window, title bar is transparent, but have minimize/maximize/close buttons. Set with [member extend_to_title].
		[b]Note:[/b] This flag has no effect in embedded windows.
		[b]Note:[/b] This flag is implemented only on macOS.
	**/
	FLAG_EXTEND_TO_TITLE();
	/**
		All mouse events are passed to the underlying window of the same application.
		[b]Note:[/b] This flag has no effect in embedded windows.
		[b]Note:[/b] This flag is implemented on Linux (X11), macOS, Windows.
	**/
	FLAG_MOUSE_PASSTHROUGH();
	/**
		Window style is overridden, forcing sharp corners.
		[b]Note:[/b] This flag has no effect in embedded windows.
		[b]Note:[/b] This flag is implemented only on Windows (11).
	**/
	FLAG_SHARP_CORNERS();
	/**
		Windows is excluded from screenshots taken by [method DisplayServer.screen_get_image], [method DisplayServer.screen_get_image_rect], and [method DisplayServer.screen_get_pixel].
		[b]Note:[/b] This flag has no effect in embedded windows.
		[b]Note:[/b] This flag is implemented on macOS and Windows (10, 20H1).
		[b]Note:[/b] Setting this flag will prevent standard screenshot methods from capturing a window image, but does [b]NOT[/b] guarantee that other apps won't be able to capture an image. It should not be used as a DRM or security measure.
	**/
	FLAG_EXCLUDE_FROM_CAPTURE();
	/**
		Signals the window manager that this window is supposed to be an implementation-defined "popup" (usually a floating, borderless, untileable and immovable child window).
		[b]Note:[/b] This flag has no effect in embedded windows.
		[b]Note:[/b] This flag is implemented on Linux (Wayland).
	**/
	FLAG_POPUP_WM_HINT();
	/**
		Window minimize button is disabled.
		[b]Note:[/b] This flag has no effect in embedded windows.
		[b]Note:[/b] This flag is implemented on Linux (X11), macOS, and Windows.
	**/
	FLAG_MINIMIZE_DISABLED();
	/**
		Window maximize button is disabled.
		[b]Note:[/b] This flag has no effect in embedded windows.
		[b]Note:[/b] This flag is implemented on Linux (X11), macOS, and Windows.
	**/
	FLAG_MAXIMIZE_DISABLED();
	/**
		Max value of the [enum Flags].
	**/
	FLAG_MAX();
}