/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	As one of the most important classes, the [SceneTree] manages the hierarchy of nodes in a scene, as well as scenes themselves. Nodes can be added, fetched and removed. The whole scene tree (and thus the current scene) can be paused. Scenes can be loaded, switched and reloaded.
	You can also use the [SceneTree] to organize your nodes into [b]groups[/b]: every node can be added to as many groups as you want to create, e.g. an "enemy" group. You can then iterate these groups or even call methods and set properties on all the nodes belonging to any given group.
	[SceneTree] is the default [MainLoop] implementation used by the engine, and is thus in charge of the game loop.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class SceneTree extends godot.MainLoop {
	public function new();
#if use_properties
	/**
		If [code]true[/code], the application automatically accepts quitting requests.
		For mobile platforms, see [member quit_on_go_back].
	**/
	@:index(null)
	@:getter("is_auto_accept_quit")
	@:setter("set_auto_accept_quit")
	public var auto_accept_quit(get, set) : Bool;
#else

	/**
		If [code]true[/code], the application automatically accepts quitting requests.
		For mobile platforms, see [member quit_on_go_back].
	**/
	@:index(null)
	@:getter("is_auto_accept_quit")
	@:setter("set_auto_accept_quit")
	public var auto_accept_quit : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the application quits automatically when navigating back (e.g. using the system "Back" button on Android).
		To handle 'Go Back' button when this option is disabled, use [constant DisplayServer.WINDOW_EVENT_GO_BACK_REQUEST].
	**/
	@:index(null)
	@:getter("is_quit_on_go_back")
	@:setter("set_quit_on_go_back")
	public var quit_on_go_back(get, set) : Bool;
#else

	/**
		If [code]true[/code], the application quits automatically when navigating back (e.g. using the system "Back" button on Android).
		To handle 'Go Back' button when this option is disabled, use [constant DisplayServer.WINDOW_EVENT_GO_BACK_REQUEST].
	**/
	@:index(null)
	@:getter("is_quit_on_go_back")
	@:setter("set_quit_on_go_back")
	public var quit_on_go_back : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], collision shapes will be visible when running the game from the editor for debugging purposes.
		[b]Note:[/b] This property is not designed to be changed at run-time. Changing the value of [member debug_collisions_hint] while the project is running will not have the desired effect.
	**/
	@:index(null)
	@:getter("is_debugging_collisions_hint")
	@:setter("set_debug_collisions_hint")
	public var debug_collisions_hint(get, set) : Bool;
#else

	/**
		If [code]true[/code], collision shapes will be visible when running the game from the editor for debugging purposes.
		[b]Note:[/b] This property is not designed to be changed at run-time. Changing the value of [member debug_collisions_hint] while the project is running will not have the desired effect.
	**/
	@:index(null)
	@:getter("is_debugging_collisions_hint")
	@:setter("set_debug_collisions_hint")
	public var debug_collisions_hint : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], curves from [Path2D] and [Path3D] nodes will be visible when running the game from the editor for debugging purposes.
		[b]Note:[/b] This property is not designed to be changed at run-time. Changing the value of [member debug_paths_hint] while the project is running will not have the desired effect.
	**/
	@:index(null)
	@:getter("is_debugging_paths_hint")
	@:setter("set_debug_paths_hint")
	public var debug_paths_hint(get, set) : Bool;
#else

	/**
		If [code]true[/code], curves from [Path2D] and [Path3D] nodes will be visible when running the game from the editor for debugging purposes.
		[b]Note:[/b] This property is not designed to be changed at run-time. Changing the value of [member debug_paths_hint] while the project is running will not have the desired effect.
	**/
	@:index(null)
	@:getter("is_debugging_paths_hint")
	@:setter("set_debug_paths_hint")
	public var debug_paths_hint : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], navigation polygons will be visible when running the game from the editor for debugging purposes.
		[b]Note:[/b] This property is not designed to be changed at run-time. Changing the value of [member debug_navigation_hint] while the project is running will not have the desired effect.
	**/
	@:index(null)
	@:getter("is_debugging_navigation_hint")
	@:setter("set_debug_navigation_hint")
	public var debug_navigation_hint(get, set) : Bool;
