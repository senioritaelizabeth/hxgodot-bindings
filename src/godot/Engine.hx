/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The [Engine] singleton allows you to query and modify the project's run-time parameters, such as frames per second, time scale, and others. It also stores information about the current build of Godot, such as the current version.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class Engine extends godot.Object {
#if use_properties
	/**
		If [code]false[/code], stops printing error and warning messages to the console and editor Output log. This can be used to hide error and warning messages during unit test suite runs. This property is equivalent to the [member ProjectSettings.application/run/disable_stderr] project setting.
		[b]Note:[/b] This property does not impact the editor's Errors tab when running a project from the editor.
		[b]Warning:[/b] If set to [code]false[/code] anywhere in the project, important error messages may be hidden even if they are emitted from other scripts. In a [code]@tool[/code] script, this will also impact the editor itself. Do [i]not[/i] report bugs before ensuring error messages are enabled (as they are by default).
	**/
	@:index(null)
	@:getter("is_printing_error_messages")
	@:setter("set_print_error_messages")
	public static var print_error_messages(get, set) : Bool;
#else

	/**
		If [code]false[/code], stops printing error and warning messages to the console and editor Output log. This can be used to hide error and warning messages during unit test suite runs. This property is equivalent to the [member ProjectSettings.application/run/disable_stderr] project setting.
		[b]Note:[/b] This property does not impact the editor's Errors tab when running a project from the editor.
		[b]Warning:[/b] If set to [code]false[/code] anywhere in the project, important error messages may be hidden even if they are emitted from other scripts. In a [code]@tool[/code] script, this will also impact the editor itself. Do [i]not[/i] report bugs before ensuring error messages are enabled (as they are by default).
	**/
	@:index(null)
	@:getter("is_printing_error_messages")
	@:setter("set_print_error_messages")
	public static var print_error_messages : Bool;
#end
#if use_properties
	/**
		If [code]false[/code], stops printing messages (for example using [method @GlobalScope.print]) to the console, log files, and editor Output log. This property is equivalent to the [member ProjectSettings.application/run/disable_stdout] project setting.
		[b]Note:[/b] This does not stop printing errors or warnings produced by scripts to the console or log files, for more details see [member print_error_messages].
	**/
	@:index(null)
	@:getter("is_printing_to_stdout")
	@:setter("set_print_to_stdout")
	public static var print_to_stdout(get, set) : Bool;
#else

	/**
		If [code]false[/code], stops printing messages (for example using [method @GlobalScope.print]) to the console, log files, and editor Output log. This property is equivalent to the [member ProjectSettings.application/run/disable_stdout] project setting.
		[b]Note:[/b] This does not stop printing errors or warnings produced by scripts to the console or log files, for more details see [member print_error_messages].
	**/
	@:index(null)
	@:getter("is_printing_to_stdout")
	@:setter("set_print_to_stdout")
	public static var print_to_stdout : Bool;
#end
#if use_properties
	/**
		The number of fixed iterations per second. This controls how often physics simulation and the [method Node._physics_process] method are run.
		CPU usage scales approximately with the physics tick rate. However, at very low tick rates (usually below 30), physics behavior can break down. Input can also become less responsive at low tick rates as there can be a gap between input being registered, and the response on the next physics tick. High tick rates give more accurate physics simulation, particularly for fast moving objects. For example, racing games may benefit from increasing the tick rate above the default 60.
		See also [member max_fps] and [member ProjectSettings.physics/common/physics_ticks_per_second].
		[b]Note:[/b] Only [member max_physics_steps_per_frame] physics ticks may be simulated per rendered frame at most. If more physics ticks have to be simulated per rendered frame to keep up with rendering, the project will appear to slow down (even if [code]delta[/code] is used consistently in physics calculations). Therefore, it is recommended to also increase [member max_physics_steps_per_frame] if increasing [member physics_ticks_per_second] significantly above its default value.
		[b]Note:[/b] Consider enabling [url=$DOCS_URL/tutorials/physics/interpolation/index.html]physics interpolation[/url] if you change [member physics_ticks_per_second] to a value that is not a multiple of [code]60[/code]. Using physics interpolation will avoid jittering when the monitor refresh rate and physics update rate don't exactly match.
	**/
	@:index(null)
	@:getter("get_physics_ticks_per_second")
	@:setter("set_physics_ticks_per_second")
	public static var physics_ticks_per_second(get, set) : Int;
