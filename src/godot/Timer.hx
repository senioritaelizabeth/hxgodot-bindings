/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The [Timer] node is a countdown timer and is the simplest way to handle time-based logic in the engine. When a timer reaches the end of its [member wait_time], it will emit the [signal timeout] signal.
	After a timer enters the scene tree, it can be manually started with [method start]. A timer node is also started automatically if [member autostart] is [code]true[/code].
	Without requiring much code, a timer node can be added and configured in the editor. The [signal timeout] signal it emits can also be connected through the Signals dock in the editor:
	[codeblock]
	func _on_timer_timeout():
		print("Time to attack!")
	[/codeblock]
	[b]Note:[/b] To create a one-shot timer without instantiating a node, use [method SceneTree.create_timer].
	[b]Note:[/b] Timers are affected by [member Engine.time_scale] unless [member ignore_time_scale] is [code]true[/code]. The higher the time scale, the sooner timers will end. How often a timer processes may depend on the framerate or [member Engine.physics_ticks_per_second].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class Timer extends godot.Node {
	public function new();
#if !use_properties
	/**
		Specifies when the timer is updated during the main loop.
	**/
	@:index(null)
	@:getter("get_timer_process_callback")
	@:setter("set_timer_process_callback")
	public var process_callback : Int;
#end
#if use_properties
	/**
		The time required for the timer to end, in seconds. This property can also be set every time [method start] is called.
		[b]Note:[/b] Timers can only process once per physics or process frame (depending on the [member process_callback]). An unstable framerate may cause the timer to end inconsistently, which is especially noticeable if the wait time is lower than roughly [code]0.05[/code] seconds. For very short timers, it is recommended to write your own code instead of using a [Timer] node. Timers are also affected by [member Engine.time_scale].
	**/
	@:index(null)
	@:getter("get_wait_time")
	@:setter("set_wait_time")
	public var wait_time(get, set) : Float;
#else

	/**
		The time required for the timer to end, in seconds. This property can also be set every time [method start] is called.
		[b]Note:[/b] Timers can only process once per physics or process frame (depending on the [member process_callback]). An unstable framerate may cause the timer to end inconsistently, which is especially noticeable if the wait time is lower than roughly [code]0.05[/code] seconds. For very short timers, it is recommended to write your own code instead of using a [Timer] node. Timers are also affected by [member Engine.time_scale].
	**/
	@:index(null)
	@:getter("get_wait_time")
	@:setter("set_wait_time")
	public var wait_time : Float;
#end
#if use_properties
	/**
		If [code]true[/code], the timer will stop after reaching the end. Otherwise, as by default, the timer will automatically restart.
	**/
	@:index(null)
	@:getter("is_one_shot")
	@:setter("set_one_shot")
	public var one_shot(get, set) : Bool;
#else

	/**
		If [code]true[/code], the timer will stop after reaching the end. Otherwise, as by default, the timer will automatically restart.
	**/
	@:index(null)
	@:getter("is_one_shot")
	@:setter("set_one_shot")
	public var one_shot : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the timer will start immediately when it enters the scene tree.
		[b]Note:[/b] After the timer enters the tree, this property is automatically set to [code]false[/code].
		[b]Note:[/b] This property does nothing when the timer is running in the editor.
	**/
	@:index(null)
	@:getter("has_autostart")
	@:setter("set_autostart")
	public var autostart(get, set) : Bool;
#else

	/**
		If [code]true[/code], the timer will start immediately when it enters the scene tree.
		[b]Note:[/b] After the timer enters the tree, this property is automatically set to [code]false[/code].
		[b]Note:[/b] This property does nothing when the timer is running in the editor.
	**/
	@:index(null)
	@:getter("has_autostart")
	@:setter("set_autostart")
	public var autostart : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the timer is paused. A paused timer does not process until this property is set back to [code]false[/code], even when [method start] is called. See also [method stop].
	**/
	@:index(null)
	@:getter("is_paused")
	@:setter("set_paused")
	public var paused(get, set) : Bool;
#else

	/**
		If [code]true[/code], the timer is paused. A paused timer does not process until this property is set back to [code]false[/code], even when [method start] is called. See also [method stop].
	**/
	@:index(null)
	@:getter("is_paused")
	@:setter("set_paused")
	public var paused : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the timer will ignore [member Engine.time_scale] and update with the real, elapsed time.
	**/
	@:index(null)
	@:getter("is_ignoring_time_scale")
	@:setter("set_ignore_time_scale")
	public var ignore_time_scale(get, set) : Bool;
#else

	/**
		If [code]true[/code], the timer will ignore [member Engine.time_scale] and update with the real, elapsed time.
	**/
	@:index(null)
	@:getter("is_ignoring_time_scale")
	@:setter("set_ignore_time_scale")
	public var ignore_time_scale : Bool;
#end
#if use_properties
	/**
		The timer's remaining time in seconds. This is always [code]0[/code] if the timer is stopped.
		[b]Note:[/b] This property is read-only and cannot be modified. It is based on [member wait_time].
	**/
	@:index(null)
	@:getter("get_time_left")
	@:setter(null)
	public var time_left(get, never) : Float;
#else

	/**
		The timer's remaining time in seconds. This is always [code]0[/code] if the timer is stopped.
		[b]Note:[/b] This property is read-only and cannot be modified. It is based on [member wait_time].
	**/
	@:index(null)
	@:getter("get_time_left")
	@:setter(null)
	public var time_left : Float;
#end
#if use_properties
	public extern inline function set_wait_time(v: Float): Float {
		set_wait_time_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_wait_time")
	@:native("set_wait_time")
	@:argMeta(0, ":meta"("double"))
	public function set_wait_time_impl(@:meta("double") time_sec:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_wait_time")
	@:argMeta(0, ":meta"("double"))
	public function set_wait_time(@:meta("double") time_sec:Float):Void;

#end
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_wait_time")
	public function get_wait_time():Float;
#if use_properties
	public extern inline function set_one_shot(v: Bool): Bool {
		set_one_shot_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_one_shot")
	@:native("set_one_shot")
	public function set_one_shot_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_one_shot")
	public function set_one_shot(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_one_shot")
	@:native("is_one_shot")
	public function get_one_shot():Bool;
#if use_properties
	public extern inline function set_autostart(v: Bool): Bool {
		set_autostart_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_autostart")
	@:native("set_autostart")
	public function set_autostart_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_autostart")
	public function set_autostart(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("has_autostart")
	@:native("has_autostart")
	public function get_autostart():Bool;
	/**
		Starts the timer, or resets the timer if it was started already. Fails if the timer is not inside the scene tree. If [param time_sec] is greater than [code]0[/code], this value is used for the [member wait_time].
		[b]Note:[/b] This method does not resume a paused timer. See [member paused].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1392008558)
	@:hash_compatibility(null)
	@:nativeName("start")
	@:argMeta(0, ":meta"("double"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public function start(@:meta("double") @:default_value("-1") #if gdscript @:noNullPad("-1") #end time_sec:Float = -1.):Void;
	/**
		Stops the timer. See also [member paused]. Unlike [method start], this can safely be called if the timer is not inside the scene tree.
		[b]Note:[/b] Calling [method stop] does not emit the [signal timeout] signal, as the timer is not considered to have timed out. If this is desired, use [code]$Timer.timeout.emit()[/code] after calling [method stop] to manually emit the signal.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("stop")
	public function stop():Void;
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
	@:nativeName("set_paused")
	@:native("set_paused")
	public function set_paused_impl(paused:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_paused")
	public function set_paused(paused:Bool):Void;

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
#if use_properties
	public extern inline function set_ignore_time_scale(v: Bool): Bool {
		set_ignore_time_scale_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_ignore_time_scale")
	@:native("set_ignore_time_scale")
	public function set_ignore_time_scale_impl(ignore:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_ignore_time_scale")
	public function set_ignore_time_scale(ignore:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("is_ignoring_time_scale")
	@:native("is_ignoring_time_scale")
	public function get_ignore_time_scale():Bool;
	/**
		Returns [code]true[/code] if the timer is stopped or has not started.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_stopped")
	public function is_stopped():Bool;
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_time_left")
	public function get_time_left():Float;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3469495063.)
	@:hash_compatibility(null)
	@:nativeName("set_timer_process_callback")
	public function set_timer_process_callback(callback:godot.Timer_TimerProcessCallback):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2672570227.)
	@:hash_compatibility(null)
	@:nativeName("get_timer_process_callback")
	public function get_timer_process_callback():godot.Timer_TimerProcessCallback;
	/**
		Emitted when the timer reaches the end.
	**/
	@:signal
	@:nativeName("timeout")
	public var timeout : godot.Signal;
}