/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[NativeMenu] handles low-level access to the OS native global menu bar and popup menus.
	[b]Note:[/b] This is low-level API, consider using [MenuBar] with [member MenuBar.prefer_global_menu] set to [code]true[/code], and [PopupMenu] with [member PopupMenu.prefer_native_menu] set to [code]true[/code].
	To create a menu, use [method create_menu], add menu items using [code]add_*_item[/code] methods. To remove a menu, use [method free_menu].
	[codeblock]
	var menu
	
	func _menu_callback(item_id):
		if item_id == "ITEM_CUT":
			cut()
		elif item_id == "ITEM_COPY":
			copy()
		elif item_id == "ITEM_PASTE":
			paste()
	
	func _enter_tree():
		# Create new menu and add items:
		menu = NativeMenu.create_menu()
		NativeMenu.add_item(menu, "Cut", _menu_callback, Callable(), "ITEM_CUT")
		NativeMenu.add_item(menu, "Copy", _menu_callback, Callable(), "ITEM_COPY")
		NativeMenu.add_separator(menu)
		NativeMenu.add_item(menu, "Paste", _menu_callback, Callable(), "ITEM_PASTE")
	
	func _on_button_pressed():
		# Show popup menu at mouse position:
		NativeMenu.popup(menu, DisplayServer.mouse_get_position())
	
	func _exit_tree():
		# Remove menu when it's no longer needed:
		NativeMenu.free_menu(menu)
	[/codeblock]
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class NativeMenu extends godot.Object {
	/**
		Returns [code]true[/code] if the specified [param feature] is supported by the current [NativeMenu], [code]false[/code] otherwise.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1708975490)
	@:hash_compatibility(null)
	@:nativeName("has_feature")
	public static function has_feature(feature:godot.NativeMenu_Feature):Bool;
	/**
		Returns [code]true[/code] if a special system menu is supported.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(718213027)
	@:hash_compatibility(null)
	@:nativeName("has_system_menu")
	public static function has_system_menu(menu_id:godot.NativeMenu_SystemMenus):Bool;
	/**
		Returns RID of a special system menu.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(469707506)
	@:hash_compatibility(null)
	@:nativeName("get_system_menu")
	public static function get_system_menu(menu_id:godot.NativeMenu_SystemMenus):godot.RID;
	/**
		Returns readable name of a special system menu.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1281499290)
	@:hash_compatibility(null)
	@:nativeName("get_system_menu_name")
	public static function get_system_menu_name(menu_id:godot.NativeMenu_SystemMenus):String;
	/**
		Returns the text of the system menu item.
		[b]Note:[/b] This method is implemented on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1281499290)
	@:hash_compatibility(null)
	@:nativeName("get_system_menu_text")
	public static function get_system_menu_text(menu_id:godot.NativeMenu_SystemMenus):String;
	/**
		Sets the text of the system menu item.
		[b]Note:[/b] This method is implemented on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3925225603.)
	@:hash_compatibility(null)
	@:nativeName("set_system_menu_text")
	public static function set_system_menu_text(menu_id:godot.NativeMenu_SystemMenus, name:String):Void;
	/**
		Creates a new global menu object.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(529393457)
	@:hash_compatibility(null)
	@:nativeName("create_menu")
	public static function create_menu():godot.RID;
	/**
		Returns [code]true[/code] if [param rid] is valid global menu.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("has_menu")
	public static function has_menu(rid:godot.RID):Bool;
	/**
		Frees a global menu object created by this [NativeMenu].
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("free_menu")
	public static function free_menu(rid:godot.RID):Void;
	/**
		Returns global menu size.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2440833711.)
	@:hash_compatibility(null)
	@:nativeName("get_size")
	public static function get_size(rid:godot.RID):godot.Vector2;
	/**
		Shows the global menu at [param position] in the screen coordinates.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2450610377.)
	@:hash_compatibility(null)
	@:nativeName("popup")
	public static function popup(rid:godot.RID, position:godot.Vector2i):Void;
	/**
		Sets the menu text layout direction from right-to-left if [param is_rtl] is [code]true[/code].
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1265174801)
	@:hash_compatibility(null)
	@:nativeName("set_interface_direction")
	public static function set_interface_direction(rid:godot.RID, is_rtl:Bool):Void;
	/**
		Registers callable to emit after the menu is closed.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3379118538.)
	@:hash_compatibility(null)
	@:nativeName("set_popup_open_callback")
	public static function set_popup_open_callback(rid:godot.RID, callback:godot.Callable):Void;
	/**
		Returns global menu open callback.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3170603026.)
	@:hash_compatibility(null)
	@:nativeName("get_popup_open_callback")
	public static function get_popup_open_callback(rid:godot.RID):godot.Callable;
	/**
		Registers callable to emit when the menu is about to show.
		[b]Note:[/b] The OS can simulate menu opening to track menu item changes and global shortcuts, in which case the corresponding close callback is not triggered. Use [method is_opened] to check if the menu is currently opened.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3379118538.)
	@:hash_compatibility(null)
	@:nativeName("set_popup_close_callback")
	public static function set_popup_close_callback(rid:godot.RID, callback:godot.Callable):Void;
	/**
		Returns global menu close callback.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3170603026.)
	@:hash_compatibility(null)
	@:nativeName("get_popup_close_callback")
	public static function get_popup_close_callback(rid:godot.RID):godot.Callable;
	/**
		Sets the minimum width of the global menu.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1794382983)
	@:hash_compatibility(null)
	@:nativeName("set_minimum_width")
	@:argMeta(1, ":meta"("float"))
	public static function set_minimum_width(rid:godot.RID, @:meta("float") width:Float):Void;
	/**
		Returns global menu minimum width.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(866169185)
	@:hash_compatibility(null)
	@:nativeName("get_minimum_width")
	public static function get_minimum_width(rid:godot.RID):Float;
	/**
		Returns [code]true[/code] if the menu is currently opened.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("is_opened")
	public static function is_opened(rid:godot.RID):Bool;
	/**
		Adds an item that will act as a submenu of the global menu [param rid]. The [param submenu_rid] argument is the RID of the global menu that will be shown when the item is clicked.
		Returns index of the inserted item, it's not guaranteed to be the same as [param index] value.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1002030223)
	@:hash_compatibility(null)
	@:nativeName("add_submenu_item")
	@:argMeta(3, ":default_value"("null"))
	#if gdscript @:argMeta(3, ":noNullPad"("null")) #end
	@:argMeta(4, ":meta"("int32"))
	@:argMeta(4, ":default_value"("-1"))
	#if gdscript @:argMeta(4, ":noNullPad"("-1")) #end
	public static function add_submenu_item(rid:godot.RID, label:String, submenu_rid:godot.RID, @:default_value("null") #if gdscript @:noNullPad("null") #end tag:Dynamic = null, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end index:Int = -1):Int;
	/**
		Adds a new item with text [param label] to the global menu [param rid].
		Returns index of the inserted item, it's not guaranteed to be the same as [param index] value.
		An [param accelerator] can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the menu button even if it's not currently open. The [param accelerator] is generally a combination of [enum KeyModifierMask]s and [enum Key]s using bitwise OR such as [code]KEY_MASK_CTRL | KEY_A[/code] ([kbd]Ctrl + A[/kbd]).
		[b]Note:[/b] The [param callback] and [param key_callback] Callables need to accept exactly one Variant parameter, the parameter passed to the Callables will be the value passed to [param tag].
		[b]Note:[/b] This method is implemented on macOS and Windows.
		[b]Note:[/b] On Windows, [param accelerator] and [param key_callback] are ignored.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(980552939)
	@:hash_compatibility([2553375659.])
	@:nativeName("add_item")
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
	public static function add_item(rid:godot.RID, label:String, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?callback:godot.Callable, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?key_callback:godot.Callable, @:default_value("null") #if gdscript @:noNullPad("null") #end tag:Dynamic = null, @:default_value("Key.KEY_NONE") #if gdscript @:noNullPad("Key.KEY_NONE") #end accelerator:godot.Key = godot.Key.KEY_NONE, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end index:Int = -1):Int;
	/**
		Adds a new checkable item with text [param label] to the global menu [param rid].
		Returns index of the inserted item, it's not guaranteed to be the same as [param index] value.
		An [param accelerator] can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the menu button even if it's not currently open. The [param accelerator] is generally a combination of [enum KeyModifierMask]s and [enum Key]s using bitwise OR such as [code]KEY_MASK_CTRL | KEY_A[/code] ([kbd]Ctrl + A[/kbd]).
		[b]Note:[/b] The [param callback] and [param key_callback] Callables need to accept exactly one Variant parameter, the parameter passed to the Callables will be the value passed to [param tag].
		[b]Note:[/b] This method is implemented on macOS and Windows.
		[b]Note:[/b] On Windows, [param accelerator] and [param key_callback] are ignored.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(980552939)
	@:hash_compatibility([2553375659.])
	@:nativeName("add_check_item")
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
	public static function add_check_item(rid:godot.RID, label:String, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?callback:godot.Callable, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?key_callback:godot.Callable, @:default_value("null") #if gdscript @:noNullPad("null") #end tag:Dynamic = null, @:default_value("Key.KEY_NONE") #if gdscript @:noNullPad("Key.KEY_NONE") #end accelerator:godot.Key = godot.Key.KEY_NONE, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end index:Int = -1):Int;
	/**
		Adds a new item with text [param label] and icon [param icon] to the global menu [param rid].
		Returns index of the inserted item, it's not guaranteed to be the same as [param index] value.
		An [param accelerator] can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the menu button even if it's not currently open. The [param accelerator] is generally a combination of [enum KeyModifierMask]s and [enum Key]s using bitwise OR such as [code]KEY_MASK_CTRL | KEY_A[/code] ([kbd]Ctrl + A[/kbd]).
		[b]Note:[/b] The [param callback] and [param key_callback] Callables need to accept exactly one Variant parameter, the parameter passed to the Callables will be the value passed to [param tag].
		[b]Note:[/b] This method is implemented on macOS and Windows.
		[b]Note:[/b] On Windows, [param accelerator] and [param key_callback] are ignored.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1372188274)
	@:hash_compatibility([2987595282.])
	@:nativeName("add_icon_item")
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
	public static function add_icon_item(rid:godot.RID, icon:godot.Texture2D, label:String, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?callback:godot.Callable, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?key_callback:godot.Callable, @:default_value("null") #if gdscript @:noNullPad("null") #end tag:Dynamic = null, @:default_value("Key.KEY_NONE") #if gdscript @:noNullPad("Key.KEY_NONE") #end accelerator:godot.Key = godot.Key.KEY_NONE, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end index:Int = -1):Int;
	/**
		Adds a new checkable item with text [param label] and icon [param icon] to the global menu [param rid].
		Returns index of the inserted item, it's not guaranteed to be the same as [param index] value.
		An [param accelerator] can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the menu button even if it's not currently open. The [param accelerator] is generally a combination of [enum KeyModifierMask]s and [enum Key]s using bitwise OR such as [code]KEY_MASK_CTRL | KEY_A[/code] ([kbd]Ctrl + A[/kbd]).
		[b]Note:[/b] The [param callback] and [param key_callback] Callables need to accept exactly one Variant parameter, the parameter passed to the Callables will be the value passed to [param tag].
		[b]Note:[/b] This method is implemented on macOS and Windows.
		[b]Note:[/b] On Windows, [param accelerator] and [param key_callback] are ignored.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1372188274)
	@:hash_compatibility([2987595282.])
	@:nativeName("add_icon_check_item")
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
	public static function add_icon_check_item(rid:godot.RID, icon:godot.Texture2D, label:String, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?callback:godot.Callable, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?key_callback:godot.Callable, @:default_value("null") #if gdscript @:noNullPad("null") #end tag:Dynamic = null, @:default_value("Key.KEY_NONE") #if gdscript @:noNullPad("Key.KEY_NONE") #end accelerator:godot.Key = godot.Key.KEY_NONE, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end index:Int = -1):Int;
	/**
		Adds a new radio-checkable item with text [param label] to the global menu [param rid].
		Returns index of the inserted item, it's not guaranteed to be the same as [param index] value.
		An [param accelerator] can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the menu button even if it's not currently open. The [param accelerator] is generally a combination of [enum KeyModifierMask]s and [enum Key]s using bitwise OR such as [code]KEY_MASK_CTRL | KEY_A[/code] ([kbd]Ctrl + A[/kbd]).
		[b]Note:[/b] Radio-checkable items just display a checkmark, but don't have any built-in checking behavior and must be checked/unchecked manually. See [method set_item_checked] for more info on how to control it.
		[b]Note:[/b] The [param callback] and [param key_callback] Callables need to accept exactly one Variant parameter, the parameter passed to the Callables will be the value passed to [param tag].
		[b]Note:[/b] This method is implemented on macOS and Windows.
		[b]Note:[/b] On Windows, [param accelerator] and [param key_callback] are ignored.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(980552939)
	@:hash_compatibility([2553375659.])
	@:nativeName("add_radio_check_item")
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
	public static function add_radio_check_item(rid:godot.RID, label:String, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?callback:godot.Callable, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?key_callback:godot.Callable, @:default_value("null") #if gdscript @:noNullPad("null") #end tag:Dynamic = null, @:default_value("Key.KEY_NONE") #if gdscript @:noNullPad("Key.KEY_NONE") #end accelerator:godot.Key = godot.Key.KEY_NONE, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end index:Int = -1):Int;
	/**
		Adds a new radio-checkable item with text [param label] and icon [param icon] to the global menu [param rid].
		Returns index of the inserted item, it's not guaranteed to be the same as [param index] value.
		An [param accelerator] can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the menu button even if it's not currently open. The [param accelerator] is generally a combination of [enum KeyModifierMask]s and [enum Key]s using bitwise OR such as [code]KEY_MASK_CTRL | KEY_A[/code] ([kbd]Ctrl + A[/kbd]).
		[b]Note:[/b] Radio-checkable items just display a checkmark, but don't have any built-in checking behavior and must be checked/unchecked manually. See [method set_item_checked] for more info on how to control it.
		[b]Note:[/b] The [param callback] and [param key_callback] Callables need to accept exactly one Variant parameter, the parameter passed to the Callables will be the value passed to [param tag].
		[b]Note:[/b] This method is implemented on macOS and Windows.
		[b]Note:[/b] On Windows, [param accelerator] and [param key_callback] are ignored.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1372188274)
	@:hash_compatibility([2987595282.])
	@:nativeName("add_icon_radio_check_item")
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
	public static function add_icon_radio_check_item(rid:godot.RID, icon:godot.Texture2D, label:String, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?callback:godot.Callable, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?key_callback:godot.Callable, @:default_value("null") #if gdscript @:noNullPad("null") #end tag:Dynamic = null, @:default_value("Key.KEY_NONE") #if gdscript @:noNullPad("Key.KEY_NONE") #end accelerator:godot.Key = godot.Key.KEY_NONE, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end index:Int = -1):Int;
	/**
		Adds a new item with text [param label] to the global menu [param rid].
		Contrarily to normal binary items, multistate items can have more than two states, as defined by [param max_states]. Each press or activate of the item will increase the state by one. The default value is defined by [param default_state].
		Returns index of the inserted item, it's not guaranteed to be the same as [param index] value.
		An [param accelerator] can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the menu button even if it's not currently open. The [param accelerator] is generally a combination of [enum KeyModifierMask]s and [enum Key]s using bitwise OR such as [code]KEY_MASK_CTRL | KEY_A[/code] ([kbd]Ctrl + A[/kbd]).
		[b]Note:[/b] By default, there's no indication of the current item state, it should be changed manually.
		[b]Note:[/b] The [param callback] and [param key_callback] Callables need to accept exactly one Variant parameter, the parameter passed to the Callables will be the value passed to [param tag].
		[b]Note:[/b] This method is implemented on macOS and Windows.
		[b]Note:[/b] On Windows, [param accelerator] and [param key_callback] are ignored.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2674635658.)
	@:hash_compatibility([1558592568])
	@:nativeName("add_multistate_item")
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
	public static function add_multistate_item(rid:godot.RID, label:String, @:meta("int32") max_states:Int, @:meta("int32") default_state:Int, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?callback:godot.Callable, @:default_value("Callable()") #if gdscript @:noNullPad("Callable()") #end ?key_callback:godot.Callable, @:default_value("null") #if gdscript @:noNullPad("null") #end tag:Dynamic = null, @:default_value("Key.KEY_NONE") #if gdscript @:noNullPad("Key.KEY_NONE") #end accelerator:godot.Key = godot.Key.KEY_NONE, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end index:Int = -1):Int;
	/**
		Adds a separator between items to the global menu [param rid]. Separators also occupy an index.
		Returns index of the inserted item, it's not guaranteed to be the same as [param index] value.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(448810126)
	@:hash_compatibility(null)
	@:nativeName("add_separator")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("-1"))
	#if gdscript @:argMeta(1, ":noNullPad"("-1")) #end
	public static function add_separator(rid:godot.RID, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end index:Int = -1):Int;
	/**
		Returns the index of the item with the specified [param text]. Indices are automatically assigned to each item by the engine.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1362438794)
	@:hash_compatibility(null)
	@:nativeName("find_item_index_with_text")
	public static function find_item_index_with_text(rid:godot.RID, text:String):Int;
	/**
		Returns the index of the item with the specified [param tag]. Indices are automatically assigned to each item by the engine.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1260085030)
	@:hash_compatibility(null)
	@:nativeName("find_item_index_with_tag")
	public static function find_item_index_with_tag(rid:godot.RID, tag:Dynamic):Int;
	/**
		Returns the index of the item with the submenu specified by [param submenu_rid]. Indices are automatically assigned to each item by the engine.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(893635918)
	@:hash_compatibility(null)
	@:nativeName("find_item_index_with_submenu")
	public static function find_item_index_with_submenu(rid:godot.RID, submenu_rid:godot.RID):Int;
	/**
		Returns [code]true[/code] if the item at index [param idx] is checked.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3120086654.)
	@:hash_compatibility(null)
	@:nativeName("is_item_checked")
	@:argMeta(1, ":meta"("int32"))
	public static function is_item_checked(rid:godot.RID, @:meta("int32") idx:Int):Bool;
	/**
		Returns [code]true[/code] if the item at index [param idx] is checkable in some way, i.e. if it has a checkbox or radio button.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3120086654.)
	@:hash_compatibility(null)
	@:nativeName("is_item_checkable")
	@:argMeta(1, ":meta"("int32"))
	public static function is_item_checkable(rid:godot.RID, @:meta("int32") idx:Int):Bool;
	/**
		Returns [code]true[/code] if the item at index [param idx] has radio button-style checkability.
		[b]Note:[/b] This is purely cosmetic; you must add the logic for checking/unchecking items in radio groups.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3120086654.)
	@:hash_compatibility(null)
	@:nativeName("is_item_radio_checkable")
	@:argMeta(1, ":meta"("int32"))
	public static function is_item_radio_checkable(rid:godot.RID, @:meta("int32") idx:Int):Bool;
	/**
		Returns the callback of the item at index [param idx].
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1639989698)
	@:hash_compatibility(null)
	@:nativeName("get_item_callback")
	@:argMeta(1, ":meta"("int32"))
	public static function get_item_callback(rid:godot.RID, @:meta("int32") idx:Int):godot.Callable;
	/**
		Returns the callback of the item accelerator at index [param idx].
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1639989698)
	@:hash_compatibility(null)
	@:nativeName("get_item_key_callback")
	@:argMeta(1, ":meta"("int32"))
	public static function get_item_key_callback(rid:godot.RID, @:meta("int32") idx:Int):godot.Callable;
	/**
		Returns the metadata of the specified item, which might be of any type. You can set it with [method set_item_tag], which provides a simple way of assigning context data to items.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4069510997.)
	@:hash_compatibility(null)
	@:nativeName("get_item_tag")
	@:argMeta(1, ":meta"("int32"))
	public static function get_item_tag(rid:godot.RID, @:meta("int32") idx:Int):Dynamic;
	/**
		Returns the text of the item at index [param idx].
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1464764419)
	@:hash_compatibility(null)
	@:nativeName("get_item_text")
	@:argMeta(1, ":meta"("int32"))
	public static function get_item_text(rid:godot.RID, @:meta("int32") idx:Int):String;
	/**
		Returns the submenu ID of the item at index [param idx]. See [method add_submenu_item] for more info on how to add a submenu.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1066463050)
	@:hash_compatibility(null)
	@:nativeName("get_item_submenu")
	@:argMeta(1, ":meta"("int32"))
	public static function get_item_submenu(rid:godot.RID, @:meta("int32") idx:Int):godot.RID;
	/**
		Returns the accelerator of the item at index [param idx]. Accelerators are special combinations of keys that activate the item, no matter which control is focused.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(316800700)
	@:hash_compatibility(null)
	@:nativeName("get_item_accelerator")
	@:argMeta(1, ":meta"("int32"))
	public static function get_item_accelerator(rid:godot.RID, @:meta("int32") idx:Int):godot.Key;
	/**
		Returns [code]true[/code] if the item at index [param idx] is disabled. When it is disabled it can't be selected, or its action invoked.
		See [method set_item_disabled] for more info on how to disable an item.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3120086654.)
	@:hash_compatibility(null)
	@:nativeName("is_item_disabled")
	@:argMeta(1, ":meta"("int32"))
	public static function is_item_disabled(rid:godot.RID, @:meta("int32") idx:Int):Bool;
	/**
		Returns [code]true[/code] if the item at index [param idx] is hidden.
		See [method set_item_hidden] for more info on how to hide an item.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3120086654.)
	@:hash_compatibility(null)
	@:nativeName("is_item_hidden")
	@:argMeta(1, ":meta"("int32"))
	public static function is_item_hidden(rid:godot.RID, @:meta("int32") idx:Int):Bool;
	/**
		Returns the tooltip associated with the specified index [param idx].
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1464764419)
	@:hash_compatibility(null)
	@:nativeName("get_item_tooltip")
	@:argMeta(1, ":meta"("int32"))
	public static function get_item_tooltip(rid:godot.RID, @:meta("int32") idx:Int):String;
	/**
		Returns the state of a multistate item. See [method add_multistate_item] for details.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1120910005)
	@:hash_compatibility(null)
	@:nativeName("get_item_state")
	@:argMeta(1, ":meta"("int32"))
	public static function get_item_state(rid:godot.RID, @:meta("int32") idx:Int):Int;
	/**
		Returns number of states of a multistate item. See [method add_multistate_item] for details.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1120910005)
	@:hash_compatibility(null)
	@:nativeName("get_item_max_states")
	@:argMeta(1, ":meta"("int32"))
	public static function get_item_max_states(rid:godot.RID, @:meta("int32") idx:Int):Int;
	/**
		Returns the icon of the item at index [param idx].
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3391850701.)
	@:hash_compatibility(null)
	@:nativeName("get_item_icon")
	@:argMeta(1, ":meta"("int32"))
	public static function get_item_icon(rid:godot.RID, @:meta("int32") idx:Int):godot.Texture2D;
	/**
		Returns the horizontal offset of the item at the given [param idx].
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1120910005)
	@:hash_compatibility(null)
	@:nativeName("get_item_indentation_level")
	@:argMeta(1, ":meta"("int32"))
	public static function get_item_indentation_level(rid:godot.RID, @:meta("int32") idx:Int):Int;
	/**
		Sets the checkstate status of the item at index [param idx].
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2658558584.)
	@:hash_compatibility(null)
	@:nativeName("set_item_checked")
	@:argMeta(1, ":meta"("int32"))
	public static function set_item_checked(rid:godot.RID, @:meta("int32") idx:Int, checked:Bool):Void;
	/**
		Sets whether the item at index [param idx] has a checkbox. If [code]false[/code], sets the type of the item to plain text.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2658558584.)
	@:hash_compatibility(null)
	@:nativeName("set_item_checkable")
	@:argMeta(1, ":meta"("int32"))
	public static function set_item_checkable(rid:godot.RID, @:meta("int32") idx:Int, checkable:Bool):Void;
	/**
		Sets the type of the item at the specified index [param idx] to radio button. If [code]false[/code], sets the type of the item to plain text.
		[b]Note:[/b] This is purely cosmetic; you must add the logic for checking/unchecking items in radio groups.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2658558584.)
	@:hash_compatibility(null)
	@:nativeName("set_item_radio_checkable")
	@:argMeta(1, ":meta"("int32"))
	public static function set_item_radio_checkable(rid:godot.RID, @:meta("int32") idx:Int, checkable:Bool):Void;
	/**
		Sets the callback of the item at index [param idx]. Callback is emitted when an item is pressed.
		[b]Note:[/b] The [param callback] Callable needs to accept exactly one Variant parameter, the parameter passed to the Callable will be the value passed to the [code]tag[/code] parameter when the menu item was created.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2779810226.)
	@:hash_compatibility(null)
	@:nativeName("set_item_callback")
	@:argMeta(1, ":meta"("int32"))
	public static function set_item_callback(rid:godot.RID, @:meta("int32") idx:Int, callback:godot.Callable):Void;
	/**
		Sets the callback of the item at index [param idx]. The callback is emitted when an item is hovered.
		[b]Note:[/b] The [param callback] Callable needs to accept exactly one Variant parameter, the parameter passed to the Callable will be the value passed to the [code]tag[/code] parameter when the menu item was created.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2779810226.)
	@:hash_compatibility(null)
	@:nativeName("set_item_hover_callbacks")
	@:argMeta(1, ":meta"("int32"))
	public static function set_item_hover_callbacks(rid:godot.RID, @:meta("int32") idx:Int, callback:godot.Callable):Void;
	/**
		Sets the callback of the item at index [param idx]. Callback is emitted when its accelerator is activated.
		[b]Note:[/b] The [param key_callback] Callable needs to accept exactly one Variant parameter, the parameter passed to the Callable will be the value passed to the [code]tag[/code] parameter when the menu item was created.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2779810226.)
	@:hash_compatibility(null)
	@:nativeName("set_item_key_callback")
	@:argMeta(1, ":meta"("int32"))
	public static function set_item_key_callback(rid:godot.RID, @:meta("int32") idx:Int, key_callback:godot.Callable):Void;
	/**
		Sets the metadata of an item, which may be of any type. You can later get it with [method get_item_tag], which provides a simple way of assigning context data to items.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2706844827.)
	@:hash_compatibility(null)
	@:nativeName("set_item_tag")
	@:argMeta(1, ":meta"("int32"))
	public static function set_item_tag(rid:godot.RID, @:meta("int32") idx:Int, tag:Dynamic):Void;
	/**
		Sets the text of the item at index [param idx].
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4153150897.)
	@:hash_compatibility(null)
	@:nativeName("set_item_text")
	@:argMeta(1, ":meta"("int32"))
	public static function set_item_text(rid:godot.RID, @:meta("int32") idx:Int, text:String):Void;
	/**
		Sets the submenu RID of the item at index [param idx]. The submenu is a global menu that would be shown when the item is clicked.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2310537182.)
	@:hash_compatibility(null)
	@:nativeName("set_item_submenu")
	@:argMeta(1, ":meta"("int32"))
	public static function set_item_submenu(rid:godot.RID, @:meta("int32") idx:Int, submenu_rid:godot.RID):Void;
	/**
		Sets the accelerator of the item at index [param idx]. [param keycode] can be a single [enum Key], or a combination of [enum KeyModifierMask]s and [enum Key]s using bitwise OR such as [code]KEY_MASK_CTRL | KEY_A[/code] ([kbd]Ctrl + A[/kbd]).
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(786300043)
	@:hash_compatibility(null)
	@:nativeName("set_item_accelerator")
	@:argMeta(1, ":meta"("int32"))
	public static function set_item_accelerator(rid:godot.RID, @:meta("int32") idx:Int, keycode:godot.Key):Void;
	/**
		Enables/disables the item at index [param idx]. When it is disabled, it can't be selected and its action can't be invoked.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2658558584.)
	@:hash_compatibility(null)
	@:nativeName("set_item_disabled")
	@:argMeta(1, ":meta"("int32"))
	public static function set_item_disabled(rid:godot.RID, @:meta("int32") idx:Int, disabled:Bool):Void;
	/**
		Hides/shows the item at index [param idx]. When it is hidden, an item does not appear in a menu and its action cannot be invoked.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2658558584.)
	@:hash_compatibility(null)
	@:nativeName("set_item_hidden")
	@:argMeta(1, ":meta"("int32"))
	public static function set_item_hidden(rid:godot.RID, @:meta("int32") idx:Int, hidden:Bool):Void;
	/**
		Sets the [String] tooltip of the item at the specified index [param idx].
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4153150897.)
	@:hash_compatibility(null)
	@:nativeName("set_item_tooltip")
	@:argMeta(1, ":meta"("int32"))
	public static function set_item_tooltip(rid:godot.RID, @:meta("int32") idx:Int, tooltip:String):Void;
	/**
		Sets the state of a multistate item. See [method add_multistate_item] for details.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4288446313.)
	@:hash_compatibility(null)
	@:nativeName("set_item_state")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	public static function set_item_state(rid:godot.RID, @:meta("int32") idx:Int, @:meta("int32") state:Int):Void;
	/**
		Sets number of state of a multistate item. See [method add_multistate_item] for details.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4288446313.)
	@:hash_compatibility(null)
	@:nativeName("set_item_max_states")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	public static function set_item_max_states(rid:godot.RID, @:meta("int32") idx:Int, @:meta("int32") max_states:Int):Void;
	/**
		Replaces the [Texture2D] icon of the specified [param idx].
		[b]Note:[/b] This method is implemented on macOS and Windows.
		[b]Note:[/b] This method is not supported by macOS Dock menu items.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1388763257)
	@:hash_compatibility(null)
	@:nativeName("set_item_icon")
	@:argMeta(1, ":meta"("int32"))
	public static function set_item_icon(rid:godot.RID, @:meta("int32") idx:Int, icon:godot.Texture2D):Void;
	/**
		Sets the horizontal offset of the item at the given [param idx].
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4288446313.)
	@:hash_compatibility(null)
	@:nativeName("set_item_indentation_level")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	public static function set_item_indentation_level(rid:godot.RID, @:meta("int32") idx:Int, @:meta("int32") level:Int):Void;
	/**
		Changes the index of the item at index [param idx] to be at index [param target_idx]. This can be used to move an item above other items.
		Returns the new index of the moved item, it's not guaranteed to be the same as [param target_idx].
		[b]Note:[/b] The indices of any items between index [param idx] and index [param target_idx] will be shifted by one.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(23951185)
	@:hash_compatibility(null)
	@:nativeName("set_item_index")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	public static function set_item_index(rid:godot.RID, @:meta("int32") idx:Int, @:meta("int32") target_idx:Int):Int;
	/**
		Returns number of items in the global menu [param rid].
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2198884583.)
	@:hash_compatibility(null)
	@:nativeName("get_item_count")
	public static function get_item_count(rid:godot.RID):Int;
	/**
		Return [code]true[/code] is global menu is a special system menu.
		[b]Note:[/b] This method is implemented only on macOS.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4155700596.)
	@:hash_compatibility(null)
	@:nativeName("is_system_menu")
	public static function is_system_menu(rid:godot.RID):Bool;
	/**
		Removes the item at index [param idx] from the global menu [param rid].
		[b]Note:[/b] The indices of items after the removed item will be shifted by one.
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3411492887.)
	@:hash_compatibility(null)
	@:nativeName("remove_item")
	@:argMeta(1, ":meta"("int32"))
	public static function remove_item(rid:godot.RID, @:meta("int32") idx:Int):Void;
	/**
		Removes all items from the global menu [param rid].
		[b]Note:[/b] This method is implemented on macOS and Windows.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2722037293.)
	@:hash_compatibility(null)
	@:nativeName("clear")
	public static function clear(rid:godot.RID):Void;
}