#else

	/**
		The number of fixed iterations per second. This controls how often physics simulation and the [method Node._physics_process] method are run.
		CPU usage scales approximately with the physics tick rate. However, at very low tick rates (usually below 30), physics behavior can break down. Input can also become less responsive at low tick rates as there can be a gap between input being registered, and the response on the next physics tick. High tick rates give more accurate physics simulation, particularly for fast moving objects. For example, racing games may benefit from increasing the tick rate above the default 60.
		See also [member max_fps] and [member ProjectSettings.physics/common/physics_ticks_per_second].
		[b]Note:[/b] Only [member max_physics_steps_per_frame] physics ticks may be simulated per rendered frame at most. If more physics ticks have to be simulated per rendered frame to keep up with rendering, the project will appear to slow down (even if [code]delta[/code] is used consistently in physics calculations). Therefore, it is recommended to also increase [member max_physics_steps_per_frame] if increasing [member physics_ticks_per_second] significantly above its default value.
		[b]Note:[/b] Consider enabling [url=$DOCS_URL/tutorials/physics/interpolation/index.html]physics interpolation[/url] if you change [member physics_ticks_per_second] to a value that is not a multiple of [code]60[/code]. Using physics interpolation will avoid jittering when the monitor refresh rate and physics update rate don't exactly match.
	**/
	@:index(null)
	@:getter("get_physics_ticks_per_second")
	@:setter("set_physics_ticks_per_second")
	public static var physics_ticks_per_second : Int;
#end
#if use_properties
	/**
		The maximum number of physics steps that can be simulated each rendered frame.
		[b]Note:[/b] The default value is tuned to prevent expensive physics simulations from triggering even more expensive simulations indefinitely. However, the game will appear to slow down if the rendering FPS is less than [code]1 / max_physics_steps_per_frame[/code] of [member physics_ticks_per_second]. This occurs even if [code]delta[/code] is consistently used in physics calculations. To avoid this, increase [member max_physics_steps_per_frame] if you have increased [member physics_ticks_per_second] significantly above its default value.
	**/
	@:index(null)
	@:getter("get_max_physics_steps_per_frame")
	@:setter("set_max_physics_steps_per_frame")
	public static var max_physics_steps_per_frame(get, set) : Int;
#else

	/**
		The maximum number of physics steps that can be simulated each rendered frame.
		[b]Note:[/b] The default value is tuned to prevent expensive physics simulations from triggering even more expensive simulations indefinitely. However, the game will appear to slow down if the rendering FPS is less than [code]1 / max_physics_steps_per_frame[/code] of [member physics_ticks_per_second]. This occurs even if [code]delta[/code] is consistently used in physics calculations. To avoid this, increase [member max_physics_steps_per_frame] if you have increased [member physics_ticks_per_second] significantly above its default value.
	**/
	@:index(null)
	@:getter("get_max_physics_steps_per_frame")
	@:setter("set_max_physics_steps_per_frame")
	public static var max_physics_steps_per_frame : Int;