#else

	/**
		If [code]true[/code], navigation polygons will be visible when running the game from the editor for debugging purposes.
		[b]Note:[/b] This property is not designed to be changed at run-time. Changing the value of [member debug_navigation_hint] while the project is running will not have the desired effect.
	**/
	@:index(null)
	@:getter("is_debugging_navigation_hint")
	@:setter("set_debug_navigation_hint")
	public var debug_navigation_hint : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the scene tree is considered paused. This causes the following behavior:
		- 2D and 3D physics will be stopped, as well as collision detection and related signals.
		- Depending on each node's [member Node.process_mode], their [method Node._process], [method Node._physics_process] and [method Node._input] callback methods may not called anymore.
	**/
	@:index(null)
	@:getter("is_paused")
	@:setter("set_pause")
	public var paused(get, set) : Bool;
#else

	/**
		If [code]true[/code], the scene tree is considered paused. This causes the following behavior:
		- 2D and 3D physics will be stopped, as well as collision detection and related signals.
		- Depending on each node's [member Node.process_mode], their [method Node._process], [method Node._physics_process] and [method Node._input] callback methods may not called anymore.
	**/
	@:index(null)
	@:getter("is_paused")
	@:setter("set_pause")
	public var paused : Bool;
#end
#if use_properties
	/**
		The root of the scene currently being edited in the editor. This is usually a direct child of [member root].
		[b]Note:[/b] This property does nothing in release builds.
	**/
	@:index(null)
	@:getter("get_edited_scene_root")
	@:setter("set_edited_scene_root")
	public var edited_scene_root(get, set) : godot.Node;
#else

	/**
		The root of the scene currently being edited in the editor. This is usually a direct child of [member root].
		[b]Note:[/b] This property does nothing in release builds.
	**/
	@:index(null)
	@:getter("get_edited_scene_root")
	@:setter("set_edited_scene_root")
	public var edited_scene_root : godot.Node;
#end
#if use_properties
	/**
		The root node of the currently loaded main scene, usually as a direct child of [member root]. See also [method change_scene_to_file], [method change_scene_to_packed], and [method reload_current_scene].
		[b]Warning:[/b] Setting this property directly may not work as expected, as it does [i]not[/i] add or remove any nodes from this tree.
	**/
	@:index(null)
	@:getter("get_current_scene")
	@:setter("set_current_scene")
	public var current_scene(get, set) : godot.Node;
#else

	/**
		The root node of the currently loaded main scene, usually as a direct child of [member root]. See also [method change_scene_to_file], [method change_scene_to_packed], and [method reload_current_scene].
		[b]Warning:[/b] Setting this property directly may not work as expected, as it does [i]not[/i] add or remove any nodes from this tree.
	**/
	@:index(null)
	@:getter("get_current_scene")
	@:setter("set_current_scene")
	public var current_scene : godot.Node;
#end
#if !use_properties
	/**
		The tree's root [Window]. This is top-most [Node] of the scene tree, and is always present. An absolute [NodePath] always starts from this node. Children of the root node may include the loaded [member current_scene], as well as any [url=$DOCS_URL/tutorials/scripting/singletons_autoload.html]AutoLoad[/url] configured in the Project Settings.
		[b]Warning:[/b] Do not delete this node. This will result in unstable behavior, followed by a crash.
	**/
	@:index(null)
	@:getter("get_root")
	@:setter(null)
	public var root : godot.Node;
#end
#if use_properties
	/**
		If [code]true[/code] (default value), enables automatic polling of the [MultiplayerAPI] for this SceneTree during [signal process_frame].
		If [code]false[/code], you need to manually call [method MultiplayerAPI.poll] to process network packets and deliver RPCs. This allows running RPCs in a different loop (e.g. physics, thread, specific time step) and for manual [Mutex] protection when accessing the [MultiplayerAPI] from threads.
	**/
	@:index(null)
	@:getter("is_multiplayer_poll_enabled")
	@:setter("set_multiplayer_poll_enabled")
	public var multiplayer_poll(get, set) : Bool;
