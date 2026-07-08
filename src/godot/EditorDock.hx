/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	EditorDock is a [Container] node that can be docked in one of the editor's dock slots. Docks are added by plugins to provide space for controls related to an [EditorPlugin]. The editor comes with a few built-in docks, such as the Scene dock, FileSystem dock, etc.
	You can add a dock by using [method EditorPlugin.add_dock]. The dock can be customized by changing its properties.
	[codeblock]
	@tool
	extends EditorPlugin
	
	# Dock reference.
	var dock
	
	# Plugin initialization.
	func _enter_tree():
		dock = EditorDock.new()
		dock.title = "My Dock"
		dock.dock_icon = preload("./dock_icon.png")
		dock.default_slot = EditorDock.DOCK_SLOT_RIGHT_UL
		var dock_content = preload("./dock_content.tscn").instantiate()
		dock.add_child(dock_content)
		add_dock(dock)
	
	# Plugin clean-up.
	func _exit_tree():
		remove_dock(dock)
		dock.queue_free()
		dock = null
	[/codeblock]
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("editor") @:is_resource(false) @:is_node(true) extern class EditorDock extends godot.MarginContainer {
	public function new();
#if use_properties
	/**
		The title of the dock's tab. If empty, the dock's [member Node.name] will be used. If the name is auto-generated (contains [code]@[/code]), the first child's name will be used instead.
	**/
	@:index(null)
	@:getter("get_title")
	@:setter("set_title")
	@:reassignOnSubfieldEdit(set_title_impl)
	public var title(get, set) : String;
#else

	/**
		The title of the dock's tab. If empty, the dock's [member Node.name] will be used. If the name is auto-generated (contains [code]@[/code]), the first child's name will be used instead.
	**/
	@:index(null)
	@:getter("get_title")
	@:setter("set_title")
	public var title : String;
#end
#if use_properties
	/**
		The key representing this dock in the editor's layout file. If empty, the dock's displayed name will be used instead.
	**/
	@:index(null)
	@:getter("get_layout_key")
	@:setter("set_layout_key")
	@:reassignOnSubfieldEdit(set_layout_key_impl)
	public var layout_key(get, set) : String;
#else

	/**
		The key representing this dock in the editor's layout file. If empty, the dock's displayed name will be used instead.
	**/
	@:index(null)
	@:getter("get_layout_key")
	@:setter("set_layout_key")
	public var layout_key : String;
#end
#if use_properties
	/**
		If [code]true[/code], the dock appears in the [b]Editor > Editor Docks[/b] menu and can be closed. Non-global docks can still be closed using [method close] or when [member closable] is [code]true[/code].
	**/
	@:index(null)
	@:getter("is_global")
	@:setter("set_global")
	public var global(get, set) : Bool;
#else

	/**
		If [code]true[/code], the dock appears in the [b]Editor > Editor Docks[/b] menu and can be closed. Non-global docks can still be closed using [method close] or when [member closable] is [code]true[/code].
	**/
	@:index(null)
	@:getter("is_global")
	@:setter("set_global")
	public var global : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the dock is not automatically opened or closed when loading an editor layout, only moved. It also can't be opened using a shortcut. This is meant for docks that are opened and closed in specific cases, such as when selecting a [TileMap] or [AnimationTree] node.
	**/
	@:index(null)
	@:getter("is_transient")
	@:setter("set_transient")
	public var transient(get, set) : Bool;
#else

	/**
		If [code]true[/code], the dock is not automatically opened or closed when loading an editor layout, only moved. It also can't be opened using a shortcut. This is meant for docks that are opened and closed in specific cases, such as when selecting a [TileMap] or [AnimationTree] node.
	**/
	@:index(null)
	@:getter("is_transient")
	@:setter("set_transient")
	public var transient : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the dock can be closed with the Close button in the context popup. Docks with [member global] enabled are always closable.
	**/
	@:index(null)
	@:getter("is_closable")
	@:setter("set_closable")
	public var closable(get, set) : Bool;
#else

	/**
		If [code]true[/code], the dock can be closed with the Close button in the context popup. Docks with [member global] enabled are always closable.
	**/
	@:index(null)
	@:getter("is_closable")
	@:setter("set_closable")
	public var closable : Bool;
#end
#if use_properties
	/**
		The icon for the dock, as a name from the [code]EditorIcons[/code] theme type in the editor theme. You can find the list of available icons [url=https://godot-editor-icons.github.io/]here[/url].
	**/
	@:index(null)
	@:getter("get_icon_name")
	@:setter("set_icon_name")
	@:reassignOnSubfieldEdit(set_icon_name_impl)
	public var icon_name(get, set) : godot.StringName;
#else

	/**
		The icon for the dock, as a name from the [code]EditorIcons[/code] theme type in the editor theme. You can find the list of available icons [url=https://godot-editor-icons.github.io/]here[/url].
	**/
	@:index(null)
	@:getter("get_icon_name")
	@:setter("set_icon_name")
	public var icon_name : godot.StringName;
#end
#if use_properties
	/**
		The icon for the dock, as a texture. If specified, it will override [member icon_name].
	**/
	@:index(null)
	@:getter("get_dock_icon")
	@:setter("set_dock_icon")
	public var dock_icon(get, set) : godot.Texture2D;
#else

	/**
		The icon for the dock, as a texture. If specified, it will override [member icon_name].
	**/
	@:index(null)
	@:getter("get_dock_icon")
	@:setter("set_dock_icon")
	public var dock_icon : godot.Texture2D;
#end
#if use_properties
	/**
		If [code]true[/code], the dock will always display an icon, regardless of [member EditorSettings.interface/editor/docks/dock_tab_style] or [member EditorSettings.interface/editor/docks/bottom_dock_tab_style].
	**/
	@:index(null)
	@:getter("get_force_show_icon")
	@:setter("set_force_show_icon")
	public var force_show_icon(get, set) : Bool;
#else

	/**
		If [code]true[/code], the dock will always display an icon, regardless of [member EditorSettings.interface/editor/docks/dock_tab_style] or [member EditorSettings.interface/editor/docks/bottom_dock_tab_style].
	**/
	@:index(null)
	@:getter("get_force_show_icon")
	@:setter("set_force_show_icon")
	public var force_show_icon : Bool;
#end
#if use_properties
	/**
		The color of the dock tab's title. If its alpha is [code]0.0[/code], the default font color will be used.
	**/
	@:index(null)
	@:getter("get_title_color")
	@:setter("set_title_color")
	@:reassignOnSubfieldEdit(set_title_color_impl)
	public var title_color(get, set) : godot.Color;
#else

	/**
		The color of the dock tab's title. If its alpha is [code]0.0[/code], the default font color will be used.
	**/
	@:index(null)
	@:getter("get_title_color")
	@:setter("set_title_color")
	public var title_color : godot.Color;
#end
#if use_properties
	/**
		The shortcut used to open the dock.
	**/
	@:index(null)
	@:getter("get_dock_shortcut")
	@:setter("set_dock_shortcut")
	public var dock_shortcut(get, set) : godot.Shortcut;
#else

	/**
		The shortcut used to open the dock.
	**/
	@:index(null)
	@:getter("get_dock_shortcut")
	@:setter("set_dock_shortcut")
	public var dock_shortcut : godot.Shortcut;
#end
#if !use_properties
	/**
		The default dock slot used when adding the dock with [method EditorPlugin.add_dock].
		After the dock is added, it can be moved to a different slot and the editor will automatically remember its position between sessions. If you remove and re-add the dock, it will be reset to default.
	**/
	@:index(null)
	@:getter("get_default_slot")
	@:setter("set_default_slot")
	public var default_slot : Int;
#end
#if !use_properties
	/**
		The available layouts for this dock, as a bitmask. By default, the dock allows vertical and floating layouts.
	**/
	@:index(null)
	@:getter("get_available_layouts")
	@:setter("set_available_layouts")
	public var available_layouts : Int;
#end
	/**
		Implement this method to handle the layout switching for this dock. [param layout] is one of the [enum DockLayout] constants.
		[codeblock]
		func _update_layout(layout):
			box_container.vertical = (layout == DOCK_LAYOUT_VERTICAL)
		[/codeblock]
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("_update_layout")
	@:argMeta(0, ":meta"("int32"))
	public function _update_layout(@:meta("int32") layout:Int):Void;
	/**
		Implement this method to handle saving this dock's layout. It's equivalent to [method EditorPlugin._get_window_layout]. [param section] is a unique section based on [member layout_key].
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3076455711.)
	@:hash_compatibility(null)
	@:nativeName("_save_layout_to_config")
	public function _save_layout_to_config(config:godot.ConfigFile, section:String):Void;
	/**
		Implement this method to handle loading this dock's layout. It's equivalent to [method EditorPlugin._set_window_layout]. [param section] is a unique section based on [member layout_key].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2838822993.)
	@:hash_compatibility(null)
	@:nativeName("_load_layout_from_config")
	public function _load_layout_from_config(config:godot.ConfigFile, section:String):Void;
	/**
		Opens the dock. It will appear in the last used dock slot. If the dock has no default slot, it will be opened floating.
		[b]Note:[/b] This does not focus the dock. If you want to open and focus the dock, use [method make_visible].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("open")
	public function open():Void;
	/**
		Focuses the dock's tab (or window if it's floating). If the dock was closed, it will be opened. If it's a bottom dock, makes the bottom panel visible.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("make_visible")
	public function make_visible():Void;
	/**
		Closes the dock, making its tab hidden.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("close")
	public function close():Void;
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
#if use_properties
	public extern inline function set_layout_key(v: String): String {
		set_layout_key_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_layout_key")
	@:native("set_layout_key")
	public function set_layout_key_impl(layout_key:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_layout_key")
	public function set_layout_key(layout_key:String):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_layout_key")
	public function get_layout_key():String;
#if use_properties
	public extern inline function set_global(v: Bool): Bool {
		set_global_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_global")
	@:native("set_global")
	public function set_global_impl(global:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_global")
	public function set_global(global:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_global")
	@:native("is_global")
	public function get_global():Bool;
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
	public extern inline function set_closable(v: Bool): Bool {
		set_closable_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_closable")
	@:native("set_closable")
	public function set_closable_impl(closable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_closable")
	public function set_closable(closable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_closable")
	@:native("is_closable")
	public function get_closable():Bool;
#if use_properties
	public extern inline function set_icon_name(v: godot.StringName): godot.StringName {
		set_icon_name_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("set_icon_name")
	@:native("set_icon_name")
	public function set_icon_name_impl(icon_name:godot.StringName):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("set_icon_name")
	public function set_icon_name(icon_name:godot.StringName):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2002593661)
	@:hash_compatibility(null)
	@:nativeName("get_icon_name")
	public function get_icon_name():godot.StringName;
#if use_properties
	public extern inline function set_dock_icon(v: godot.Texture2D): godot.Texture2D {
		set_dock_icon_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4051416890.)
	@:hash_compatibility(null)
	@:nativeName("set_dock_icon")
	@:native("set_dock_icon")
	public function set_dock_icon_impl(icon:godot.Texture2D):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4051416890.)
	@:hash_compatibility(null)
	@:nativeName("set_dock_icon")
	public function set_dock_icon(icon:godot.Texture2D):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3635182373.)
	@:hash_compatibility(null)
	@:nativeName("get_dock_icon")
	public function get_dock_icon():godot.Texture2D;
#if use_properties
	public extern inline function set_force_show_icon(v: Bool): Bool {
		set_force_show_icon_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_force_show_icon")
	@:native("set_force_show_icon")
	public function set_force_show_icon_impl(force:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_force_show_icon")
	public function set_force_show_icon(force:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_force_show_icon")
	public function get_force_show_icon():Bool;
#if use_properties
	public extern inline function set_title_color(v: godot.Color): godot.Color {
		set_title_color_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2920490490.)
	@:hash_compatibility(null)
	@:nativeName("set_title_color")
	@:native("set_title_color")
	public function set_title_color_impl(color:godot.Color):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2920490490.)
	@:hash_compatibility(null)
	@:nativeName("set_title_color")
	public function set_title_color(color:godot.Color):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3444240500.)
	@:hash_compatibility(null)
	@:nativeName("get_title_color")
	public function get_title_color():godot.Color;
#if use_properties
	public extern inline function set_dock_shortcut(v: godot.Shortcut): godot.Shortcut {
		set_dock_shortcut_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(857163497)
	@:hash_compatibility(null)
	@:nativeName("set_dock_shortcut")
	@:native("set_dock_shortcut")
	public function set_dock_shortcut_impl(shortcut:godot.Shortcut):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(857163497)
	@:hash_compatibility(null)
	@:nativeName("set_dock_shortcut")
	public function set_dock_shortcut(shortcut:godot.Shortcut):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3415666916.)
	@:hash_compatibility(null)
	@:nativeName("get_dock_shortcut")
	public function get_dock_shortcut():godot.Shortcut;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4142995464.)
	@:hash_compatibility(null)
	@:nativeName("set_default_slot")
	public function set_default_slot(slot:godot.EditorDock_DockSlot):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3298961740.)
	@:hash_compatibility(null)
	@:nativeName("get_default_slot")
	public function get_default_slot():godot.EditorDock_DockSlot;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3440531249.)
	@:hash_compatibility(null)
	@:nativeName("set_available_layouts")
	public function set_available_layouts(layouts:godot.EditorDock_DockLayout):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(495015512)
	@:hash_compatibility(null)
	@:nativeName("get_available_layouts")
	public function get_available_layouts():godot.EditorDock_DockLayout;
	/**
		Emitted when the dock is opened via the Editor > Editor Docks menu, before it's made visible.
	**/
	@:signal
	@:nativeName("opened")
	public var opened : godot.Signal;
	/**
		Emitted when the dock is closed with the Close button in the context popup, before it's removed from its parent. See [member closable].
	**/
	@:signal
	@:nativeName("closed")
	public var closed : godot.Signal;
}