#end
#if use_properties
	/**
		The maximum number of frames that can be rendered every second (FPS). A value of [code]0[/code] means the framerate is uncapped.
		Limiting the FPS can be useful to reduce the host machine's power consumption, which reduces heat, noise emissions, and improves battery life.
		If [member ProjectSettings.display/window/vsync/vsync_mode] is [b]Enabled[/b] or [b]Adaptive[/b], the setting takes precedence and the max FPS number cannot exceed the monitor's refresh rate. See also [method DisplayServer.screen_get_refresh_rate].
		If [member ProjectSettings.display/window/vsync/vsync_mode] is [b]Enabled[/b], on monitors with variable refresh rate enabled (G-Sync/FreeSync), using an FPS limit a few frames lower than the monitor's refresh rate will [url=https://blurbusters.com/howto-low-lag-vsync-on/]reduce input lag while avoiding tearing[/url]. At higher refresh rates, the difference between the FPS limit and the monitor refresh rate should be increased to ensure frames to account for timing inaccuracies. The optimal formula for the FPS limit value in this scenario is [code]r - (r * r) / 3600.0[/code], where [code]r[/code] is the monitor's refresh rate.
		[b]Note:[/b] The actual number of frames per second may still be below this value if the CPU or GPU cannot keep up with the project's logic and rendering.
		[b]Note:[/b] If [member ProjectSettings.display/window/vsync/vsync_mode] is [b]Disabled[/b], limiting the FPS to a high value that can be consistently reached on the system can reduce input lag compared to an uncapped framerate. Since this works by ensuring the GPU load is lower than 100%, this latency reduction is only effective in GPU-bottlenecked scenarios, not CPU-bottlenecked scenarios.
	**/
	@:index(null)
	@:getter("get_max_fps")
	@:setter("set_max_fps")
	public static var max_fps(get, set) : Int;
#else

	/**
		The maximum number of frames that can be rendered every second (FPS). A value of [code]0[/code] means the framerate is uncapped.
		Limiting the FPS can be useful to reduce the host machine's power consumption, which reduces heat, noise emissions, and improves battery life.
		If [member ProjectSettings.display/window/vsync/vsync_mode] is [b]Enabled[/b] or [b]Adaptive[/b], the setting takes precedence and the max FPS number cannot exceed the monitor's refresh rate. See also [method DisplayServer.screen_get_refresh_rate].
		If [member ProjectSettings.display/window/vsync/vsync_mode] is [b]Enabled[/b], on monitors with variable refresh rate enabled (G-Sync/FreeSync), using an FPS limit a few frames lower than the monitor's refresh rate will [url=https://blurbusters.com/howto-low-lag-vsync-on/]reduce input lag while avoiding tearing[/url]. At higher refresh rates, the difference between the FPS limit and the monitor refresh rate should be increased to ensure frames to account for timing inaccuracies. The optimal formula for the FPS limit value in this scenario is [code]r - (r * r) / 3600.0[/code], where [code]r[/code] is the monitor's refresh rate.
		[b]Note:[/b] The actual number of frames per second may still be below this value if the CPU or GPU cannot keep up with the project's logic and rendering.
		[b]Note:[/b] If [member ProjectSettings.display/window/vsync/vsync_mode] is [b]Disabled[/b], limiting the FPS to a high value that can be consistently reached on the system can reduce input lag compared to an uncapped framerate. Since this works by ensuring the GPU load is lower than 100%, this latency reduction is only effective in GPU-bottlenecked scenarios, not CPU-bottlenecked scenarios.
	**/
	@:index(null)
	@:getter("get_max_fps")
	@:setter("set_max_fps")
	public static var max_fps : Int;
#end
#if use_properties
	/**
		The speed multiplier at which the in-game clock updates, compared to real time. For example, if set to [code]2.0[/code] the game runs twice as fast, and if set to [code]0.5[/code] the game runs half as fast.
		This value affects [Timer], [SceneTreeTimer], and all other simulations that make use of [code]delta[/code] time (such as [method Node._process] and [method Node._physics_process]).
		[b]Note:[/b] It's recommended to keep this property above [code]0.0[/code], as the game may behave unexpectedly otherwise.
		[b]Note:[/b] This does not affect audio playback speed. Use [member AudioServer.playback_speed_scale] to adjust audio playback speed independently of [member Engine.time_scale].
		[b]Note:[/b] This does not automatically adjust [member physics_ticks_per_second]. With values above [code]1.0[/code] physics simulation may become less precise, as each physics tick will stretch over a larger period of engine time. If you're modifying [member Engine.time_scale] to speed up simulation by a large factor, consider also increasing [member physics_ticks_per_second] to make the simulation more reliable.
	**/
	@:index(null)
	@:getter("get_time_scale")
	@:setter("set_time_scale")
	public static var time_scale(get, set) : Float;