#else

	/**
		If [code]true[/code] (default value), enables automatic polling of the [MultiplayerAPI] for this SceneTree during [signal process_frame].
		If [code]false[/code], you need to manually call [method MultiplayerAPI.poll] to process network packets and deliver RPCs. This allows running RPCs in a different loop (e.g. physics, thread, specific time step) and for manual [Mutex] protection when accessing the [MultiplayerAPI] from threads.
	**/
	@:index(null)
	@:getter("is_multiplayer_poll_enabled")
	@:setter("set_multiplayer_poll_enabled")
	public var multiplayer_poll : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the renderer will interpolate the transforms of objects (both physics and non-physics) between the last two transforms, so that smooth motion is seen even when physics ticks do not coincide with rendered frames.
		The default value of this property is controlled by [member ProjectSettings.physics/common/physics_interpolation].
		[b]Note:[/b] Although this is a global setting, finer control of individual branches of the [SceneTree] is possible using [member Node.physics_interpolation_mode].
	**/
	@:index(null)
	@:getter("is_physics_interpolation_enabled")
	@:setter("set_physics_interpolation_enabled")
	public var physics_interpolation(get, set) : Bool;
#else

	/**
		If [code]true[/code], the renderer will interpolate the transforms of objects (both physics and non-physics) between the last two transforms, so that smooth motion is seen even when physics ticks do not coincide with rendered frames.
		The default value of this property is controlled by [member ProjectSettings.physics/common/physics_interpolation].
		[b]Note:[/b] Although this is a global setting, finer control of individual branches of the [SceneTree] is possible using [member Node.physics_interpolation_mode].
	**/
	@:index(null)
	@:getter("is_physics_interpolation_enabled")
	@:setter("set_physics_interpolation_enabled")
	public var physics_interpolation : Bool;
