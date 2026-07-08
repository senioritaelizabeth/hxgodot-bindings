/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[MainLoop] is the abstract base class for a Godot project's game loop. It is inherited by [SceneTree], which is the default game loop implementation used in Godot projects, though it is also possible to write and use one's own [MainLoop] subclass instead of the scene tree.
	Upon the application start, a [MainLoop] implementation must be provided to the OS; otherwise, the application will exit. This happens automatically (and a [SceneTree] is created) unless a [MainLoop] [Script] is provided from the command line (with e.g. [code]godot -s my_loop.gd[/code]) or the [member ProjectSettings.application/run/main_loop_type] project setting is overwritten.
	Here is an example script implementing a simple [MainLoop]:
	[codeblocks]
	[gdscript]
	class_name CustomMainLoop
	extends MainLoop
	
	var time_elapsed = 0
	
	func _initialize():
		print("Initialized:")
		print("  Starting time: %s" % str(time_elapsed))
	
	func _process(delta):
		time_elapsed += delta
		# Return true to end the main loop.
		return Input.get_mouse_button_mask() != 0 || Input.is_key_pressed(KEY_ESCAPE)
	
	func _finalize():
		print("Finalized:")
		print("  End time: %s" % str(time_elapsed))
	[/gdscript]
	[csharp]
	using Godot;
	
	[GlobalClass]
	public partial class CustomMainLoop : MainLoop
	{
		private double _timeElapsed = 0;
	
		public override void _Initialize()
		{
			GD.Print("Initialized:");
			GD.Print($"  Starting Time: {_timeElapsed}");
		}
	
		public override bool _Process(double delta)
		{
			_timeElapsed += delta;
			// Return true to end the main loop.
			return Input.GetMouseButtonMask() != 0 || Input.IsKeyPressed(Key.Escape);
		}
	
		private void _Finalize()
		{
			GD.Print("Finalized:");
			GD.Print($"  End Time: {_timeElapsed}");
		}
	}
	[/csharp]
	[/codeblocks]
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class MainLoop extends godot.Object {
	public function new();
	/**
		Notification received from the OS when the application is exceeding its allocated memory.
		Specific to the iOS platform.
	**/
	public static var NOTIFICATION_OS_MEMORY_WARNING : Int;
	/**
		Notification received when translations may have changed. Can be triggered by the user changing the locale. Can be used to respond to language changes, for example to change the UI strings on the fly. Useful when working with the built-in translation support, like [method Object.tr].
	**/
	public static var NOTIFICATION_TRANSLATION_CHANGED : Int;
	/**
		Notification received from the OS when a request for "About" information is sent.
		Specific to the macOS platform.
	**/
	public static var NOTIFICATION_WM_ABOUT : Int;
	/**
		Notification received from Godot's crash handler when the engine is about to crash.
		Implemented on desktop platforms if the crash handler is enabled.
	**/
	public static var NOTIFICATION_CRASH : Int;
	/**
		Notification received from the OS when an update of the Input Method Engine occurs (e.g. change of IME cursor position or composition string).
		Implemented on desktop and web platforms.
	**/
	public static var NOTIFICATION_OS_IME_UPDATE : Int;
	/**
		Notification received from the OS when the application is resumed.
		Specific to the Android and iOS platforms.
	**/
	public static var NOTIFICATION_APPLICATION_RESUMED : Int;
	/**
		Notification received from the OS when the application is paused.
		Specific to the Android and iOS platforms.
		[b]Note:[/b] On iOS, you only have approximately 5 seconds to finish a task started by this signal. If you go over this allotment, iOS will kill the app instead of pausing it.
	**/
	public static var NOTIFICATION_APPLICATION_PAUSED : Int;
	/**
		Notification received from the OS when the application is focused, i.e. when changing the focus from the OS desktop or a thirdparty application to any open window of the Godot instance.
		Implemented on desktop and mobile platforms.
	**/
	public static var NOTIFICATION_APPLICATION_FOCUS_IN : Int;
	/**
		Notification received from the OS when the application is defocused, i.e. when changing the focus from any open window of the Godot instance to the OS desktop or a thirdparty application.
		Implemented on desktop and mobile platforms.
	**/
	public static var NOTIFICATION_APPLICATION_FOCUS_OUT : Int;
	/**
		Notification received when text server is changed.
	**/
	public static var NOTIFICATION_TEXT_SERVER_CHANGED : Int;
	/**
		Notification received when the application enters picture-in-picture mode.
	**/
	public static var NOTIFICATION_APPLICATION_PIP_MODE_ENTERED : Int;
	/**
		Notification received when the application exits picture-in-picture mode.
	**/
	public static var NOTIFICATION_APPLICATION_PIP_MODE_EXITED : Int;
	/**
		Called once during initialization.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_initialize")
	public function _initialize():Void;
	/**
		Called each physics tick. [param delta] is the logical time between physics ticks in seconds and is equal to [member Engine.time_scale] / [member Engine.physics_ticks_per_second]. Equivalent to [method Node._physics_process].
		If implemented, the method must return a boolean value. [code]true[/code] ends the main loop, while [code]false[/code] lets it proceed to the next step.
		[b]Note:[/b] [method _physics_process] may be called up to [member Engine.max_physics_steps_per_frame] times per (idle) frame. This step limit may be reached when the engine is suffering performance issues.
		[b]Note:[/b] Accumulated [param delta] may diverge from real world seconds.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(330693286)
	@:hash_compatibility(null)
	@:nativeName("_physics_process")
	@:argMeta(0, ":meta"("double"))
	public function _physics_process(@:meta("double") delta:Float):Bool;
	/**
		Called on each idle frame, prior to rendering, and after physics ticks have been processed. [param delta] is the time between frames in seconds. Equivalent to [method Node._process].
		If implemented, the method must return a boolean value. [code]true[/code] ends the main loop, while [code]false[/code] lets it proceed to the next frame.
		[b]Note:[/b] When the engine is struggling and the frame rate is lowered, [param delta] will increase. When [param delta] is increased, it's capped at a maximum of [member Engine.time_scale] * [member Engine.max_physics_steps_per_frame] / [member Engine.physics_ticks_per_second]. As a result, accumulated [param delta] may not represent real world time.
		[b]Note:[/b] When [code]--fixed-fps[/code] is enabled or the engine is running in Movie Maker mode (see [MovieWriter]), process [param delta] will always be the same for every frame, regardless of how much time the frame took to render.
		[b]Note:[/b] Frame delta may be post-processed by [member OS.delta_smoothing] if this is enabled for the project.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(330693286)
	@:hash_compatibility(null)
	@:nativeName("_process")
	@:argMeta(0, ":meta"("double"))
	public function _process(@:meta("double") delta:Float):Bool;
	/**
		Called before the program exits.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_finalize")
	public function _finalize():Void;
	/**
		Signal arguments: (permission: String, granted: bool)
		
		Emitted when a user responds to a permission request.
	**/
	@:signal
	@:nativeName("on_request_permissions_result")
	@:signal_arg(0, "permission", "String")
	@:signal_arg(1, "granted", "bool")
	public var on_request_permissions_result : godot.Signal;
}