#else

	/**
		The speed multiplier at which the in-game clock updates, compared to real time. For example, if set to [code]2.0[/code] the game runs twice as fast, and if set to [code]0.5[/code] the game runs half as fast.
		This value affects [Timer], [SceneTreeTimer], and all other simulations that make use of [code]delta[/code] time (such as [method Node._process] and [method Node._physics_process]).
		[b]Note:[/b] It's recommended to keep this property above [code]0.0[/code], as the game may behave unexpectedly otherwise.
		[b]Note:[/b] This does not affect audio playback speed. Use [member AudioServer.playback_speed_scale] to adjust audio playback speed independently of [member Engine.time_scale].
		[b]Note:[/b] This does not automatically adjust [member physics_ticks_per_second]. With values above [code]1.0[/code] physics simulation may become less precise, as each physics tick will stretch over a larger period of engine time. If you're modifying [member Engine.time_scale] to speed up simulation by a large factor, consider also increasing [member physics_ticks_per_second] to make the simulation more reliable.
	**/
	@:index(null)
	@:getter("get_time_scale")
	@:setter("set_time_scale")
	public static var time_scale : Float;
#end
#if use_properties
	/**
		How much physics ticks are synchronized with real time. If [code]0[/code] or less, the ticks are fully synchronized. Higher values cause the in-game clock to deviate more from the real clock, but they smooth out framerate jitters.
		[b]Note:[/b] The default value of [code]0.5[/code] should be good enough for most cases; values above [code]2[/code] could cause the game to react to dropped frames with a noticeable delay and are not recommended.
		[b]Note:[/b] When using a custom physics interpolation solution, or within a network game, it's recommended to disable the physics jitter fix by setting this property to [code]0[/code].
	**/
	@:index(null)
	@:getter("get_physics_jitter_fix")
	@:setter("set_physics_jitter_fix")
	public static var physics_jitter_fix(get, set) : Float;
#else

	/**
		How much physics ticks are synchronized with real time. If [code]0[/code] or less, the ticks are fully synchronized. Higher values cause the in-game clock to deviate more from the real clock, but they smooth out framerate jitters.
		[b]Note:[/b] The default value of [code]0.5[/code] should be good enough for most cases; values above [code]2[/code] could cause the game to react to dropped frames with a noticeable delay and are not recommended.
		[b]Note:[/b] When using a custom physics interpolation solution, or within a network game, it's recommended to disable the physics jitter fix by setting this property to [code]0[/code].
	**/
	@:index(null)
	@:getter("get_physics_jitter_fix")
	@:setter("set_physics_jitter_fix")
	public static var physics_jitter_fix : Float;
