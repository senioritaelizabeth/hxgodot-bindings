/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[DisplayServer] handles everything related to window management. It is separated from [OS] as a single operating system may support multiple display servers.
	[b]Headless mode:[/b] Starting the engine with the [code]--headless[/code] [url=$DOCS_URL/tutorials/editor/command_line_tutorial.html]command line argument[/url] disables all rendering and window management functions. Most functions from [DisplayServer] will return dummy values in this case.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(false) @:api_type("core") @:is_resource(false) @:is_node(false) extern class DisplayServer extends godot.Object {
	/**
		The ID that refers to a screen that does not exist. This is returned by some [DisplayServer] methods if no screen matches the requested result.
	**/
	public static var INVALID_SCREEN : Int;
	/**
		Represents the screen containing the mouse pointer.
		[b]Note:[/b] On Android, iOS, Web, and Linux (Wayland), this constant always represents the screen at index [code]0[/code].
	**/
	public static var SCREEN_WITH_MOUSE_FOCUS : Int;
	/**
		Represents the screen containing the window with the keyboard focus.
		[b]Note:[/b] On Android, iOS, Web, and Linux (Wayland), this constant always represents the screen at index [code]0[/code].
	**/
	public static var SCREEN_WITH_KEYBOARD_FOCUS : Int;
	/**
		Represents the primary screen.
		[b]Note:[/b] On Android, iOS, Web, and Linux (Wayland), this constant always represents the screen at index [code]0[/code].
	**/
	public static var SCREEN_PRIMARY : Int;
	/**
		Represents the screen where the main window is located. This is usually the default value in functions that allow specifying one of several screens.
		[b]Note:[/b] On Android, iOS, Web, and Linux (Wayland), this constant always represents the screen at index [code]0[/code].
	**/
	public static var SCREEN_OF_MAIN_WINDOW : Int;
	/**
		The ID of the main window spawned by the engine, which can be passed to methods expecting a [code]window_id[/code].
	**/
	public static var MAIN_WINDOW_ID : Int;
	/**
		The ID that refers to a nonexistent window. This is returned by some [DisplayServer] methods if no window matches the requested result.
	**/
	public static var INVALID_WINDOW_ID : Int;
	/**
		The ID that refers to a nonexistent application status indicator.
	**/
	public static var INVALID_INDICATOR_ID : Int;
	/**
		Returns [code]true[/code] if the specified [param feature] is supported by the current [DisplayServer], [code]false[/code] otherwise.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(334065950)
	@:hash_compatibility(null)
	@:nativeName("has_feature")
	public static function has_feature(feature:godot.DisplayServer_Feature):Bool;
	/**
		Returns the name of the [DisplayServer] currently in use. Most operating systems only have a single [DisplayServer], but Linux has access to more than one [DisplayServer] (currently X11 and Wayland).
		The names of built-in display servers are [code]Windows[/code], [code]macOS[/code], [code]X11[/code] (Linux), [code]Wayland[/code] (Linux), [code]Android[/code], [code]iOS[/code], [code]web[/code] (HTML5), and [code]headless[/code] (when started with the [code]--headless[/code] [url=$DOCS_URL/tutorials/editor/command_line_tutorial.html]command line argument[/url]).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_name")
	public static function get_name():String;
	/**
		Sets native help system search callbacks.
		[param search_callback] has the following arguments: [code]String search_string, int result_limit[/code] and return a [Dictionary] with "key, display name" pairs for the search results. Called when the user enters search terms in the [code]Help[/code] menu.
		[param action_callback] has the following arguments: [code]String key[/code]. Called when the user selects a search result in the [code]Help[/code] menu.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1687350599)
	@:hash_compatibility(null)
	@:nativeName("help_set_search_callbacks")
	public static function help_set_search_callbacks(search_callback:godot.Callable, action_callback:godot.Callable):Void;
	/**
		Registers callables to emit when the menu is respectively about to show or closed. Callback methods should have zero arguments.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3893727526.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_set_popup_callbacks")
	public static function global_menu_set_popup_callbacks(menu_root:String, open_callback:godot.Callable, close_callback:godot.Callable):Void;
	/**
		Adds an item that will act as a submenu of the global menu [param menu_root]. The [param submenu] argument is the ID of the global menu root that will be shown when the item is clicked.
		Returns index of the inserted item, it's not guaranteed to be the same as [param index] value.
		[b]Note:[/b] This method is implemented only on macOS.
		[b]Supported system menu IDs:[/b]
		[codeblock lang=text]
		"_main" - Main menu (macOS).
		"_dock" - Dock popup menu (macOS).
		"_apple" - Apple menu (macOS, custom items added before "Services").
		"_window" - Window menu (macOS, custom items added after "Bring All to Front").
		"_help" - Help menu (macOS).
		[/codeblock]
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2828985934.)
	@:hash_compatibility([3806306913.])
	@:nativeName("global_menu_add_submenu_item")
	@:argMeta(3, ":meta"("int32"))
	@:argMeta(3, ":default_value"("-1"))
	#if gdscript @:argMeta(3, ":noNullPad"("-1")) #end
	public static function global_menu_add_submenu_item(menu_root:String, label:String, submenu:String, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end index:Int = -1):Int;
	/**
		Adds a new item with text [param label] to the global menu with ID [param menu_root].
		Returns index of the inserted item, it's not guaranteed to be the same as [param index] value.
		An [param accelerator] can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the menu button even if it's not currently open. The [param accelerator] is generally a combination of [enum KeyModifierMask]s and [enum Key]s using bitwise OR such as [code]KEY_MASK_CTRL | KEY_A[/code] ([kbd]Ctrl + A[/kbd]).
		[b]Note:[/b] The [param callback] and [param key_callback] Callables need to accept exactly one Variant parameter, the parameter passed to the Callables will be the value passed to [param tag].
		[b]Note:[/b] This method is implemented only on macOS.
		[b]Supported system menu IDs:[/b]
		[codeblock lang=text]
		"_main" - Main menu (macOS).
		"_dock" - Dock popup menu (macOS).
		"_apple" - Apple menu (macOS, custom items added before "Services").
		"_window" - Window menu (macOS, custom items added after "Bring All to Front").
		"_help" - Help menu (macOS).
		[/codeblock]
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3616842746.)
	@:hash_compatibility([3415468211., 3401266716.])
	@:nativeName("global_menu_add_item")
	@:argMeta(2, ":default_value"("Callable()"))
	#if gdscript @:argMeta(2, ":noNullPad"("Callable()")) #end
	@:argMeta(3, ":default_value"("Callable()"))
	#if gdscript @:argMeta(3, ":noNullPad"("Callable()")) #end
	@:argMeta(4, ":default_value"("null"))
	#if gdscript @:argMeta(4, ":noNullPad"("null")) #end
	@:argMeta(5, ":default_value"("Key.KEY_NONE"))
	#if gdscript @:argMeta(5, ":noNullPad"("Key.KEY_NONE")) #end
	@:argMeta(6, ":meta"("int32"))
	@:argMeta(6, ":default_value"("-1"))
	#if gdscript @:argMeta(6, ":noNullPad"("-1")) #end
	public static function global_menu_add_item(menu_root:String, label:String, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?callback:godot.Callable, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?key_callback:godot.Callable, @:default_value("null") #if gdscript @:noNullPad("null") #end tag:Dynamic = null, @:default_value("Key.KEY_NONE") #if gdscript @:noNullPad("Key.KEY_NONE") #end accelerator:godot.Key = godot.Key.KEY_NONE, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end index:Int = -1):Int;
	/**
		Adds a new checkable item with text [param label] to the global menu with ID [param menu_root].
		Returns index of the inserted item, it's not guaranteed to be the same as [param index] value.
		An [param accelerator] can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the menu button even if it's not currently open. The [param accelerator] is generally a combination of [enum KeyModifierMask]s and [enum Key]s using bitwise OR such as [code]KEY_MASK_CTRL | KEY_A[/code] ([kbd]Ctrl + A[/kbd]).
		[b]Note:[/b] The [param callback] and [param key_callback] Callables need to accept exactly one Variant parameter, the parameter passed to the Callables will be the value passed to [param tag].
		[b]Note:[/b] This method is implemented only on macOS.
		[b]Supported system menu IDs:[/b]
		[codeblock lang=text]
		"_main" - Main menu (macOS).
		"_dock" - Dock popup menu (macOS).
		"_apple" - Apple menu (macOS, custom items added before "Services").
		"_window" - Window menu (macOS, custom items added after "Bring All to Front").
		"_help" - Help menu (macOS).
		[/codeblock]
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3616842746.)
	@:hash_compatibility([3415468211., 3401266716.])
	@:nativeName("global_menu_add_check_item")
	@:argMeta(2, ":default_value"("Callable()"))
	#if gdscript @:argMeta(2, ":noNullPad"("Callable()")) #end
	@:argMeta(3, ":default_value"("Callable()"))
	#if gdscript @:argMeta(3, ":noNullPad"("Callable()")) #end
	@:argMeta(4, ":default_value"("null"))
	#if gdscript @:argMeta(4, ":noNullPad"("null")) #end
	@:argMeta(5, ":default_value"("Key.KEY_NONE"))
	#if gdscript @:argMeta(5, ":noNullPad"("Key.KEY_NONE")) #end
	@:argMeta(6, ":meta"("int32"))
	@:argMeta(6, ":default_value"("-1"))
	#if gdscript @:argMeta(6, ":noNullPad"("-1")) #end
	public static function global_menu_add_check_item(menu_root:String, label:String, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?callback:godot.Callable, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?key_callback:godot.Callable, @:default_value("null") #if gdscript @:noNullPad("null") #end tag:Dynamic = null, @:default_value("Key.KEY_NONE") #if gdscript @:noNullPad("Key.KEY_NONE") #end accelerator:godot.Key = godot.Key.KEY_NONE, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end index:Int = -1):Int;
	/**
		Adds a new item with text [param label] and icon [param icon] to the global menu with ID [param menu_root].
		Returns index of the inserted item, it's not guaranteed to be the same as [param index] value.
		An [param accelerator] can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the menu button even if it's not currently open. The [param accelerator] is generally a combination of [enum KeyModifierMask]s and [enum Key]s using bitwise OR such as [code]KEY_MASK_CTRL | KEY_A[/code] ([kbd]Ctrl + A[/kbd]).
		[b]Note:[/b] The [param callback] and [param key_callback] Callables need to accept exactly one Variant parameter, the parameter passed to the Callables will be the value passed to [param tag].
		[b]Note:[/b] This method is implemented only on macOS.
		[b]Supported system menu IDs:[/b]
		[codeblock lang=text]
		"_main" - Main menu (macOS).
		"_dock" - Dock popup menu (macOS).
		"_apple" - Apple menu (macOS, custom items added before "Services").
		"_window" - Window menu (macOS, custom items added after "Bring All to Front").
		"_help" - Help menu (macOS).
		[/codeblock]
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3867083847.)
	@:hash_compatibility([1700867534, 4245856523.])
	@:nativeName("global_menu_add_icon_item")
	@:argMeta(3, ":default_value"("Callable()"))
	#if gdscript @:argMeta(3, ":noNullPad"("Callable()")) #end
	@:argMeta(4, ":default_value"("Callable()"))
	#if gdscript @:argMeta(4, ":noNullPad"("Callable()")) #end
	@:argMeta(5, ":default_value"("null"))
	#if gdscript @:argMeta(5, ":noNullPad"("null")) #end
	@:argMeta(6, ":default_value"("Key.KEY_NONE"))
	#if gdscript @:argMeta(6, ":noNullPad"("Key.KEY_NONE")) #end
	@:argMeta(7, ":meta"("int32"))
	@:argMeta(7, ":default_value"("-1"))
	#if gdscript @:argMeta(7, ":noNullPad"("-1")) #end
	public static function global_menu_add_icon_item(menu_root:String, icon:godot.Texture2D, label:String, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?callback:godot.Callable, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?key_callback:godot.Callable, @:default_value("null") #if gdscript @:noNullPad("null") #end tag:Dynamic = null, @:default_value("Key.KEY_NONE") #if gdscript @:noNullPad("Key.KEY_NONE") #end accelerator:godot.Key = godot.Key.KEY_NONE, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end index:Int = -1):Int;
	/**
		Adds a new checkable item with text [param label] and icon [param icon] to the global menu with ID [param menu_root].
		Returns index of the inserted item, it's not guaranteed to be the same as [param index] value.
		An [param accelerator] can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the menu button even if it's not currently open. The [param accelerator] is generally a combination of [enum KeyModifierMask]s and [enum Key]s using bitwise OR such as [code]KEY_MASK_CTRL | KEY_A[/code] ([kbd]Ctrl + A[/kbd]).
		[b]Note:[/b] The [param callback] and [param key_callback] Callables need to accept exactly one Variant parameter, the parameter passed to the Callables will be the value passed to [param tag].
		[b]Note:[/b] This method is implemented only on macOS.
		[b]Supported system menu IDs:[/b]
		[codeblock lang=text]
		"_main" - Main menu (macOS).
		"_dock" - Dock popup menu (macOS).
		"_apple" - Apple menu (macOS, custom items added before "Services").
		"_window" - Window menu (macOS, custom items added after "Bring All to Front").
		"_help" - Help menu (macOS).
		[/codeblock]
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3867083847.)
	@:hash_compatibility([1700867534, 4245856523.])
	@:nativeName("global_menu_add_icon_check_item")
	@:argMeta(3, ":default_value"("Callable()"))
	#if gdscript @:argMeta(3, ":noNullPad"("Callable()")) #end
	@:argMeta(4, ":default_value"("Callable()"))
	#if gdscript @:argMeta(4, ":noNullPad"("Callable()")) #end
	@:argMeta(5, ":default_value"("null"))
	#if gdscript @:argMeta(5, ":noNullPad"("null")) #end
	@:argMeta(6, ":default_value"("Key.KEY_NONE"))
	#if gdscript @:argMeta(6, ":noNullPad"("Key.KEY_NONE")) #end
	@:argMeta(7, ":meta"("int32"))
	@:argMeta(7, ":default_value"("-1"))
	#if gdscript @:argMeta(7, ":noNullPad"("-1")) #end
	public static function global_menu_add_icon_check_item(menu_root:String, icon:godot.Texture2D, label:String, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?callback:godot.Callable, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?key_callback:godot.Callable, @:default_value("null") #if gdscript @:noNullPad("null") #end tag:Dynamic = null, @:default_value("Key.KEY_NONE") #if gdscript @:noNullPad("Key.KEY_NONE") #end accelerator:godot.Key = godot.Key.KEY_NONE, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end index:Int = -1):Int;
	/**
		Adds a new radio-checkable item with text [param label] to the global menu with ID [param menu_root].
		Returns index of the inserted item, it's not guaranteed to be the same as [param index] value.
		An [param accelerator] can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the menu button even if it's not currently open. The [param accelerator] is generally a combination of [enum KeyModifierMask]s and [enum Key]s using bitwise OR such as [code]KEY_MASK_CTRL | KEY_A[/code] ([kbd]Ctrl + A[/kbd]).
		[b]Note:[/b] Radio-checkable items just display a checkmark, but don't have any built-in checking behavior and must be checked/unchecked manually. See [method global_menu_set_item_checked] for more info on how to control it.
		[b]Note:[/b] The [param callback] and [param key_callback] Callables need to accept exactly one Variant parameter, the parameter passed to the Callables will be the value passed to [param tag].
		[b]Note:[/b] This method is implemented only on macOS.
		[b]Supported system menu IDs:[/b]
		[codeblock lang=text]
		"_main" - Main menu (macOS).
		"_dock" - Dock popup menu (macOS).
		"_apple" - Apple menu (macOS, custom items added before "Services").
		"_window" - Window menu (macOS, custom items added after "Bring All to Front").
		"_help" - Help menu (macOS).
		[/codeblock]
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3616842746.)
	@:hash_compatibility([3415468211., 3401266716.])
	@:nativeName("global_menu_add_radio_check_item")
	@:argMeta(2, ":default_value"("Callable()"))
	#if gdscript @:argMeta(2, ":noNullPad"("Callable()")) #end
	@:argMeta(3, ":default_value"("Callable()"))
	#if gdscript @:argMeta(3, ":noNullPad"("Callable()")) #end
	@:argMeta(4, ":default_value"("null"))
	#if gdscript @:argMeta(4, ":noNullPad"("null")) #end
	@:argMeta(5, ":default_value"("Key.KEY_NONE"))
	#if gdscript @:argMeta(5, ":noNullPad"("Key.KEY_NONE")) #end
	@:argMeta(6, ":meta"("int32"))
	@:argMeta(6, ":default_value"("-1"))
	#if gdscript @:argMeta(6, ":noNullPad"("-1")) #end
	public static function global_menu_add_radio_check_item(menu_root:String, label:String, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?callback:godot.Callable, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?key_callback:godot.Callable, @:default_value("null") #if gdscript @:noNullPad("null") #end tag:Dynamic = null, @:default_value("Key.KEY_NONE") #if gdscript @:noNullPad("Key.KEY_NONE") #end accelerator:godot.Key = godot.Key.KEY_NONE, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end index:Int = -1):Int;
	/**
		Adds a new radio-checkable item with text [param label] and icon [param icon] to the global menu with ID [param menu_root].
		Returns index of the inserted item, it's not guaranteed to be the same as [param index] value.
		An [param accelerator] can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the menu button even if it's not currently open. The [param accelerator] is generally a combination of [enum KeyModifierMask]s and [enum Key]s using bitwise OR such as [code]KEY_MASK_CTRL | KEY_A[/code] ([kbd]Ctrl + A[/kbd]).
		[b]Note:[/b] Radio-checkable items just display a checkmark, but don't have any built-in checking behavior and must be checked/unchecked manually. See [method global_menu_set_item_checked] for more info on how to control it.
		[b]Note:[/b] The [param callback] and [param key_callback] Callables need to accept exactly one Variant parameter, the parameter passed to the Callables will be the value passed to [param tag].
		[b]Note:[/b] This method is implemented only on macOS.
		[b]Supported system menu IDs:[/b]
		[codeblock lang=text]
		"_main" - Main menu (macOS).
		"_dock" - Dock popup menu (macOS).
		"_apple" - Apple menu (macOS, custom items added before "Services").
		"_window" - Window menu (macOS, custom items added after "Bring All to Front").
		"_help" - Help menu (macOS).
		[/codeblock]
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3867083847.)
	@:hash_compatibility([1700867534, 4245856523.])
	@:nativeName("global_menu_add_icon_radio_check_item")
	@:argMeta(3, ":default_value"("Callable()"))
	#if gdscript @:argMeta(3, ":noNullPad"("Callable()")) #end
	@:argMeta(4, ":default_value"("Callable()"))
	#if gdscript @:argMeta(4, ":noNullPad"("Callable()")) #end
	@:argMeta(5, ":default_value"("null"))
	#if gdscript @:argMeta(5, ":noNullPad"("null")) #end
	@:argMeta(6, ":default_value"("Key.KEY_NONE"))
	#if gdscript @:argMeta(6, ":noNullPad"("Key.KEY_NONE")) #end
	@:argMeta(7, ":meta"("int32"))
	@:argMeta(7, ":default_value"("-1"))
	#if gdscript @:argMeta(7, ":noNullPad"("-1")) #end
	public static function global_menu_add_icon_radio_check_item(menu_root:String, icon:godot.Texture2D, label:String, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?callback:godot.Callable, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?key_callback:godot.Callable, @:default_value("null") #if gdscript @:noNullPad("null") #end tag:Dynamic = null, @:default_value("Key.KEY_NONE") #if gdscript @:noNullPad("Key.KEY_NONE") #end accelerator:godot.Key = godot.Key.KEY_NONE, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end index:Int = -1):Int;
	/**
		Adds a new item with text [param label] to the global menu with ID [param menu_root].
		Contrarily to normal binary items, multistate items can have more than two states, as defined by [param max_states]. Each press or activate of the item will increase the state by one. The default value is defined by [param default_state].
		Returns index of the inserted item, it's not guaranteed to be the same as [param index] value.
		An [param accelerator] can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the menu button even if it's not currently open. The [param accelerator] is generally a combination of [enum KeyModifierMask]s and [enum Key]s using bitwise OR such as [code]KEY_MASK_CTRL | KEY_A[/code] ([kbd]Ctrl + A[/kbd]).
		[b]Note:[/b] By default, there's no indication of the current item state, it should be changed manually.
		[b]Note:[/b] The [param callback] and [param key_callback] Callables need to accept exactly one Variant parameter, the parameter passed to the Callables will be the value passed to [param tag].
		[b]Note:[/b] This method is implemented only on macOS.
		[b]Supported system menu IDs:[/b]
		[codeblock lang=text]
		"_main" - Main menu (macOS).
		"_dock" - Dock popup menu (macOS).
		"_apple" - Apple menu (macOS, custom items added before "Services").
		"_window" - Window menu (macOS, custom items added after "Bring All to Front").
		"_help" - Help menu (macOS).
		[/codeblock]
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3297554655.)
	@:hash_compatibility([635750054, 3431222859.])
	@:nativeName("global_menu_add_multistate_item")
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(3, ":meta"("int32"))
	@:argMeta(4, ":default_value"("Callable()"))
	#if gdscript @:argMeta(4, ":noNullPad"("Callable()")) #end
	@:argMeta(5, ":default_value"("Callable()"))
	#if gdscript @:argMeta(5, ":noNullPad"("Callable()")) #end
	@:argMeta(6, ":default_value"("null"))
	#if gdscript @:argMeta(6, ":noNullPad"("null")) #end
	@:argMeta(7, ":default_value"("Key.KEY_NONE"))
	#if gdscript @:argMeta(7, ":noNullPad"("Key.KEY_NONE")) #end
	@:argMeta(8, ":meta"("int32"))
	@:argMeta(8, ":default_value"("-1"))
	#if gdscript @:argMeta(8, ":noNullPad"("-1")) #end
	public static function global_menu_add_multistate_item(menu_root:String, label:String, @:meta("int32") max_states:Int, @:meta("int32") default_state:Int, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?callback:godot.Callable, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?key_callback:godot.Callable, @:default_value("null") #if gdscript @:noNullPad("null") #end tag:Dynamic = null, @:default_value("Key.KEY_NONE") #if gdscript @:noNullPad("Key.KEY_NONE") #end accelerator:godot.Key = godot.Key.KEY_NONE, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end index:Int = -1):Int;
	/**
		Adds a separator between items to the global menu with ID [param menu_root]. Separators also occupy an index.
		Returns index of the inserted item, it's not guaranteed to be the same as [param index] value.
		[b]Note:[/b] This method is implemented only on macOS.
		[b]Supported system menu IDs:[/b]
		[codeblock lang=text]
		"_main" - Main menu (macOS).
		"_dock" - Dock popup menu (macOS).
		"_apple" - Apple menu (macOS, custom items added before "Services").
		"_window" - Window menu (macOS, custom items added after "Bring All to Front").
		"_help" - Help menu (macOS).
		[/codeblock]
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3214812433.)
	@:hash_compatibility([1041533178])
	@:nativeName("global_menu_add_separator")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("-1"))
	#if gdscript @:argMeta(1, ":noNullPad"("-1")) #end
	public static function global_menu_add_separator(menu_root:String, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end index:Int = -1):Int;
	/**
		Returns the index of the item with the specified [param text]. Indices are automatically assigned to each item by the engine, and cannot be set manually.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2878152881.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_get_item_index_from_text")
	public static function global_menu_get_item_index_from_text(menu_root:String, text:String):Int;
	/**
		Returns the index of the item with the specified [param tag]. Indices are automatically assigned to each item by the engine, and cannot be set manually.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2941063483.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_get_item_index_from_tag")
	public static function global_menu_get_item_index_from_tag(menu_root:String, tag:Dynamic):Int;
	/**
		Returns [code]true[/code] if the item at index [param idx] is checked.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3511468594.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_is_item_checked")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_is_item_checked(menu_root:String, @:meta("int32") idx:Int):Bool;
	/**
		Returns [code]true[/code] if the item at index [param idx] is checkable in some way, i.e. if it has a checkbox or radio button.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3511468594.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_is_item_checkable")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_is_item_checkable(menu_root:String, @:meta("int32") idx:Int):Bool;
	/**
		Returns [code]true[/code] if the item at index [param idx] has radio button-style checkability.
		[b]Note:[/b] This is purely cosmetic; you must add the logic for checking/unchecking items in radio groups.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3511468594.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_is_item_radio_checkable")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_is_item_radio_checkable(menu_root:String, @:meta("int32") idx:Int):Bool;
	/**
		Returns the callback of the item at index [param idx].
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(748666903)
	@:hash_compatibility(null)
	@:nativeName("global_menu_get_item_callback")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_get_item_callback(menu_root:String, @:meta("int32") idx:Int):godot.Callable;
	/**
		Returns the callback of the item accelerator at index [param idx].
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(748666903)
	@:hash_compatibility(null)
	@:nativeName("global_menu_get_item_key_callback")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_get_item_key_callback(menu_root:String, @:meta("int32") idx:Int):godot.Callable;
	/**
		Returns the metadata of the specified item, which might be of any type. You can set it with [method global_menu_set_item_tag], which provides a simple way of assigning context data to items.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(330672633)
	@:hash_compatibility(null)
	@:nativeName("global_menu_get_item_tag")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_get_item_tag(menu_root:String, @:meta("int32") idx:Int):Dynamic;
	/**
		Returns the text of the item at index [param idx].
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(591067909)
	@:hash_compatibility(null)
	@:nativeName("global_menu_get_item_text")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_get_item_text(menu_root:String, @:meta("int32") idx:Int):String;
	/**
		Returns the submenu ID of the item at index [param idx]. See [method global_menu_add_submenu_item] for more info on how to add a submenu.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(591067909)
	@:hash_compatibility(null)
	@:nativeName("global_menu_get_item_submenu")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_get_item_submenu(menu_root:String, @:meta("int32") idx:Int):String;
	/**
		Returns the accelerator of the item at index [param idx]. Accelerators are special combinations of keys that activate the item, no matter which control is focused.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(936065394)
	@:hash_compatibility(null)
	@:nativeName("global_menu_get_item_accelerator")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_get_item_accelerator(menu_root:String, @:meta("int32") idx:Int):godot.Key;
	/**
		Returns [code]true[/code] if the item at index [param idx] is disabled. When it is disabled it can't be selected, or its action invoked.
		See [method global_menu_set_item_disabled] for more info on how to disable an item.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3511468594.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_is_item_disabled")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_is_item_disabled(menu_root:String, @:meta("int32") idx:Int):Bool;
	/**
		Returns [code]true[/code] if the item at index [param idx] is hidden.
		See [method global_menu_set_item_hidden] for more info on how to hide an item.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3511468594.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_is_item_hidden")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_is_item_hidden(menu_root:String, @:meta("int32") idx:Int):Bool;
	/**
		Returns the tooltip associated with the specified index [param idx].
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(591067909)
	@:hash_compatibility(null)
	@:nativeName("global_menu_get_item_tooltip")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_get_item_tooltip(menu_root:String, @:meta("int32") idx:Int):String;
	/**
		Returns the state of a multistate item. See [method global_menu_add_multistate_item] for details.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3422818498.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_get_item_state")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_get_item_state(menu_root:String, @:meta("int32") idx:Int):Int;
	/**
		Returns number of states of a multistate item. See [method global_menu_add_multistate_item] for details.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3422818498.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_get_item_max_states")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_get_item_max_states(menu_root:String, @:meta("int32") idx:Int):Int;
	/**
		Returns the icon of the item at index [param idx].
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3591713183.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_get_item_icon")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_get_item_icon(menu_root:String, @:meta("int32") idx:Int):godot.Texture2D;
	/**
		Returns the horizontal offset of the item at the given [param idx].
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3422818498.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_get_item_indentation_level")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_get_item_indentation_level(menu_root:String, @:meta("int32") idx:Int):Int;
	/**
		Sets the checkstate status of the item at index [param idx].
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4108344793.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_set_item_checked")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_set_item_checked(menu_root:String, @:meta("int32") idx:Int, checked:Bool):Void;
	/**
		Sets whether the item at index [param idx] has a checkbox. If [code]false[/code], sets the type of the item to plain text.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4108344793.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_set_item_checkable")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_set_item_checkable(menu_root:String, @:meta("int32") idx:Int, checkable:Bool):Void;
	/**
		Sets the type of the item at the specified index [param idx] to radio button. If [code]false[/code], sets the type of the item to plain text.
		[b]Note:[/b] This is purely cosmetic; you must add the logic for checking/unchecking items in radio groups.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4108344793.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_set_item_radio_checkable")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_set_item_radio_checkable(menu_root:String, @:meta("int32") idx:Int, checkable:Bool):Void;
	/**
		Sets the callback of the item at index [param idx]. Callback is emitted when an item is pressed.
		[b]Note:[/b] The [param callback] Callable needs to accept exactly one Variant parameter, the parameter passed to the Callable will be the value passed to the [code]tag[/code] parameter when the menu item was created.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3809915389.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_set_item_callback")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_set_item_callback(menu_root:String, @:meta("int32") idx:Int, callback:godot.Callable):Void;
	/**
		Sets the callback of the item at index [param idx]. The callback is emitted when an item is hovered.
		[b]Note:[/b] The [param callback] Callable needs to accept exactly one Variant parameter, the parameter passed to the Callable will be the value passed to the [code]tag[/code] parameter when the menu item was created.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3809915389.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_set_item_hover_callbacks")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_set_item_hover_callbacks(menu_root:String, @:meta("int32") idx:Int, callback:godot.Callable):Void;
	/**
		Sets the callback of the item at index [param idx]. Callback is emitted when its accelerator is activated.
		[b]Note:[/b] The [param key_callback] Callable needs to accept exactly one Variant parameter, the parameter passed to the Callable will be the value passed to the [code]tag[/code] parameter when the menu item was created.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3809915389.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_set_item_key_callback")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_set_item_key_callback(menu_root:String, @:meta("int32") idx:Int, key_callback:godot.Callable):Void;
	/**
		Sets the metadata of an item, which may be of any type. You can later get it with [method global_menu_get_item_tag], which provides a simple way of assigning context data to items.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(453659863)
	@:hash_compatibility(null)
	@:nativeName("global_menu_set_item_tag")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_set_item_tag(menu_root:String, @:meta("int32") idx:Int, tag:Dynamic):Void;
	/**
		Sets the text of the item at index [param idx].
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(965966136)
	@:hash_compatibility(null)
	@:nativeName("global_menu_set_item_text")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_set_item_text(menu_root:String, @:meta("int32") idx:Int, text:String):Void;
	/**
		Sets the submenu of the item at index [param idx]. The submenu is the ID of a global menu root that would be shown when the item is clicked.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(965966136)
	@:hash_compatibility(null)
	@:nativeName("global_menu_set_item_submenu")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_set_item_submenu(menu_root:String, @:meta("int32") idx:Int, submenu:String):Void;
	/**
		Sets the accelerator of the item at index [param idx]. [param keycode] can be a single [enum Key], or a combination of [enum KeyModifierMask]s and [enum Key]s using bitwise OR such as [code]KEY_MASK_CTRL | KEY_A[/code] ([kbd]Ctrl + A[/kbd]).
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(566943293)
	@:hash_compatibility(null)
	@:nativeName("global_menu_set_item_accelerator")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_set_item_accelerator(menu_root:String, @:meta("int32") idx:Int, keycode:godot.Key):Void;
	/**
		Enables/disables the item at index [param idx]. When it is disabled, it can't be selected and its action can't be invoked.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4108344793.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_set_item_disabled")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_set_item_disabled(menu_root:String, @:meta("int32") idx:Int, disabled:Bool):Void;
	/**
		Hides/shows the item at index [param idx]. When it is hidden, an item does not appear in a menu and its action cannot be invoked.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4108344793.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_set_item_hidden")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_set_item_hidden(menu_root:String, @:meta("int32") idx:Int, hidden:Bool):Void;
	/**
		Sets the [String] tooltip of the item at the specified index [param idx].
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(965966136)
	@:hash_compatibility(null)
	@:nativeName("global_menu_set_item_tooltip")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_set_item_tooltip(menu_root:String, @:meta("int32") idx:Int, tooltip:String):Void;
	/**
		Sets the state of a multistate item. See [method global_menu_add_multistate_item] for details.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3474840532.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_set_item_state")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	public static function global_menu_set_item_state(menu_root:String, @:meta("int32") idx:Int, @:meta("int32") state:Int):Void;
	/**
		Sets number of state of a multistate item. See [method global_menu_add_multistate_item] for details.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3474840532.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_set_item_max_states")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	public static function global_menu_set_item_max_states(menu_root:String, @:meta("int32") idx:Int, @:meta("int32") max_states:Int):Void;
	/**
		Replaces the [Texture2D] icon of the specified [param idx].
		[b]Note:[/b] This method is implemented only on macOS.
		[b]Note:[/b] This method is not supported by macOS "_dock" menu items.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3201338066.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_set_item_icon")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_set_item_icon(menu_root:String, @:meta("int32") idx:Int, icon:godot.Texture2D):Void;
	/**
		Sets the horizontal offset of the item at the given [param idx].
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3474840532.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_set_item_indentation_level")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	public static function global_menu_set_item_indentation_level(menu_root:String, @:meta("int32") idx:Int, @:meta("int32") level:Int):Void;
	/**
		Returns number of items in the global menu with ID [param menu_root].
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1321353865)
	@:hash_compatibility(null)
	@:nativeName("global_menu_get_item_count")
	public static function global_menu_get_item_count(menu_root:String):Int;
	/**
		Removes the item at index [param idx] from the global menu [param menu_root].
		[b]Note:[/b] The indices of items after the removed item will be shifted by one.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2956805083.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_remove_item")
	@:argMeta(1, ":meta"("int32"))
	public static function global_menu_remove_item(menu_root:String, @:meta("int32") idx:Int):Void;
	/**
		Removes all items from the global menu with ID [param menu_root].
		[b]Note:[/b] This method is implemented only on macOS.
		[b]Supported system menu IDs:[/b]
		[codeblock lang=text]
		"_main" - Main menu (macOS).
		"_dock" - Dock popup menu (macOS).
		"_apple" - Apple menu (macOS, custom items added before "Services").
		"_window" - Window menu (macOS, custom items added after "Bring All to Front").
		"_help" - Help menu (macOS).
		[/codeblock]
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("global_menu_clear")
	public static function global_menu_clear(menu_root:String):Void;
	/**
		Returns Dictionary of supported system menu IDs and names.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3102165223.)
	@:hash_compatibility(null)
	@:nativeName("global_menu_get_system_menu_roots")
	public static function global_menu_get_system_menu_roots():godot.Dictionary;
	/**
		Returns [code]true[/code] if the synthesizer is generating speech, or have utterance waiting in the queue.
		[b]Note:[/b] This method is implemented on Android, iOS, Web, Linux (X11/Wayland), macOS, and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("tts_is_speaking")
	public static function tts_is_speaking():Bool;
	/**
		Returns [code]true[/code] if the synthesizer is in a paused state.
		[b]Note:[/b] This method is implemented on Android, iOS, Web, Linux (X11/Wayland), macOS, and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("tts_is_paused")
	public static function tts_is_paused():Bool;
	/**
		Returns an [Array] of voice information dictionaries.
		Each [Dictionary] contains two [String] entries:
		- [code]name[/code] is voice name.
		- [code]id[/code] is voice identifier.
		- [code]language[/code] is language code in [code]lang_Variant[/code] format. The [code]lang[/code] part is a 2 or 3-letter code based on the ISO-639 standard, in lowercase. The [code skip-lint]Variant[/code] part is an engine-dependent string describing country, region or/and dialect.
		Note that Godot depends on system libraries for text-to-speech functionality. These libraries are installed by default on Windows and macOS, but not on all Linux distributions. If they are not present, this method will return an empty list. This applies to both Godot users on Linux, as well as end-users on Linux running Godot games that use text-to-speech.
		[b]Note:[/b] This method is implemented on Android, iOS, Web, Linux (X11/Wayland), macOS, and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("tts_get_voices")
	public static function tts_get_voices():Array<godot.Dictionary>;
	/**
		Returns a [PackedStringArray] of voice identifiers for the [param language].
		[b]Note:[/b] This method is implemented on Android, iOS, Web, Linux (X11/Wayland), macOS, and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4291131558.)
	@:hash_compatibility(null)
	@:nativeName("tts_get_voices_for_language")
	public static function tts_get_voices_for_language(language:String):godot.PackedStringArray;
	/**
		Adds an utterance to the queue. If [param interrupt] is [code]true[/code], the queue is cleared first.
		- [param voice] identifier is one of the [code]"id"[/code] values returned by [method tts_get_voices] or one of the values returned by [method tts_get_voices_for_language].
		- [param volume] ranges from [code]0[/code] (lowest) to [code]100[/code] (highest).
		- [param pitch] ranges from [code]0.0[/code] (lowest) to [code]2.0[/code] (highest), [code]1.0[/code] is default pitch for the current voice.
		- [param rate] ranges from [code]0.1[/code] (lowest) to [code]10.0[/code] (highest), [code]1.0[/code] is a normal speaking rate. Other values act as a percentage relative.
		- [param utterance_id] is passed as a parameter to the callback functions.
		[b]Note:[/b] On Windows and Linux (X11/Wayland), utterance [param text] can use SSML markup. SSML support is engine and voice dependent. If the engine does not support SSML, you should strip out all XML markup before calling [method tts_speak].
		[b]Note:[/b] The granularity of pitch, rate, and volume is engine and voice dependent. Values may be truncated.
		[b]Note:[/b] This method is implemented on Android, iOS, Web, Linux (X11/Wayland), macOS, and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(903992738)
	@:hash_compatibility([3741216677.])
	@:nativeName("tts_speak")
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(2, ":default_value"("50"))
	#if gdscript @:argMeta(2, ":noNullPad"("50")) #end
	@:argMeta(3, ":meta"("float"))
	@:argMeta(3, ":default_value"("1.0"))
	#if gdscript @:argMeta(3, ":noNullPad"("1.0")) #end
	@:argMeta(4, ":meta"("float"))
	@:argMeta(4, ":default_value"("1.0"))
	#if gdscript @:argMeta(4, ":noNullPad"("1.0")) #end
	@:argMeta(5, ":meta"("int64"))
	@:argMeta(5, ":default_value"("0"))
	#if gdscript @:argMeta(5, ":noNullPad"("0")) #end
	@:argMeta(6, ":default_value"("false"))
	#if gdscript @:argMeta(6, ":noNullPad"("false")) #end
	public static function tts_speak(text:String, voice:String, @:meta("int32") @:default_value("50") #if gdscript @:noNullPad("50") #end volume:Int = 50, @:meta("float") @:default_value("1.0") #if gdscript @:noNullPad("1.0") #end pitch:Float = 1., @:meta("float") @:default_value("1.0") #if gdscript @:noNullPad("1.0") #end rate:Float = 1., @:meta("int64") @:default_value("0") #if gdscript @:noNullPad("0") #end utterance_id:Int = 0, @:default_value("false") #if gdscript @:noNullPad("false") #end interrupt:Bool = false):Void;
	/**
		Puts the synthesizer into a paused state.
		[b]Note:[/b] This method is implemented on Android, iOS, Web, Linux (X11/Wayland), macOS, and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("tts_pause")
	public static function tts_pause():Void;
	/**
		Resumes the synthesizer if it was paused.
		[b]Note:[/b] This method is implemented on Android, iOS, Web, Linux (X11/Wayland), macOS, and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("tts_resume")
	public static function tts_resume():Void;
	/**
		Stops synthesis in progress and removes all utterances from the queue.
		[b]Note:[/b] This method is implemented on Android, iOS, Web, Linux (X11/Wayland), macOS, and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("tts_stop")
	public static function tts_stop():Void;
	/**
		Adds a callback, which is called when the utterance has started, finished, canceled or reached a text boundary.
		- [constant TTS_UTTERANCE_STARTED], [constant TTS_UTTERANCE_ENDED], and [constant TTS_UTTERANCE_CANCELED] callable's method should take one [int] parameter, the utterance ID.
		- [constant TTS_UTTERANCE_BOUNDARY] callable's method should take two [int] parameters, the index of the character and the utterance ID.
		[b]Note:[/b] The granularity of the boundary callbacks is engine dependent.
		[b]Note:[/b] This method is implemented on Android, iOS, Web, Linux (X11/Wayland), macOS, and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(109679083)
	@:hash_compatibility(null)
	@:nativeName("tts_set_utterance_callback")
	public static function tts_set_utterance_callback(event:godot.DisplayServer_TTSUtteranceEvent, callable:godot.Callable):Void;
	/**
		Returns [code]true[/code] if OS supports dark mode.
		[b]Note:[/b] This method is implemented on Android, iOS, macOS, Windows, and Linux (X11/Wayland).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_dark_mode_supported")
	public static function is_dark_mode_supported():Bool;
	/**
		Returns [code]true[/code] if OS is using dark mode.
		[b]Note:[/b] This method is implemented on Android, iOS, macOS, Windows, and Linux (X11/Wayland).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_dark_mode")
	public static function is_dark_mode():Bool;
	/**
		Returns OS theme accent color. Returns [code]Color(0, 0, 0, 0)[/code], if accent color is unknown.
		[b]Note:[/b] This method is implemented on macOS, Windows, Android, and Linux (X11/Wayland).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3444240500.)
	@:hash_compatibility(null)
	@:nativeName("get_accent_color")
	public static function get_accent_color():godot.Color;
	/**
		Returns the OS theme base color (default control background). Returns [code]Color(0, 0, 0, 0)[/code] if the base color is unknown.
		[b]Note:[/b] This method is implemented on macOS, Windows, and Android.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3444240500.)
	@:hash_compatibility(null)
	@:nativeName("get_base_color")
	public static function get_base_color():godot.Color;
	/**
		Sets the callback that should be called when the system's theme settings are changed. [param callable] should accept zero arguments.
		[b]Note:[/b] This method is implemented on Android, iOS, macOS, Windows, and Linux (X11/Wayland).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1611583062)
	@:hash_compatibility(null)
	@:nativeName("set_system_theme_change_callback")
	public static function set_system_theme_change_callback(callable:godot.Callable):Void;
	/**
		Sets the current mouse mode. See also [method mouse_get_mode].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(348288463)
	@:hash_compatibility(null)
	@:nativeName("mouse_set_mode")
	public static function mouse_set_mode(mouse_mode:godot.DisplayServer_MouseMode):Void;
	/**
		Returns the current mouse mode. See also [method mouse_set_mode].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1353961651)
	@:hash_compatibility(null)
	@:nativeName("mouse_get_mode")
	public static function mouse_get_mode():godot.DisplayServer_MouseMode;
	/**
		Sets the mouse cursor position to the given [param position] relative to an origin at the upper left corner of the currently focused game Window Manager window.
		[b]Note:[/b] [method warp_mouse] is only supported on Windows, macOS, and Linux (X11/Wayland). It has no effect on Android, iOS, and Web.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1130785943)
	@:hash_compatibility(null)
	@:nativeName("warp_mouse")
	public static function warp_mouse(position:godot.Vector2i):Void;
	/**
		Returns the mouse cursor's current position in screen coordinates.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3690982128.)
	@:hash_compatibility(null)
	@:nativeName("mouse_get_position")
	public static function mouse_get_position():godot.Vector2i;
	/**
		Returns the current state of mouse buttons (whether each button is pressed) as a bitmask. If multiple mouse buttons are pressed at the same time, the bits are added together. Equivalent to [method Input.get_mouse_button_mask].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2512161324.)
	@:hash_compatibility(null)
	@:nativeName("mouse_get_button_state")
	public static function mouse_get_button_state():godot.MouseButtonMask;
	/**
		Sets the user's clipboard content to the given string.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("clipboard_set")
	public static function clipboard_set(clipboard:String):Void;
	/**
		Returns the user's clipboard as a string if possible.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("clipboard_get")
	public static function clipboard_get():String;
	/**
		Returns the user's clipboard as an image if possible.
		[b]Note:[/b] This method uses the copied pixel data, e.g. from an image editing software or a web browser, not an image file copied from file explorer.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4190603485.)
	@:hash_compatibility(null)
	@:nativeName("clipboard_get_image")
	public static function clipboard_get_image():godot.Image;
	/**
		Returns [code]true[/code] if there is a text content on the user's clipboard.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("clipboard_has")
	public static function clipboard_has():Bool;
	/**
		Returns [code]true[/code] if there is an image content on the user's clipboard.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("clipboard_has_image")
	public static function clipboard_has_image():Bool;
	/**
		Sets the user's [url=https://unix.stackexchange.com/questions/139191/whats-the-difference-between-primary-selection-and-clipboard-buffer]primary[/url] clipboard content to the given string. This is the clipboard that is set when the user selects text in any application, rather than when pressing [kbd]Ctrl + C[/kbd]. The clipboard data can then be pasted by clicking the middle mouse button in any application that supports the primary clipboard mechanism.
		[b]Note:[/b] This method is only implemented on Linux (X11/Wayland).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("clipboard_set_primary")
	public static function clipboard_set_primary(clipboard_primary:String):Void;
	/**
		Returns the user's [url=https://unix.stackexchange.com/questions/139191/whats-the-difference-between-primary-selection-and-clipboard-buffer]primary[/url] clipboard as a string if possible. This is the clipboard that is set when the user selects text in any application, rather than when pressing [kbd]Ctrl + C[/kbd]. The clipboard data can then be pasted by clicking the middle mouse button in any application that supports the primary clipboard mechanism.
		[b]Note:[/b] This method is only implemented on Linux (X11/Wayland).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("clipboard_get_primary")
	public static function clipboard_get_primary():String;
	/**
		Returns an [Array] of [Rect2], each of which is the bounding rectangle for a display cutout or notch. These are non-functional areas on edge-to-edge screens used by cameras and sensors. Returns an empty array if the device does not have cutouts. See also [method get_display_safe_area].
		[b]Note:[/b] Currently only implemented on Android. Other platforms will return an empty array even if they do have display cutouts or notches.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_display_cutouts")
	public static function get_display_cutouts():Array<godot.Rect2>;
	/**
		Returns the unobscured area of the display where interactive controls should be rendered. See also [method get_display_cutouts].
		[b]Note:[/b] Currently only implemented on Android and iOS. On other platforms, [code]screen_get_usable_rect(SCREEN_OF_MAIN_WINDOW)[/code] will be returned as a fallback. See also [method screen_get_usable_rect].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(410525958)
	@:hash_compatibility(null)
	@:nativeName("get_display_safe_area")
	public static function get_display_safe_area():godot.Rect2i;
	/**
		Returns the number of displays available.
		[b]Note:[/b] This method is implemented on Linux (X11 and Wayland), macOS, and Windows. On other platforms, this method always returns [code]1[/code].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_screen_count")
	public static function get_screen_count():Int;
	/**
		Returns the index of the primary screen.
		[b]Note:[/b] This method is implemented on Linux/X11, macOS, and Windows. On other platforms, this method always returns [code]0[/code].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_primary_screen")
	public static function get_primary_screen():Int;
	/**
		Returns the index of the screen containing the window with the keyboard focus, or the primary screen if there's no focused window.
		[b]Note:[/b] This method is implemented on Linux/X11, macOS, and Windows. On other platforms, this method always returns the primary screen.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_keyboard_focus_screen")
	public static function get_keyboard_focus_screen():Int;
	/**
		Returns the index of the screen that overlaps the most with the given rectangle. Returns [constant INVALID_SCREEN] if the rectangle doesn't overlap with any screen or has no area.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(741354659)
	@:hash_compatibility(null)
	@:nativeName("get_screen_from_rect")
	public static function get_screen_from_rect(rect:godot.Rect2):Int;
	/**
		Returns the screen's top-left corner position in pixels. Returns [constant Vector2i.ZERO] if [param screen] is invalid. On multi-monitor setups, the screen position is relative to the virtual desktop area. On multi-monitor setups with different screen resolutions or orientations, the origin might be located outside any display like this:
		[codeblock lang=text]
		* (0, 0)        +-------+
		                |       |
		+-------------+ |       |
		|             | |       |
		|             | |       |
		+-------------+ +-------+
		[/codeblock]
		See also [method screen_get_size].
		[b]Note:[/b] One of the following constants can be used as [param screen]: [constant SCREEN_OF_MAIN_WINDOW], [constant SCREEN_PRIMARY], [constant SCREEN_WITH_MOUSE_FOCUS], or [constant SCREEN_WITH_KEYBOARD_FOCUS].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1725937825)
	@:hash_compatibility(null)
	@:nativeName("screen_get_position")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public static function screen_get_position(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end screen:Int = -1):godot.Vector2i;
	/**
		Returns the screen's size in pixels. See also [method screen_get_position] and [method screen_get_usable_rect]. Returns [constant Vector2i.ZERO] if [param screen] is invalid.
		[b]Note:[/b] One of the following constants can be used as [param screen]: [constant SCREEN_OF_MAIN_WINDOW], [constant SCREEN_PRIMARY], [constant SCREEN_WITH_MOUSE_FOCUS], or [constant SCREEN_WITH_KEYBOARD_FOCUS].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1725937825)
	@:hash_compatibility(null)
	@:nativeName("screen_get_size")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public static function screen_get_size(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end screen:Int = -1):godot.Vector2i;
	/**
		Returns the portion of the screen that is not obstructed by a status bar in pixels. See also [method screen_get_size].
		[b]Note:[/b] One of the following constants can be used as [param screen]: [constant SCREEN_OF_MAIN_WINDOW], [constant SCREEN_PRIMARY], [constant SCREEN_WITH_MOUSE_FOCUS], or [constant SCREEN_WITH_KEYBOARD_FOCUS].
		[b]Note:[/b] This method is implemented on Linux/X11, macOS, and Windows. On other platforms, this method always returns [code]Rect2i(screen_get_position(screen), screen_get_size(screen))[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2439012528.)
	@:hash_compatibility(null)
	@:nativeName("screen_get_usable_rect")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public static function screen_get_usable_rect(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end screen:Int = -1):godot.Rect2i;
	/**
		Returns the dots per inch density of the specified screen. Returns platform specific default value if [param screen] is invalid.
		[b]Note:[/b] One of the following constants can be used as [param screen]: [constant SCREEN_OF_MAIN_WINDOW], [constant SCREEN_PRIMARY], [constant SCREEN_WITH_MOUSE_FOCUS], or [constant SCREEN_WITH_KEYBOARD_FOCUS].
		[b]Note:[/b] On macOS, returned value is inaccurate if fractional display scaling mode is used.
		[b]Note:[/b] On Android devices, the actual screen densities are grouped into six generalized densities:
		[codeblock lang=text]
		   ldpi - 120 dpi
		   mdpi - 160 dpi
		   hdpi - 240 dpi
		  xhdpi - 320 dpi
		 xxhdpi - 480 dpi
		xxxhdpi - 640 dpi
		[/codeblock]
		[b]Note:[/b] This method is implemented on Android, iOS, Linux (X11/Wayland), macOS, Web, and Windows. On other platforms, this method always returns [code]72[/code].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(181039630)
	@:hash_compatibility(null)
	@:nativeName("screen_get_dpi")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public static function screen_get_dpi(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end screen:Int = -1):Int;
	/**
		Returns the scale factor of the specified screen by index. Returns [code]1.0[/code] if [param screen] is invalid.
		[b]Note:[/b] One of the following constants can be used as [param screen]: [constant SCREEN_OF_MAIN_WINDOW], [constant SCREEN_PRIMARY], [constant SCREEN_WITH_MOUSE_FOCUS], or [constant SCREEN_WITH_KEYBOARD_FOCUS].
		[b]Note:[/b] On macOS, the returned value is [code]2.0[/code] for hiDPI (Retina) screens, and [code]1.0[/code] for all other cases.
		[b]Note:[/b] On Linux (Wayland), the returned value is accurate only when [param screen] is [constant SCREEN_OF_MAIN_WINDOW]. Due to API limitations, passing a direct index will return a rounded-up integer, if the screen has a fractional scale (e.g. [code]1.25[/code] would get rounded up to [code]2.0[/code]).
		[b]Note:[/b] This method is implemented on Android, iOS, Web, macOS, and Linux (Wayland). On other platforms, this method always returns [code]1.0[/code].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(909105437)
	@:hash_compatibility(null)
	@:nativeName("screen_get_scale")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public static function screen_get_scale(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end screen:Int = -1):Float;
	/**
		Returns [code]true[/code] if touch events are available (Android or iOS), the capability is detected on the Web platform or if [member ProjectSettings.input_devices/pointing/emulate_touch_from_mouse] is [code]true[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility([4162880507., 3323674545.])
	@:nativeName("is_touchscreen_available")
	public static function is_touchscreen_available():Bool;
	/**
		Returns the greatest scale factor of all screens.
		[b]Note:[/b] On macOS returned value is [code]2.0[/code] if there is at least one hiDPI (Retina) screen in the system, and [code]1.0[/code] in all other cases.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("screen_get_max_scale")
	public static function screen_get_max_scale():Float;
	/**
		Returns the current refresh rate of the specified screen. When V-Sync is enabled, this returns the maximum framerate the project can effectively reach. Returns [code]-1.0[/code] if [param screen] is invalid or the [DisplayServer] fails to find the refresh rate for the specified screen.
		To fallback to a default refresh rate if the method fails, try:
		[codeblock]
		var refresh_rate = DisplayServer.screen_get_refresh_rate()
		if refresh_rate < 0:
			refresh_rate = 60.0
		[/codeblock]
		[b]Note:[/b] One of the following constants can be used as [param screen]: [constant SCREEN_OF_MAIN_WINDOW], [constant SCREEN_PRIMARY], [constant SCREEN_WITH_MOUSE_FOCUS], or [constant SCREEN_WITH_KEYBOARD_FOCUS].
		[b]Note:[/b] This method is implemented on Android, iOS, macOS, Linux (X11 and Wayland), and Windows. On other platforms, this method always returns [code]-1.0[/code].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(909105437)
	@:hash_compatibility(null)
	@:nativeName("screen_get_refresh_rate")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public static function screen_get_refresh_rate(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end screen:Int = -1):Float;
	/**
		Returns the color of the pixel at the given screen [param position]. On multi-monitor setups, the screen position is relative to the virtual desktop area.
		[b]Note:[/b] This method is implemented on Linux (X11, excluding XWayland), macOS, and Windows. On other platforms, this method always returns [code]Color(0, 0, 0, 1)[/code].
		[b]Note:[/b] On macOS, this method requires the "Screen Recording" permission. If permission is not granted, this method returns a color from a screenshot that will not include other application windows or OS elements not related to the application.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1532707496)
	@:hash_compatibility(null)
	@:nativeName("screen_get_pixel")
	public static function screen_get_pixel(position:godot.Vector2i):godot.Color;
	/**
		Returns a screenshot of the [param screen]. Returns [code]null[/code] if [param screen] is invalid or the [DisplayServer] fails to capture screenshot.
		[b]Note:[/b] One of the following constants can be used as [param screen]: [constant SCREEN_OF_MAIN_WINDOW], [constant SCREEN_PRIMARY], [constant SCREEN_WITH_MOUSE_FOCUS], or [constant SCREEN_WITH_KEYBOARD_FOCUS].
		[b]Note:[/b] This method is implemented on Linux (X11, excluding XWayland), macOS, and Windows. On other platforms, this method always returns [code]null[/code].
		[b]Note:[/b] On macOS, this method requires the "Screen Recording" permission. If permission is not granted, this method returns a screenshot that will not include other application windows or OS elements not related to the application.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3813388802.)
	@:hash_compatibility(null)
	@:nativeName("screen_get_image")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public static function screen_get_image(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end screen:Int = -1):godot.Image;
	/**
		Returns a screenshot of the screen region defined by [param rect]. Returns [code]null[/code] if [param rect] is outside screen bounds or the [DisplayServer] fails to capture screenshot.
		[b]Note:[/b] This method is implemented on macOS and Windows. On other platforms, this method always returns [code]null[/code].
		[b]Note:[/b] On macOS, this method requires the "Screen Recording" permission. If permission is not granted, this method returns a screenshot that will not include other application windows or OS elements not related to the application.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2601441065.)
	@:hash_compatibility(null)
	@:nativeName("screen_get_image_rect")
	public static function screen_get_image_rect(rect:godot.Rect2i):godot.Image;
	/**
		Sets the [param screen]'s [param orientation]. See also [method screen_get_orientation].
		[b]Note:[/b] One of the following constants can be used as [param screen]: [constant SCREEN_OF_MAIN_WINDOW], [constant SCREEN_PRIMARY], [constant SCREEN_WITH_MOUSE_FOCUS], or [constant SCREEN_WITH_KEYBOARD_FOCUS].
		[b]Note:[/b] This method is implemented on Android and iOS.
		[b]Note:[/b] On iOS, this method has no effect if [member ProjectSettings.display/window/handheld/orientation] is not set to [constant SCREEN_SENSOR].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2211511631.)
	@:hash_compatibility([2629526904.])
	@:nativeName("screen_set_orientation")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("-1"))
	#if gdscript @:argMeta(1, ":noNullPad"("-1")) #end
	public static function screen_set_orientation(orientation:godot.DisplayServer_ScreenOrientation, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end screen:Int = -1):Void;
	/**
		Returns the [param screen]'s current orientation. See also [method screen_set_orientation]. Returns [constant SCREEN_LANDSCAPE] if [param screen] is invalid.
		[b]Note:[/b] One of the following constants can be used as [param screen]: [constant SCREEN_OF_MAIN_WINDOW], [constant SCREEN_PRIMARY], [constant SCREEN_WITH_MOUSE_FOCUS], or [constant SCREEN_WITH_KEYBOARD_FOCUS].
		[b]Note:[/b] This method is implemented on Android and iOS. On other platforms, this method always returns [constant SCREEN_LANDSCAPE].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(133818562)
	@:hash_compatibility(null)
	@:nativeName("screen_get_orientation")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public static function screen_get_orientation(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end screen:Int = -1):godot.DisplayServer_ScreenOrientation;
	/**
		Sets whether the screen should never be turned off by the operating system's power-saving measures. See also [method screen_is_kept_on].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("screen_set_keep_on")
	public static function screen_set_keep_on(enable:Bool):Void;
	/**
		Returns [code]true[/code] if the screen should never be turned off by the operating system's power-saving measures. See also [method screen_set_keep_on].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("screen_is_kept_on")
	public static function screen_is_kept_on():Bool;
	/**
		Returns the list of Godot window IDs belonging to this process.
		[b]Note:[/b] Native dialogs are not included in this list.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1930428628)
	@:hash_compatibility(null)
	@:nativeName("get_window_list")
	public static function get_window_list():godot.PackedInt32Array;
	/**
		Returns the ID of the window at the specified screen [param position] (in pixels). On multi-monitor setups, the screen position is relative to the virtual desktop area. On multi-monitor setups with different screen resolutions or orientations, the origin may be located outside any display like this:
		[codeblock lang=text]
		* (0, 0)        +-------+
		                |       |
		+-------------+ |       |
		|             | |       |
		|             | |       |
		+-------------+ +-------+
		[/codeblock]
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2485466453.)
	@:hash_compatibility(null)
	@:nativeName("get_window_at_screen_position")
	public static function get_window_at_screen_position(position:godot.Vector2i):Int;
	/**
		Returns internal structure pointers for use in plugins.
		[b]Note:[/b] This method is implemented on Android, Linux (X11/Wayland), macOS, and Windows.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1096425680)
	@:hash_compatibility([2709193271.])
	@:nativeName("window_get_native_handle")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_get_native_handle(handle_type:godot.DisplayServer_HandleType, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Int;
	/**
		Returns ID of the active popup window, or [constant INVALID_WINDOW_ID] if there is none.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("window_get_active_popup")
	public static function window_get_active_popup():Int;
	/**
		Sets the bounding box of control, or menu item that was used to open the popup window, in the screen coordinate system. Clicking this area will not auto-close this popup.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3317281434.)
	@:hash_compatibility(null)
	@:nativeName("window_set_popup_safe_rect")
	@:argMeta(0, ":meta"("int32"))
	public static function window_set_popup_safe_rect(@:meta("int32") window:Int, rect:godot.Rect2i):Void;
	/**
		Returns the bounding box of control, or menu item that was used to open the popup window, in the screen coordinate system.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2161169500.)
	@:hash_compatibility(null)
	@:nativeName("window_get_popup_safe_rect")
	@:argMeta(0, ":meta"("int32"))
	public static function window_get_popup_safe_rect(@:meta("int32") window:Int):godot.Rect2i;
	/**
		Sets the title of the given window to [param title].
		[b]Note:[/b] It's recommended to change this value using [member Window.title] instead.
		[b]Note:[/b] Avoid changing the window title every frame, as this can cause performance issues on certain window managers. Try to change the window title only a few times per second at most.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(441246282)
	@:hash_compatibility([3043792800.])
	@:nativeName("window_set_title")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_title(title:String, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Returns the estimated window title bar size (including text and window buttons) for the window specified by [param window_id] (in pixels). This method does not change the window title.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2925301799.)
	@:hash_compatibility(null)
	@:nativeName("window_get_title_size")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_get_title_size(title:String, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):godot.Vector2i;
	/**
		Sets a polygonal region of the window which accepts mouse events. Mouse events outside the region will be passed through.
		Passing an empty array will disable passthrough support (all mouse events will be intercepted by the window, which is the default behavior).
		[codeblocks]
		[gdscript]
		# Set region, using Path2D node.
		DisplayServer.window_set_mouse_passthrough($Path2D.curve.get_baked_points())
		
		# Set region, using Polygon2D node.
		DisplayServer.window_set_mouse_passthrough($Polygon2D.polygon)
		
		# Reset region to default.
		DisplayServer.window_set_mouse_passthrough([])
		[/gdscript]
		[csharp]
		// Set region, using Path2D node.
		DisplayServer.WindowSetMousePassthrough(GetNode<Path2D>("Path2D").Curve.GetBakedPoints());
		
		// Set region, using Polygon2D node.
		DisplayServer.WindowSetMousePassthrough(GetNode<Polygon2D>("Polygon2D").Polygon);
		
		// Reset region to default.
		DisplayServer.WindowSetMousePassthrough([]);
		[/csharp]
		[/codeblocks]
		[b]Note:[/b] On Windows, the portion of a window that lies outside the region is not drawn, while on Linux (X11) and macOS it is.
		[b]Note:[/b] This method is implemented on Linux (X11), macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1993637420)
	@:hash_compatibility([3958815166.])
	@:nativeName("window_set_mouse_passthrough")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_mouse_passthrough(region:godot.PackedVector2Array, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Returns the screen the window specified by [param window_id] is currently positioned on. If the screen overlaps multiple displays, the screen where the window's center is located is returned. See also [method window_set_current_screen]. Returns [constant INVALID_SCREEN] if [param window_id] is invalid.
		[b]Note:[/b] This method is implemented on Linux/X11, macOS, and Windows. On other platforms, this method always returns [code]0[/code].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1591665591)
	@:hash_compatibility(null)
	@:nativeName("window_get_current_screen")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_get_current_screen(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Int;
	/**
		Moves the window specified by [param window_id] to the specified [param screen]. See also [method window_get_current_screen].
		[b]Note:[/b] One of the following constants can be used as [param screen]: [constant SCREEN_OF_MAIN_WINDOW], [constant SCREEN_PRIMARY], [constant SCREEN_WITH_MOUSE_FOCUS], or [constant SCREEN_WITH_KEYBOARD_FOCUS].
		[b]Note:[/b] This method is implemented on Linux/X11, macOS, and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2230941749.)
	@:hash_compatibility([3023605688.])
	@:nativeName("window_set_current_screen")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_current_screen(@:meta("int32") screen:Int, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Returns the position of the client area of the given window on the screen.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(763922886)
	@:hash_compatibility(null)
	@:nativeName("window_get_position")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_get_position(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):godot.Vector2i;
	/**
		Returns the position of the given window on the screen including the borders drawn by the operating system. See also [method window_get_position].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(763922886)
	@:hash_compatibility(null)
	@:nativeName("window_get_position_with_decorations")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_get_position_with_decorations(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):godot.Vector2i;
	/**
		Sets the position of the given window to [param position]. On multi-monitor setups, the screen position is relative to the virtual desktop area. On multi-monitor setups with different screen resolutions or orientations, the origin may be located outside any display like this:
		[codeblock lang=text]
		* (0, 0)        +-------+
		                |       |
		+-------------+ |       |
		|             | |       |
		|             | |       |
		+-------------+ +-------+
		[/codeblock]
		See also [method window_get_position] and [method window_set_size].
		[b]Note:[/b] It's recommended to change this value using [member Window.position] instead.
		[b]Note:[/b] On Linux (Wayland): this method is a no-op.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2019273902)
	@:hash_compatibility([3614040015.])
	@:nativeName("window_set_position")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_position(position:godot.Vector2i, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Returns the size of the window specified by [param window_id] (in pixels), excluding the borders drawn by the operating system. This is also called the "client area". See also [method window_get_size_with_decorations], [method window_set_size] and [method window_get_position].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(763922886)
	@:hash_compatibility(null)
	@:nativeName("window_get_size")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_get_size(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):godot.Vector2i;
	/**
		Sets the size of the given window to [param size] (in pixels). See also [method window_get_size] and [method window_get_position].
		[b]Note:[/b] It's recommended to change this value using [member Window.size] instead.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2019273902)
	@:hash_compatibility([3614040015.])
	@:nativeName("window_set_size")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_size(size:godot.Vector2i, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Sets the [param callback] that will be called when the window specified by [param window_id] is moved or resized.
		[b]Warning:[/b] Advanced users only! Adding such a callback to a [Window] node will override its default implementation, which can introduce bugs.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1091192925)
	@:hash_compatibility([3653650673.])
	@:nativeName("window_set_rect_changed_callback")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_rect_changed_callback(callback:godot.Callable, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Sets the [param callback] that will be called when an event occurs in the window specified by [param window_id].
		[b]Warning:[/b] Advanced users only! Adding such a callback to a [Window] node will override its default implementation, which can introduce bugs.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1091192925)
	@:hash_compatibility([3653650673.])
	@:nativeName("window_set_window_event_callback")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_window_event_callback(callback:godot.Callable, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Sets the [param callback] that should be called when any [InputEvent] is sent to the window specified by [param window_id].
		[b]Warning:[/b] Advanced users only! Adding such a callback to a [Window] node will override its default implementation, which can introduce bugs.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1091192925)
	@:hash_compatibility([3653650673.])
	@:nativeName("window_set_input_event_callback")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_input_event_callback(callback:godot.Callable, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Sets the [param callback] that should be called when text is entered using the virtual keyboard to the window specified by [param window_id].
		[b]Warning:[/b] Advanced users only! Adding such a callback to a [Window] node will override its default implementation, which can introduce bugs.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1091192925)
	@:hash_compatibility([3653650673.])
	@:nativeName("window_set_input_text_callback")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_input_text_callback(callback:godot.Callable, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Sets the [param callback] that should be called when files are dropped from the operating system's file manager to the window specified by [param window_id]. [param callback] should take one [PackedStringArray] argument, which is the list of dropped files.
		[b]Warning:[/b] Advanced users only! Adding such a callback to a [Window] node will override its default implementation, which can introduce bugs.
		[b]Note:[/b] This method is implemented on Windows, macOS, Linux (X11/Wayland), and Web.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1091192925)
	@:hash_compatibility([3653650673.])
	@:nativeName("window_set_drop_files_callback")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_drop_files_callback(callback:godot.Callable, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Returns the [method Object.get_instance_id] of the [Window] the [param window_id] is attached to.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1591665591)
	@:hash_compatibility(null)
	@:nativeName("window_get_attached_instance_id")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_get_attached_instance_id(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Int;
	/**
		Returns the window's maximum size (in pixels). See also [method window_set_max_size].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(763922886)
	@:hash_compatibility(null)
	@:nativeName("window_get_max_size")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_get_max_size(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):godot.Vector2i;
	/**
		Sets the maximum size of the window specified by [param window_id] in pixels. Normally, the user will not be able to drag the window to make it larger than the specified size. See also [method window_get_max_size].
		[b]Note:[/b] It's recommended to change this value using [member Window.max_size] instead.
		[b]Note:[/b] Using third-party tools, it is possible for users to disable window geometry restrictions and therefore bypass this limit.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2019273902)
	@:hash_compatibility([3614040015.])
	@:nativeName("window_set_max_size")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_max_size(max_size:godot.Vector2i, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Returns the window's minimum size (in pixels). See also [method window_set_min_size].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(763922886)
	@:hash_compatibility(null)
	@:nativeName("window_get_min_size")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_get_min_size(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):godot.Vector2i;
	/**
		Sets the minimum size for the given window to [param min_size] in pixels. Normally, the user will not be able to drag the window to make it smaller than the specified size. See also [method window_get_min_size].
		[b]Note:[/b] It's recommended to change this value using [member Window.min_size] instead.
		[b]Note:[/b] By default, the main window has a minimum size of [code]Vector2i(64, 64)[/code]. This prevents issues that can arise when the window is resized to a near-zero size.
		[b]Note:[/b] Using third-party tools, it is possible for users to disable window geometry restrictions and therefore bypass this limit.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2019273902)
	@:hash_compatibility([3614040015.])
	@:nativeName("window_set_min_size")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_min_size(min_size:godot.Vector2i, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Returns the size of the window specified by [param window_id] (in pixels), including the borders drawn by the operating system. See also [method window_get_size].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(763922886)
	@:hash_compatibility(null)
	@:nativeName("window_get_size_with_decorations")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_get_size_with_decorations(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):godot.Vector2i;
	/**
		Returns the mode of the given window.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2185728461.)
	@:hash_compatibility(null)
	@:nativeName("window_get_mode")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_get_mode(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):godot.DisplayServer_WindowMode;
	/**
		Sets window mode for the given window to [param mode].
		[b]Note:[/b] On Android, setting it to [constant WINDOW_MODE_FULLSCREEN] or [constant WINDOW_MODE_EXCLUSIVE_FULLSCREEN] will enable immersive mode.
		[b]Note:[/b] Setting the window to full screen forcibly sets the borderless flag to [code]true[/code], so make sure to set it back to [code]false[/code] when not wanted.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1319965401)
	@:hash_compatibility([2942569511.])
	@:nativeName("window_set_mode")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_mode(mode:godot.DisplayServer_WindowMode, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Enables or disables the given window's given [param flag].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(254894155)
	@:hash_compatibility([3971592565.])
	@:nativeName("window_set_flag")
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(2, ":default_value"("0"))
	#if gdscript @:argMeta(2, ":noNullPad"("0")) #end
	public static function window_set_flag(flag:godot.DisplayServer_WindowFlags, enabled:Bool, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Returns the current value of the given window's [param flag].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(802816991)
	@:hash_compatibility([2662949986.])
	@:nativeName("window_get_flag")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_get_flag(flag:godot.DisplayServer_WindowFlags, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Bool;
	/**
		Sets the window icon (usually displayed in the top-left corner) for the window specified by [param window_id].
		[b]Note:[/b] This method is implemented on Linux and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2457502155.)
	@:hash_compatibility(null)
	@:nativeName("window_set_icon")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_icon(icon:godot.Image, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		When [constant WINDOW_FLAG_EXTEND_TO_TITLE] flag is set, set offset to the center of the first titlebar button.
		[b]Note:[/b] This flag is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2019273902)
	@:hash_compatibility([3614040015.])
	@:nativeName("window_set_window_buttons_offset")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_window_buttons_offset(offset:godot.Vector2i, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Returns left margins ([code]x[/code]), right margins ([code]y[/code]) and height ([code]z[/code]) of the title that are safe to use (contains no buttons or other elements) when [constant WINDOW_FLAG_EXTEND_TO_TITLE] flag is set.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2295066620.)
	@:hash_compatibility(null)
	@:nativeName("window_get_safe_title_margins")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_get_safe_title_margins(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):godot.Vector3i;
	/**
		Makes the window specified by [param window_id] request attention, which is materialized by the window title and taskbar entry blinking until the window is focused. This usually has no visible effect if the window is currently focused. The exact behavior varies depending on the operating system.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1995695955)
	@:hash_compatibility(null)
	@:nativeName("window_request_attention")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_request_attention(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Creates a progress bar on the taskbar/dock icon of the window specified by [param window_id] if it does not exist, sets the progress of the icon.
		[param value] acts as a relative percentage value, ranges from [code]0.0[/code] (lowest) to [code]1.0[/code] (highest).
		[b]Note:[/b] This method is implemented only on Windows and macOS.
		[b]Note:[/b] On macOS, the progress bar is displayed only for the main window.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3506631519.)
	@:hash_compatibility(null)
	@:nativeName("window_set_taskbar_progress_value")
	@:argMeta(0, ":meta"("float"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_taskbar_progress_value(@:meta("float") value:Float, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Sets the type and state of the progress bar on the taskbar/dock icon of the window specified by [param window_id]. See [enum ProgressState] for possible values and how each mode behaves.
		[b]Note:[/b] This method is implemented only on Windows and macOS.
		[b]Note:[/b] On macOS, the progress bar is displayed only for the main window.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4119882768.)
	@:hash_compatibility(null)
	@:nativeName("window_set_taskbar_progress_state")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_taskbar_progress_state(state:godot.DisplayServer_ProgressState, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Moves the window specified by [param window_id] to the foreground, so that it is visible over other windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1995695955)
	@:hash_compatibility(null)
	@:nativeName("window_move_to_foreground")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_move_to_foreground(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Returns [code]true[/code] if the window specified by [param window_id] is focused.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1051549951)
	@:hash_compatibility(null)
	@:nativeName("window_is_focused")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_is_focused(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Bool;
	/**
		Returns [code]true[/code] if anything can be drawn in the window specified by [param window_id], [code]false[/code] otherwise. Using the [code]--disable-render-loop[/code] command line argument or a headless build will return [code]false[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1051549951)
	@:hash_compatibility(null)
	@:nativeName("window_can_draw")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_can_draw(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Bool;
	/**
		Sets window transient parent. Transient window will be destroyed with its transient parent and will return focus to their parent when closed. The transient window is displayed on top of a non-exclusive full-screen parent window. Transient windows can't enter full-screen mode.
		[b]Note:[/b] It's recommended to change this value using [member Window.transient] instead.
		[b]Note:[/b] The behavior might be different depending on the platform.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("window_set_transient")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public static function window_set_transient(@:meta("int32") window_id:Int, @:meta("int32") parent_window_id:Int):Void;
	/**
		If set to [code]true[/code], this window will always stay on top of its parent window, parent window will ignore input while this window is opened.
		[b]Note:[/b] On macOS, exclusive windows are confined to the same space (virtual desktop or screen) as the parent window.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("window_set_exclusive")
	@:argMeta(0, ":meta"("int32"))
	public static function window_set_exclusive(@:meta("int32") window_id:Int, exclusive:Bool):Void;
	/**
		Sets whether [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url] should be enabled for the window specified by [param window_id]. See also [method window_set_ime_position].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1661950165)
	@:hash_compatibility([450484987])
	@:nativeName("window_set_ime_active")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_ime_active(active:Bool, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Sets the position of the [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url] popup for the specified [param window_id]. Only effective if [method window_set_ime_active] was set to [code]true[/code] for the specified [param window_id].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2019273902)
	@:hash_compatibility([3614040015.])
	@:nativeName("window_set_ime_position")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_ime_position(position:godot.Vector2i, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Sets the V-Sync mode of the given window. See also [member ProjectSettings.display/window/vsync/vsync_mode].
		Depending on the platform and used renderer, the engine will fall back to [constant VSYNC_ENABLED] if the desired mode is not supported.
		[b]Note:[/b] V-Sync modes other than [constant VSYNC_ENABLED] are only supported in the Forward+ and Mobile rendering methods, not Compatibility.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2179333492.)
	@:hash_compatibility([1708924624])
	@:nativeName("window_set_vsync_mode")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_vsync_mode(vsync_mode:godot.DisplayServer_VSyncMode, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Returns the V-Sync mode of the given window.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(578873795)
	@:hash_compatibility(null)
	@:nativeName("window_get_vsync_mode")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_get_vsync_mode(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):godot.DisplayServer_VSyncMode;
	/**
		Returns [code]true[/code] if the window specified by [param window_id] supports HDR output. This depends on the platform, screen capabilities, system settings, and the screen the window is currently on.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1051549951)
	@:hash_compatibility(null)
	@:nativeName("window_is_hdr_output_supported")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_is_hdr_output_supported(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Bool;
	/**
		If [param enable] is [code]true[/code], HDR output is requested for the window specified by [param window_id]. The window will automatically switch between HDR and SDR if it is moved between screens, screen capabilities change, or system settings are modified. This will internally force [member Viewport.use_hdr_2d] to be enabled on the main [Viewport]. All other [SubViewport] of the [Window] must have their [member Viewport.use_hdr_2d] property enabled to produce HDR output. Corresponds to [member Window.hdr_output_requested].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1661950165)
	@:hash_compatibility(null)
	@:nativeName("window_request_hdr_output")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_request_hdr_output(enable:Bool, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Returns [code]true[/code] if HDR output is requested for the window specified by [param window_id]. Corresponds to [member Window.hdr_output_requested].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1051549951)
	@:hash_compatibility(null)
	@:nativeName("window_is_hdr_output_requested")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_is_hdr_output_requested(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Bool;
	/**
		Returns [code]true[/code] if HDR output is currently enabled for the window specified by [param window_id]. The returned value may change dynamically based on system settings, screen capabilities, and which screen the window is currently on.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1051549951)
	@:hash_compatibility(null)
	@:nativeName("window_is_hdr_output_enabled")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_is_hdr_output_enabled(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Bool;
	/**
		Sets the reference white luminance in nits (cd/m²) for HDR output by the window specified by [param window_id]. If [param reference_luminance] is negative, the window automatically adjusts to the brightness set by the operating system. By default, this luminance is set to [code]-1.0[/code] for every window. Typically this property should be left at this default value, but may optionally be exposed as an "HDR Brightness" in-game setting to allow the player to adjust the brightness of their game, independently of their device settings. See also [method window_get_hdr_output_current_reference_luminance] and [method window_get_hdr_output_reference_luminance].
		[b]Note:[/b] This method is only implemented on Windows. Other platforms will always use the reference luminance that is reported by the operating system.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3506631519.)
	@:hash_compatibility(null)
	@:nativeName("window_set_hdr_output_reference_luminance")
	@:argMeta(0, ":meta"("float"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_hdr_output_reference_luminance(@:meta("float") reference_luminance:Float, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Returns the reference white luminance in nits (cd/m²) set for HDR output by the window specified by [param window_id]. Negative values indicate that the value is being automatically adjusted to match the operating system brightness. See also [method window_get_hdr_output_current_reference_luminance].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(218038398)
	@:hash_compatibility(null)
	@:nativeName("window_get_hdr_output_reference_luminance")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_get_hdr_output_reference_luminance(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Float;
	/**
		When [method window_is_hdr_output_enabled] returns [code]true[/code], this returns the current reference white luminance in nits (cd/m²) for HDR output by the window specified by [param window_id]. If the reference luminance is being automatically adjusted to match the operating system brightness, this will return that value. Otherwise, it will return the value set by [method window_set_hdr_output_reference_luminance]. This reference luminance value is used when calculating [method window_get_output_max_linear_value].
		[b]Note:[/b] This reference white luminance may not match the physical behavior of the screen, but will always be proportionally correct relative to [method window_get_hdr_output_current_max_luminance].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(218038398)
	@:hash_compatibility(null)
	@:nativeName("window_get_hdr_output_current_reference_luminance")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_get_hdr_output_current_reference_luminance(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Float;
	/**
		Sets the maximum luminance in nits (cd/m²) for HDR output by the window specified by [param window_id]. If [param max_luminance] is negative, the window uses the screen's maximum luminance that is reported by the operating system. By default, this luminance is set to [code]-1.0[/code] for every window. Typically this property should be left at this default value, but may optionally be exposed through in-game settings to allow the player to correct an inaccurate maximum luminance reported by the operating system. See also [method window_get_hdr_output_current_max_luminance] and [method window_get_hdr_output_max_luminance].
		[b]Note:[/b] This method is only implemented on macOS and Windows. Other platforms will always use the screen's maximum luminance that is reported by the operating system.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3506631519.)
	@:hash_compatibility(null)
	@:nativeName("window_set_hdr_output_max_luminance")
	@:argMeta(0, ":meta"("float"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_set_hdr_output_max_luminance(@:meta("float") max_luminance:Float, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Returns the maximum luminance in nits (cd/m²) set for HDR output by the window specified by [param window_id]. Negative values indicate that the value is being automatically adjusted based on the screen's capabilities. See also [method window_get_hdr_output_current_max_luminance].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(218038398)
	@:hash_compatibility(null)
	@:nativeName("window_get_hdr_output_max_luminance")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_get_hdr_output_max_luminance(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Float;
	/**
		When [method window_is_hdr_output_enabled] returns [code]true[/code], this returns the current maximum luminance in nits (cd/m²) for HDR output by the window specified by [param window_id]. If the maximum luminance is being automatically adjusted based on the screen's capabilities, this method will return that value. Otherwise, it will return the value set by [method window_set_hdr_output_max_luminance]. This maximum luminance value is used when calculating [method window_get_output_max_linear_value].
		[b]Note:[/b] This maximum luminance may not match the physical behavior of the screen, but will always be proportionally correct relative to [method window_get_hdr_output_current_reference_luminance].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(218038398)
	@:hash_compatibility(null)
	@:nativeName("window_get_hdr_output_current_max_luminance")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_get_hdr_output_current_max_luminance(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Float;
	/**
		Returns the maximum value for linear color components that can be displayed for the window specified by [param window_id], regardless of SDR or HDR output. Returns [code]1.0[/code] if HDR is not enabled or not supported. When HDR output is enabled, this is calculated based on [method window_get_hdr_output_current_reference_luminance] and [method window_get_hdr_output_current_max_luminance]. The [signal Window.output_max_linear_value_changed] signal will be emitted whenever this value changes. This value is used by tonemapping and other [Environment] effects to ensure that bright colors are presented in the range that can be displayed by this window. Corresponds to [method Window.get_output_max_linear_value].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(218038398)
	@:hash_compatibility(null)
	@:nativeName("window_get_output_max_linear_value")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_get_output_max_linear_value(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Float;
	/**
		Returns [code]true[/code] if the given window can be maximized (the maximize button is enabled).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1051549951)
	@:hash_compatibility(null)
	@:nativeName("window_is_maximize_allowed")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_is_maximize_allowed(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Bool;
	/**
		Returns [code]true[/code] if double-clicking on a window's title should maximize it.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("window_maximize_on_title_dbl_click")
	public static function window_maximize_on_title_dbl_click():Bool;
	/**
		Returns [code]true[/code] if double-clicking on a window's title should minimize it.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("window_minimize_on_title_dbl_click")
	public static function window_minimize_on_title_dbl_click():Bool;
	/**
		Starts an interactive drag operation on the window with the given [param window_id], using the current mouse position. Call this method when handling a mouse button being pressed to simulate a pressed event on the window's title bar. Using this method allows the window to participate in space switching, tiling, and other system features.
		[b]Note:[/b] This method is implemented on Linux (X11/Wayland), macOS, and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1995695955)
	@:hash_compatibility(null)
	@:nativeName("window_start_drag")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function window_start_drag(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Starts an interactive resize operation on the window with the given [param window_id], using the current mouse position. Call this method when handling a mouse button being pressed to simulate a pressed event on the window's edge.
		[b]Note:[/b] This method is implemented on Linux (X11/Wayland), macOS, and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4009722312.)
	@:hash_compatibility(null)
	@:nativeName("window_start_resize")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function window_start_resize(edge:godot.DisplayServer_WindowResizeEdge, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Sets the background color of the root window.
		[b]Note:[/b] This method is implemented only on Android.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2920490490.)
	@:hash_compatibility(null)
	@:nativeName("window_set_color")
	public static function window_set_color(color:godot.Color):Void;
	/**
		Returns [code]1[/code] if a high-contrast user interface theme should be used, [code]0[/code] otherwise. Returns [code]-1[/code] if status is unknown.
		[b]Note:[/b] This method is implemented on Linux (X11/Wayland, GNOME), macOS, and Windows.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_should_increase_contrast")
	public static function accessibility_should_increase_contrast():Int;
	/**
		Returns [code]1[/code] if flashing, blinking, and other moving content that can cause seizures in users with photosensitive epilepsy should be disabled, [code]0[/code] otherwise. Returns [code]-1[/code] if status is unknown.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_should_reduce_animation")
	public static function accessibility_should_reduce_animation():Int;
	/**
		Returns [code]1[/code] if background images, transparency, and other features that can reduce the contrast between the foreground and background should be disabled, [code]0[/code] otherwise. Returns [code]-1[/code] if status is unknown.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_should_reduce_transparency")
	public static function accessibility_should_reduce_transparency():Int;
	/**
		Returns [code]1[/code] if a screen reader, Braille display or other assistive app is active, [code]0[/code] otherwise. Returns [code]-1[/code] if status is unknown.
		[b]Note:[/b] This method is implemented on Linux, macOS, and Windows.
		[b]Note:[/b] Accessibility debugging tools, such as Accessibility Insights for Windows, Accessibility Inspector (macOS), or AT-SPI Browser (Linux/BSD), do not count as assistive apps and will not affect this value. To test your project with these tools, set [member ProjectSettings.accessibility/general/accessibility_support] to [code]1[/code].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_screen_reader_active")
	public static function accessibility_screen_reader_active():Int;
	/**
		Creates a new, empty accessibility element resource.
		[b]Note:[/b] An accessibility element is created and freed automatically for each [Node]. In general, this function should not be called manually.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2968347744.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_create_element")
	@:argMeta(0, ":meta"("int32"))
	public static function accessibility_create_element(@:meta("int32") window_id:Int, role:godot.DisplayServer_AccessibilityRole):godot.RID;
	/**
		Creates a new, empty accessibility sub-element resource. Sub-elements can be used to provide accessibility information for objects which are not [Node]s, such as list items, table cells, or menu items. Sub-elements are freed automatically when the parent element is freed, or can be freed early using the [method accessibility_free_element] method.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1949948826)
	@:hash_compatibility(null)
	@:nativeName("accessibility_create_sub_element")
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(2, ":default_value"("-1"))
	#if gdscript @:argMeta(2, ":noNullPad"("-1")) #end
	public static function accessibility_create_sub_element(parent_rid:godot.RID, role:godot.DisplayServer_AccessibilityRole, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end insert_pos:Int = -1):godot.RID;
	/**
		Creates a new, empty accessibility sub-element from the shaped text buffer. Sub-elements are freed automatically when the parent element is freed, or can be freed early using the [method accessibility_free_element] method.
		If [param is_last_line] is [code]true[/code], no trailing newline is appended to the text content. Set to [code]true[/code] for the last line in multi-line text fields and for single-line text fields.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2702009895.)
	@:hash_compatibility([3328635351.])
	@:nativeName("accessibility_create_sub_text_edit_elements")
	@:argMeta(2, ":meta"("float"))
	@:argMeta(3, ":meta"("int32"))
	@:argMeta(3, ":default_value"("-1"))
	#if gdscript @:argMeta(3, ":noNullPad"("-1")) #end
	@:argMeta(4, ":default_value"("false"))
	#if gdscript @:argMeta(4, ":noNullPad"("false")) #end
	public static function accessibility_create_sub_text_edit_elements(parent_rid:godot.RID, shaped_text:godot.RID, @:meta("float") min_height:Float, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end insert_pos:Int = -1, @:default_value("false") #if gdscript @:noNullPad("false") #end is_last_line:Bool = false):godot.RID;
	/**
		Returns [code]true[/code] if [param id] is a valid accessibility element.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_has_element")
	public static function accessibility_has_element(id:godot.RID):Bool;
	/**
		Frees the accessibility element [param id] created by [method accessibility_create_element], [method accessibility_create_sub_element], or [method accessibility_create_sub_text_edit_elements].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_free_element")
	public static function accessibility_free_element(id:godot.RID):Void;
	/**
		Sets the metadata of the accessibility element [param id] to [param meta].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3175752987.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_element_set_meta")
	public static function accessibility_element_set_meta(id:godot.RID, meta:Dynamic):Void;
	/**
		Returns the metadata of the accessibility element [param id].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4171304767.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_element_get_meta")
	public static function accessibility_element_get_meta(id:godot.RID):Dynamic;
	/**
		Sets window outer (with decorations) and inner (without decorations) bounds for assistive apps.
		[b]Note:[/b] This method is implemented on Linux, macOS, and Windows.
		[b]Note:[/b] Advanced users only! [Window] objects call this method automatically.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2386961724.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_set_window_rect")
	@:argMeta(0, ":meta"("int32"))
	public static function accessibility_set_window_rect(@:meta("int32") window_id:Int, rect_out:godot.Rect2, rect_in:godot.Rect2):Void;
	/**
		Sets the window focused state for assistive apps.
		[b]Note:[/b] This method is implemented on Linux, macOS, and Windows.
		[b]Note:[/b] Advanced users only! [Window] objects call this method automatically.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("accessibility_set_window_focused")
	@:argMeta(0, ":meta"("int32"))
	public static function accessibility_set_window_focused(@:meta("int32") window_id:Int, focused:Bool):Void;
	/**
		Sets currently focused element.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_focus")
	public static function accessibility_update_set_focus(id:godot.RID):Void;
	/**
		Returns the main accessibility element of the OS native window.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(495598643)
	@:hash_compatibility(null)
	@:nativeName("accessibility_get_window_root")
	@:argMeta(0, ":meta"("int32"))
	public static function accessibility_get_window_root(@:meta("int32") window_id:Int):godot.RID;
	/**
		Sets element accessibility role.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3352768215.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_role")
	public static function accessibility_update_set_role(id:godot.RID, role:godot.DisplayServer_AccessibilityRole):Void;
	/**
		Sets element accessibility name.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2726140452.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_name")
	public static function accessibility_update_set_name(id:godot.RID, name:String):Void;
	/**
		Sets element accessibility extra information added to the element name.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2726140452.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_extra_info")
	public static function accessibility_update_set_extra_info(id:godot.RID, name:String):Void;
	/**
		Sets element accessibility description.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2726140452.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_description")
	public static function accessibility_update_set_description(id:godot.RID, description:String):Void;
	/**
		Sets element text value.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2726140452.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_value")
	public static function accessibility_update_set_value(id:godot.RID, value:String):Void;
	/**
		Sets tooltip text.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2726140452.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_tooltip")
	public static function accessibility_update_set_tooltip(id:godot.RID, tooltip:String):Void;
	/**
		Sets element bounding box, relative to the node position.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1378122625)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_bounds")
	public static function accessibility_update_set_bounds(id:godot.RID, rect:godot.Rect2):Void;
	/**
		Sets element 2D transform.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1246044741)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_transform")
	public static function accessibility_update_set_transform(id:godot.RID, transform:godot.Transform2D):Void;
	/**
		Adds a child accessibility element.
		[b]Note:[/b] [Node] children and sub-elements are added to the child list automatically.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_add_child")
	public static function accessibility_update_add_child(id:godot.RID, child_id:godot.RID):Void;
	/**
		Adds an element that is controlled by this element.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_add_related_controls")
	public static function accessibility_update_add_related_controls(id:godot.RID, related_id:godot.RID):Void;
	/**
		Adds an element that details this element.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_add_related_details")
	public static function accessibility_update_add_related_details(id:godot.RID, related_id:godot.RID):Void;
	/**
		Adds an element that describes this element.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_add_related_described_by")
	public static function accessibility_update_add_related_described_by(id:godot.RID, related_id:godot.RID):Void;
	/**
		Adds an element that this element flow into.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_add_related_flow_to")
	public static function accessibility_update_add_related_flow_to(id:godot.RID, related_id:godot.RID):Void;
	/**
		Adds an element that labels this element.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_add_related_labeled_by")
	public static function accessibility_update_add_related_labeled_by(id:godot.RID, related_id:godot.RID):Void;
	/**
		Adds an element that is part of the same radio group.
		[b]Note:[/b] This method should be called on each element of the group, using all other elements as [param related_id].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_add_related_radio_group")
	public static function accessibility_update_add_related_radio_group(id:godot.RID, related_id:godot.RID):Void;
	/**
		Adds an element that is an active descendant of this element.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_active_descendant")
	public static function accessibility_update_set_active_descendant(id:godot.RID, other_id:godot.RID):Void;
	/**
		Sets next element on the line.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_next_on_line")
	public static function accessibility_update_set_next_on_line(id:godot.RID, other_id:godot.RID):Void;
	/**
		Sets previous element on the line.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_previous_on_line")
	public static function accessibility_update_set_previous_on_line(id:godot.RID, other_id:godot.RID):Void;
	/**
		Sets the element to be a member of the group.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_member_of")
	public static function accessibility_update_set_member_of(id:godot.RID, group_id:godot.RID):Void;
	/**
		Sets target element for the link.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_in_page_link_target")
	public static function accessibility_update_set_in_page_link_target(id:godot.RID, other_id:godot.RID):Void;
	/**
		Sets an element which contains an error message for this element.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(395945892)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_error_message")
	public static function accessibility_update_set_error_message(id:godot.RID, other_id:godot.RID):Void;
	/**
		Sets the priority of the live region updates.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2683302212.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_live")
	public static function accessibility_update_set_live(id:godot.RID, live:godot.DisplayServer_AccessibilityLiveMode):Void;
	/**
		Adds a callback for the accessibility action (action which can be performed by using a special screen reader command or buttons on the Braille display), and marks this action as supported. The action callback receives one [Variant] argument, which value depends on action type.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2898696987.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_add_action")
	public static function accessibility_update_add_action(id:godot.RID, action:godot.DisplayServer_AccessibilityAction, callable:godot.Callable):Void;
	/**
		Adds support for a custom accessibility action. [param action_id] is passed as an argument to the callback of [constant ACTION_CUSTOM] action.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4153150897.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_add_custom_action")
	@:argMeta(1, ":meta"("int32"))
	public static function accessibility_update_add_custom_action(id:godot.RID, @:meta("int32") action_id:Int, action_description:String):Void;
	/**
		Sets number of rows in the table.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_table_row_count")
	@:argMeta(1, ":meta"("int32"))
	public static function accessibility_update_set_table_row_count(id:godot.RID, @:meta("int32") count:Int):Void;
	/**
		Sets number of columns in the table.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_table_column_count")
	@:argMeta(1, ":meta"("int32"))
	public static function accessibility_update_set_table_column_count(id:godot.RID, @:meta("int32") count:Int):Void;
	/**
		Sets position of the row in the table.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_table_row_index")
	@:argMeta(1, ":meta"("int32"))
	public static function accessibility_update_set_table_row_index(id:godot.RID, @:meta("int32") index:Int):Void;
	/**
		Sets position of the column.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_table_column_index")
	@:argMeta(1, ":meta"("int32"))
	public static function accessibility_update_set_table_column_index(id:godot.RID, @:meta("int32") index:Int):Void;
	/**
		Sets cell position in the table.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4288446313.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_table_cell_position")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	public static function accessibility_update_set_table_cell_position(id:godot.RID, @:meta("int32") row_index:Int, @:meta("int32") column_index:Int):Void;
	/**
		Sets cell row/column span.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4288446313.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_table_cell_span")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	public static function accessibility_update_set_table_cell_span(id:godot.RID, @:meta("int32") row_span:Int, @:meta("int32") column_span:Int):Void;
	/**
		Sets number of items in the list.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_list_item_count")
	@:argMeta(1, ":meta"("int32"))
	public static function accessibility_update_set_list_item_count(id:godot.RID, @:meta("int32") size:Int):Void;
	/**
		Sets the position of the element in the list.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_list_item_index")
	@:argMeta(1, ":meta"("int32"))
	public static function accessibility_update_set_list_item_index(id:godot.RID, @:meta("int32") index:Int):Void;
	/**
		Sets the hierarchical level of the element in the list.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_list_item_level")
	@:argMeta(1, ":meta"("int32"))
	public static function accessibility_update_set_list_item_level(id:godot.RID, @:meta("int32") level:Int):Void;
	/**
		Sets list/tree item selected status.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_list_item_selected")
	public static function accessibility_update_set_list_item_selected(id:godot.RID, selected:Bool):Void;
	/**
		Sets list/tree item expanded status.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_list_item_expanded")
	public static function accessibility_update_set_list_item_expanded(id:godot.RID, expanded:Bool):Void;
	/**
		Sets popup type for popup buttons.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2040885448)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_popup_type")
	public static function accessibility_update_set_popup_type(id:godot.RID, popup:godot.DisplayServer_AccessibilityPopupType):Void;
	/**
		Sets element checked state.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_checked")
	public static function accessibility_update_set_checked(id:godot.RID, checekd:Bool):Void;
	/**
		Sets numeric value.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_num_value")
	@:argMeta(1, ":meta"("double"))
	public static function accessibility_update_set_num_value(id:godot.RID, @:meta("double") position:Float):Void;
	/**
		Sets numeric value range.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2513314492.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_num_range")
	@:argMeta(1, ":meta"("double"))
	@:argMeta(2, ":meta"("double"))
	public static function accessibility_update_set_num_range(id:godot.RID, @:meta("double") min:Float, @:meta("double") max:Float):Void;
	/**
		Sets numeric value step.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_num_step")
	@:argMeta(1, ":meta"("double"))
	public static function accessibility_update_set_num_step(id:godot.RID, @:meta("double") step:Float):Void;
	/**
		Sets numeric value jump.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_num_jump")
	@:argMeta(1, ":meta"("double"))
	public static function accessibility_update_set_num_jump(id:godot.RID, @:meta("double") jump:Float):Void;
	/**
		Sets scroll bar x position.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_scroll_x")
	@:argMeta(1, ":meta"("double"))
	public static function accessibility_update_set_scroll_x(id:godot.RID, @:meta("double") position:Float):Void;
	/**
		Sets scroll bar x range.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2513314492.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_scroll_x_range")
	@:argMeta(1, ":meta"("double"))
	@:argMeta(2, ":meta"("double"))
	public static function accessibility_update_set_scroll_x_range(id:godot.RID, @:meta("double") min:Float, @:meta("double") max:Float):Void;
	/**
		Sets scroll bar y position.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_scroll_y")
	@:argMeta(1, ":meta"("double"))
	public static function accessibility_update_set_scroll_y(id:godot.RID, @:meta("double") position:Float):Void;
	/**
		Sets scroll bar y range.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2513314492.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_scroll_y_range")
	@:argMeta(1, ":meta"("double"))
	@:argMeta(2, ":meta"("double"))
	public static function accessibility_update_set_scroll_y_range(id:godot.RID, @:meta("double") min:Float, @:meta("double") max:Float):Void;
	/**
		Sets text underline/overline/strikethrough.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1672422386)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_text_decorations")
	public static function accessibility_update_set_text_decorations(id:godot.RID, underline:Bool, strikethrough:Bool, overline:Bool):Void;
	/**
		Sets element text alignment.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3725995085.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_text_align")
	public static function accessibility_update_set_text_align(id:godot.RID, align:godot.HorizontalAlignment):Void;
	/**
		Sets text selection to the text field. [param text_start_id] and [param text_end_id] should be elements created by [method accessibility_create_sub_text_edit_elements]. Character offsets are relative to the corresponding element.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3119144029.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_text_selection")
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(4, ":meta"("int32"))
	public static function accessibility_update_set_text_selection(id:godot.RID, text_start_id:godot.RID, @:meta("int32") start_char:Int, text_end_id:godot.RID, @:meta("int32") end_char:Int):Void;
	/**
		Sets element flag.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3758675396.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_flag")
	public static function accessibility_update_set_flag(id:godot.RID, flag:godot.DisplayServer_AccessibilityFlags, value:Bool):Void;
	/**
		Sets element class name.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2726140452.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_classname")
	public static function accessibility_update_set_classname(id:godot.RID, classname:String):Void;
	/**
		Sets placeholder text.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2726140452.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_placeholder")
	public static function accessibility_update_set_placeholder(id:godot.RID, placeholder:String):Void;
	/**
		Sets element text language.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2726140452.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_language")
	public static function accessibility_update_set_language(id:godot.RID, language:String):Void;
	/**
		Sets text orientation.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_text_orientation")
	public static function accessibility_update_set_text_orientation(id:godot.RID, vertical:Bool):Void;
	/**
		Sets the orientation of the list elements.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_list_orientation")
	public static function accessibility_update_set_list_orientation(id:godot.RID, vertical:Bool):Void;
	/**
		Sets the list of keyboard shortcuts used by element.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2726140452.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_shortcut")
	public static function accessibility_update_set_shortcut(id:godot.RID, shortcut:String):Void;
	/**
		Sets link URL.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2726140452.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_url")
	public static function accessibility_update_set_url(id:godot.RID, url:String):Void;
	/**
		Sets element accessibility role description text.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2726140452.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_role_description")
	public static function accessibility_update_set_role_description(id:godot.RID, description:String):Void;
	/**
		Sets human-readable description of the current checked state.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2726140452.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_state_description")
	public static function accessibility_update_set_state_description(id:godot.RID, description:String):Void;
	/**
		Sets element color value.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2948539648.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_color_value")
	public static function accessibility_update_set_color_value(id:godot.RID, color:godot.Color):Void;
	/**
		Sets element background color.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2948539648.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_background_color")
	public static function accessibility_update_set_background_color(id:godot.RID, color:godot.Color):Void;
	/**
		Sets element foreground color.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2948539648.)
	@:hash_compatibility(null)
	@:nativeName("accessibility_update_set_foreground_color")
	public static function accessibility_update_set_foreground_color(id:godot.RID, color:godot.Color):Void;
	/**
		Returns the text selection in the [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url] composition string, with the [Vector2i]'s [code]x[/code] component being the caret position and [code]y[/code] being the length of the selection.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3690982128.)
	@:hash_compatibility(null)
	@:nativeName("ime_get_selection")
	public static function ime_get_selection():godot.Vector2i;
	/**
		Returns the composition string contained within the [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url] window.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("ime_get_text")
	public static function ime_get_text():String;
	/**
		Shows the virtual keyboard if the platform has one.
		[param existing_text] parameter is useful for implementing your own [LineEdit] or [TextEdit], as it tells the virtual keyboard what text has already been typed (the virtual keyboard uses it for auto-correct and predictions).
		[param position] parameter is the screen space [Rect2] of the edited text.
		[param type] parameter allows configuring which type of virtual keyboard to show.
		[param max_length] limits the number of characters that can be entered if different from [code]-1[/code].
		[param cursor_start] can optionally define the current text cursor position if [param cursor_end] is not set.
		[param cursor_start] and [param cursor_end] can optionally define the current text selection.
		[b]Note:[/b] This method is implemented on Android, iOS and Web.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3042891259.)
	@:hash_compatibility([860410478])
	@:nativeName("virtual_keyboard_show")
	@:argMeta(1, ":default_value"("Rect2(0, 0, 0, 0)"))
	#if gdscript @:argMeta(1, ":noNullPad"("Rect2(0, 0, 0, 0)")) #end
	@:argMeta(2, ":default_value"("DisplayServer.VirtualKeyboardType.KEYBOARD_TYPE_DEFAULT"))
	#if gdscript @:argMeta(2, ":noNullPad"("DisplayServer.VirtualKeyboardType.KEYBOARD_TYPE_DEFAULT")) #end
	@:argMeta(3, ":meta"("int32"))
	@:argMeta(3, ":default_value"("-1"))
	#if gdscript @:argMeta(3, ":noNullPad"("-1")) #end
	@:argMeta(4, ":meta"("int32"))
	@:argMeta(4, ":default_value"("-1"))
	#if gdscript @:argMeta(4, ":noNullPad"("-1")) #end
	@:argMeta(5, ":meta"("int32"))
	@:argMeta(5, ":default_value"("-1"))
	#if gdscript @:argMeta(5, ":noNullPad"("-1")) #end
	public static function virtual_keyboard_show(existing_text:String, @:default_value("Rect2(0, 0, 0, 0)") #if gdscript @:noNullPad("Rect2(0, 0, 0, 0)") #end ?position:godot.Rect2, @:default_value("DisplayServer.VirtualKeyboardType.KEYBOARD_TYPE_DEFAULT") #if gdscript @:noNullPad("DisplayServer.VirtualKeyboardType.KEYBOARD_TYPE_DEFAULT") #end type:godot.DisplayServer_VirtualKeyboardType = godot.DisplayServer_VirtualKeyboardType.KEYBOARD_TYPE_DEFAULT, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end max_length:Int = -1, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end cursor_start:Int = -1, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end cursor_end:Int = -1):Void;
	/**
		Hides the virtual keyboard if it is shown, does nothing otherwise.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("virtual_keyboard_hide")
	public static function virtual_keyboard_hide():Void;
	/**
		Returns the on-screen keyboard's height in pixels. Returns [code]0[/code] if there is no keyboard or if it is currently hidden.
		[b]Note:[/b] On Android 7 and 8, the keyboard height may return [code]0[/code] the first time the keyboard is opened in non-immersive mode. This behavior does not occur in immersive mode.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("virtual_keyboard_get_height")
	public static function virtual_keyboard_get_height():Int;
	/**
		Returns [code]true[/code] if a hardware keyboard is connected.
		[b]Note:[/b] This method is implemented on Android and iOS. On other platforms, this method always returns [code]true[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("has_hardware_keyboard")
	public static function has_hardware_keyboard():Bool;
	/**
		Sets the callback that should be called when a hardware keyboard is connected or disconnected. [param callable] should accept a single [bool] argument indicating whether the keyboard has been connected ([code]true[/code]) or disconnected ([code]false[/code]).
		[b]Note:[/b] This method is only implemented on Android.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1611583062)
	@:hash_compatibility(null)
	@:nativeName("set_hardware_keyboard_connection_change_callback")
	public static function set_hardware_keyboard_connection_change_callback(callable:godot.Callable):Void;
	/**
		Sets the default mouse cursor shape. The cursor's appearance will vary depending on the user's operating system and mouse cursor theme. See also [method cursor_get_shape] and [method cursor_set_custom_image].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2026291549)
	@:hash_compatibility(null)
	@:nativeName("cursor_set_shape")
	public static function cursor_set_shape(shape:godot.DisplayServer_CursorShape):Void;
	/**
		Returns the default mouse cursor shape set by [method cursor_set_shape].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1087724927)
	@:hash_compatibility(null)
	@:nativeName("cursor_get_shape")
	public static function cursor_get_shape():godot.DisplayServer_CursorShape;
	/**
		Sets a custom mouse cursor image for the given [param shape]. This means the user's operating system and mouse cursor theme will no longer influence the mouse cursor's appearance.
		[param cursor] can be either a [Texture2D] or an [Image], and it should not be larger than 256×256 to display correctly. Optionally, [param hotspot] can be set to offset the image's position relative to the click point. By default, [param hotspot] is set to the top-left corner of the image. See also [method cursor_set_shape].
		[b]Note:[/b] On Web, calling this method every frame can cause the cursor to flicker.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1816663697)
	@:hash_compatibility([1358907026])
	@:nativeName("cursor_set_custom_image")
	@:argMeta(1, ":default_value"("DisplayServer.CursorShape.CURSOR_ARROW"))
	#if gdscript @:argMeta(1, ":noNullPad"("DisplayServer.CursorShape.CURSOR_ARROW")) #end
	@:argMeta(2, ":default_value"("Vector2(0, 0)"))
	#if gdscript @:argMeta(2, ":noNullPad"("Vector2(0, 0)")) #end
	public static function cursor_set_custom_image(cursor:godot.Resource, @:default_value("DisplayServer.CursorShape.CURSOR_ARROW") #if gdscript @:noNullPad("DisplayServer.CursorShape.CURSOR_ARROW") #end shape:godot.DisplayServer_CursorShape = godot.DisplayServer_CursorShape.CURSOR_ARROW, @:default_value("Vector2(0, 0)") #if gdscript @:noNullPad("Vector2(0, 0)") #end ?hotspot:godot.Vector2):Void;
	/**
		Returns [code]true[/code] if positions of [b]OK[/b] and [b]Cancel[/b] buttons are swapped in dialogs. This is enabled by default on Windows to follow interface conventions, and be toggled by changing [member ProjectSettings.gui/common/swap_cancel_ok].
		[b]Note:[/b] This doesn't affect native dialogs such as the ones spawned by [method DisplayServer.dialog_show].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("get_swap_cancel_ok")
	public static function get_swap_cancel_ok():Bool;
	/**
		Allows the [param process_id] PID to steal focus from this window. In other words, this disables the operating system's focus stealing protection for the specified PID.
		[b]Note:[/b] This method is implemented only on Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("enable_for_stealing_focus")
	@:argMeta(0, ":meta"("int64"))
	public static function enable_for_stealing_focus(@:meta("int64") process_id:Int):Void;
	/**
		Shows a text dialog which uses the operating system's native look-and-feel. [param callback] should accept a single [int] parameter which corresponds to the index of the pressed button.
		[b]Note:[/b] This method is implemented if the display server has the [constant FEATURE_NATIVE_DIALOG] feature. Supported platforms include macOS, Windows, and Android.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4115553226.)
	@:hash_compatibility(null)
	@:nativeName("dialog_show")
	public static function dialog_show(title:String, description:String, buttons:godot.PackedStringArray, callback:godot.Callable):godot.Error;
	/**
		Shows a text input dialog which uses the operating system's native look-and-feel. [param callback] should accept a single [String] parameter which contains the text field's contents.
		[b]Note:[/b] This method is implemented if the display server has the [constant FEATURE_NATIVE_DIALOG_INPUT] feature. Supported platforms include macOS, Windows, and Android.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3088703427.)
	@:hash_compatibility(null)
	@:nativeName("dialog_input_text")
	public static function dialog_input_text(title:String, description:String, existing_text:String, callback:godot.Callable):godot.Error;
	/**
		Displays OS native dialog for selecting files or directories in the file system.
		Each filter string in the [param filters] array should be formatted like this: [code]*.png,*.jpg,*.jpeg;Image Files;image/png,image/jpeg[/code]. The description text of the filter is optional and can be omitted. It is recommended to set both file extension and MIME type. See also [member FileDialog.filters].
		Callbacks have the following arguments: [code]status: bool, selected_paths: PackedStringArray, selected_filter_index: int[/code]. [b]On Android,[/b] the third callback argument ([code]selected_filter_index[/code]) is always [code]0[/code].
		[b]Note:[/b] This method is implemented if the display server has the [constant FEATURE_NATIVE_DIALOG_FILE] feature. Supported platforms include Linux (X11/Wayland), Windows, macOS, and Android.
		[b]Note:[/b] [param current_directory] might be ignored.
		[b]Note:[/b] Embedded file dialogs and Windows file dialogs support only file extensions, while Android, Linux, and macOS file dialogs also support MIME types.
		[b]Note:[/b] On Android and Linux, [param show_hidden] is ignored.
		[b]Note:[/b] On Android and macOS, native file dialogs have no title.
		[b]Note:[/b] On macOS, sandboxed apps will save security-scoped bookmarks to retain access to the opened folders across multiple sessions. Use [method OS.get_granted_permissions] to get a list of saved bookmarks.
		[b]Note:[/b] On Android, this method uses the Android Storage Access Framework (SAF).
		The file picker returns a URI instead of a filesystem path. This URI can be passed directly to [FileAccess] to perform read/write operations.
		When using [constant FILE_DIALOG_MODE_OPEN_DIR], it returns a tree URI that grants full access to the selected directory. File operations inside this directory can be performed by passing a path on the form [code]treeUri#relative/path/to/file[/code] to [FileAccess].
		To avoid opening the file picker again after each app restart, you can take persistable URI permission as follows:
		[codeblocks]
		[gdscript]
		val uri = "content://com.android..." # URI of the selected file or folder.
		val persist = true # Set to false to release the persistable permission.
		var android_runtime = Engine.get_singleton("AndroidRuntime")
		android_runtime.updatePersistableUriPermission(uri, persist)
		[/gdscript]
		[/codeblocks]
		The persistable URI permission remains valid across app restarts as long as the directory is not moved, renamed, or deleted.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1386825884)
	@:hash_compatibility([1531299078])
	@:nativeName("file_dialog_show")
	@:argMeta(7, ":meta"("int32"))
	@:argMeta(7, ":default_value"("0"))
	#if gdscript @:argMeta(7, ":noNullPad"("0")) #end
	public static function file_dialog_show(title:String, current_directory:String, filename:String, show_hidden:Bool, mode:godot.DisplayServer_FileDialogMode, filters:godot.PackedStringArray, callback:godot.Callable, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end parent_window_id:Int = 0):godot.Error;
	/**
		Displays OS native dialog for selecting files or directories in the file system with additional user selectable options.
		Each filter string in the [param filters] array should be formatted like this: [code]*.png,*.jpg,*.jpeg;Image Files;image/png,image/jpeg[/code]. The description text of the filter is optional and can be omitted. It is recommended to set both file extension and MIME type. See also [member FileDialog.filters].
		[param options] is array of [Dictionary]s with the following keys:
		- [code]"name"[/code] - option's name [String].
		- [code]"values"[/code] - [PackedStringArray] of values. If empty, boolean option (check box) is used.
		- [code]"default"[/code] - default selected option index ([int]) or default boolean value ([bool]).
		Callbacks have the following arguments: [code]status: bool, selected_paths: PackedStringArray, selected_filter_index: int, selected_option: Dictionary[/code].
		[b]Note:[/b] This method is implemented if the display server has the [constant FEATURE_NATIVE_DIALOG_FILE_EXTRA] feature. Supported platforms include Linux (X11/Wayland), Windows, and macOS.
		[b]Note:[/b] [param current_directory] might be ignored.
		[b]Note:[/b] Embedded file dialogs and Windows file dialogs support only file extensions, while Android, Linux, and macOS file dialogs also support MIME types.
		[b]Note:[/b] On Linux (X11), [param show_hidden] is ignored.
		[b]Note:[/b] On macOS, native file dialogs have no title.
		[b]Note:[/b] On macOS, sandboxed apps will save security-scoped bookmarks to retain access to the opened folders across multiple sessions. Use [method OS.get_granted_permissions] to get a list of saved bookmarks.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1448789813)
	@:hash_compatibility([1305318754])
	@:nativeName("file_dialog_with_options_show")
	@:argMeta(9, ":meta"("int32"))
	@:argMeta(9, ":default_value"("0"))
	#if gdscript @:argMeta(9, ":noNullPad"("0")) #end
	public static function file_dialog_with_options_show(title:String, current_directory:String, root:String, filename:String, show_hidden:Bool, mode:godot.DisplayServer_FileDialogMode, filters:godot.PackedStringArray, options:Array<godot.Dictionary>, callback:godot.Callable, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end parent_window_id:Int = 0):godot.Error;
	/**
		Plays the beep sound from the operative system, if possible. Because it comes from the OS, the beep sound will be audible even if the application is muted. It may also be disabled for the entire OS by the user.
		[b]Note:[/b] This method is implemented on macOS, Linux (X11/Wayland), and Windows.
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4051624405.)
	@:hash_compatibility(null)
	@:nativeName("beep")
	public static function beep():Void;
	/**
		Returns the number of keyboard layouts.
		[b]Note:[/b] This method is implemented on Linux (X11/Wayland), macOS and Windows.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("keyboard_get_layout_count")
	public static function keyboard_get_layout_count():Int;
	/**
		Returns active keyboard layout index.
		[b]Note:[/b] This method is implemented on Linux (X11/Wayland), macOS, and Windows.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("keyboard_get_current_layout")
	public static function keyboard_get_current_layout():Int;
	/**
		Sets the active keyboard layout.
		[b]Note:[/b] This method is implemented on Linux (X11/Wayland), macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("keyboard_set_current_layout")
	@:argMeta(0, ":meta"("int32"))
	public static function keyboard_set_current_layout(@:meta("int32") index:Int):Void;
	/**
		Returns the ISO-639/BCP-47 language code of the keyboard layout at position [param index].
		[b]Note:[/b] This method is implemented on Linux (X11/Wayland), macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("keyboard_get_layout_language")
	@:argMeta(0, ":meta"("int32"))
	public static function keyboard_get_layout_language(@:meta("int32") index:Int):String;
	/**
		Returns the localized name of the keyboard layout at position [param index].
		[b]Note:[/b] This method is implemented on Linux (X11/Wayland), macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("keyboard_get_layout_name")
	@:argMeta(0, ":meta"("int32"))
	public static function keyboard_get_layout_name(@:meta("int32") index:Int):String;
	/**
		Converts a physical (US QWERTY) [param keycode] to one in the active keyboard layout.
		[b]Note:[/b] This method is implemented on Linux (X11/Wayland), macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3447613187.)
	@:hash_compatibility(null)
	@:nativeName("keyboard_get_keycode_from_physical")
	public static function keyboard_get_keycode_from_physical(keycode:godot.Key):godot.Key;
	/**
		Converts a physical (US QWERTY) [param keycode] to localized label printed on the key in the active keyboard layout.
		[b]Note:[/b] This method is implemented on Linux (X11/Wayland), macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3447613187.)
	@:hash_compatibility(null)
	@:nativeName("keyboard_get_label_from_physical")
	public static function keyboard_get_label_from_physical(keycode:godot.Key):godot.Key;
	/**
		Opens system emoji and symbol picker.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4051624405.)
	@:hash_compatibility(null)
	@:nativeName("show_emoji_and_symbol_picker")
	public static function show_emoji_and_symbol_picker():Void;
	/**
		Displays OS native color picker.
		Callbacks have the following arguments: [code]status: bool, color: Color[/code].
		[b]Note:[/b] This method is implemented if the display server has the [constant FEATURE_NATIVE_COLOR_PICKER] feature.
		[b]Note:[/b] This method is only implemented on Linux (X11/Wayland).
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(151643214)
	@:hash_compatibility(null)
	@:nativeName("color_picker")
	public static function color_picker(callback:godot.Callable):Bool;
	/**
		Perform window manager processing, including input flushing. See also [method force_process_and_drop_events], [method Input.flush_buffered_events] and [member Input.use_accumulated_input].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("process_events")
	public static function process_events():Void;
	/**
		Forces window manager processing while ignoring all [InputEvent]s. See also [method process_events].
		[b]Note:[/b] This method is implemented on Windows and macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("force_process_and_drop_events")
	public static function force_process_and_drop_events():Void;
	/**
		Sets the window icon (usually displayed in the top-left corner) in the operating system's [i]native[/i] format. The file at [param filename] must be in [code].ico[/code] format on Windows or [code].icns[/code] on macOS. By using specially crafted [code].ico[/code] or [code].icns[/code] icons, [method set_native_icon] allows specifying different icons depending on the size the icon is displayed at. This size is determined by the operating system and user preferences (including the display scale factor). To use icons in other formats, use [method set_icon] instead.
		[b]Note:[/b] Requires support for [constant FEATURE_NATIVE_ICON].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_native_icon")
	public static function set_native_icon(filename:String):Void;
	/**
		Sets the application icon and icons of all windows with an [Image]. To use icons in the operating system's native format, use [method set_native_icon] instead.
		[b]Note:[/b] Requires support for [constant FEATURE_ICON].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(532598488)
	@:hash_compatibility(null)
	@:nativeName("set_icon")
	public static function set_icon(image:godot.Image):Void;
	/**
		Creates a new application status indicator with the specified icon, tooltip, and activation callback.
		[param callback] should take two arguments: the pressed mouse button (one of the [enum MouseButton] constants) and the click position in screen coordinates (a [Vector2i]).
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1904285171)
	@:hash_compatibility(null)
	@:nativeName("create_status_indicator")
	public static function create_status_indicator(icon:godot.Texture2D, tooltip:String, callback:godot.Callable):Int;
	/**
		Sets the application status indicator icon.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(666127730)
	@:hash_compatibility(null)
	@:nativeName("status_indicator_set_icon")
	@:argMeta(0, ":meta"("int32"))
	public static function status_indicator_set_icon(@:meta("int32") id:Int, icon:godot.Texture2D):Void;
	/**
		Sets the application status indicator tooltip.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(501894301)
	@:hash_compatibility(null)
	@:nativeName("status_indicator_set_tooltip")
	@:argMeta(0, ":meta"("int32"))
	public static function status_indicator_set_tooltip(@:meta("int32") id:Int, tooltip:String):Void;
	/**
		Sets the application status indicator native popup menu.
		[b]Note:[/b] On macOS, the menu is activated by any mouse button. Its activation callback is [i]not[/i] triggered.
		[b]Note:[/b] On Windows, the menu is activated by the right mouse button, selecting the status icon and pressing [kbd]Shift + F10[/kbd], or the applications key. The menu's activation callback for the other mouse buttons is still triggered.
		[b]Note:[/b] Native popup is only supported if [NativeMenu] supports the [constant NativeMenu.FEATURE_POPUP_MENU] feature.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4040184819.)
	@:hash_compatibility(null)
	@:nativeName("status_indicator_set_menu")
	@:argMeta(0, ":meta"("int32"))
	public static function status_indicator_set_menu(@:meta("int32") id:Int, menu_rid:godot.RID):Void;
	/**
		Sets the application status indicator activation callback. [param callback] should take two arguments: [int] mouse button index (one of [enum MouseButton] values) and [Vector2i] click position in screen coordinates.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(957362965)
	@:hash_compatibility(null)
	@:nativeName("status_indicator_set_callback")
	@:argMeta(0, ":meta"("int32"))
	public static function status_indicator_set_callback(@:meta("int32") id:Int, callback:godot.Callable):Void;
	/**
		Returns the rectangle for the given status indicator [param id] in screen coordinates. If the status indicator is not visible, returns an empty [Rect2].
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3327874267.)
	@:hash_compatibility(null)
	@:nativeName("status_indicator_get_rect")
	@:argMeta(0, ":meta"("int32"))
	public static function status_indicator_get_rect(@:meta("int32") id:Int):godot.Rect2;
	/**
		Removes the application status indicator.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("delete_status_indicator")
	@:argMeta(0, ":meta"("int32"))
	public static function delete_status_indicator(@:meta("int32") id:Int):Void;
	/**
		Returns the total number of available tablet drivers.
		[b]Note:[/b] This method is implemented only on Windows.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("tablet_get_driver_count")
	public static function tablet_get_driver_count():Int;
	/**
		Returns the tablet driver name for the given index.
		[b]Note:[/b] This method is implemented only on Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("tablet_get_driver_name")
	@:argMeta(0, ":meta"("int32"))
	public static function tablet_get_driver_name(@:meta("int32") idx:Int):String;
	/**
		Returns current active tablet driver name.
		[b]Note:[/b] This method is implemented only on Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("tablet_get_current_driver")
	public static function tablet_get_current_driver():String;
	/**
		Set active tablet driver name.
		Supported drivers:
		- [code]winink[/code]: Windows Ink API, default.
		- [code]wintab[/code]: Wacom Wintab API (compatible device driver required).
		- [code]dummy[/code]: Dummy driver, tablet input is disabled.
		[b]Note:[/b] This method is implemented only on Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("tablet_set_current_driver")
	public static function tablet_set_current_driver(name:String):Void;
	/**
		Returns [code]true[/code] if the window background can be made transparent. This method returns [code]false[/code] if [member ProjectSettings.display/window/per_pixel_transparency/allowed] is set to [code]false[/code], or if transparency is not supported by the renderer or OS compositor.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_window_transparency_available")
	public static function is_window_transparency_available():Bool;
	/**
		Registers an [Object] which represents an additional output that will be rendered too, beyond normal windows. The [Object] is only used as an identifier, which can be later passed to [method unregister_additional_output].
		This can be used to prevent Godot from skipping rendering when no normal windows are visible.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3975164845.)
	@:hash_compatibility(null)
	@:nativeName("register_additional_output")
	public static function register_additional_output(object:godot.Object):Void;
	/**
		Unregisters an [Object] representing an additional output, that was registered via [method register_additional_output].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3975164845.)
	@:hash_compatibility(null)
	@:nativeName("unregister_additional_output")
	public static function unregister_additional_output(object:godot.Object):Void;
	/**
		Returns [code]true[/code] if any additional outputs have been registered via [method register_additional_output].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("has_additional_outputs")
	public static function has_additional_outputs():Bool;
	/**
		Returns [code]true[/code] if the application is in picture-in-picture mode.
		[b]Note:[/b] This method is implemented on Android.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1885608816)
	@:hash_compatibility(null)
	@:nativeName("is_in_pip_mode")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function is_in_pip_mode(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Bool;
	/**
		Enters picture-in-picture mode.
		[b]Note:[/b] This method is implemented on Android.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1995695955)
	@:hash_compatibility(null)
	@:nativeName("pip_mode_enter")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public static function pip_mode_enter(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Specifies the aspect ratio for picture-in-picture mode.
		[b]Note:[/b] This method is implemented on Android.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3471927553.)
	@:hash_compatibility(null)
	@:nativeName("pip_mode_set_aspect_ratio")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(2, ":default_value"("0"))
	#if gdscript @:argMeta(2, ":noNullPad"("0")) #end
	public static function pip_mode_set_aspect_ratio(@:meta("int32") numerator:Int, @:meta("int32") denominator:Int, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Specifies whether picture-in-picture mode should be entered automatically when the application goes in the background.
		[b]Note:[/b] This method is implemented on Android.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1661950165)
	@:hash_compatibility(null)
	@:nativeName("pip_mode_set_auto_enter_on_background")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("0"))
	#if gdscript @:argMeta(1, ":noNullPad"("0")) #end
	public static function pip_mode_set_auto_enter_on_background(auto_enter_on_background:Bool, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end window_id:Int = 0):Void;
	/**
		Signal arguments: (orientation: int)
		
		Emitted when the device orientation changes. [param orientation] is the new orientation.
		Returns [code]1[/code] for portrait, [code]2[/code] for landscape, and [code]0[/code] if the orientation is undefined.
		[b]Note:[/b] This method is implemented on Android and iOS.
	**/
	@:signal
	@:nativeName("orientation_changed")
	@:signal_arg(0, "orientation", "int")
	public static var orientation_changed : godot.Signal;
}