#end
	@:return_value_meta("required")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1757182445)
	@:hash_compatibility(null)
	@:nativeName("get_root")
	public function get_root():godot.Window;
	/**
		Returns [code]true[/code] if a node added to the given group [param name] exists in the tree.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("has_group")
	public function has_group(name:godot.StringName):Bool;
	/**
		Returns [code]true[/code] if accessibility features are enabled, and accessibility information updates are actively processed.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_accessibility_enabled")
	public function is_accessibility_enabled():Bool;
	/**
		Returns [code]true[/code] if accessibility features are supported by the OS and enabled in project settings.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_accessibility_supported")
	public function is_accessibility_supported():Bool;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_auto_accept_quit")
	@:native("is_auto_accept_quit")
	public function get_auto_accept_quit():Bool;
#if use_properties
	public extern inline function set_auto_accept_quit(v: Bool): Bool {
		set_auto_accept_quit_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_auto_accept_quit")
	@:native("set_auto_accept_quit")
	public function set_auto_accept_quit_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_auto_accept_quit")
	public function set_auto_accept_quit(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_quit_on_go_back")
	@:native("is_quit_on_go_back")
	public function get_quit_on_go_back():Bool;
#if use_properties
	public extern inline function set_quit_on_go_back(v: Bool): Bool {
		set_quit_on_go_back_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_quit_on_go_back")
	@:native("set_quit_on_go_back")
	public function set_quit_on_go_back_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_quit_on_go_back")
	public function set_quit_on_go_back(enabled:Bool):Void;

#end
#if use_properties
	public extern inline function set_debug_collisions_hint(v: Bool): Bool {
		set_debug_collisions_hint_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_debug_collisions_hint")
	@:native("set_debug_collisions_hint")
	public function set_debug_collisions_hint_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_debug_collisions_hint")
	public function set_debug_collisions_hint(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_debugging_collisions_hint")
	@:native("is_debugging_collisions_hint")
	public function get_debug_collisions_hint():Bool;
#if use_properties
	public extern inline function set_debug_paths_hint(v: Bool): Bool {
		set_debug_paths_hint_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_debug_paths_hint")
	@:native("set_debug_paths_hint")
	public function set_debug_paths_hint_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_debug_paths_hint")
	public function set_debug_paths_hint(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_debugging_paths_hint")
	@:native("is_debugging_paths_hint")
	public function get_debug_paths_hint():Bool;
#if use_properties
	public extern inline function set_debug_navigation_hint(v: Bool): Bool {
		set_debug_navigation_hint_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_debug_navigation_hint")
	@:native("set_debug_navigation_hint")
	public function set_debug_navigation_hint_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_debug_navigation_hint")
	public function set_debug_navigation_hint(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_debugging_navigation_hint")
	@:native("is_debugging_navigation_hint")
	public function get_debug_navigation_hint():Bool;
#if use_properties
	public extern inline function set_edited_scene_root(v: godot.Node): godot.Node {
		set_edited_scene_root_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1078189570)
	@:hash_compatibility(null)
	@:nativeName("set_edited_scene_root")
	@:native("set_edited_scene_root")
	public function set_edited_scene_root_impl(scene:godot.Node):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1078189570)
	@:hash_compatibility(null)
	@:nativeName("set_edited_scene_root")
	public function set_edited_scene_root(scene:godot.Node):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3160264692.)
	@:hash_compatibility(null)
	@:nativeName("get_edited_scene_root")
	public function get_edited_scene_root():godot.Node;
#if use_properties
	public extern inline function set_paused(v: Bool): Bool {
		set_paused_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_pause")
	@:native("set_paused")
	public function set_paused_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_pause")
	@:native("set_pause")
	public function set_paused(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_paused")
	@:native("is_paused")
	public function get_paused():Bool;
	/**
		Returns a new [SceneTreeTimer]. After [param time_sec] in seconds have passed, the timer will emit [signal SceneTreeTimer.timeout] and will be automatically freed.
		If [param process_always] is [code]false[/code], the timer will be paused when setting [member SceneTree.paused] to [code]true[/code].
		If [param process_in_physics] is [code]true[/code], the timer will update at the end of the physics frame, instead of the process frame.
		If [param ignore_time_scale] is [code]true[/code], the timer will ignore [member Engine.time_scale] and update with the real, elapsed time.
		This method is commonly used to create a one-shot delay timer, as in the following example:
		[codeblocks]
		[gdscript]
		func some_function():
			print("start")
			await get_tree().create_timer(1.0).timeout
			print("end")
		[/gdscript]
		[csharp]
		public async Task SomeFunction()
		{
			GD.Print("start");
			await ToSignal(GetTree().CreateTimer(1.0f), SceneTreeTimer.SignalName.Timeout);
			GD.Print("end");
		}
		[/csharp]
		[/codeblocks]
		[b]Note:[/b] The timer is always updated [i]after[/i] all of the nodes in the tree. A node's [method Node._process] method would be called before the timer updates (or [method Node._physics_process] if [param process_in_physics] is set to [code]true[/code]).
	**/
	@:return_value_meta("required")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2709170273.)
	@:hash_compatibility([1780978058])
	@:nativeName("create_timer")
	@:argMeta(0, ":meta"("double"))
	@:argMeta(1, ":default_value"("true"))
	#if gdscript @:argMeta(1, ":noNullPad"("true")) #end
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	public function create_timer(@:meta("double") time_sec:Float, @:default_value("true") #if gdscript @:noNullPad("true") #end process_always:Bool = true, @:default_value("false") #if gdscript @:noNullPad("false") #end process_in_physics:Bool = false, @:default_value("false") #if gdscript @:noNullPad("false") #end ignore_time_scale:Bool = false):godot.SceneTreeTimer;
	/**
		Creates and returns a new [Tween] processed in this tree. The Tween will start automatically on the next process frame or physics frame (depending on its [enum Tween.TweenProcessMode]).
		[b]Note:[/b] A [Tween] created using this method is not bound to any [Node]. It may keep working until there is nothing left to animate. If you want the [Tween] to be automatically killed when the [Node] is freed, use [method Node.create_tween] or [method Tween.bind_node].
	**/
	@:return_value_meta("required")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3426978995.)
	@:hash_compatibility(null)
	@:nativeName("create_tween")
	public function create_tween():godot.Tween;
	/**
		Returns an [Array] of currently existing [Tween]s in the tree, including paused tweens.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2915620761.)
	@:hash_compatibility(null)
	@:nativeName("get_processed_tweens")
	public function get_processed_tweens():Array<godot.Tween>;
	/**
		Returns the number of nodes inside this tree.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_node_count")
	public function get_node_count():Int;
	/**
		Returns how many physics process steps have been processed, since the application started. This is [i]not[/i] a measurement of elapsed time. See also [signal physics_frame]. For the number of frames rendered, see [method Engine.get_process_frames].
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_frame")
	public function get_frame():Int;
	/**
		Quits the application at the end of the current iteration, with the given [param exit_code].
		By convention, an exit code of [code]0[/code] indicates success, whereas any other exit code indicates an error. For portability reasons, it should be between [code]0[/code] and [code]125[/code] (inclusive).
		[b]Note:[/b] On iOS this method doesn't work. Instead, as recommended by the [url=https://developer.apple.com/library/archive/qa/qa1561/_index.html]iOS Human Interface Guidelines[/url], the user is expected to close apps via the Home button.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1995695955)
	@:hash_compatibility(null)
	@:nativeName("quit")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function quit(@:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end exit_code:Int = 0):Void;
#if use_properties
	public extern inline function set_physics_interpolation(v: Bool): Bool {
		set_physics_interpolation_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_physics_interpolation_enabled")
	@:native("set_physics_interpolation")
	public function set_physics_interpolation_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_physics_interpolation_enabled")
	@:native("set_physics_interpolation_enabled")
	public function set_physics_interpolation(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_physics_interpolation_enabled")
	@:native("is_physics_interpolation_enabled")
	public function get_physics_interpolation():Bool;
	/**
		Queues the given [param obj] to be deleted, calling its [method Object.free] at the end of the current frame. This method is similar to [method Node.queue_free].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3975164845.)
	@:hash_compatibility(null)
	@:nativeName("queue_delete")
	@:argMeta(0, ":meta"("required"))
	public function queue_delete(@:meta("required") obj:godot.Object):Void;
	/**
		Calls the given [param method] on each node inside this tree added to the given [param group]. Use [param flags] to customize this method's behavior (see [enum GroupCallFlags]). Additional arguments for [param method] can be passed at the end of this method. Nodes that cannot call [param method] (either because the method doesn't exist or the arguments do not match) are ignored.
		[codeblock]
		# Calls "hide" to all nodes of the "enemies" group, at the end of the frame and in reverse tree order.
		get_tree().call_group_flags(
				SceneTree.GROUP_CALL_DEFERRED | SceneTree.GROUP_CALL_REVERSE,
				"enemies", "hide")
		[/codeblock]
		[b]Note:[/b] In C#, [param method] must be in snake_case when referring to built-in Godot methods. Prefer using the names exposed in the [code]MethodName[/code] class to avoid allocating a new [StringName] on each call.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(true)
	@:is_virtual(false)
	@:hash(1527739229)
	@:hash_compatibility(null)
	@:nativeName("call_group_flags")
	public function call_group_flags(flags:Int, group:godot.StringName, method:godot.StringName):Void;
	/**
		Calls [method Object.notification] with the given [param notification] to all nodes inside this tree added to the [param group]. Use [param call_flags] to customize this method's behavior (see [enum GroupCallFlags]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1245489420)
	@:hash_compatibility(null)
	@:nativeName("notify_group_flags")
	@:argMeta(0, ":meta"("uint32"))
	@:argMeta(2, ":meta"("int32"))
	public function notify_group_flags(@:meta("uint32") call_flags:Int, group:godot.StringName, @:meta("int32") notification:Int):Void;
	/**
		Sets the given [param property] to [param value] on all nodes inside this tree added to the given [param group]. Nodes that do not have the [param property] are ignored. Use [param call_flags] to customize this method's behavior (see [enum GroupCallFlags]).
		[b]Note:[/b] In C#, [param property] must be in snake_case when referring to built-in Godot properties. Prefer using the names exposed in the [code]PropertyName[/code] class to avoid allocating a new [StringName] on each call.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3497599527.)
	@:hash_compatibility(null)
	@:nativeName("set_group_flags")
	@:argMeta(0, ":meta"("uint32"))
	public function set_group_flags(@:meta("uint32") call_flags:Int, group:godot.StringName, property:String, value:Dynamic):Void;
	/**
		Calls [param method] on each node inside this tree added to the given [param group]. You can pass arguments to [param method] by specifying them at the end of this method call. Nodes that cannot call [param method] (either because the method doesn't exist or the arguments do not match) are ignored. See also [method set_group] and [method notify_group].
		[b]Note:[/b] This method acts immediately on all selected nodes at once, which may cause stuttering in some performance-intensive situations.
		[b]Note:[/b] In C#, [param method] must be in snake_case when referring to built-in Godot methods. Prefer using the names exposed in the [code]MethodName[/code] class to avoid allocating a new [StringName] on each call.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(true)
	@:is_virtual(false)
	@:hash(1257962832)
	@:hash_compatibility(null)
	@:nativeName("call_group")
	public function call_group(group:godot.StringName, method:godot.StringName):Void;
	/**
		Calls [method Object.notification] with the given [param notification] to all nodes inside this tree added to the [param group]. See also [url=$DOCS_URL/tutorials/best_practices/godot_notifications.html]Godot notifications[/url] and [method call_group] and [method set_group].
		[b]Note:[/b] This method acts immediately on all selected nodes at once, which may cause stuttering in some performance-intensive situations.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2415702435.)
	@:hash_compatibility(null)
	@:nativeName("notify_group")
	@:argMeta(1, ":meta"("int32"))
	public function notify_group(group:godot.StringName, @:meta("int32") notification:Int):Void;
	/**
		Sets the given [param property] to [param value] on all nodes inside this tree added to the given [param group]. Nodes that do not have the [param property] are ignored. See also [method call_group] and [method notify_group].
		[b]Note:[/b] This method acts immediately on all selected nodes at once, which may cause stuttering in some performance-intensive situations.
		[b]Note:[/b] In C#, [param property] must be in snake_case when referring to built-in Godot properties. Prefer using the names exposed in the [code]PropertyName[/code] class to avoid allocating a new [StringName] on each call.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1279312029)
	@:hash_compatibility(null)
	@:nativeName("set_group")
	public function set_group(group:godot.StringName, property:String, value:Dynamic):Void;
	/**
		Returns an [Array] containing all nodes inside this tree, that have been added to the given [param group], in scene hierarchy order.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(689397652)
	@:hash_compatibility(null)
	@:nativeName("get_nodes_in_group")
	public function get_nodes_in_group(group:godot.StringName):Array<godot.Node>;
	/**
		Returns the first [Node] found inside the tree, that has been added to the given [param group], in scene hierarchy order. Returns [code]null[/code] if no match is found. See also [method get_nodes_in_group].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4071044623.)
	@:hash_compatibility(null)
	@:nativeName("get_first_node_in_group")
	public function get_first_node_in_group(group:godot.StringName):godot.Node;
	/**
		Returns the number of nodes assigned to the given group.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2458036349.)
	@:hash_compatibility(null)
	@:nativeName("get_node_count_in_group")
	public function get_node_count_in_group(group:godot.StringName):Int;
#if use_properties
	public extern inline function set_current_scene(v: godot.Node): godot.Node {
		set_current_scene_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1078189570)
	@:hash_compatibility(null)
	@:nativeName("set_current_scene")
	@:native("set_current_scene")
	public function set_current_scene_impl(child_node:godot.Node):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1078189570)
	@:hash_compatibility(null)
	@:nativeName("set_current_scene")
	public function set_current_scene(child_node:godot.Node):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3160264692.)
	@:hash_compatibility(null)
	@:nativeName("get_current_scene")
	public function get_current_scene():godot.Node;
	/**
		Changes the running scene to the one at the given [param path], after loading it into a [PackedScene] and creating a new instance.
		Returns [constant OK] on success, [constant ERR_CANT_OPEN] if the [param path] cannot be loaded into a [PackedScene], or [constant ERR_CANT_CREATE] if that scene cannot be instantiated.
		[b]Note:[/b] See [method change_scene_to_node] for details on the order of operations.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(166001499)
	@:hash_compatibility(null)
	@:nativeName("change_scene_to_file")
	public function change_scene_to_file(path:String):godot.Error;
	/**
		Changes the running scene to a new instance of the given [PackedScene] (which must be valid).
		Returns [constant OK] on success, [constant ERR_CANT_CREATE] if the scene cannot be instantiated, or [constant ERR_INVALID_PARAMETER] if the scene is invalid.
		[b]Note:[/b] See [method change_scene_to_node] for details on the order of operations.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(107349098)
	@:hash_compatibility(null)
	@:nativeName("change_scene_to_packed")
	@:argMeta(0, ":meta"("required"))
	public function change_scene_to_packed(@:meta("required") packed_scene:godot.PackedScene):godot.Error;
	/**
		Changes the running scene to the provided [Node]. Useful when you want to set up the new scene before changing.
		Returns [constant OK] on success, [constant ERR_INVALID_PARAMETER] if the [param node] is [code]null[/code], or [constant ERR_UNCONFIGURED] if the [param node] is already inside the scene tree.
		[b]Note:[/b] Operations happen in the following order when [method change_scene_to_node] is called:
		1. The current scene node is immediately removed from the tree. From that point, [method Node.get_tree] called on the current (outgoing) scene will return [code]null[/code]. [member current_scene] will be [code]null[/code] too, because the new scene is not available yet.
		2. At the end of the frame, the formerly current scene, already removed from the tree, will be deleted (freed from memory) and then the new scene node will be added to the tree. [method Node.get_tree] and [member current_scene] will be back to working as usual.
		This ensures that both scenes aren't running at the same time, while still freeing the previous scene in a safe way similar to [method Node.queue_free].
		If you want to reliably access the new scene, await the [signal scene_changed] signal.
		[b]Warning:[/b] After using this method, the [SceneTree] will take ownership of the node and will free it automatically when changing scene again. Any references you had to that node will become invalid.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2584678054.)
	@:hash_compatibility(null)
	@:nativeName("change_scene_to_node")
	@:argMeta(0, ":meta"("required"))
	public function change_scene_to_node(@:meta("required") node:godot.Node):godot.Error;
	/**
		Reloads the currently active scene, replacing [member current_scene] with a new instance of its original [PackedScene].
		Returns [constant OK] on success, [constant ERR_UNCONFIGURED] if no [member current_scene] is defined, [constant ERR_CANT_OPEN] if [member current_scene] cannot be loaded into a [PackedScene], or [constant ERR_CANT_CREATE] if the scene cannot be instantiated.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(166280745)
	@:hash_compatibility(null)
	@:nativeName("reload_current_scene")
	public function reload_current_scene():godot.Error;
	/**
		If a current scene is loaded, calling this method will unload it.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("unload_current_scene")
	public function unload_current_scene():Void;
	/**
		Sets a custom [MultiplayerAPI] with the given [param root_path] (controlling also the relative subpaths), or override the default one if [param root_path] is empty.
		[b]Note:[/b] No [MultiplayerAPI] must be configured for the subpath containing [param root_path], nested custom multiplayers are not allowed. I.e. if one is configured for [code]"/root/Foo"[/code] setting one for [code]"/root/Foo/Bar"[/code] will cause an error.
		[b]Note:[/b] [method set_multiplayer] should be called [i]before[/i] the child nodes are ready at the given [param root_path]. If multiplayer nodes like [MultiplayerSpawner] or [MultiplayerSynchronizer] are added to the tree before the custom multiplayer API is set, they will not work.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2385607013.)
	@:hash_compatibility(null)
	@:nativeName("set_multiplayer")
	@:argMeta(1, ":default_value"("NodePath(\"\")"))
	#if gdscript @:argMeta(1, ":noNullPad"("NodePath(\"\")")) #end
	public function set_multiplayer(multiplayer:godot.MultiplayerAPI, @:default_value("NodePath(\"\")") #if gdscript @:noNullPad("NodePath(\"\")") #end ?root_path:godot.NodePath):Void;
	/**
		Searches for the [MultiplayerAPI] configured for the given path, if one does not exist it searches the parent paths until one is found. If the path is empty, or none is found, the default one is returned. See [method set_multiplayer].
	**/
	@:return_value_meta("required")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3453401404.)
	@:hash_compatibility(null)
	@:nativeName("get_multiplayer")
	@:argMeta(0, ":default_value"("NodePath(\"\")"))
	#if gdscript @:argMeta(0, ":noNullPad"("NodePath(\"\")")) #end
	public function get_multiplayer(@:default_value("NodePath(\"\")") #if gdscript @:noNullPad("NodePath(\"\")") #end ?for_path:godot.NodePath):godot.MultiplayerAPI;
#if use_properties
	public extern inline function set_multiplayer_poll(v: Bool): Bool {
		set_multiplayer_poll_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_multiplayer_poll_enabled")
	@:native("set_multiplayer_poll")
	public function set_multiplayer_poll_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_multiplayer_poll_enabled")
	@:native("set_multiplayer_poll_enabled")
	public function set_multiplayer_poll(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_multiplayer_poll_enabled")
	@:native("is_multiplayer_poll_enabled")
	public function get_multiplayer_poll():Bool;
	/**
		Emitted any time the tree's hierarchy changes (nodes being moved, renamed, etc.).
	**/
	@:signal
	@:nativeName("tree_changed")
	public var tree_changed : godot.Signal;
	/**
		Emitted after the new scene is added to scene tree and initialized. Can be used to reliably access [member current_scene] when changing scenes.
		[codeblock]
		# This code should be inside an autoload.
		get_tree().change_scene_to_file(other_scene_path)
		await get_tree().scene_changed
		print(get_tree().current_scene) # Prints the new scene.
		[/codeblock]
	**/
	@:signal
	@:nativeName("scene_changed")
	public var scene_changed : godot.Signal;
	/**
		Emitted when the [member Node.process_mode] of any node inside the tree is changed. Only emitted in the editor, to update the visibility of disabled nodes.
	**/
	@:signal
	@:nativeName("tree_process_mode_changed")
	public var tree_process_mode_changed : godot.Signal;
	/**
		Signal arguments: (node: Node)
		
		Emitted when the [param node] enters this tree.
	**/
	@:signal
	@:nativeName("node_added")
	@:signal_arg(0, "node", "Node")
	public var node_added : godot.Signal;
	/**
		Signal arguments: (node: Node)
		
		Emitted when the [param node] exits this tree.
	**/
	@:signal
	@:nativeName("node_removed")
	@:signal_arg(0, "node", "Node")
	public var node_removed : godot.Signal;
	/**
		Signal arguments: (node: Node)
		
		Emitted when the [param node]'s [member Node.name] is changed.
	**/
	@:signal
	@:nativeName("node_renamed")
	@:signal_arg(0, "node", "Node")
	public var node_renamed : godot.Signal;
	/**
		Signal arguments: (node: Node)
		
		Emitted when the [param node]'s [method Node.update_configuration_warnings] is called. Only emitted in the editor.
	**/
	@:signal
	@:nativeName("node_configuration_warning_changed")
	@:signal_arg(0, "node", "Node")
	public var node_configuration_warning_changed : godot.Signal;
	/**
		Emitted immediately before [method Node._process] is called on every node in this tree.
	**/
	@:signal
	@:nativeName("process_frame")
	public var process_frame : godot.Signal;
	/**
		Emitted immediately before [method Node._physics_process] is called on every node in this tree.
	**/
	@:signal
	@:nativeName("physics_frame")
	public var physics_frame : godot.Signal;
}