#end
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_physics_ticks_per_second")
	@:argMeta(0, ":meta"("int32"))
	public static function set_physics_ticks_per_second(@:meta("int32") physics_ticks_per_second:Int):Void;
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_physics_ticks_per_second")
	public static function get_physics_ticks_per_second():Int;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_max_physics_steps_per_frame")
	@:argMeta(0, ":meta"("int32"))
	public static function set_max_physics_steps_per_frame(@:meta("int32") max_physics_steps:Int):Void;
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_max_physics_steps_per_frame")
	public static function get_max_physics_steps_per_frame():Int;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_physics_jitter_fix")
	@:argMeta(0, ":meta"("double"))
	public static function set_physics_jitter_fix(@:meta("double") physics_jitter_fix:Float):Void;
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_physics_jitter_fix")
	public static function get_physics_jitter_fix():Float;
	/**
		Returns the fraction through the current physics tick we are at the time of rendering the frame. This can be used to implement fixed timestep interpolation.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_physics_interpolation_fraction")
	public static function get_physics_interpolation_fraction():Float;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_max_fps")
	@:argMeta(0, ":meta"("int32"))
	public static function set_max_fps(@:meta("int32") max_fps:Int):Void;
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_max_fps")
	public static function get_max_fps():Int;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_time_scale")
	@:argMeta(0, ":meta"("double"))
	public static function set_time_scale(@:meta("double") time_scale:Float):Void;
	@:return_value_meta("double")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(191475506)
	@:hash_compatibility(null)
	@:nativeName("get_time_scale")
	public static function get_time_scale():Float;
	/**
		Returns the total number of frames drawn since the engine started.
		[b]Note:[/b] On headless platforms, or if rendering is disabled with [code]--disable-render-loop[/code] via command line, this method always returns [code]0[/code]. See also [method get_process_frames].
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_frames_drawn")
	public static function get_frames_drawn():Int;
	/**
		Returns the average frames rendered every second (FPS), also known as the framerate.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_frames_per_second")
	public static function get_frames_per_second():Float;
	/**
		Returns the total number of frames passed since the engine started. This number is increased every [b]physics frame[/b]. See also [method get_process_frames].
		This method can be used to run expensive logic less often without relying on a [Timer]:
		[codeblocks]
		[gdscript]
		func _physics_process(_delta):
			if Engine.get_physics_frames() % 2 == 0:
				pass # Run expensive logic only once every 2 physics frames here.
		[/gdscript]
		[csharp]
		public override void _PhysicsProcess(double delta)
		{
			base._PhysicsProcess(delta);
		
			if (Engine.GetPhysicsFrames() % 2 == 0)
			{
				// Run expensive logic only once every 2 physics frames here.
			}
		}
		[/csharp]
		[/codeblocks]
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_physics_frames")
	public static function get_physics_frames():Int;
	/**
		Returns the total number of frames passed since the engine started. This number is increased every [b]process frame[/b], regardless of whether the render loop is enabled. See also [method get_frames_drawn] and [method get_physics_frames].
		This method can be used to run expensive logic less often without relying on a [Timer]:
		[codeblocks]
		[gdscript]
		func _process(_delta):
			if Engine.get_process_frames() % 5 == 0:
				pass # Run expensive logic only once every 5 process (render) frames here.
		[/gdscript]
		[csharp]
		public override void _Process(double delta)
		{
			base._Process(delta);
		
			if (Engine.GetProcessFrames() % 5 == 0)
			{
				// Run expensive logic only once every 5 process (render) frames here.
			}
		}
		[/csharp]
		[/codeblocks]
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_process_frames")
	public static function get_process_frames():Int;
	/**
		Returns the instance of the [MainLoop]. This is usually the main [SceneTree] and is the same as [method Node.get_tree].
		[b]Note:[/b] The type instantiated as the main loop can changed with [member ProjectSettings.application/run/main_loop_type].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1016888095)
	@:hash_compatibility(null)
	@:nativeName("get_main_loop")
	public static function get_main_loop():godot.MainLoop;
	/**
		Returns the current engine version information as a [Dictionary] containing the following entries:
		- [code]major[/code] - Major version number as an int;
		- [code]minor[/code] - Minor version number as an int;
		- [code]patch[/code] - Patch version number as an int;
		- [code]hex[/code] - Full version encoded as a hexadecimal int with one byte (2 hex digits) per number (see example below);
		- [code]status[/code] - Status (such as "beta", "rc1", "rc2", "stable", etc.) as a String;
		- [code]build[/code] - Build name (e.g. "custom_build") as a String;
		- [code]hash[/code] - Full Git commit hash as a String;
		- [code]timestamp[/code] - Holds the Git commit date UNIX timestamp in seconds as an int, or [code]0[/code] if unavailable;
		- [code]string[/code] - [code]major[/code], [code]minor[/code], [code]patch[/code], [code]status[/code], and [code]build[/code] in a single String.
		The [code]hex[/code] value is encoded as follows, from left to right: one byte for the major, one byte for the minor, one byte for the patch version. For example, "3.1.12" would be [code]0x03010C[/code].
		[b]Note:[/b] The [code]hex[/code] value is still an [int] internally, and printing it will give you its decimal representation, which is not particularly meaningful. Use hexadecimal literals for quick version comparisons from code:
		[codeblocks]
		[gdscript]
		if Engine.get_version_info().hex >= 0x040100:
			pass # Do things specific to version 4.1 or later.
		else:
			pass # Do things specific to versions before 4.1.
		[/gdscript]
		[csharp]
		if ((int)Engine.GetVersionInfo()["hex"] >= 0x040100)
		{
			// Do things specific to version 4.1 or later.
		}
		else
		{
			// Do things specific to versions before 4.1.
		}
		[/csharp]
		[/codeblocks]
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3102165223.)
	@:hash_compatibility(null)
	@:nativeName("get_version_info")
	public static function get_version_info():godot.Dictionary;
	/**
		Returns the engine author information as a [Dictionary], where each entry is an [Array] of strings with the names of notable contributors to the Godot Engine: [code]lead_developers[/code], [code]founders[/code], [code]project_managers[/code], and [code]developers[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3102165223.)
	@:hash_compatibility(null)
	@:nativeName("get_author_info")
	public static function get_author_info():godot.Dictionary;
	/**
		Returns an [Array] of dictionaries with copyright information for every component of Godot's source code.
		Every [Dictionary] contains a [code]name[/code] identifier, and a [code]parts[/code] array of dictionaries. It describes the component in detail with the following entries:
		- [code]files[/code] - [Array] of file paths from the source code affected by this component;
		- [code]copyright[/code] - [Array] of owners of this component;
		- [code]license[/code] - The license applied to this component (such as "[url=https://en.wikipedia.org/wiki/MIT_License#Ambiguity_and_variants]Expat[/url]" or "[url=https://creativecommons.org/licenses/by/4.0/]CC-BY-4.0[/url]").
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_copyright_info")
	public static function get_copyright_info():Array<godot.Dictionary>;
	/**
		Returns a [Dictionary] of categorized donor names. Each entry is an [Array] of strings:
		{[code]platinum_sponsors[/code], [code]gold_sponsors[/code], [code]silver_sponsors[/code], [code]bronze_sponsors[/code], [code]mini_sponsors[/code], [code]gold_donors[/code], [code]silver_donors[/code], [code]bronze_donors[/code]}
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3102165223.)
	@:hash_compatibility(null)
	@:nativeName("get_donor_info")
	public static function get_donor_info():godot.Dictionary;
	/**
		Returns a [Dictionary] of licenses used by Godot and included third party components. Each entry is a license name (such as "[url=https://en.wikipedia.org/wiki/MIT_License#Ambiguity_and_variants]Expat[/url]") and its associated text.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3102165223.)
	@:hash_compatibility(null)
	@:nativeName("get_license_info")
	public static function get_license_info():godot.Dictionary;
	/**
		Returns the full Godot license text.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_license_text")
	public static function get_license_text():String;
	/**
		Returns the name of the CPU architecture the Godot binary was built for. Possible return values include [code]"x86_64"[/code], [code]"x86_32"[/code], [code]"arm64"[/code], [code]"arm32"[/code], [code]"rv64"[/code], [code]"ppc64"[/code], [code]"loongarch64"[/code], [code]"wasm64"[/code], and [code]"wasm32"[/code].
		To detect whether the current build is 64-bit, or the type of architecture, don't use the architecture name. Instead, use [method OS.has_feature] to check for the [code]"64"[/code] feature tag, or tags such as [code]"x86"[/code] or [code]"arm"[/code]. See the [url=$DOCS_URL/tutorials/export/feature_tags.html]Feature Tags[/url] documentation for more details.
		[b]Note:[/b] This method does [i]not[/i] return the name of the system's CPU architecture (like [method OS.get_processor_name]). For example, when running an [code]x86_32[/code] Godot binary on an [code]x86_64[/code] system, the returned value will still be [code]"x86_32"[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_architecture_name")
	public static function get_architecture_name():String;
	/**
		Returns [code]true[/code] if the engine is inside the fixed physics process step of the main loop.
		[codeblock]
		func _enter_tree():
			# Depending on when the node is added to the tree,
			# prints either "true" or "false".
			print(Engine.is_in_physics_frame())
		
		func _process(delta):
			print(Engine.is_in_physics_frame()) # Prints false
		
		func _physics_process(delta):
			print(Engine.is_in_physics_frame()) # Prints true
		[/codeblock]
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_in_physics_frame")
	public static function is_in_physics_frame():Bool;
	/**
		Returns [code]true[/code] if a singleton with the given [param name] exists in the global scope. See also [method get_singleton].
		[codeblocks]
		[gdscript]
		print(Engine.has_singleton("OS"))          # Prints true
		print(Engine.has_singleton("Engine"))      # Prints true
		print(Engine.has_singleton("AudioServer")) # Prints true
		print(Engine.has_singleton("Unknown"))     # Prints false
		[/gdscript]
		[csharp]
		GD.Print(Engine.HasSingleton("OS"));          // Prints True
		GD.Print(Engine.HasSingleton("Engine"));      // Prints True
		GD.Print(Engine.HasSingleton("AudioServer")); // Prints True
		GD.Print(Engine.HasSingleton("Unknown"));     // Prints False
		[/csharp]
		[/codeblocks]
		[b]Note:[/b] Global singletons are not the same as autoloaded nodes, which are configurable in the project settings.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("has_singleton")
	public static function has_singleton(name:godot.StringName):Bool;
	/**
		Returns the global singleton with the given [param name], or [code]null[/code] if it does not exist. Often used for plugins. See also [method has_singleton] and [method get_singleton_list].
		[b]Note:[/b] Global singletons are not the same as autoloaded nodes, which are configurable in the project settings.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1371597918)
	@:hash_compatibility(null)
	@:nativeName("get_singleton")
	public static function get_singleton(name:godot.StringName):godot.Object;
	/**
		Registers the given [Object] [param instance] as a singleton, available globally under [param name]. Useful for plugins.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(965313290)
	@:hash_compatibility(null)
	@:nativeName("register_singleton")
	@:argMeta(1, ":meta"("required"))
	public static function register_singleton(name:godot.StringName, @:meta("required") instance:godot.Object):Void;
	/**
		Removes the singleton registered under [param name]. The singleton object is [i]not[/i] freed. Only works with user-defined singletons registered with [method register_singleton].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("unregister_singleton")
	public static function unregister_singleton(name:godot.StringName):Void;
	/**
		Returns a list of names of all available global singletons. See also [method get_singleton].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_singleton_list")
	public static function get_singleton_list():godot.PackedStringArray;
	/**
		Registers a [ScriptLanguage] instance to be available with [code]ScriptServer[/code].
		Returns:
		- [constant OK] on success;
		- [constant ERR_UNAVAILABLE] if [code]ScriptServer[/code] has reached the limit and cannot register any new language;
		- [constant ERR_ALREADY_EXISTS] if [code]ScriptServer[/code] already contains a language with similar extension/name/type.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1850254898)
	@:hash_compatibility(null)
	@:nativeName("register_script_language")
	@:argMeta(0, ":meta"("required"))
	public static function register_script_language(@:meta("required") language:godot.ScriptLanguage):godot.Error;
	/**
		Unregisters the [ScriptLanguage] instance from [code]ScriptServer[/code].
		Returns:
		- [constant OK] on success;
		- [constant ERR_DOES_NOT_EXIST] if the language is not registered in [code]ScriptServer[/code].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1850254898)
	@:hash_compatibility(null)
	@:nativeName("unregister_script_language")
	@:argMeta(0, ":meta"("required"))
	public static function unregister_script_language(@:meta("required") language:godot.ScriptLanguage):godot.Error;
	/**
		Returns the number of available script languages. Use with [method get_script_language].
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_script_language_count")
	public static function get_script_language_count():Int;
	/**
		Returns an instance of a [ScriptLanguage] with the given [param index].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2151255799.)
	@:hash_compatibility(null)
	@:nativeName("get_script_language")
	@:argMeta(0, ":meta"("int32"))
	public static function get_script_language(@:meta("int32") index:Int):godot.ScriptLanguage;
	/**
		Captures and returns backtraces from all registered script languages.
		By default, the returned [ScriptBacktrace] will only contain stack frames in editor builds and debug builds. To enable them for release builds as well, you need to enable [member ProjectSettings.debug/settings/gdscript/always_track_call_stacks].
		If [param include_variables] is [code]true[/code], the backtrace will also include the names and values of any global variables (e.g. autoload singletons) at the point of the capture, as well as local variables and class member variables at each stack frame. This will however will only be respected when running the game with a debugger attached, like when running the game from the editor. To enable it for export builds as well, you need to enable [member ProjectSettings.debug/settings/gdscript/always_track_local_variables].
		[b]Warning:[/b] When [param include_variables] is [code]true[/code], any captured variables can potentially (e.g. with GDScript backtraces) be their actual values, including any object references. This means that storing such a [ScriptBacktrace] will prevent those objects from being deallocated, so it's generally recommended not to do so.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(873284517)
	@:hash_compatibility(null)
	@:nativeName("capture_script_backtraces")
	@:argMeta(0, ":default_value"("false"))
	#if gdscript @:argMeta(0, ":noNullPad"("false")) #end
	public static function capture_script_backtraces(@:default_value("false") #if gdscript @:noNullPad("false") #end include_variables:Bool = false):Array<godot.ScriptBacktrace>;
	/**
		Returns [code]true[/code] if the script is currently running inside the editor, otherwise returns [code]false[/code]. This is useful for [code]@tool[/code] scripts to conditionally draw editor helpers, or prevent accidentally running "game" code that would affect the scene state while in the editor:
		[codeblocks]
		[gdscript]
		if Engine.is_editor_hint():
			draw_gizmos()
		else:
			simulate_physics()
		[/gdscript]
		[csharp]
		if (Engine.IsEditorHint())
			DrawGizmos();
		else
			SimulatePhysics();
		[/csharp]
		[/codeblocks]
		See [url=$DOCS_URL/tutorials/plugins/running_code_in_the_editor.html]Running code in the editor[/url] in the documentation for more information.
		[b]Note:[/b] To detect whether the script is running on an editor [i]build[/i] (such as when pressing [kbd]F5[/kbd]), use [method OS.has_feature] with the [code]"editor"[/code] argument instead. [code]OS.has_feature("editor")[/code] evaluate to [code]true[/code] both when the script is running in the editor and when running the project from the editor, but returns [code]false[/code] when run from an exported project.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_editor_hint")
	public static function is_editor_hint():Bool;
	/**
		Returns [code]true[/code] if the engine is running embedded in the editor. This is useful to prevent attempting to update window mode or window flags that are not supported when running the project embedded in the editor.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_embedded_in_editor")
	public static function is_embedded_in_editor():Bool;
	/**
		Returns the path to the [MovieWriter]'s output file, or an empty string if the engine wasn't started in Movie Maker mode. The default path can be changed in [member ProjectSettings.editor/movie_writer/movie_file].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_write_movie_path")
	public static function get_write_movie_path():String;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_print_to_stdout")
	public static function set_print_to_stdout(enabled:Bool):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_printing_to_stdout")
	public static function get_print_to_stdout():Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_print_error_messages")
	public static function set_print_error_messages(enabled:Bool):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_printing_error_messages")
	public static function get_print_error_messages():Bool;
}