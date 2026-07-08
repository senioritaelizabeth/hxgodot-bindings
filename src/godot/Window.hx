/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A node that creates a window. The window can either be a native system window or embedded inside another [Window] (see [member Viewport.gui_embed_subwindows]).
	At runtime, [Window]s will not close automatically when requested. You need to handle it manually using the [signal close_requested] signal (this applies both to pressing the close button and clicking outside of a popup).
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class Window extends godot.Viewport {
	public function new();
	/**
		Emitted when [Window]'s visibility changes, right before [signal visibility_changed].
	**/
	public static var NOTIFICATION_VISIBILITY_CHANGED : Int;
	/**
		Sent when the node needs to refresh its theme items. This happens in one of the following cases:
		- The [member theme] property is changed on this node or any of its ancestors.
		- The [member theme_type_variation] property is changed on this node.
		- The node enters the scene tree.
		[b]Note:[/b] As an optimization, this notification won't be sent from changes that occur while this node is outside of the scene tree. Instead, all of the theme item updates can be applied at once when the node enters the scene tree.
	**/
	public static var NOTIFICATION_THEME_CHANGED : Int;
#if !use_properties
	/**
		Set's the window's current mode.
		[b]Note:[/b] Fullscreen mode is not exclusive full screen on Windows and Linux.
		[b]Note:[/b] This method only works with native windows, i.e. the main window and [Window]-derived nodes when [member Viewport.gui_embed_subwindows] is disabled in the main viewport.
	**/
	@:index(null)
	@:getter("get_mode")
	@:setter("set_mode")
	public var mode : Int;
#end
#if use_properties
	/**
		The window's title. If the [Window] is native, title styles set in [Theme] will have no effect.
	**/
	@:index(null)
	@:getter("get_title")
	@:setter("set_title")
	@:reassignOnSubfieldEdit(set_title_impl)
	public var title(get, set) : String;
#else

	/**
		The window's title. If the [Window] is native, title styles set in [Theme] will have no effect.
	**/
	@:index(null)
	@:getter("get_title")
	@:setter("set_title")
	public var title : String;
#end
#if !use_properties
	/**
		Specifies the initial type of position for the [Window].
	**/
	@:index(null)
	@:getter("get_initial_position")
	@:setter("set_initial_position")
	public var initial_position : Int;
#end
#if use_properties
	/**
		The window's position in pixels.
		If [member ProjectSettings.display/window/subwindows/embed_subwindows] is [code]false[/code], the position is in absolute screen coordinates. This typically applies to editor plugins. If the setting is [code]true[/code], the window's position is in the coordinates of its parent [Viewport].
		[b]Note:[/b] This property only works if [member initial_position] is set to [constant WINDOW_INITIAL_POSITION_ABSOLUTE].
	**/
	@:index(null)
	@:getter("get_position")
	@:setter("set_position")
	@:reassignOnSubfieldEdit(set_position_impl, x, y)
	public var position(get, set) : godot.Vector2i;
#else

	/**
		The window's position in pixels.
		If [member ProjectSettings.display/window/subwindows/embed_subwindows] is [code]false[/code], the position is in absolute screen coordinates. This typically applies to editor plugins. If the setting is [code]true[/code], the window's position is in the coordinates of its parent [Viewport].
		[b]Note:[/b] This property only works if [member initial_position] is set to [constant WINDOW_INITIAL_POSITION_ABSOLUTE].
	**/
	@:index(null)
	@:getter("get_position")
	@:setter("set_position")
	public var position : godot.Vector2i;
#end
#if use_properties
	/**
		The window's size in pixels. See also [member content_scale_size], which doesn't set the window's physical size but affects how scaling works relative to the current [member content_scale_mode].
	**/
	@:index(null)
	@:getter("get_size")
	@:setter("set_size")
	@:reassignOnSubfieldEdit(set_size_impl, x, y)
	public var size(get, set) : godot.Vector2i;
#else

	/**
		The window's size in pixels. See also [member content_scale_size], which doesn't set the window's physical size but affects how scaling works relative to the current [member content_scale_mode].
	**/
	@:index(null)
	@:getter("get_size")
	@:setter("set_size")
	public var size : godot.Vector2i;
#end
#if use_properties
	/**
		The screen the window is currently on.
	**/
	@:index(null)
	@:getter("get_current_screen")
	@:setter("set_current_screen")
	public var current_screen(get, set) : Int;
#else

	/**
		The screen the window is currently on.
	**/
	@:index(null)
	@:getter("get_current_screen")
	@:setter("set_current_screen")
	public var current_screen : Int;
#end
#if use_properties
	/**
		If set, defines the window's custom decoration area which will receive mouse input, even if normal input to the window is blocked (such as when it has an exclusive child opened). See also [signal nonclient_window_input].
	**/
	@:index(null)
	@:getter("get_nonclient_area")
	@:setter("set_nonclient_area")
	@:reassignOnSubfieldEdit(set_nonclient_area_impl)
	public var nonclient_area(get, set) : godot.Rect2i;
#else

	/**
		If set, defines the window's custom decoration area which will receive mouse input, even if normal input to the window is blocked (such as when it has an exclusive child opened). See also [signal nonclient_window_input].
	**/
	@:index(null)
	@:getter("get_nonclient_area")
	@:setter("set_nonclient_area")
	public var nonclient_area : godot.Rect2i;
#end
#if use_properties
	/**
		Sets a polygonal region of the window which accepts mouse events. Mouse events outside the region will be passed through.
		Passing an empty array will disable passthrough support (all mouse events will be intercepted by the window, which is the default behavior).
		[codeblocks]
		[gdscript]
		# Set region, using Path2D node.
		$Window.mouse_passthrough_polygon = $Path2D.curve.get_baked_points()
		
		# Set region, using Polygon2D node.
		$Window.mouse_passthrough_polygon = $Polygon2D.polygon
		
		# Reset region to default.
		$Window.mouse_passthrough_polygon = []
		[/gdscript]
		[csharp]
		// Set region, using Path2D node.
		GetNode<Window>("Window").MousePassthroughPolygon = GetNode<Path2D>("Path2D").Curve.GetBakedPoints();
		
		// Set region, using Polygon2D node.
		GetNode<Window>("Window").MousePassthroughPolygon = GetNode<Polygon2D>("Polygon2D").Polygon;
		
		// Reset region to default.
		GetNode<Window>("Window").MousePassthroughPolygon = [];
		[/csharp]
		[/codeblocks]
		[b]Note:[/b] This property is ignored if [member mouse_passthrough] is set to [code]true[/code].
		[b]Note:[/b] On Windows, the portion of a window that lies outside the region is not drawn, while on Linux (X11) and macOS it is.
		[b]Note:[/b] This property is implemented on Linux (X11), macOS and Windows.
	**/
	@:index(null)
	@:getter("get_mouse_passthrough_polygon")
	@:setter("set_mouse_passthrough_polygon")
	@:reassignOnSubfieldEdit(set_mouse_passthrough_polygon_impl)
	public var mouse_passthrough_polygon(get, set) : godot.PackedVector2Array;
#else

	/**
		Sets a polygonal region of the window which accepts mouse events. Mouse events outside the region will be passed through.
		Passing an empty array will disable passthrough support (all mouse events will be intercepted by the window, which is the default behavior).
		[codeblocks]
		[gdscript]
		# Set region, using Path2D node.
		$Window.mouse_passthrough_polygon = $Path2D.curve.get_baked_points()
		
		# Set region, using Polygon2D node.
		$Window.mouse_passthrough_polygon = $Polygon2D.polygon
		
		# Reset region to default.
		$Window.mouse_passthrough_polygon = []
		[/gdscript]
		[csharp]
		// Set region, using Path2D node.
		GetNode<Window>("Window").MousePassthroughPolygon = GetNode<Path2D>("Path2D").Curve.GetBakedPoints();
		
		// Set region, using Polygon2D node.
		GetNode<Window>("Window").MousePassthroughPolygon = GetNode<Polygon2D>("Polygon2D").Polygon;
		
		// Reset region to default.
		GetNode<Window>("Window").MousePassthroughPolygon = [];
		[/csharp]
		[/codeblocks]
		[b]Note:[/b] This property is ignored if [member mouse_passthrough] is set to [code]true[/code].
		[b]Note:[/b] On Windows, the portion of a window that lies outside the region is not drawn, while on Linux (X11) and macOS it is.
		[b]Note:[/b] This property is implemented on Linux (X11), macOS and Windows.
	**/
	@:index(null)
	@:getter("get_mouse_passthrough_polygon")
	@:setter("set_mouse_passthrough_polygon")
	public var mouse_passthrough_polygon : godot.PackedVector2Array;
#end
#if use_properties
	/**
		If [code]true[/code], the window is visible.
	**/
	@:index(null)
	@:getter("is_visible")
	@:setter("set_visible")
	public var visible(get, set) : Bool;
#else

	/**
		If [code]true[/code], the window is visible.
	**/
	@:index(null)
	@:getter("is_visible")
	@:setter("set_visible")
	public var visible : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the window's size will automatically update when a child node is added or removed, ignoring [member min_size] if the new size is bigger.
		If [code]false[/code], you need to call [method child_controls_changed] manually.
	**/
	@:index(null)
	@:getter("is_wrapping_controls")
	@:setter("set_wrap_controls")
	public var wrap_controls(get, set) : Bool;
#else

	/**
		If [code]true[/code], the window's size will automatically update when a child node is added or removed, ignoring [member min_size] if the new size is bigger.
		If [code]false[/code], you need to call [method child_controls_changed] manually.
	**/
	@:index(null)
	@:getter("is_wrapping_controls")
	@:setter("set_wrap_controls")
	public var wrap_controls : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the [Window] is transient, i.e. it's considered a child of another [Window]. The transient window will be destroyed with its transient parent and will return focus to their parent when closed. The transient window is displayed on top of a non-exclusive full-screen parent window. Transient windows can't enter full-screen mode.
		Note that behavior might be different depending on the platform.
	**/
	@:index(null)
	@:getter("is_transient")
	@:setter("set_transient")
	public var transient(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [Window] is transient, i.e. it's considered a child of another [Window]. The transient window will be destroyed with its transient parent and will return focus to their parent when closed. The transient window is displayed on top of a non-exclusive full-screen parent window. Transient windows can't enter full-screen mode.
		Note that behavior might be different depending on the platform.
	**/
	@:index(null)
	@:getter("is_transient")
	@:setter("set_transient")
	public var transient : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], and the [Window] is [member transient], this window will (at the time of becoming visible) become transient to the currently focused window instead of the immediate parent window in the hierarchy. Note that the transient parent is assigned at the time this window becomes visible, so changing it afterwards has no effect until re-shown.
	**/
	@:index(null)
	@:getter("is_transient_to_focused")
	@:setter("set_transient_to_focused")
	public var transient_to_focused(get, set) : Bool;
#else

	/**
		If [code]true[/code], and the [Window] is [member transient], this window will (at the time of becoming visible) become transient to the currently focused window instead of the immediate parent window in the hierarchy. Note that the transient parent is assigned at the time this window becomes visible, so changing it afterwards has no effect until re-shown.
	**/
	@:index(null)
	@:getter("is_transient_to_focused")
	@:setter("set_transient_to_focused")
	public var transient_to_focused : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the [Window] will be in exclusive mode. Exclusive windows are always on top of their parent and will block all input going to the parent [Window].
		Needs [member transient] enabled to work.
	**/
	@:index(null)
	@:getter("is_exclusive")
	@:setter("set_exclusive")
	public var exclusive(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [Window] will be in exclusive mode. Exclusive windows are always on top of their parent and will block all input going to the parent [Window].
		Needs [member transient] enabled to work.
	**/
	@:index(null)
	@:getter("is_exclusive")
	@:setter("set_exclusive")
	public var exclusive : Bool;
#end
#if use_properties
	public extern inline function get_unresizable(): Bool {
		return cast get_flag(FLAG_RESIZE_DISABLED);
	}
	public extern inline function set_unresizable(v: Bool): Bool {
		set_flag(FLAG_RESIZE_DISABLED, cast v);
		return v;
	}

	/**
		If [code]true[/code], the window can't be resized.
	**/
	@:index(0)
	@:getter("get_flag")
	@:setter("set_flag")
	public var unresizable(get, set) : Bool;
#else

	/**
		If [code]true[/code], the window can't be resized.
	**/
	@:index(0)
	@:getter("get_flag")
	@:setter("set_flag")
	public var unresizable : Bool;
#end
#if use_properties
	public extern inline function get_borderless(): Bool {
		return cast get_flag(FLAG_BORDERLESS);
	}
	public extern inline function set_borderless(v: Bool): Bool {
		set_flag(FLAG_BORDERLESS, cast v);
		return v;
	}

	/**
		If [code]true[/code], the window will have no borders.
	**/
	@:index(1)
	@:getter("get_flag")
	@:setter("set_flag")
	public var borderless(get, set) : Bool;
#else

	/**
		If [code]true[/code], the window will have no borders.
	**/
	@:index(1)
	@:getter("get_flag")
	@:setter("set_flag")
	public var borderless : Bool;
#end
#if use_properties
	public extern inline function get_always_on_top(): Bool {
		return cast get_flag(FLAG_ALWAYS_ON_TOP);
	}
	public extern inline function set_always_on_top(v: Bool): Bool {
		set_flag(FLAG_ALWAYS_ON_TOP, cast v);
		return v;
	}

	/**
		If [code]true[/code], the window will be on top of all other windows. Does not work if [member transient] is enabled.
	**/
	@:index(2)
	@:getter("get_flag")
	@:setter("set_flag")
	public var always_on_top(get, set) : Bool;
#else

	/**
		If [code]true[/code], the window will be on top of all other windows. Does not work if [member transient] is enabled.
	**/
	@:index(2)
	@:getter("get_flag")
	@:setter("set_flag")
	public var always_on_top : Bool;
#end
#if use_properties
	public extern inline function get_transparent(): Bool {
		return cast get_flag(FLAG_TRANSPARENT);
	}
	public extern inline function set_transparent(v: Bool): Bool {
		set_flag(FLAG_TRANSPARENT, cast v);
		return v;
	}

	/**
		If [code]true[/code], the [Window]'s background can be transparent. This is best used with embedded windows.
		[b]Note:[/b] Transparency support is implemented on Linux, macOS and Windows, but availability might vary depending on GPU driver, display manager, and compositor capabilities.
		[b]Note:[/b] This property has no effect if [member ProjectSettings.display/window/per_pixel_transparency/allowed] is set to [code]false[/code].
	**/
	@:index(3)
	@:getter("get_flag")
	@:setter("set_flag")
	public var transparent(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [Window]'s background can be transparent. This is best used with embedded windows.
		[b]Note:[/b] Transparency support is implemented on Linux, macOS and Windows, but availability might vary depending on GPU driver, display manager, and compositor capabilities.
		[b]Note:[/b] This property has no effect if [member ProjectSettings.display/window/per_pixel_transparency/allowed] is set to [code]false[/code].
	**/
	@:index(3)
	@:getter("get_flag")
	@:setter("set_flag")
	public var transparent : Bool;
#end
#if use_properties
	public extern inline function get_unfocusable(): Bool {
		return cast get_flag(FLAG_NO_FOCUS);
	}
	public extern inline function set_unfocusable(v: Bool): Bool {
		set_flag(FLAG_NO_FOCUS, cast v);
		return v;
	}

	/**
		If [code]true[/code], the [Window] can't be focused nor interacted with. It can still be visible.
	**/
	@:index(4)
	@:getter("get_flag")
	@:setter("set_flag")
	public var unfocusable(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [Window] can't be focused nor interacted with. It can still be visible.
	**/
	@:index(4)
	@:getter("get_flag")
	@:setter("set_flag")
	public var unfocusable : Bool;
#end
#if use_properties
	public extern inline function get_popup_window(): Bool {
		return cast get_flag(FLAG_POPUP);
	}
	public extern inline function set_popup_window(v: Bool): Bool {
		set_flag(FLAG_POPUP, cast v);
		return v;
	}

	/**
		If [code]true[/code], the [Window] will be considered a popup. Popups are sub-windows that don't show as separate windows in system's window manager's window list and will send close request when anything is clicked outside of them (unless [member exclusive] is enabled).
	**/
	@:index(5)
	@:getter("get_flag")
	@:setter("set_flag")
	public var popup_window(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [Window] will be considered a popup. Popups are sub-windows that don't show as separate windows in system's window manager's window list and will send close request when anything is clicked outside of them (unless [member exclusive] is enabled).
	**/
	@:index(5)
	@:getter("get_flag")
	@:setter("set_flag")
	public var popup_window : Bool;
#end
#if use_properties
	public extern inline function get_extend_to_title(): Bool {
		return cast get_flag(FLAG_EXTEND_TO_TITLE);
	}
	public extern inline function set_extend_to_title(v: Bool): Bool {
		set_flag(FLAG_EXTEND_TO_TITLE, cast v);
		return v;
	}

	/**
		If [code]true[/code], the [Window] contents is expanded to the full size of the window, window title bar is transparent.
		[b]Note:[/b] This property is implemented only on macOS.
		[b]Note:[/b] This property only works with native windows.
	**/
	@:index(6)
	@:getter("get_flag")
	@:setter("set_flag")
	public var extend_to_title(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [Window] contents is expanded to the full size of the window, window title bar is transparent.
		[b]Note:[/b] This property is implemented only on macOS.
		[b]Note:[/b] This property only works with native windows.
	**/
	@:index(6)
	@:getter("get_flag")
	@:setter("set_flag")
	public var extend_to_title : Bool;
#end
#if use_properties
	public extern inline function get_mouse_passthrough(): Bool {
		return cast get_flag(FLAG_MOUSE_PASSTHROUGH);
	}
	public extern inline function set_mouse_passthrough(v: Bool): Bool {
		set_flag(FLAG_MOUSE_PASSTHROUGH, cast v);
		return v;
	}

	/**
		If [code]true[/code], all mouse events will be passed to the underlying window of the same application. See also [member mouse_passthrough_polygon].
		[b]Note:[/b] This property is implemented on Linux (X11), macOS and Windows.
		[b]Note:[/b] This property only works with native windows.
	**/
	@:index(7)
	@:getter("get_flag")
	@:setter("set_flag")
	public var mouse_passthrough(get, set) : Bool;
#else

	/**
		If [code]true[/code], all mouse events will be passed to the underlying window of the same application. See also [member mouse_passthrough_polygon].
		[b]Note:[/b] This property is implemented on Linux (X11), macOS and Windows.
		[b]Note:[/b] This property only works with native windows.
	**/
	@:index(7)
	@:getter("get_flag")
	@:setter("set_flag")
	public var mouse_passthrough : Bool;
#end
#if use_properties
	public extern inline function get_sharp_corners(): Bool {
		return cast get_flag(FLAG_SHARP_CORNERS);
	}
	public extern inline function set_sharp_corners(v: Bool): Bool {
		set_flag(FLAG_SHARP_CORNERS, cast v);
		return v;
	}

	/**
		If [code]true[/code], the [Window] will override the OS window style to display sharp corners.
		[b]Note:[/b] This property is implemented only on Windows (11).
		[b]Note:[/b] This property only works with native windows.
	**/
	@:index(8)
	@:getter("get_flag")
	@:setter("set_flag")
	public var sharp_corners(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [Window] will override the OS window style to display sharp corners.
		[b]Note:[/b] This property is implemented only on Windows (11).
		[b]Note:[/b] This property only works with native windows.
	**/
	@:index(8)
	@:getter("get_flag")
	@:setter("set_flag")
	public var sharp_corners : Bool;
#end
#if use_properties
	public extern inline function get_exclude_from_capture(): Bool {
		return cast get_flag(FLAG_EXCLUDE_FROM_CAPTURE);
	}
	public extern inline function set_exclude_from_capture(v: Bool): Bool {
		set_flag(FLAG_EXCLUDE_FROM_CAPTURE, cast v);
		return v;
	}

	/**
		If [code]true[/code], the [Window] is excluded from screenshots taken by [method DisplayServer.screen_get_image], [method DisplayServer.screen_get_image_rect], and [method DisplayServer.screen_get_pixel].
		[b]Note:[/b] This property is implemented on macOS and Windows.
		[b]Note:[/b] Enabling this setting will prevent standard screenshot methods from capturing a window image, but does [b]NOT[/b] guarantee that other apps won't be able to capture an image. It should not be used as a DRM or security measure.
	**/
	@:index(9)
	@:getter("get_flag")
	@:setter("set_flag")
	public var exclude_from_capture(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [Window] is excluded from screenshots taken by [method DisplayServer.screen_get_image], [method DisplayServer.screen_get_image_rect], and [method DisplayServer.screen_get_pixel].
		[b]Note:[/b] This property is implemented on macOS and Windows.
		[b]Note:[/b] Enabling this setting will prevent standard screenshot methods from capturing a window image, but does [b]NOT[/b] guarantee that other apps won't be able to capture an image. It should not be used as a DRM or security measure.
	**/
	@:index(9)
	@:getter("get_flag")
	@:setter("set_flag")
	public var exclude_from_capture : Bool;
#end
#if use_properties
	public extern inline function get_popup_wm_hint(): Bool {
		return cast get_flag(FLAG_POPUP_WM_HINT);
	}
	public extern inline function set_popup_wm_hint(v: Bool): Bool {
		set_flag(FLAG_POPUP_WM_HINT, cast v);
		return v;
	}

	/**
		If [code]true[/code], the [Window] will signal to the window manager that it is supposed to be an implementation-defined "popup" (usually a floating, borderless, untileable and immovable child window).
	**/
	@:index(10)
	@:getter("get_flag")
	@:setter("set_flag")
	public var popup_wm_hint(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [Window] will signal to the window manager that it is supposed to be an implementation-defined "popup" (usually a floating, borderless, untileable and immovable child window).
	**/
	@:index(10)
	@:getter("get_flag")
	@:setter("set_flag")
	public var popup_wm_hint : Bool;
#end
#if use_properties
	public extern inline function get_minimize_disabled(): Bool {
		return cast get_flag(FLAG_MINIMIZE_DISABLED);
	}
	public extern inline function set_minimize_disabled(v: Bool): Bool {
		set_flag(FLAG_MINIMIZE_DISABLED, cast v);
		return v;
	}

	/**
		If [code]true[/code], the [Window]'s minimize button is disabled.
		[b]Note:[/b] If both minimize and maximize buttons are disabled, buttons are fully hidden, and only close button is visible.
		[b]Note:[/b] This property is implemented only on macOS and Windows.
	**/
	@:index(11)
	@:getter("get_flag")
	@:setter("set_flag")
	public var minimize_disabled(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [Window]'s minimize button is disabled.
		[b]Note:[/b] If both minimize and maximize buttons are disabled, buttons are fully hidden, and only close button is visible.
		[b]Note:[/b] This property is implemented only on macOS and Windows.
	**/
	@:index(11)
	@:getter("get_flag")
	@:setter("set_flag")
	public var minimize_disabled : Bool;
#end
#if use_properties
	public extern inline function get_maximize_disabled(): Bool {
		return cast get_flag(FLAG_MAXIMIZE_DISABLED);
	}
	public extern inline function set_maximize_disabled(v: Bool): Bool {
		set_flag(FLAG_MAXIMIZE_DISABLED, cast v);
		return v;
	}

	/**
		If [code]true[/code], the [Window]'s maximize button is disabled.
		[b]Note:[/b] If both minimize and maximize buttons are disabled, buttons are fully hidden, and only close button is visible.
		[b]Note:[/b] This property is implemented only on macOS and Windows.
	**/
	@:index(12)
	@:getter("get_flag")
	@:setter("set_flag")
	public var maximize_disabled(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [Window]'s maximize button is disabled.
		[b]Note:[/b] If both minimize and maximize buttons are disabled, buttons are fully hidden, and only close button is visible.
		[b]Note:[/b] This property is implemented only on macOS and Windows.
	**/
	@:index(12)
	@:getter("get_flag")
	@:setter("set_flag")
	public var maximize_disabled : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], native window will be used regardless of parent viewport and project settings.
	**/
	@:index(null)
	@:getter("get_force_native")
	@:setter("set_force_native")
	public var force_native(get, set) : Bool;
#else

	/**
		If [code]true[/code], native window will be used regardless of parent viewport and project settings.
	**/
	@:index(null)
	@:getter("get_force_native")
	@:setter("set_force_native")
	public var force_native : Bool;
#end
#if use_properties
	/**
		If non-zero, the [Window] can't be resized to be smaller than this size.
		[b]Note:[/b] This property will be ignored in favor of [method get_contents_minimum_size] if [member wrap_controls] is enabled and if its size is bigger.
	**/
	@:index(null)
	@:getter("get_min_size")
	@:setter("set_min_size")
	@:reassignOnSubfieldEdit(set_min_size_impl, x, y)
	public var min_size(get, set) : godot.Vector2i;
#else

	/**
		If non-zero, the [Window] can't be resized to be smaller than this size.
		[b]Note:[/b] This property will be ignored in favor of [method get_contents_minimum_size] if [member wrap_controls] is enabled and if its size is bigger.
	**/
	@:index(null)
	@:getter("get_min_size")
	@:setter("set_min_size")
	public var min_size : godot.Vector2i;
#end
#if use_properties
	/**
		If non-zero, the [Window] can't be resized to be bigger than this size.
		[b]Note:[/b] This property will be ignored if the value is lower than [member min_size].
	**/
	@:index(null)
	@:getter("get_max_size")
	@:setter("set_max_size")
	@:reassignOnSubfieldEdit(set_max_size_impl, x, y)
	public var max_size(get, set) : godot.Vector2i;
#else

	/**
		If non-zero, the [Window] can't be resized to be bigger than this size.
		[b]Note:[/b] This property will be ignored if the value is lower than [member min_size].
	**/
	@:index(null)
	@:getter("get_max_size")
	@:setter("set_max_size")
	public var max_size : godot.Vector2i;
#end
#if use_properties
	/**
		If [code]true[/code], the [Window] width is expanded to keep the title bar text fully visible.
	**/
	@:index(null)
	@:getter("get_keep_title_visible")
	@:setter("set_keep_title_visible")
	public var keep_title_visible(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [Window] width is expanded to keep the title bar text fully visible.
	**/
	@:index(null)
	@:getter("get_keep_title_visible")
	@:setter("set_keep_title_visible")
	public var keep_title_visible : Bool;
#end
#if use_properties
	/**
		The content's base size in "virtual" pixels. Not to be confused with [member size], which sets the actual window's physical size in pixels. If set to a value greater than [code]0[/code] and [member content_scale_mode] is set to a value other than [constant CONTENT_SCALE_MODE_DISABLED], the [Window]'s content will be scaled when the window is resized to a different size. Higher values will make the content appear [i]smaller[/i], as it will be able to fit more of the project in view. On the root [Window], this is set to match [member ProjectSettings.display/window/size/viewport_width] and [member ProjectSettings.display/window/size/viewport_height] by default.
		For example, when using [constant CONTENT_SCALE_MODE_CANVAS_ITEMS] and [member content_scale_size] set to [code]Vector2i(1280, 720)[/code], using a window size of [code]2560×1440[/code] will make 2D elements appear at double their original size, as the content is scaled by a factor of [code]2.0[/code] ([code]2560.0 / 1280.0 = 2.0[/code], [code]1440.0 / 720.0 = 2.0[/code]).
		See [url=$DOCS_URL/tutorials/rendering/multiple_resolutions.html#base-size]the Base size section of the Multiple resolutions documentation[/url] for details.
	**/
	@:index(null)
	@:getter("get_content_scale_size")
	@:setter("set_content_scale_size")
	@:reassignOnSubfieldEdit(set_content_scale_size_impl, x, y)
	public var content_scale_size(get, set) : godot.Vector2i;
#else

	/**
		The content's base size in "virtual" pixels. Not to be confused with [member size], which sets the actual window's physical size in pixels. If set to a value greater than [code]0[/code] and [member content_scale_mode] is set to a value other than [constant CONTENT_SCALE_MODE_DISABLED], the [Window]'s content will be scaled when the window is resized to a different size. Higher values will make the content appear [i]smaller[/i], as it will be able to fit more of the project in view. On the root [Window], this is set to match [member ProjectSettings.display/window/size/viewport_width] and [member ProjectSettings.display/window/size/viewport_height] by default.
		For example, when using [constant CONTENT_SCALE_MODE_CANVAS_ITEMS] and [member content_scale_size] set to [code]Vector2i(1280, 720)[/code], using a window size of [code]2560×1440[/code] will make 2D elements appear at double their original size, as the content is scaled by a factor of [code]2.0[/code] ([code]2560.0 / 1280.0 = 2.0[/code], [code]1440.0 / 720.0 = 2.0[/code]).
		See [url=$DOCS_URL/tutorials/rendering/multiple_resolutions.html#base-size]the Base size section of the Multiple resolutions documentation[/url] for details.
	**/
	@:index(null)
	@:getter("get_content_scale_size")
	@:setter("set_content_scale_size")
	public var content_scale_size : godot.Vector2i;
#end
#if !use_properties
	/**
		Specifies how the content is scaled when the [Window] is resized.
	**/
	@:index(null)
	@:getter("get_content_scale_mode")
	@:setter("set_content_scale_mode")
	public var content_scale_mode : Int;
#end
#if !use_properties
	/**
		Specifies how the content's aspect behaves when the [Window] is resized. The base aspect is determined by [member content_scale_size].
	**/
	@:index(null)
	@:getter("get_content_scale_aspect")
	@:setter("set_content_scale_aspect")
	public var content_scale_aspect : Int;
#end
#if !use_properties
	/**
		The policy to use to determine the final scale factor for 2D elements. This affects how [member content_scale_factor] is applied, in addition to the automatic scale factor determined by [member content_scale_size].
	**/
	@:index(null)
	@:getter("get_content_scale_stretch")
	@:setter("set_content_scale_stretch")
	public var content_scale_stretch : Int;
#end
#if use_properties
	/**
		Specifies the base scale of [Window]'s content when its [member size] is equal to [member content_scale_size]. See also [method Viewport.get_stretch_transform].
	**/
	@:index(null)
	@:getter("get_content_scale_factor")
	@:setter("set_content_scale_factor")
	public var content_scale_factor(get, set) : Float;
#else

	/**
		Specifies the base scale of [Window]'s content when its [member size] is equal to [member content_scale_size]. See also [method Viewport.get_stretch_transform].
	**/
	@:index(null)
	@:getter("get_content_scale_factor")
	@:setter("set_content_scale_factor")
	public var content_scale_factor : Float;
#end
#if use_properties
	/**
		If [code]true[/code], requests HDR output for the [Window], falling back to SDR if not supported, and automatically switching between HDR and SDR as the window moves between screens, screen capabilities change, or system settings are modified. This will internally force [member Viewport.use_hdr_2d] to be enabled on the main [Viewport]. All other [SubViewport] of this [Window] must have their [member Viewport.use_hdr_2d] property enabled to produce HDR output.
	**/
	@:index(null)
	@:getter("is_hdr_output_requested")
	@:setter("set_hdr_output_requested")
	public var hdr_output_requested(get, set) : Bool;
#else

	/**
		If [code]true[/code], requests HDR output for the [Window], falling back to SDR if not supported, and automatically switching between HDR and SDR as the window moves between screens, screen capabilities change, or system settings are modified. This will internally force [member Viewport.use_hdr_2d] to be enabled on the main [Viewport]. All other [SubViewport] of this [Window] must have their [member Viewport.use_hdr_2d] property enabled to produce HDR output.
	**/
	@:index(null)
	@:getter("is_hdr_output_requested")
	@:setter("set_hdr_output_requested")
	public var hdr_output_requested : Bool;
#end
#if use_properties
	/**
		Toggles if any text should automatically change to its translated version depending on the current locale.
	**/
	@:index(null)
	@:getter("is_auto_translating")
	@:setter("set_auto_translate")
	public var auto_translate(get, set) : Bool;
#else

	/**
		Toggles if any text should automatically change to its translated version depending on the current locale.
	**/
	@:index(null)
	@:getter("is_auto_translating")
	@:setter("set_auto_translate")
	public var auto_translate : Bool;
#end
#if use_properties
	/**
		The human-readable node name that is reported to assistive apps.
	**/
	@:index(null)
	@:getter("get_accessibility_name")
	@:setter("set_accessibility_name")
	@:reassignOnSubfieldEdit(set_accessibility_name_impl)
	public var accessibility_name(get, set) : String;
#else

	/**
		The human-readable node name that is reported to assistive apps.
	**/
	@:index(null)
	@:getter("get_accessibility_name")
	@:setter("set_accessibility_name")
	public var accessibility_name : String;
#end
#if use_properties
	/**
		The human-readable node description that is reported to assistive apps.
	**/
	@:index(null)
	@:getter("get_accessibility_description")
	@:setter("set_accessibility_description")
	@:reassignOnSubfieldEdit(set_accessibility_description_impl)
	public var accessibility_description(get, set) : String;
#else

	/**
		The human-readable node description that is reported to assistive apps.
	**/
	@:index(null)
	@:getter("get_accessibility_description")
	@:setter("set_accessibility_description")
	public var accessibility_description : String;
#end
#if use_properties
	/**
		The [Theme] resource this node and all its [Control] and [Window] children use. If a child node has its own [Theme] resource set, theme items are merged with child's definitions having higher priority.
		[b]Note:[/b] [Window] styles will have no effect unless the window is embedded.
	**/
	@:index(null)
	@:getter("get_theme")
	@:setter("set_theme")
	public var theme(get, set) : godot.Theme;
#else

	/**
		The [Theme] resource this node and all its [Control] and [Window] children use. If a child node has its own [Theme] resource set, theme items are merged with child's definitions having higher priority.
		[b]Note:[/b] [Window] styles will have no effect unless the window is embedded.
	**/
	@:index(null)
	@:getter("get_theme")
	@:setter("set_theme")
	public var theme : godot.Theme;
#end
#if !use_properties
	/**
		The name of a theme type variation used by this [Window] to look up its own theme items. See [member Control.theme_type_variation] for more details.
	**/
	@:index(null)
	@:getter("get_theme_type_variation")
	@:setter("set_theme_type_variation")
	public var theme_type_variation : String;
#end
	/**
		Virtual method to be implemented by the user. Overrides the value returned by [method get_contents_minimum_size].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3341600327.)
	@:hash_compatibility(null)
	@:nativeName("_get_contents_minimum_size")
	public function _get_contents_minimum_size():godot.Vector2;
#if use_properties
	public extern inline function set_title(v: String): String {
		set_title_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_title")
	@:native("set_title")
	public function set_title_impl(title:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_title")
	public function set_title(title:String):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_title")
	public function get_title():String;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4084468099.)
	@:hash_compatibility(null)
	@:nativeName("set_initial_position")
	public function set_initial_position(initial_position:godot.Window_WindowInitialPosition):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4294066647.)
	@:hash_compatibility(null)
	@:nativeName("get_initial_position")
	public function get_initial_position():godot.Window_WindowInitialPosition;
#if use_properties
	public extern inline function set_current_screen(v: Int): Int {
		set_current_screen_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_current_screen")
	@:native("set_current_screen")
	@:argMeta(0, ":meta"("int32"))
	public function set_current_screen_impl(@:meta("int32") index:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_current_screen")
	@:argMeta(0, ":meta"("int32"))
	public function set_current_screen(@:meta("int32") index:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_current_screen")
	public function get_current_screen():Int;
#if use_properties
	public extern inline function set_position(v: godot.Vector2i): godot.Vector2i {
		set_position_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1130785943)
	@:hash_compatibility(null)
	@:nativeName("set_position")
	@:native("set_position")
	public function set_position_impl(position:godot.Vector2i):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1130785943)
	@:hash_compatibility(null)
	@:nativeName("set_position")
	public function set_position(position:godot.Vector2i):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3690982128.)
	@:hash_compatibility(null)
	@:nativeName("get_position")
	public function get_position():godot.Vector2i;
	/**
		Centers the window in the current screen. If the window is embedded, it is centered in the embedder [Viewport] instead.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("move_to_center")
	public function move_to_center():Void;
#if use_properties
	public extern inline function set_size(v: godot.Vector2i): godot.Vector2i {
		set_size_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1130785943)
	@:hash_compatibility(null)
	@:nativeName("set_size")
	@:native("set_size")
	public function set_size_impl(size:godot.Vector2i):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1130785943)
	@:hash_compatibility(null)
	@:nativeName("set_size")
	public function set_size(size:godot.Vector2i):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3690982128.)
	@:hash_compatibility(null)
	@:nativeName("get_size")
	public function get_size():godot.Vector2i;
	/**
		Resets the size to the minimum size, which is the max of [member min_size] and (if [member wrap_controls] is enabled) [method get_contents_minimum_size]. This is equivalent to calling [code]set_size(Vector2i())[/code] (or any size below the minimum).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("reset_size")
	public function reset_size():Void;
	/**
		Returns the window's position including its border.
		[b]Note:[/b] If [member visible] is [code]false[/code], this method returns the same value as [member position].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3690982128.)
	@:hash_compatibility(null)
	@:nativeName("get_position_with_decorations")
	public function get_position_with_decorations():godot.Vector2i;
	/**
		Returns the window's size including its border.
		[b]Note:[/b] If [member visible] is [code]false[/code], this method returns the same value as [member size].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3690982128.)
	@:hash_compatibility(null)
	@:nativeName("get_size_with_decorations")
	public function get_size_with_decorations():godot.Vector2i;
#if use_properties
	public extern inline function set_max_size(v: godot.Vector2i): godot.Vector2i {
		set_max_size_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1130785943)
	@:hash_compatibility(null)
	@:nativeName("set_max_size")
	@:native("set_max_size")
	public function set_max_size_impl(max_size:godot.Vector2i):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1130785943)
	@:hash_compatibility(null)
	@:nativeName("set_max_size")
	public function set_max_size(max_size:godot.Vector2i):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3690982128.)
	@:hash_compatibility(null)
	@:nativeName("get_max_size")
	public function get_max_size():godot.Vector2i;
#if use_properties
	public extern inline function set_min_size(v: godot.Vector2i): godot.Vector2i {
		set_min_size_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1130785943)
	@:hash_compatibility(null)
	@:nativeName("set_min_size")
	@:native("set_min_size")
	public function set_min_size_impl(min_size:godot.Vector2i):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1130785943)
	@:hash_compatibility(null)
	@:nativeName("set_min_size")
	public function set_min_size(min_size:godot.Vector2i):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3690982128.)
	@:hash_compatibility(null)
	@:nativeName("get_min_size")
	public function get_min_size():godot.Vector2i;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3095236531.)
	@:hash_compatibility(null)
	@:nativeName("set_mode")
	public function set_mode(mode:godot.Window_Mode):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2566346114.)
	@:hash_compatibility(null)
	@:nativeName("get_mode")
	public function get_mode():godot.Window_Mode;
	/**
		Sets a specified window flag.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3426449779.)
	@:hash_compatibility(null)
	@:nativeName("set_flag")
	public function set_flag(flag:godot.Window_Flags, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the [param flag] is set.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3062752289.)
	@:hash_compatibility(null)
	@:nativeName("get_flag")
	public function get_flag(flag:godot.Window_Flags):Bool;
#if use_properties
	public extern inline function set_hdr_output_requested(v: Bool): Bool {
		set_hdr_output_requested_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_hdr_output_requested")
	@:native("set_hdr_output_requested")
	public function set_hdr_output_requested_impl(requested:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_hdr_output_requested")
	public function set_hdr_output_requested(requested:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_hdr_output_requested")
	@:native("is_hdr_output_requested")
	public function get_hdr_output_requested():Bool;
	/**
		Returns the maximum value for linear color components that can be displayed in this window, regardless of SDR or HDR output. Returns [code]1.0[/code] if HDR is not enabled or not supported. The [signal output_max_linear_value_changed] signal will be emitted whenever this value changes.
		This value is used by tonemapping and other [Environment] effects to ensure that bright colors are presented in the range that can be displayed by this window. When using this maximum linear value in your project, it should only be used to present colors directly to the screen without tonemapping and without influencing lighting, post-processing effects, or surrounding color. The following is an example that produces the brightest purple color that the screen can produce:
		[codeblocks]
		[gdscript]
		func _process(_delta):
			# output_max_linear_value may change often, so do this every frame.
			var max_linear_value = get_window().get_output_max_linear_value()
			# Replace this with your color:
			var original_color = Color.PURPLE
			# Normalize to max_linear_value to produce the brightest color possible,
			# regardless of SDR or HDR output:
			var bright_color = normalize_color(original_color, max_linear_value)
		
		
		func normalize_color(srgb_color, max_linear_value = 1.0):
			# Color must be linear-encoded to use math operations.
			var linear_color = srgb_color.srgb_to_linear()
			var max_rgb_value = maxf(linear_color.r, maxf(linear_color.g, linear_color.b))
			var brightness_scale = max_linear_value / max_rgb_value
			linear_color *= brightness_scale
			# Undo changes to the alpha channel, which should not be modified.
			linear_color.a = srgb_color.a
			# Convert back to nonlinear sRGB encoding, which is required for Color in
			# Godot unless stated otherwise.
			return linear_color.linear_to_srgb()
		[/gdscript]
		[/codeblocks]
		[b]Note:[/b] You will need to convert sRGB colors to linear before multiplying by this value to get correct results.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_output_max_linear_value")
	public function get_output_max_linear_value():Float;
	/**
		Returns [code]true[/code] if the window can be maximized (the maximize button is enabled).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_maximize_allowed")
	public function is_maximize_allowed():Bool;
	/**
		Tells the OS that the [Window] needs an attention. This makes the window stand out in some way depending on the system, e.g. it might blink on the task bar.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("request_attention")
	public function request_attention():Void;
	/**
		Creates a progress bar on the taskbar/dock icon of the [Window] if it does not exist, sets the progress of the icon.
		[param value] acts as a relative percentage value, ranges from [code]0.0[/code] (lowest) to [code]1.0[/code] (highest).
		[b]Note:[/b] This method is implemented only on Windows and macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_taskbar_progress_value")
	@:argMeta(0, ":meta"("float"))
	public function set_taskbar_progress_value(@:meta("float") value:Float):Void;
	/**
		Sets the type and state of the progress bar on the taskbar/dock icon of the [Window]. See [enum DisplayServer.ProgressState] for possible values and how each mode behaves.
		[b]Note:[/b] This method is implemented only on Windows and macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(824071031)
	@:hash_compatibility(null)
	@:nativeName("set_taskbar_progress_state")
	public function set_taskbar_progress_state(state:godot.DisplayServer_ProgressState):Void;
	/**
		Causes the window to grab focus, allowing it to receive user input.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("move_to_foreground")
	public function move_to_foreground():Void;
#if use_properties
	public extern inline function set_visible(v: Bool): Bool {
		set_visible_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_visible")
	@:native("set_visible")
	public function set_visible_impl(visible:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_visible")
	public function set_visible(visible:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_visible")
	@:native("is_visible")
	public function get_visible():Bool;
	/**
		Hides the window. This is not the same as minimized state. Hidden window can't be interacted with and needs to be made visible with [method show].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("hide")
	public function hide():Void;
	/**
		Makes the [Window] appear. This enables interactions with the [Window] and doesn't change any of its property other than visibility (unlike e.g. [method popup]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("show")
	public function show():Void;
#if use_properties
	public extern inline function set_transient(v: Bool): Bool {
		set_transient_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_transient")
	@:native("set_transient")
	public function set_transient_impl(transient:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_transient")
	public function set_transient(transient:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_transient")
	@:native("is_transient")
	public function get_transient():Bool;
#if use_properties
	public extern inline function set_transient_to_focused(v: Bool): Bool {
		set_transient_to_focused_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_transient_to_focused")
	@:native("set_transient_to_focused")
	public function set_transient_to_focused_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_transient_to_focused")
	public function set_transient_to_focused(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_transient_to_focused")
	@:native("is_transient_to_focused")
	public function get_transient_to_focused():Bool;
#if use_properties
	public extern inline function set_exclusive(v: Bool): Bool {
		set_exclusive_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_exclusive")
	@:native("set_exclusive")
	public function set_exclusive_impl(exclusive:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_exclusive")
	public function set_exclusive(exclusive:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_exclusive")
	@:native("is_exclusive")
	public function get_exclusive():Bool;
	/**
		If [param unparent] is [code]true[/code], the window is automatically unparented when going invisible.
		[b]Note:[/b] Make sure to keep a reference to the node, otherwise it will be orphaned. You also need to manually call [method Node.queue_free] to free the window if it's not parented.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_unparent_when_invisible")
	public function set_unparent_when_invisible(unparent:Bool):Void;
	/**
		Returns whether the window is being drawn to the screen.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("can_draw")
	public function can_draw():Bool;
	/**
		Returns [code]true[/code] if the window is focused.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("has_focus")
	public function has_focus():Bool;
	/**
		Causes the window to grab focus, allowing it to receive user input.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("grab_focus")
	public function grab_focus():Void;
	/**
		Starts an interactive drag operation on the window, using the current mouse position. Call this method when handling a mouse button being pressed to simulate a pressed event on the window's title bar. Using this method allows the window to participate in space switching, tiling, and other system features.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("start_drag")
	public function start_drag():Void;
	/**
		Starts an interactive resize operation on the window, using the current mouse position. Call this method when handling a mouse button being pressed to simulate a pressed event on the window's edge.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(122288853)
	@:hash_compatibility(null)
	@:nativeName("start_resize")
	public function start_resize(edge:godot.DisplayServer_WindowResizeEdge):Void;
	/**
		If [param active] is [code]true[/code], enables system's native IME (Input Method Editor).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_ime_active")
	public function set_ime_active(active:Bool):Void;
	/**
		Moves IME to the given position.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1130785943)
	@:hash_compatibility(null)
	@:nativeName("set_ime_position")
	public function set_ime_position(position:godot.Vector2i):Void;
	/**
		Returns [code]true[/code] if the window is currently embedded in another window.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_embedded")
	public function is_embedded():Bool;
	/**
		Returns the combined minimum size from the child [Control] nodes of the window. Use [method child_controls_changed] to update it when child nodes have changed.
		The value returned by this method can be overridden with [method _get_contents_minimum_size].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3341600327.)
	@:hash_compatibility(null)
	@:nativeName("get_contents_minimum_size")
	public function get_contents_minimum_size():godot.Vector2;
#if use_properties
	public extern inline function set_force_native(v: Bool): Bool {
		set_force_native_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_force_native")
	@:native("set_force_native")
	public function set_force_native_impl(force_native:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_force_native")
	public function set_force_native(force_native:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_force_native")
	public function get_force_native():Bool;
#if use_properties
	public extern inline function set_content_scale_size(v: godot.Vector2i): godot.Vector2i {
		set_content_scale_size_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1130785943)
	@:hash_compatibility(null)
	@:nativeName("set_content_scale_size")
	@:native("set_content_scale_size")
	public function set_content_scale_size_impl(size:godot.Vector2i):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1130785943)
	@:hash_compatibility(null)
	@:nativeName("set_content_scale_size")
	public function set_content_scale_size(size:godot.Vector2i):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3690982128.)
	@:hash_compatibility(null)
	@:nativeName("get_content_scale_size")
	public function get_content_scale_size():godot.Vector2i;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2937716473.)
	@:hash_compatibility(null)
	@:nativeName("set_content_scale_mode")
	public function set_content_scale_mode(mode:godot.Window_ContentScaleMode):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(161585230)
	@:hash_compatibility(null)
	@:nativeName("get_content_scale_mode")
	public function get_content_scale_mode():godot.Window_ContentScaleMode;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2370399418.)
	@:hash_compatibility(null)
	@:nativeName("set_content_scale_aspect")
	public function set_content_scale_aspect(aspect:godot.Window_ContentScaleAspect):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4158790715.)
	@:hash_compatibility(null)
	@:nativeName("get_content_scale_aspect")
	public function get_content_scale_aspect():godot.Window_ContentScaleAspect;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(349355940)
	@:hash_compatibility(null)
	@:nativeName("set_content_scale_stretch")
	public function set_content_scale_stretch(stretch:godot.Window_ContentScaleStretch):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(536857316)
	@:hash_compatibility(null)
	@:nativeName("get_content_scale_stretch")
	public function get_content_scale_stretch():godot.Window_ContentScaleStretch;
#if use_properties
	public extern inline function set_nonclient_area(v: godot.Rect2i): godot.Rect2i {
		set_nonclient_area_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1763793166)
	@:hash_compatibility(null)
	@:nativeName("set_nonclient_area")
	@:native("set_nonclient_area")
	public function set_nonclient_area_impl(area:godot.Rect2i):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1763793166)
	@:hash_compatibility(null)
	@:nativeName("set_nonclient_area")
	public function set_nonclient_area(area:godot.Rect2i):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(410525958)
	@:hash_compatibility(null)
	@:nativeName("get_nonclient_area")
	public function get_nonclient_area():godot.Rect2i;
#if use_properties
	public extern inline function set_keep_title_visible(v: Bool): Bool {
		set_keep_title_visible_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_keep_title_visible")
	@:native("set_keep_title_visible")
	public function set_keep_title_visible_impl(title_visible:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_keep_title_visible")
	public function set_keep_title_visible(title_visible:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_keep_title_visible")
	public function get_keep_title_visible():Bool;
#if use_properties
	public extern inline function set_content_scale_factor(v: Float): Float {
		set_content_scale_factor_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_content_scale_factor")
	@:native("set_content_scale_factor")
	@:argMeta(0, ":meta"("float"))
	public function set_content_scale_factor_impl(@:meta("float") factor:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_content_scale_factor")
	@:argMeta(0, ":meta"("float"))
	public function set_content_scale_factor(@:meta("float") factor:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_content_scale_factor")
	public function get_content_scale_factor():Float;
#if use_properties
	public extern inline function set_mouse_passthrough_polygon(v: godot.PackedVector2Array): godot.PackedVector2Array {
		set_mouse_passthrough_polygon_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1509147220)
	@:hash_compatibility(null)
	@:nativeName("set_mouse_passthrough_polygon")
	@:native("set_mouse_passthrough_polygon")
	public function set_mouse_passthrough_polygon_impl(polygon:godot.PackedVector2Array):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1509147220)
	@:hash_compatibility(null)
	@:nativeName("set_mouse_passthrough_polygon")
	public function set_mouse_passthrough_polygon(polygon:godot.PackedVector2Array):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2961356807.)
	@:hash_compatibility(null)
	@:nativeName("get_mouse_passthrough_polygon")
	public function get_mouse_passthrough_polygon():godot.PackedVector2Array;
#if use_properties
	public extern inline function set_wrap_controls(v: Bool): Bool {
		set_wrap_controls_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_wrap_controls")
	@:native("set_wrap_controls")
	public function set_wrap_controls_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_wrap_controls")
	public function set_wrap_controls(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_wrapping_controls")
	@:native("is_wrapping_controls")
	public function get_wrap_controls():Bool;
	/**
		Requests an update of the [Window] size to fit underlying [Control] nodes.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("child_controls_changed")
	public function child_controls_changed():Void;
#if use_properties
	public extern inline function set_theme(v: godot.Theme): godot.Theme {
		set_theme_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2326690814.)
	@:hash_compatibility(null)
	@:nativeName("set_theme")
	@:native("set_theme")
	public function set_theme_impl(theme:godot.Theme):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2326690814.)
	@:hash_compatibility(null)
	@:nativeName("set_theme")
	public function set_theme(theme:godot.Theme):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3846893731.)
	@:hash_compatibility(null)
	@:nativeName("get_theme")
	public function get_theme():godot.Theme;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("set_theme_type_variation")
	public function set_theme_type_variation(theme_type:godot.StringName):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2002593661)
	@:hash_compatibility(null)
	@:nativeName("get_theme_type_variation")
	public function get_theme_type_variation():godot.StringName;
	/**
		Prevents [code]*_theme_*_override[/code] methods from emitting [constant NOTIFICATION_THEME_CHANGED] until [method end_bulk_theme_override] is called.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("begin_bulk_theme_override")
	public function begin_bulk_theme_override():Void;
	/**
		Ends a bulk theme override update. See [method begin_bulk_theme_override].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("end_bulk_theme_override")
	public function end_bulk_theme_override():Void;
	/**
		Creates a local override for a theme icon with the specified [param name]. Local overrides always take precedence when fetching theme items for the control. An override can be removed with [method remove_theme_icon_override].
		See also [method get_theme_icon].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1373065600)
	@:hash_compatibility(null)
	@:nativeName("add_theme_icon_override")
	public function add_theme_icon_override(name:godot.StringName, texture:godot.Texture2D):Void;
	/**
		Creates a local override for a theme [StyleBox] with the specified [param name]. Local overrides always take precedence when fetching theme items for the control. An override can be removed with [method remove_theme_stylebox_override].
		See also [method get_theme_stylebox] and [method Control.add_theme_stylebox_override] for more details.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4188838905.)
	@:hash_compatibility(null)
	@:nativeName("add_theme_stylebox_override")
	public function add_theme_stylebox_override(name:godot.StringName, stylebox:godot.StyleBox):Void;
	/**
		Creates a local override for a theme [Font] with the specified [param name]. Local overrides always take precedence when fetching theme items for the control. An override can be removed with [method remove_theme_font_override].
		See also [method get_theme_font].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3518018674.)
	@:hash_compatibility(null)
	@:nativeName("add_theme_font_override")
	public function add_theme_font_override(name:godot.StringName, font:godot.Font):Void;
	/**
		Creates a local override for a theme font size with the specified [param name]. Local overrides always take precedence when fetching theme items for the control. An override can be removed with [method remove_theme_font_size_override].
		See also [method get_theme_font_size].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2415702435.)
	@:hash_compatibility(null)
	@:nativeName("add_theme_font_size_override")
	@:argMeta(1, ":meta"("int32"))
	public function add_theme_font_size_override(name:godot.StringName, @:meta("int32") font_size:Int):Void;
	/**
		Creates a local override for a theme [Color] with the specified [param name]. Local overrides always take precedence when fetching theme items for the control. An override can be removed with [method remove_theme_color_override].
		See also [method get_theme_color] and [method Control.add_theme_color_override] for more details.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4260178595.)
	@:hash_compatibility(null)
	@:nativeName("add_theme_color_override")
	public function add_theme_color_override(name:godot.StringName, color:godot.Color):Void;
	/**
		Creates a local override for a theme constant with the specified [param name]. Local overrides always take precedence when fetching theme items for the control. An override can be removed with [method remove_theme_constant_override].
		See also [method get_theme_constant].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2415702435.)
	@:hash_compatibility(null)
	@:nativeName("add_theme_constant_override")
	@:argMeta(1, ":meta"("int32"))
	public function add_theme_constant_override(name:godot.StringName, @:meta("int32") constant:Int):Void;
	/**
		Removes a local override for a theme icon with the specified [param name] previously added by [method add_theme_icon_override] or via the Inspector dock.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("remove_theme_icon_override")
	public function remove_theme_icon_override(name:godot.StringName):Void;
	/**
		Removes a local override for a theme [StyleBox] with the specified [param name] previously added by [method add_theme_stylebox_override] or via the Inspector dock.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("remove_theme_stylebox_override")
	public function remove_theme_stylebox_override(name:godot.StringName):Void;
	/**
		Removes a local override for a theme [Font] with the specified [param name] previously added by [method add_theme_font_override] or via the Inspector dock.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("remove_theme_font_override")
	public function remove_theme_font_override(name:godot.StringName):Void;
	/**
		Removes a local override for a theme font size with the specified [param name] previously added by [method add_theme_font_size_override] or via the Inspector dock.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("remove_theme_font_size_override")
	public function remove_theme_font_size_override(name:godot.StringName):Void;
	/**
		Removes a local override for a theme [Color] with the specified [param name] previously added by [method add_theme_color_override] or via the Inspector dock.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("remove_theme_color_override")
	public function remove_theme_color_override(name:godot.StringName):Void;
	/**
		Removes a local override for a theme constant with the specified [param name] previously added by [method add_theme_constant_override] or via the Inspector dock.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("remove_theme_constant_override")
	public function remove_theme_constant_override(name:godot.StringName):Void;
	/**
		Returns an icon from the first matching [Theme] in the tree if that [Theme] has an icon item with the specified [param name] and [param theme_type].
		See [method Control.get_theme_color] for details.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3163973443.)
	@:hash_compatibility([2336455395.])
	@:nativeName("get_theme_icon")
	@:argMeta(1, ":default_value"("&\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("&\"\"")) #end
	public function get_theme_icon(name:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?theme_type:godot.StringName):godot.Texture2D;
	/**
		Returns a [StyleBox] from the first matching [Theme] in the tree if that [Theme] has a stylebox item with the specified [param name] and [param theme_type].
		See [method Control.get_theme_color] for details.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(604739069)
	@:hash_compatibility([2759935355.])
	@:nativeName("get_theme_stylebox")
	@:argMeta(1, ":default_value"("&\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("&\"\"")) #end
	public function get_theme_stylebox(name:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?theme_type:godot.StringName):godot.StyleBox;
	/**
		Returns a [Font] from the first matching [Theme] in the tree if that [Theme] has a font item with the specified [param name] and [param theme_type].
		See [method Control.get_theme_color] for details.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2826986490.)
	@:hash_compatibility([387378635])
	@:nativeName("get_theme_font")
	@:argMeta(1, ":default_value"("&\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("&\"\"")) #end
	public function get_theme_font(name:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?theme_type:godot.StringName):godot.Font;
	/**
		Returns a font size from the first matching [Theme] in the tree if that [Theme] has a font size item with the specified [param name] and [param theme_type].
		See [method Control.get_theme_color] for details.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1327056374)
	@:hash_compatibility([229578101])
	@:nativeName("get_theme_font_size")
	@:argMeta(1, ":default_value"("&\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("&\"\"")) #end
	public function get_theme_font_size(name:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?theme_type:godot.StringName):Int;
	/**
		Returns a [Color] from the first matching [Theme] in the tree if that [Theme] has a color item with the specified [param name] and [param theme_type].
		See [method Control.get_theme_color] for more details.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2798751242.)
	@:hash_compatibility([2377051548.])
	@:nativeName("get_theme_color")
	@:argMeta(1, ":default_value"("&\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("&\"\"")) #end
	public function get_theme_color(name:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?theme_type:godot.StringName):godot.Color;
	/**
		Returns a constant from the first matching [Theme] in the tree if that [Theme] has a constant item with the specified [param name] and [param theme_type].
		See [method Control.get_theme_color] for more details.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1327056374)
	@:hash_compatibility([229578101])
	@:nativeName("get_theme_constant")
	@:argMeta(1, ":default_value"("&\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("&\"\"")) #end
	public function get_theme_constant(name:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?theme_type:godot.StringName):Int;
	/**
		Returns [code]true[/code] if there is a local override for a theme icon with the specified [param name] in this [Control] node.
		See [method add_theme_icon_override].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("has_theme_icon_override")
	public function has_theme_icon_override(name:godot.StringName):Bool;
	/**
		Returns [code]true[/code] if there is a local override for a theme [StyleBox] with the specified [param name] in this [Control] node.
		See [method add_theme_stylebox_override].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("has_theme_stylebox_override")
	public function has_theme_stylebox_override(name:godot.StringName):Bool;
	/**
		Returns [code]true[/code] if there is a local override for a theme [Font] with the specified [param name] in this [Control] node.
		See [method add_theme_font_override].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("has_theme_font_override")
	public function has_theme_font_override(name:godot.StringName):Bool;
	/**
		Returns [code]true[/code] if there is a local override for a theme font size with the specified [param name] in this [Control] node.
		See [method add_theme_font_size_override].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("has_theme_font_size_override")
	public function has_theme_font_size_override(name:godot.StringName):Bool;
	/**
		Returns [code]true[/code] if there is a local override for a theme [Color] with the specified [param name] in this [Control] node.
		See [method add_theme_color_override].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("has_theme_color_override")
	public function has_theme_color_override(name:godot.StringName):Bool;
	/**
		Returns [code]true[/code] if there is a local override for a theme constant with the specified [param name] in this [Control] node.
		See [method add_theme_constant_override].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("has_theme_constant_override")
	public function has_theme_constant_override(name:godot.StringName):Bool;
	/**
		Returns [code]true[/code] if there is a matching [Theme] in the tree that has an icon item with the specified [param name] and [param theme_type].
		See [method Control.get_theme_color] for details.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866386512)
	@:hash_compatibility([1187511791])
	@:nativeName("has_theme_icon")
	@:argMeta(1, ":default_value"("&\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("&\"\"")) #end
	public function has_theme_icon(name:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?theme_type:godot.StringName):Bool;
	/**
		Returns [code]true[/code] if there is a matching [Theme] in the tree that has a stylebox item with the specified [param name] and [param theme_type].
		See [method Control.get_theme_color] for details.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866386512)
	@:hash_compatibility([1187511791])
	@:nativeName("has_theme_stylebox")
	@:argMeta(1, ":default_value"("&\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("&\"\"")) #end
	public function has_theme_stylebox(name:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?theme_type:godot.StringName):Bool;
	/**
		Returns [code]true[/code] if there is a matching [Theme] in the tree that has a font item with the specified [param name] and [param theme_type].
		See [method Control.get_theme_color] for details.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866386512)
	@:hash_compatibility([1187511791])
	@:nativeName("has_theme_font")
	@:argMeta(1, ":default_value"("&\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("&\"\"")) #end
	public function has_theme_font(name:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?theme_type:godot.StringName):Bool;
	/**
		Returns [code]true[/code] if there is a matching [Theme] in the tree that has a font size item with the specified [param name] and [param theme_type].
		See [method Control.get_theme_color] for details.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866386512)
	@:hash_compatibility([1187511791])
	@:nativeName("has_theme_font_size")
	@:argMeta(1, ":default_value"("&\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("&\"\"")) #end
	public function has_theme_font_size(name:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?theme_type:godot.StringName):Bool;
	/**
		Returns [code]true[/code] if there is a matching [Theme] in the tree that has a color item with the specified [param name] and [param theme_type].
		See [method Control.get_theme_color] for details.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866386512)
	@:hash_compatibility([1187511791])
	@:nativeName("has_theme_color")
	@:argMeta(1, ":default_value"("&\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("&\"\"")) #end
	public function has_theme_color(name:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?theme_type:godot.StringName):Bool;
	/**
		Returns [code]true[/code] if there is a matching [Theme] in the tree that has a constant item with the specified [param name] and [param theme_type].
		See [method Control.get_theme_color] for details.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866386512)
	@:hash_compatibility([1187511791])
	@:nativeName("has_theme_constant")
	@:argMeta(1, ":default_value"("&\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("&\"\"")) #end
	public function has_theme_constant(name:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?theme_type:godot.StringName):Bool;
	/**
		Returns the default base scale value from the first matching [Theme] in the tree if that [Theme] has a valid [member Theme.default_base_scale] value.
		See [method Control.get_theme_color] for details.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_theme_default_base_scale")
	public function get_theme_default_base_scale():Float;
	/**
		Returns the default font from the first matching [Theme] in the tree if that [Theme] has a valid [member Theme.default_font] value.
		See [method Control.get_theme_color] for details.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3229501585.)
	@:hash_compatibility(null)
	@:nativeName("get_theme_default_font")
	public function get_theme_default_font():godot.Font;
	/**
		Returns the default font size value from the first matching [Theme] in the tree if that [Theme] has a valid [member Theme.default_font_size] value.
		See [method Control.get_theme_color] for details.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_theme_default_font_size")
	public function get_theme_default_font_size():Int;
	/**
		Returns the ID of the window.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_window_id")
	public function get_window_id():Int;
#if use_properties
	public extern inline function set_accessibility_name(v: String): String {
		set_accessibility_name_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_accessibility_name")
	@:native("set_accessibility_name")
	public function set_accessibility_name_impl(name:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_accessibility_name")
	public function set_accessibility_name(name:String):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_accessibility_name")
	public function get_accessibility_name():String;
#if use_properties
	public extern inline function set_accessibility_description(v: String): String {
		set_accessibility_description_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_accessibility_description")
	@:native("set_accessibility_description")
	public function set_accessibility_description_impl(description:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_accessibility_description")
	public function set_accessibility_description(description:String):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_accessibility_description")
	public function get_accessibility_description():String;
	/**
		Returns the focused window.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1835468782)
	@:hash_compatibility(null)
	@:nativeName("get_focused_window")
	public static function get_focused_window():godot.Window;
	/**
		Sets layout direction and text writing direction. Right-to-left layouts are necessary for certain languages (e.g. Arabic and Hebrew).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3094704184.)
	@:hash_compatibility(null)
	@:nativeName("set_layout_direction")
	public function set_layout_direction(direction:godot.Window_LayoutDirection):Void;
	/**
		Returns layout direction and text writing direction.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3909617982.)
	@:hash_compatibility(null)
	@:nativeName("get_layout_direction")
	public function get_layout_direction():godot.Window_LayoutDirection;
	/**
		Returns [code]true[/code] if the layout is right-to-left.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_layout_rtl")
	public function is_layout_rtl():Bool;
#if use_properties
	public extern inline function set_auto_translate(v: Bool): Bool {
		set_auto_translate_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_auto_translate")
	@:native("set_auto_translate")
	public function set_auto_translate_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_auto_translate")
	public function set_auto_translate(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_auto_translating")
	@:native("is_auto_translating")
	public function get_auto_translate():Bool;
	/**
		Enables font oversampling. This makes fonts look better when they are scaled up.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_use_font_oversampling")
	public function set_use_font_oversampling(enable:Bool):Void;
	/**
		Returns [code]true[/code] if font oversampling is enabled. See [method set_use_font_oversampling].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_using_font_oversampling")
	public function is_using_font_oversampling():Bool;
	/**
		Shows the [Window] and makes it transient (see [member transient]). If [param rect] is provided, it will be set as the [Window]'s size. Fails if called on the main window.
		If [member ProjectSettings.display/window/subwindows/embed_subwindows] is [code]true[/code] (single-window mode), [param rect]'s coordinates are global and relative to the main window's top-left corner (excluding window decorations). If [param rect]'s position coordinates are negative, the window will be located outside the main window and may not be visible as a result.
		If [member ProjectSettings.display/window/subwindows/embed_subwindows] is [code]false[/code] (multi-window mode), [param rect]'s coordinates are global and relative to the top-left corner of the leftmost screen. If [param rect]'s position coordinates are negative, the window will be placed at the top-left corner of the screen.
		[b]Note:[/b] [param rect] must be in global coordinates if specified.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1680304321)
	@:hash_compatibility(null)
	@:nativeName("popup")
	@:argMeta(0, ":default_value"("Rect2i(0, 0, 0, 0)"))
	#if gdscript @:argMeta(0, ":noNullPad"("Rect2i(0, 0, 0, 0)")) #end
	public function popup(@:default_value("Rect2i(0, 0, 0, 0)") #if gdscript @:noNullPad("Rect2i(0, 0, 0, 0)") #end ?rect:godot.Rect2i):Void;
	/**
		Popups the [Window] with a position shifted by parent [Window]'s position. If the [Window] is embedded, has the same effect as [method popup].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1763793166)
	@:hash_compatibility(null)
	@:nativeName("popup_on_parent")
	public function popup_on_parent(parent_rect:godot.Rect2i):Void;
	/**
		Popups the [Window] at the center of the current screen, with optionally given minimum size. If the [Window] is embedded, it will be centered in the parent [Viewport] instead.
		[b]Note:[/b] Calling it with the default value of [param minsize] is equivalent to calling it with [member size].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3447975422.)
	@:hash_compatibility(null)
	@:nativeName("popup_centered")
	@:argMeta(0, ":default_value"("Vector2i(0, 0)"))
	#if gdscript @:argMeta(0, ":noNullPad"("Vector2i(0, 0)")) #end
	public function popup_centered(@:default_value("Vector2i(0, 0)") #if gdscript @:noNullPad("Vector2i(0, 0)") #end ?minsize:godot.Vector2i):Void;
	/**
		If [Window] is embedded, popups the [Window] centered inside its embedder and sets its size as a [param ratio] of embedder's size.
		If [Window] is a native window, popups the [Window] centered inside the screen of its parent [Window] and sets its size as a [param ratio] of the screen size.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1014814997)
	@:hash_compatibility(null)
	@:nativeName("popup_centered_ratio")
	@:argMeta(0, ":meta"("float"))
	@:argMeta(0, ":default_value"("0.8"))
	#if gdscript @:argMeta(0, ":noNullPad"("0.8")) #end
	public function popup_centered_ratio(@:meta("float") @:default_value("0.8") #if gdscript @:noNullPad("0.8") #end ratio:Float = 0.8):Void;
	/**
		Popups the [Window] centered inside its parent [Window]. [param fallback_ratio] determines the maximum size of the [Window], in relation to its parent.
		[b]Note:[/b] Calling it with the default value of [param minsize] is equivalent to calling it with [member size].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2613752477.)
	@:hash_compatibility(null)
	@:nativeName("popup_centered_clamped")
	@:argMeta(0, ":default_value"("Vector2i(0, 0)"))
	#if gdscript @:argMeta(0, ":noNullPad"("Vector2i(0, 0)")) #end
	@:argMeta(1, ":meta"("float"))
	@:argMeta(1, ":default_value"("0.75"))
	#if gdscript @:argMeta(1, ":noNullPad"("0.75")) #end
	public function popup_centered_clamped(@:default_value("Vector2i(0, 0)") #if gdscript @:noNullPad("Vector2i(0, 0)") #end ?minsize:godot.Vector2i, @:meta("float") @:default_value("0.75") #if gdscript @:noNullPad("0.75") #end fallback_ratio:Float = 0.75):Void;
	/**
		Attempts to parent this dialog to the last exclusive window relative to [param from_node], and then calls [method Window.popup] on it. The dialog must have no current parent, otherwise the method fails.
		See also [method set_unparent_when_invisible] and [method Node.get_last_exclusive_window].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2134721627)
	@:hash_compatibility([1728044812])
	@:nativeName("popup_exclusive")
	@:argMeta(1, ":default_value"("Rect2i(0, 0, 0, 0)"))
	#if gdscript @:argMeta(1, ":noNullPad"("Rect2i(0, 0, 0, 0)")) #end
	public function popup_exclusive(from_node:godot.Node, @:default_value("Rect2i(0, 0, 0, 0)") #if gdscript @:noNullPad("Rect2i(0, 0, 0, 0)") #end ?rect:godot.Rect2i):Void;
	/**
		Attempts to parent this dialog to the last exclusive window relative to [param from_node], and then calls [method Window.popup_on_parent] on it. The dialog must have no current parent, otherwise the method fails.
		See also [method set_unparent_when_invisible] and [method Node.get_last_exclusive_window].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2344671043.)
	@:hash_compatibility(null)
	@:nativeName("popup_exclusive_on_parent")
	public function popup_exclusive_on_parent(from_node:godot.Node, parent_rect:godot.Rect2i):Void;
	/**
		Attempts to parent this dialog to the last exclusive window relative to [param from_node], and then calls [method Window.popup_centered] on it. The dialog must have no current parent, otherwise the method fails.
		See also [method set_unparent_when_invisible] and [method Node.get_last_exclusive_window].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3357594017.)
	@:hash_compatibility([2561668109.])
	@:nativeName("popup_exclusive_centered")
	@:argMeta(1, ":default_value"("Vector2i(0, 0)"))
	#if gdscript @:argMeta(1, ":noNullPad"("Vector2i(0, 0)")) #end
	public function popup_exclusive_centered(from_node:godot.Node, @:default_value("Vector2i(0, 0)") #if gdscript @:noNullPad("Vector2i(0, 0)") #end ?minsize:godot.Vector2i):Void;
	/**
		Attempts to parent this dialog to the last exclusive window relative to [param from_node], and then calls [method Window.popup_centered_ratio] on it. The dialog must have no current parent, otherwise the method fails.
		See also [method set_unparent_when_invisible] and [method Node.get_last_exclusive_window].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2284776287.)
	@:hash_compatibility([4257659513.])
	@:nativeName("popup_exclusive_centered_ratio")
	@:argMeta(1, ":meta"("float"))
	@:argMeta(1, ":default_value"("0.8"))
	#if gdscript @:argMeta(1, ":noNullPad"("0.8")) #end
	public function popup_exclusive_centered_ratio(from_node:godot.Node, @:meta("float") @:default_value("0.8") #if gdscript @:noNullPad("0.8") #end ratio:Float = 0.8):Void;
	/**
		Attempts to parent this dialog to the last exclusive window relative to [param from_node], and then calls [method Window.popup_centered_clamped] on it. The dialog must have no current parent, otherwise the method fails.
		See also [method set_unparent_when_invisible] and [method Node.get_last_exclusive_window].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2612708785.)
	@:hash_compatibility([224798062])
	@:nativeName("popup_exclusive_centered_clamped")
	@:argMeta(1, ":default_value"("Vector2i(0, 0)"))
	#if gdscript @:argMeta(1, ":noNullPad"("Vector2i(0, 0)")) #end
	@:argMeta(2, ":meta"("float"))
	@:argMeta(2, ":default_value"("0.75"))
	#if gdscript @:argMeta(2, ":noNullPad"("0.75")) #end
	public function popup_exclusive_centered_clamped(from_node:godot.Node, @:default_value("Vector2i(0, 0)") #if gdscript @:noNullPad("Vector2i(0, 0)") #end ?minsize:godot.Vector2i, @:meta("float") @:default_value("0.75") #if gdscript @:noNullPad("0.75") #end fallback_ratio:Float = 0.75):Void;
	/**
		Signal arguments: (event: InputEvent)
		
		Emitted when the [Window] is currently focused and receives any input, passing the received event as an argument. The event's position, if present, is in the embedder's coordinate system.
	**/
	@:signal
	@:nativeName("window_input")
	@:signal_arg(0, "event", "InputEvent")
	public var window_input : godot.Signal;
	/**
		Signal arguments: (event: InputEvent)
		
		Emitted when the mouse event is received by the custom decoration area defined by [member nonclient_area], and normal input to the window is blocked (such as when it has an exclusive child opened). [param event]'s position is in the embedder's coordinate system.
	**/
	@:signal
	@:nativeName("nonclient_window_input")
	@:signal_arg(0, "event", "InputEvent")
	public var nonclient_window_input : godot.Signal;
	/**
		Signal arguments: (files: PackedStringArray)
		
		Emitted when files are dragged from the OS file manager and dropped in the game window. The argument is a list of file paths.
		[codeblock]
		func _ready():
			get_window().files_dropped.connect(on_files_dropped)
		
		func on_files_dropped(files):
			print(files)
		[/codeblock]
		[b]Note:[/b] This signal only works with native windows, i.e. the main window and [Window]-derived nodes when [member Viewport.gui_embed_subwindows] is disabled in the main viewport.
	**/
	@:signal
	@:nativeName("files_dropped")
	@:signal_arg(0, "files", "PackedStringArray")
	public var files_dropped : godot.Signal;
	/**
		Emitted when the mouse cursor enters the [Window]'s visible area, that is not occluded behind other [Control]s or windows, provided its [member Viewport.gui_disable_input] is [code]false[/code] and regardless if it's currently focused or not.
	**/
	@:signal
	@:nativeName("mouse_entered")
	public var mouse_entered : godot.Signal;
	/**
		Emitted when the mouse cursor leaves the [Window]'s visible area, that is not occluded behind other [Control]s or windows, provided its [member Viewport.gui_disable_input] is [code]false[/code] and regardless if it's currently focused or not.
	**/
	@:signal
	@:nativeName("mouse_exited")
	public var mouse_exited : godot.Signal;
	/**
		Emitted when the [Window] gains focus.
	**/
	@:signal
	@:nativeName("focus_entered")
	public var focus_entered : godot.Signal;
	/**
		Emitted when the [Window] loses its focus.
	**/
	@:signal
	@:nativeName("focus_exited")
	public var focus_exited : godot.Signal;
	/**
		Emitted when the [Window]'s close button is pressed or when [member popup_window] is enabled and user clicks outside the window.
		This signal can be used to handle window closing, e.g. by connecting it to [method hide].
	**/
	@:signal
	@:nativeName("close_requested")
	public var close_requested : godot.Signal;
	/**
		Emitted when a go back request is sent (e.g. pressing the "Back" button on Android), right after [constant Node.NOTIFICATION_WM_GO_BACK_REQUEST].
	**/
	@:signal
	@:nativeName("go_back_requested")
	public var go_back_requested : godot.Signal;
	/**
		Emitted when [Window] is made visible or disappears.
	**/
	@:signal
	@:nativeName("visibility_changed")
	public var visibility_changed : godot.Signal;
	/**
		Emitted right after [method popup] call, before the [Window] appears or does anything.
	**/
	@:signal
	@:nativeName("about_to_popup")
	public var about_to_popup : godot.Signal;
	/**
		Emitted when the [constant NOTIFICATION_THEME_CHANGED] notification is sent.
	**/
	@:signal
	@:nativeName("theme_changed")
	public var theme_changed : godot.Signal;
	/**
		Emitted when the [Window]'s DPI changes as a result of OS-level changes (e.g. moving the window from a Retina display to a lower resolution one).
		[b]Note:[/b] Only implemented on macOS and Linux (Wayland).
	**/
	@:signal
	@:nativeName("dpi_changed")
	public var dpi_changed : godot.Signal;
	/**
		Emitted when window title bar decorations are changed, e.g. macOS window enter/exit full screen mode, or extend-to-title flag is changed.
	**/
	@:signal
	@:nativeName("titlebar_changed")
	public var titlebar_changed : godot.Signal;
	/**
		Emitted when window title bar text is changed.
	**/
	@:signal
	@:nativeName("title_changed")
	public var title_changed : godot.Signal;
	/**
		Signal arguments: (output_max_linear_value: float)
		
		Emitted when the output max linear value returned by [method Window.get_output_max_linear_value] has changed. This occurs when HDR output is enabled or disabled and when any HDR output luminance values of the window have changed, such as when the player adjusts their screen brightness setting or moves the window to a different screen. [param output_max_linear_value] is the new value.
	**/
	@:signal
	@:nativeName("output_max_linear_value_changed")
	@:signal_arg(0, "output_max_linear_value", "float")
	public var output_max_linear_value_changed : godot.Signal;
}