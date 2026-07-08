/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[EditorContextMenuPlugin] allows for the addition of custom options in the editor's context menu.
	Currently, context menus are supported for three commonly used areas: the file system, scene tree, and editor script list panel.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("editor") @:is_resource(true) @:is_node(false) extern class EditorContextMenuPlugin extends godot.RefCounted {
	public function new();
	/**
		Called when creating a context menu, custom options can be added by using the [method add_context_menu_item] or [method add_context_menu_item_from_shortcut] functions. [param paths] contains currently selected paths (depending on menu), which can be used to conditionally add options.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4015028928.)
	@:hash_compatibility(null)
	@:nativeName("_popup_menu")
	public function _popup_menu(paths:godot.PackedStringArray):Void;
	/**
		Registers a shortcut associated with the plugin's context menu. This method should be called once (e.g. in plugin's [method Object._init]). [param callback] will be called when user presses the specified [param shortcut] while the menu's context is in effect (e.g. FileSystem dock is focused). Callback should take single [Array] argument; array contents depend on context menu slot.
		[codeblock]
		func _init():
		    add_menu_shortcut(SHORTCUT, handle)
		[/codeblock]
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(851596305)
	@:hash_compatibility(null)
	@:nativeName("add_menu_shortcut")
	public function add_menu_shortcut(shortcut:godot.Shortcut, callback:godot.Callable):Void;
	/**
		Add custom option to the context menu of the plugin's specified slot. When the option is activated, [param callback] will be called. Callback should take single [Array] argument; array contents depend on context menu slot.
		[codeblock]
		func _popup_menu(paths):
		    add_context_menu_item("File Custom options", handle, ICON)
		[/codeblock]
		If you want to assign shortcut to the menu item, use [method add_context_menu_item_from_shortcut] instead.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2748336951.)
	@:hash_compatibility(null)
	@:nativeName("add_context_menu_item")
	@:argMeta(2, ":default_value"("null"))
	#if gdscript @:argMeta(2, ":noNullPad"("null")) #end
	public function add_context_menu_item(name:String, callback:godot.Callable, @:default_value("null") #if gdscript @:noNullPad("null") #end icon:godot.Texture2D = null):Void;
	/**
		Add custom option to the context menu of the plugin's specified slot. The option will have the [param shortcut] assigned and reuse its callback. The shortcut has to be registered beforehand with [method add_menu_shortcut].
		[codeblock]
		func _init():
		    add_menu_shortcut(SHORTCUT, handle)
		
		func _popup_menu(paths):
		    add_context_menu_item_from_shortcut("File Custom options", SHORTCUT, ICON)
		[/codeblock]
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3799546916.)
	@:hash_compatibility(null)
	@:nativeName("add_context_menu_item_from_shortcut")
	@:argMeta(2, ":default_value"("null"))
	#if gdscript @:argMeta(2, ":noNullPad"("null")) #end
	public function add_context_menu_item_from_shortcut(name:String, shortcut:godot.Shortcut, @:default_value("null") #if gdscript @:noNullPad("null") #end icon:godot.Texture2D = null):Void;
	/**
		Add a submenu to the context menu of the plugin's specified slot. The submenu is not automatically handled, you need to connect to its signals yourself. Also the submenu is freed on every popup, so provide a new [PopupMenu] every time.
		[codeblock]
		func _popup_menu(paths):
		    var popup_menu = PopupMenu.new()
		    popup_menu.add_item("Blue")
		    popup_menu.add_item("White")
		    popup_menu.id_pressed.connect(_on_color_submenu_option)
		
		    add_context_submenu_item("Set Node Color", popup_menu)
		[/codeblock]
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1994674995)
	@:hash_compatibility(null)
	@:nativeName("add_context_submenu_item")
	@:argMeta(2, ":default_value"("null"))
	#if gdscript @:argMeta(2, ":noNullPad"("null")) #end
	public function add_context_submenu_item(name:String, menu:godot.PopupMenu, @:default_value("null") #if gdscript @:noNullPad("null") #end icon:godot.Texture2D = null):Void;
}