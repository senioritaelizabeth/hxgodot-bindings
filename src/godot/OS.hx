/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The [OS] class wraps the most common functionalities for communicating with the host operating system, such as the video driver, delays, environment variables, execution of binaries, command line, etc.
	[b]Note:[/b] In Godot 4, [OS] functions related to window management, clipboard, and TTS were moved to the [DisplayServer] singleton (and the [Window] class). Functions related to time were removed and are only available in the [Time] class.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class OS extends godot.Object {
#if use_properties
	/**
		If [code]true[/code], the engine optimizes for low processor usage by only refreshing the screen if needed. Can improve battery consumption on mobile.
		[b]Note:[/b] On start-up, this is the same as [member ProjectSettings.application/run/low_processor_mode].
	**/
	@:index(null)
	@:getter("is_in_low_processor_usage_mode")
	@:setter("set_low_processor_usage_mode")
	public static var low_processor_usage_mode(get, set) : Bool;
#else

	/**
		If [code]true[/code], the engine optimizes for low processor usage by only refreshing the screen if needed. Can improve battery consumption on mobile.
		[b]Note:[/b] On start-up, this is the same as [member ProjectSettings.application/run/low_processor_mode].
	**/
	@:index(null)
	@:getter("is_in_low_processor_usage_mode")
	@:setter("set_low_processor_usage_mode")
	public static var low_processor_usage_mode : Bool;
#end
#if use_properties
	/**
		The amount of sleeping between frames when the low-processor usage mode is enabled, in microseconds. Higher values will result in lower CPU usage. See also [member low_processor_usage_mode].
		[b]Note:[/b] On start-up, this is the same as [member ProjectSettings.application/run/low_processor_mode_sleep_usec].
	**/
	@:index(null)
	@:getter("get_low_processor_usage_mode_sleep_usec")
	@:setter("set_low_processor_usage_mode_sleep_usec")
	public static var low_processor_usage_mode_sleep_usec(get, set) : Int;
#else

	/**
		The amount of sleeping between frames when the low-processor usage mode is enabled, in microseconds. Higher values will result in lower CPU usage. See also [member low_processor_usage_mode].
		[b]Note:[/b] On start-up, this is the same as [member ProjectSettings.application/run/low_processor_mode_sleep_usec].
	**/
	@:index(null)
	@:getter("get_low_processor_usage_mode_sleep_usec")
	@:setter("set_low_processor_usage_mode_sleep_usec")
	public static var low_processor_usage_mode_sleep_usec : Int;
#end
#if use_properties
	/**
		If [code]true[/code], the engine filters the time delta measured between each frame, and attempts to compensate for random variation. This only works on systems where V-Sync is active.
		[b]Note:[/b] On start-up, this is the same as [member ProjectSettings.application/run/delta_smoothing].
	**/
	@:index(null)
	@:getter("is_delta_smoothing_enabled")
	@:setter("set_delta_smoothing")
	public static var delta_smoothing(get, set) : Bool;
#else

	/**
		If [code]true[/code], the engine filters the time delta measured between each frame, and attempts to compensate for random variation. This only works on systems where V-Sync is active.
		[b]Note:[/b] On start-up, this is the same as [member ProjectSettings.application/run/delta_smoothing].
	**/
	@:index(null)
	@:getter("is_delta_smoothing_enabled")
	@:setter("set_delta_smoothing")
	public static var delta_smoothing : Bool;
#end
	/**
		Generates a [PackedByteArray] of cryptographically secure random bytes with given [param size].
		[b]Note:[/b] Generating large quantities of bytes using this method can result in locking and entropy of lower quality on most platforms. Using [method Crypto.generate_random_bytes] is preferred in most cases.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(47165747)
	@:hash_compatibility(null)
	@:nativeName("get_entropy")
	@:argMeta(0, ":meta"("int32"))
	public static function get_entropy(@:meta("int32") size:Int):godot.PackedByteArray;
	/**
		Returns the list of certification authorities trusted by the operating system as a string of concatenated certificates in PEM format.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2841200299.)
	@:hash_compatibility(null)
	@:nativeName("get_system_ca_certificates")
	public static function get_system_ca_certificates():String;
	/**
		Returns an array of connected MIDI device names, if they exist. Returns an empty array if the system MIDI driver has not previously been initialized with [method open_midi_inputs]. See also [method close_midi_inputs].
		[b]Note:[/b] This method is implemented on Linux, macOS, Windows, and Web.
		[b]Note:[/b] On the Web platform, Web MIDI needs to be supported by the browser. [url=https://caniuse.com/midi]For the time being[/url], it is currently supported by all major browsers, except Safari.
		[b]Note:[/b] On the Web platform, using MIDI input requires a browser permission to be granted first. This permission request is performed when calling [method open_midi_inputs]. The browser will refrain from processing MIDI input until the user accepts the permission request.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2981934095.)
	@:hash_compatibility(null)
	@:nativeName("get_connected_midi_inputs")
	public static function get_connected_midi_inputs():godot.PackedStringArray;
	/**
		Initializes the singleton for the system MIDI driver, allowing Godot to receive [InputEventMIDI]. See also [method get_connected_midi_inputs] and [method close_midi_inputs].
		[b]Note:[/b] This method is implemented on Linux, macOS, Windows, and Web.
		[b]Note:[/b] On the Web platform, Web MIDI needs to be supported by the browser. [url=https://caniuse.com/midi]For the time being[/url], it is currently supported by all major browsers, except Safari.
		[b]Note:[/b] On the Web platform, using MIDI input requires a browser permission to be granted first. This permission request is performed when calling [method open_midi_inputs]. The browser will refrain from processing MIDI input until the user accepts the permission request.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("open_midi_inputs")
	public static function open_midi_inputs():Void;
	/**
		Shuts down the system MIDI driver. Godot will no longer receive [InputEventMIDI]. See also [method open_midi_inputs] and [method get_connected_midi_inputs].
		[b]Note:[/b] This method is implemented on Linux, macOS, Windows, and Web.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("close_midi_inputs")
	public static function close_midi_inputs():Void;
	/**
		Displays a modal dialog box using the host platform's implementation. The engine execution is blocked until the dialog is closed.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1783970740)
	@:hash_compatibility([233059325])
	@:nativeName("alert")
	@:argMeta(1, ":default_value"("\"Alert!\""))
	#if gdscript @:argMeta(1, ":noNullPad"("\"Alert!\"")) #end
	public static function alert(text:String, @:default_value("\"Alert!\"") #if gdscript @:noNullPad("\"Alert!\"") #end title:String = "\"Alert!\""):Void;
	/**
		Crashes the engine (or the editor if called within a [code]@tool[/code] script). See also [method kill].
		[b]Note:[/b] This method should [i]only[/i] be used for testing the system's crash handler, not for any other purpose. For general error reporting, use (in order of preference) [method @GDScript.assert], [method @GlobalScope.push_error], or [method alert].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("crash")
	public static function crash(message:String):Void;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_low_processor_usage_mode")
	public static function set_low_processor_usage_mode(enable:Bool):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_in_low_processor_usage_mode")
	public static function get_low_processor_usage_mode():Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_low_processor_usage_mode_sleep_usec")
	@:argMeta(0, ":meta"("int32"))
	public static function set_low_processor_usage_mode_sleep_usec(@:meta("int32") usec:Int):Void;
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_low_processor_usage_mode_sleep_usec")
	public static function get_low_processor_usage_mode_sleep_usec():Int;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_delta_smoothing")
	public static function set_delta_smoothing(delta_smoothing_enabled:Bool):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_delta_smoothing_enabled")
	public static function get_delta_smoothing():Bool;
	/**
		Returns the number of [i]logical[/i] CPU cores available on the host machine. On CPUs with HyperThreading enabled, this number will be greater than the number of [i]physical[/i] CPU cores.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_processor_count")
	public static function get_processor_count():Int;
	/**
		Returns the full name of the CPU model on the host machine (e.g. [code]"Intel(R) Core(TM) i7-6700K CPU @ 4.00GHz"[/code]).
		[b]Note:[/b] This method is only implemented on Windows, macOS, Linux and iOS. On Android and Web, [method get_processor_name] returns an empty string.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_processor_name")
	public static function get_processor_name():String;
	/**
		Returns the list of font family names available.
		[b]Note:[/b] This method is implemented on Android, iOS, Linux, macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_system_fonts")
	public static function get_system_fonts():godot.PackedStringArray;
	/**
		Returns the path to the system font file with [param font_name] and style. Returns an empty string if no matching fonts found.
		The following aliases can be used to request default fonts: "sans-serif", "serif", "monospace", "cursive", and "fantasy".
		[b]Note:[/b] Returned font might have different style if the requested style is not available.
		[b]Note:[/b] This method is implemented on Android, iOS, Linux, macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(626580860)
	@:hash_compatibility([2262142305.])
	@:nativeName("get_system_font_path")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("400"))
	#if gdscript @:argMeta(1, ":noNullPad"("400")) #end
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(2, ":default_value"("100"))
	#if gdscript @:argMeta(2, ":noNullPad"("100")) #end
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	public static function get_system_font_path(font_name:String, @:meta("int32") @:default_value("400") #if gdscript @:noNullPad("400") #end weight:Int = 400, @:meta("int32") @:default_value("100") #if gdscript @:noNullPad("100") #end stretch:Int = 100, @:default_value("false") #if gdscript @:noNullPad("false") #end italic:Bool = false):String;
	/**
		Returns an array of the system substitute font file paths, which are similar to the font with [param font_name] and style for the specified text, locale, and script. Returns an empty array if no matching fonts found.
		The following aliases can be used to request default fonts: "sans-serif", "serif", "monospace", "cursive", and "fantasy".
		[b]Note:[/b] Depending on OS, it's not guaranteed that any of the returned fonts will be suitable for rendering specified text. Fonts should be loaded and checked in the order they are returned, and the first suitable one used.
		[b]Note:[/b] Returned fonts might have different style if the requested style is not available or belong to a different font family.
		[b]Note:[/b] This method is implemented on Android, iOS, Linux, macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(197317981)
	@:hash_compatibility([3824042574.])
	@:nativeName("get_system_font_path_for_text")
	@:argMeta(2, ":default_value"("\"\""))
	#if gdscript @:argMeta(2, ":noNullPad"("\"\"")) #end
	@:argMeta(3, ":default_value"("\"\""))
	#if gdscript @:argMeta(3, ":noNullPad"("\"\"")) #end
	@:argMeta(4, ":meta"("int32"))
	@:argMeta(4, ":default_value"("400"))
	#if gdscript @:argMeta(4, ":noNullPad"("400")) #end
	@:argMeta(5, ":meta"("int32"))
	@:argMeta(5, ":default_value"("100"))
	#if gdscript @:argMeta(5, ":noNullPad"("100")) #end
	@:argMeta(6, ":default_value"("false"))
	#if gdscript @:argMeta(6, ":noNullPad"("false")) #end
	public static function get_system_font_path_for_text(font_name:String, text:String, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end locale:String = "\"\"", @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end script:String = "\"\"", @:meta("int32") @:default_value("400") #if gdscript @:noNullPad("400") #end weight:Int = 400, @:meta("int32") @:default_value("100") #if gdscript @:noNullPad("100") #end stretch:Int = 100, @:default_value("false") #if gdscript @:noNullPad("false") #end italic:Bool = false):godot.PackedStringArray;
	/**
		Returns the file path to the current engine executable.
		[b]Note:[/b] On macOS, if you want to launch another instance of Godot, always use [method create_instance] instead of relying on the executable path.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_executable_path")
	public static function get_executable_path():String;
	/**
		Reads a user input as a UTF-8 encoded string from the standard input. This operation can be [i]blocking[/i], which causes the window to freeze if [method read_string_from_stdin] is called on the main thread.
		- If standard input is console, this method will block until the program receives a line break in standard input (usually by the user pressing [kbd]Enter[/kbd]).
		- If standard input is pipe, this method will block until a specific amount of data is read or pipe is closed.
		- If standard input is a file, this method will read a specific amount of data (or less if end-of-file is reached) and return immediately.
		[b]Note:[/b] This method automatically replaces [code]\r\n[/code] line breaks with [code]\n[/code] and removes them from the end of the string. Use [method read_buffer_from_stdin] to read the unprocessed data.
		[b]Note:[/b] This method is implemented on Linux, macOS, and Windows.
		[b]Note:[/b] On exported Windows builds, run the console wrapper executable to access the terminal. If standard input is console, calling this method without console wrapped will freeze permanently. If standard input is pipe or file, it can be used without console wrapper. If you need a single executable with full console support, use a custom build compiled with the [code]windows_subsystem=console[/code] flag.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(723587915)
	@:hash_compatibility([990163283, 2841200299.])
	@:nativeName("read_string_from_stdin")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(0, ":default_value"("1024"))
	#if gdscript @:argMeta(0, ":noNullPad"("1024")) #end
	public static function read_string_from_stdin(@:meta("int64") @:default_value("1024") #if gdscript @:noNullPad("1024") #end buffer_size:Int = 1024):String;
	/**
		Reads a user input as raw data from the standard input. This operation can be [i]blocking[/i], which causes the window to freeze if [method read_buffer_from_stdin] is called on the main thread.
		- If standard input is console, this method will block until the program receives a line break in standard input (usually by the user pressing [kbd]Enter[/kbd]).
		- If standard input is pipe, this method will block until a specific amount of data is read or pipe is closed.
		- If standard input is a file, this method will read a specific amount of data (or less if end-of-file is reached) and return immediately.
		[b]Note:[/b] This method is implemented on Linux, macOS, and Windows.
		[b]Note:[/b] On exported Windows builds, run the console wrapper executable to access the terminal. If standard input is console, calling this method without console wrapped will freeze permanently. If standard input is pipe or file, it can be used without console wrapper. If you need a single executable with full console support, use a custom build compiled with the [code]windows_subsystem=console[/code] flag.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3249455752.)
	@:hash_compatibility([47165747])
	@:nativeName("read_buffer_from_stdin")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(0, ":default_value"("1024"))
	#if gdscript @:argMeta(0, ":noNullPad"("1024")) #end
	public static function read_buffer_from_stdin(@:meta("int64") @:default_value("1024") #if gdscript @:noNullPad("1024") #end buffer_size:Int = 1024):godot.PackedByteArray;
	/**
		Returns the type of the standard input device.
		[b]Note:[/b] This method is implemented on Linux, macOS, and Windows.
		[b]Note:[/b] On exported Windows builds, run the console wrapper executable to access the standard input. If you need a single executable with full console support, use a custom build compiled with the [code]windows_subsystem=console[/code] flag.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1704816237)
	@:hash_compatibility(null)
	@:nativeName("get_stdin_type")
	public static function get_stdin_type():godot.OS_StdHandleType;
	/**
		Returns the type of the standard output device.
		[b]Note:[/b] This method is implemented on Linux, macOS, and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1704816237)
	@:hash_compatibility(null)
	@:nativeName("get_stdout_type")
	public static function get_stdout_type():godot.OS_StdHandleType;
	/**
		Returns the type of the standard error device.
		[b]Note:[/b] This method is implemented on Linux, macOS, and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1704816237)
	@:hash_compatibility(null)
	@:nativeName("get_stderr_type")
	public static function get_stderr_type():godot.OS_StdHandleType;
	/**
		Executes the given process in a [i]blocking[/i] way. The file specified in [param path] must exist and be executable. The system path resolution will be used. The [param arguments] are used in the given order, separated by spaces, and wrapped in quotes.
		If an [param output] array is provided, the complete shell output of the process is appended to [param output] as a single [String] element. If [param read_stderr] is [code]true[/code], the output to the standard error stream is also appended to the array.
		On Windows, if [param open_console] is [code]true[/code] and the process is a console app, a new terminal window is opened.
		This method returns the exit code of the command, or [code]-1[/code] if the process fails to execute.
		[b]Note:[/b] The main thread will be blocked until the executed command terminates. Use [Thread] to create a separate thread that will not block the main thread, or use [method create_process] to create a completely independent process.
		For example, to retrieve a list of the working directory's contents:
		[codeblocks]
		[gdscript]
		var output = []
		var exit_code = OS.execute("ls", ["-l", "/tmp"], output)
		[/gdscript]
		[csharp]
		Godot.Collections.Array output = [];
		int exitCode = OS.Execute("ls", ["-l", "/tmp"], output);
		[/csharp]
		[/codeblocks]
		If you wish to access a shell built-in or execute a composite command, a platform-specific shell can be invoked. For example:
		[codeblocks]
		[gdscript]
		var output = []
		OS.execute("CMD.exe", ["/C", "cd %TEMP% && dir"], output)
		[/gdscript]
		[csharp]
		Godot.Collections.Array output = [];
		OS.Execute("CMD.exe", ["/C", "cd %TEMP% && dir"], output);
		[/csharp]
		[/codeblocks]
		[b]Note:[/b] This method is implemented on Android, Linux, macOS, and Windows.
		[b]Note:[/b] To execute a Windows command interpreter built-in command, specify [code]cmd.exe[/code] in [param path], [code]/c[/code] as the first argument, and the desired command as the second argument.
		[b]Note:[/b] To execute a PowerShell built-in command, specify [code]powershell.exe[/code] in [param path], [code]-Command[/code] as the first argument, and the desired command as the second argument.
		[b]Note:[/b] To execute a Unix shell built-in command, specify shell executable name in [param path], [code]-c[/code] as the first argument, and the desired command as the second argument.
		[b]Note:[/b] On macOS, sandboxed applications are limited to run only embedded helper executables, specified during export.
		[b]Note:[/b] On Android, system commands such as [code]dumpsys[/code] can only be run on a rooted device.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1488299882)
	@:hash_compatibility([2881709059.])
	@:nativeName("execute")
	@:argMeta(2, ":default_value"("[]"))
	#if gdscript @:argMeta(2, ":noNullPad"("[]")) #end
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	@:argMeta(4, ":default_value"("false"))
	#if gdscript @:argMeta(4, ":noNullPad"("false")) #end
	public static function execute(path:String, arguments:godot.PackedStringArray, @:default_value("[]") #if gdscript @:noNullPad("[]") #end ?output:GodotArray, @:default_value("false") #if gdscript @:noNullPad("false") #end read_stderr:Bool = false, @:default_value("false") #if gdscript @:noNullPad("false") #end open_console:Bool = false):Int;
	/**
		Creates a new process that runs independently of Godot with redirected IO. It will not terminate when Godot terminates. The path specified in [param path] must exist and be an executable file or macOS [code].app[/code] bundle. The path is resolved based on the current platform. The [param arguments] are used in the given order and separated by a space.
		If [param blocking] is [code]false[/code], created pipes work in non-blocking mode, i.e. read and write operations will return immediately. Use [method FileAccess.get_error] to check if the last read/write operation was successful.
		If the process cannot be created, this method returns an empty [Dictionary]. Otherwise, this method returns a [Dictionary] with the following keys:
		- [code]"stdio"[/code] - [FileAccess] to access the process stdin and stdout pipes (read/write).
		- [code]"stderr"[/code] - [FileAccess] to access the process stderr pipe (read only).
		- [code]"pid"[/code] - Process ID as an [int], which you can use to monitor the process (and potentially terminate it with [method kill]).
		[b]Note:[/b] This method is implemented on Android, Linux, macOS, and Windows.
		[b]Note:[/b] To execute a Windows command interpreter built-in command, specify [code]cmd.exe[/code] in [param path], [code]/c[/code] as the first argument, and the desired command as the second argument.
		[b]Note:[/b] To execute a PowerShell built-in command, specify [code]powershell.exe[/code] in [param path], [code]-Command[/code] as the first argument, and the desired command as the second argument.
		[b]Note:[/b] To execute a Unix shell built-in command, specify shell executable name in [param path], [code]-c[/code] as the first argument, and the desired command as the second argument.
		[b]Note:[/b] On macOS, sandboxed applications are limited to run only embedded helper executables, specified during export or system .app bundle, system .app bundles will ignore arguments.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2851312030.)
	@:hash_compatibility([3845631403.])
	@:nativeName("execute_with_pipe")
	@:argMeta(2, ":default_value"("true"))
	#if gdscript @:argMeta(2, ":noNullPad"("true")) #end
	public static function execute_with_pipe(path:String, arguments:godot.PackedStringArray, @:default_value("true") #if gdscript @:noNullPad("true") #end blocking:Bool = true):godot.Dictionary;
	/**
		Creates a new process that runs independently of Godot. It will not terminate when Godot terminates. The path specified in [param path] must exist and be an executable file or macOS [code].app[/code] bundle. The path is resolved based on the current platform. The [param arguments] are used in the given order and separated by a space.
		On Windows, if [param open_console] is [code]true[/code] and the process is a console app, a new terminal window will be opened.
		If the process is successfully created, this method returns its process ID, which you can use to monitor the process (and potentially terminate it with [method kill]). Otherwise, this method returns [code]-1[/code].
		[b]Example:[/b] Run another instance of the project:
		[codeblocks]
		[gdscript]
		var pid = OS.create_process(OS.get_executable_path(), [])
		[/gdscript]
		[csharp]
		var pid = OS.CreateProcess(OS.GetExecutablePath(), []);
		[/csharp]
		[/codeblocks]
		See [method execute] if you wish to run an external command and retrieve the results.
		[b]Note:[/b] This method is implemented on Android, Linux, macOS, and Windows.
		[b]Note:[/b] On macOS, sandboxed applications are limited to run only embedded helper executables, specified during export or system .app bundle, system .app bundles will ignore arguments.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2903767230.)
	@:hash_compatibility(null)
	@:nativeName("create_process")
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public static function create_process(path:String, arguments:godot.PackedStringArray, @:default_value("false") #if gdscript @:noNullPad("false") #end open_console:Bool = false):Int;
	/**
		Creates a new instance of Godot that runs independently. The [param arguments] are used in the given order and separated by a space.
		If the process is successfully created, this method returns the new process' ID, which you can use to monitor the process (and potentially terminate it with [method kill]). If the process cannot be created, this method returns [code]-1[/code].
		See [method create_process] if you wish to run a different process.
		[b]Note:[/b] This method is implemented on Android, Linux, macOS and Windows.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1080601263)
	@:hash_compatibility(null)
	@:nativeName("create_instance")
	public static function create_instance(arguments:godot.PackedStringArray):Int;
	/**
		Opens one or more files/directories with the specified application. The [param program_path] specifies the path to the application to use for opening the files, and [param paths] contains an array of file/directory paths to open.
		[b]Note:[/b] This method is mostly only relevant for macOS, where opening files using [method create_process] might fail. On other platforms, this falls back to using [method create_process].
		[b]Note:[/b] On macOS, [param program_path] should ideally be the path to a [code].app[/code] bundle.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2848259907.)
	@:hash_compatibility(null)
	@:nativeName("open_with_program")
	public static function open_with_program(program_path:String, paths:godot.PackedStringArray):godot.Error;
	/**
		Kill (terminate) the process identified by the given process ID ([param pid]), such as the ID returned by [method execute] in non-blocking mode. See also [method crash].
		[b]Note:[/b] This method can also be used to kill processes that were not spawned by the engine.
		[b]Note:[/b] This method is implemented on Android, iOS, Linux, macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844576869)
	@:hash_compatibility(null)
	@:nativeName("kill")
	@:argMeta(0, ":meta"("int32"))
	public static function kill(@:meta("int32") pid:Int):godot.Error;
	/**
		Requests the OS to open a resource identified by [param uri] with the most appropriate program. For example:
		- [code]OS.shell_open("C:\\Users\\name\\Downloads")[/code] on Windows opens the file explorer at the user's Downloads folder.
		- [code]OS.shell_open("C:/Users/name/Downloads")[/code] also works on Windows and opens the file explorer at the user's Downloads folder.
		- [code]OS.shell_open("https://godotengine.org")[/code] opens the default web browser on the official Godot website.
		- [code]OS.shell_open("mailto:example@example.com")[/code] opens the default email client with the "To" field set to [code]example@example.com[/code]. See [url=https://datatracker.ietf.org/doc/html/rfc2368]RFC 2368 - The mailto URL scheme[/url] for a list of fields that can be added.
		Use [method ProjectSettings.globalize_path] to convert a [code]res://[/code] or [code]user://[/code] project path into a system path for use with this method.
		[b]Note:[/b] Use [method String.uri_encode] to encode characters within URLs in a URL-safe, portable way. This is especially required for line breaks. Otherwise, [method shell_open] may not work correctly in a project exported to the Web platform.
		[b]Note:[/b] This method is implemented on Android, iOS, Web, Linux, macOS and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(166001499)
	@:hash_compatibility(null)
	@:nativeName("shell_open")
	public static function shell_open(uri:String):godot.Error;
	/**
		Requests the OS to open the file manager, navigate to the given [param file_or_dir_path] and select the target file or folder.
		If [param open_folder] is [code]true[/code] and [param file_or_dir_path] is a valid directory path, the OS will open the file manager and navigate to the target folder without selecting anything.
		Use [method ProjectSettings.globalize_path] to convert a [code]res://[/code] or [code]user://[/code] project path into a system path to use with this method.
		[b]Note:[/b] This method is currently only implemented on Windows and macOS. On other platforms, it will fallback to [method shell_open] with a directory path of [param file_or_dir_path] prefixed with [code]file://[/code].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3565188097.)
	@:hash_compatibility([885841341])
	@:nativeName("shell_show_in_file_manager")
	@:argMeta(1, ":default_value"("true"))
	#if gdscript @:argMeta(1, ":noNullPad"("true")) #end
	public static function shell_show_in_file_manager(file_or_dir_path:String, @:default_value("true") #if gdscript @:noNullPad("true") #end open_folder:Bool = true):godot.Error;
	/**
		Returns [code]true[/code] if the child process ID ([param pid]) is still running or [code]false[/code] if it has terminated. [param pid] must be a valid ID generated from [method create_process].
		[b]Note:[/b] This method is implemented on Android, iOS, Linux, macOS, and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_process_running")
	@:argMeta(0, ":meta"("int32"))
	public static function is_process_running(@:meta("int32") pid:Int):Bool;
	/**
		Returns the exit code of a spawned process once it has finished running (see [method is_process_running]).
		Returns [code]-1[/code] if the [param pid] is not a PID of a spawned child process, the process is still running, or the method is not implemented for the current platform.
		[b]Note:[/b] Returns [code]-1[/code] if the [param pid] is a macOS bundled app process.
		[b]Note:[/b] This method is implemented on Android, Linux, macOS and Windows.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_process_exit_code")
	@:argMeta(0, ":meta"("int32"))
	public static function get_process_exit_code(@:meta("int32") pid:Int):Int;
	/**
		Returns the number used by the host machine to uniquely identify this application.
		[b]Note:[/b] On Web, this method always returns [code]0[/code].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_process_id")
	public static function get_process_id():Int;
	/**
		Returns [code]true[/code] if the environment variable with the name [param variable] exists.
		[b]Note:[/b] Double-check the casing of [param variable]. Environment variable names are case-sensitive on all platforms except Windows.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3927539163.)
	@:hash_compatibility(null)
	@:nativeName("has_environment")
	public static function has_environment(variable:String):Bool;
	/**
		Returns the value of the given environment variable, or an empty string if [param variable] doesn't exist.
		[b]Note:[/b] Double-check the casing of [param variable]. Environment variable names are case-sensitive on all platforms except Windows.
		[b]Note:[/b] On macOS, applications do not have access to shell environment variables.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3135753539.)
	@:hash_compatibility(null)
	@:nativeName("get_environment")
	public static function get_environment(variable:String):String;
	/**
		Sets the value of the environment variable [param variable] to [param value]. The environment variable will be set for the Godot process and any process executed with [method execute] after running [method set_environment]. The environment variable will [i]not[/i] persist to processes run after the Godot process was terminated.
		[b]Note:[/b] Environment variable names are case-sensitive on all platforms except Windows. The [param variable] name cannot be empty or include the [code]=[/code] character. On Windows, there is a 32767 characters limit for the combined length of [param variable], [param value], and the [code]=[/code] and null terminator characters that will be registered in the environment block.
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3605043004.)
	@:hash_compatibility(null)
	@:nativeName("set_environment")
	public static function set_environment(variable:String, value:String):Void;
	/**
		Removes the given environment variable from the current environment, if it exists. The [param variable] name cannot be empty or include the [code]=[/code] character. The environment variable will be removed for the Godot process and any process executed with [method execute] after running [method unset_environment]. The removal of the environment variable will [i]not[/i] persist to processes run after the Godot process was terminated.
		[b]Note:[/b] Environment variable names are case-sensitive on all platforms except Windows.
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3089850668.)
	@:hash_compatibility(null)
	@:nativeName("unset_environment")
	public static function unset_environment(variable:String):Void;
	/**
		Returns the name of the host platform.
		- On Windows, this is [code]"Windows"[/code].
		- On macOS, this is [code]"macOS"[/code].
		- On Linux-based operating systems, this is [code]"Linux"[/code].
		- On BSD-based operating systems, this is [code]"FreeBSD"[/code], [code]"NetBSD"[/code], [code]"OpenBSD"[/code], or [code]"BSD"[/code] as a fallback.
		- On Android, this is [code]"Android"[/code].
		- On iOS, this is [code]"iOS"[/code].
		- On Web, this is [code]"Web"[/code].
		[b]Note:[/b] Custom builds of the engine may support additional platforms, such as consoles, possibly returning other names.
		[codeblocks]
		[gdscript]
		match OS.get_name():
			"Windows":
				print("Welcome to Windows!")
			"macOS":
				print("Welcome to macOS!")
			"Linux", "FreeBSD", "NetBSD", "OpenBSD", "BSD":
				print("Welcome to Linux/BSD!")
			"Android":
				print("Welcome to Android!")
			"iOS":
				print("Welcome to iOS!")
			"Web":
				print("Welcome to the Web!")
		[/gdscript]
		[csharp]
		switch (OS.GetName())
		{
			case "Windows":
				GD.Print("Welcome to Windows");
				break;
			case "macOS":
				GD.Print("Welcome to macOS!");
				break;
			case "Linux":
			case "FreeBSD":
			case "NetBSD":
			case "OpenBSD":
			case "BSD":
				GD.Print("Welcome to Linux/BSD!");
				break;
			case "Android":
				GD.Print("Welcome to Android!");
				break;
			case "iOS":
				GD.Print("Welcome to iOS!");
				break;
			case "Web":
				GD.Print("Welcome to the Web!");
				break;
		}
		[/csharp]
		[/codeblocks]
		[b]Note:[/b] On Web platforms, it is still possible to determine the host platform's OS with feature tags. See [method has_feature].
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
		Returns the name of the distribution for Linux and BSD platforms (e.g. "Ubuntu", "Manjaro", "OpenBSD", etc.).
		Returns the same value as [method get_name] for stock Android ROMs, but attempts to return the custom ROM name for popular Android derivatives such as "LineageOS".
		Returns the same value as [method get_name] for other platforms.
		[b]Note:[/b] This method is not supported on the Web platform. It returns an empty string.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_distribution_name")
	public static function get_distribution_name():String;
	/**
		Returns the exact production and build version of the operating system. This is different from the branded version used in marketing. This helps to distinguish between different releases of operating systems, including minor versions, and insider and custom builds.
		- For Windows, the major and minor version are returned, as well as the build number. For example, the returned string may look like [code]10.0.9926[/code] for a build of Windows 10.
		- For rolling distributions, such as Arch Linux, an empty string is returned.
		- For macOS and iOS, the major and minor version are returned, as well as the patch number.
		- For Android, the SDK version and the incremental build number are returned. If it's a custom ROM, it attempts to return its version instead.
		[b]Note:[/b] This method is not supported on the Web platform. It returns an empty string.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_version")
	public static function get_version():String;
	/**
		Returns the branded version used in marketing, followed by the build number (on Windows), the version number (on macOS), or the SDK version and incremental build number (on Android). Examples include [code]11 (build 22000)[/code], [code]Sequoia (15.0.0)[/code], and [code]15 (SDK 35 build abc528-11988f)[/code].
		This value can then be appended to [method get_name] to get a full, human-readable operating system name and version combination for the operating system. Windows feature updates such as 24H2 are not contained in the resulting string, but Windows Server is recognized as such (e.g. [code]2025 (build 26100)[/code] for Windows Server 2025).
		[b]Note:[/b] This method is only supported on Windows, macOS, and Android. On other operating systems, it returns the same value as [method get_version].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_version_alias")
	public static function get_version_alias():String;
	/**
		Returns the command-line arguments passed to the engine, excluding arguments processed by the engine, such as [code]--headless[/code] and [code]--fullscreen[/code].
		[codeblock]
		# Godot has been executed with the following command:
		# godot --headless --verbose --scene my_scene.tscn --custom
		OS.get_cmdline_args() # Returns ["--scene", "my_scene.tscn", "--custom"]
		[/codeblock]
		Command-line arguments can be written in any form, including both [code]--key value[/code] and [code]--key=value[/code] forms so they can be properly parsed, as long as custom command-line arguments do not conflict with engine arguments.
		You can also incorporate environment variables using the [method get_environment] method.
		You can set [member ProjectSettings.editor/run/main_run_args] to define command-line arguments to be passed by the editor when running the project.
		[b]Example:[/b] Parse command-line arguments into a [Dictionary] using the [code]--key=value[/code] form for arguments:
		[codeblocks]
		[gdscript]
		var arguments = {}
		for argument in OS.get_cmdline_args():
			if argument.contains("="):
				var key_value = argument.split("=")
				arguments[key_value[0].trim_prefix("--")] = key_value[1]
			else:
				# Options without an argument will be present in the dictionary,
				# with the value set to an empty string.
				arguments[argument.trim_prefix("--")] = ""
		[/gdscript]
		[csharp]
		var arguments = new Dictionary<string, string>();
		foreach (var argument in OS.GetCmdlineArgs())
		{
			if (argument.Contains('='))
			{
				string[] keyValue = argument.Split("=");
				arguments[keyValue[0].TrimPrefix("--")] = keyValue[1];
			}
			else
			{
				// Options without an argument will be present in the dictionary,
				// with the value set to an empty string.
				arguments[argument.TrimPrefix("--")] = "";
			}
		}
		[/csharp]
		[/codeblocks]
		[b]Note:[/b] Passing custom user arguments directly is not recommended, as the engine may discard or modify them. Instead, pass the standard UNIX double dash ([code]--[/code]) and then the custom arguments, which the engine will ignore by design. These can be read via [method get_cmdline_user_args].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2981934095.)
	@:hash_compatibility(null)
	@:nativeName("get_cmdline_args")
	public static function get_cmdline_args():godot.PackedStringArray;
	/**
		Returns the command-line user arguments passed to the engine. User arguments are ignored by the engine and reserved for the user. They are passed after the double dash [code]--[/code] argument. [code]++[/code] may be used when [code]--[/code] is intercepted by another program (such as [code]startx[/code]).
		[codeblock]
		# Godot has been executed with the following command:
		# godot --fullscreen --custom -- --level=2 --hardcore
		
		OS.get_cmdline_args()      # Returns ["--custom"]
		OS.get_cmdline_user_args() # Returns ["--level=2", "--hardcore"]
		[/codeblock]
		To get arguments passed before [code]--[/code] or [code]++[/code], use [method get_cmdline_args].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2981934095.)
	@:hash_compatibility(null)
	@:nativeName("get_cmdline_user_args")
	public static function get_cmdline_user_args():godot.PackedStringArray;
	/**
		Returns the video adapter driver name and version for the user's currently active graphics card, as a [PackedStringArray]. See also [method RenderingServer.get_video_adapter_api_version].
		The first element holds the driver name, such as [code]nvidia[/code], [code]amdgpu[/code], etc.
		The second element holds the driver version. For example, on the [code]nvidia[/code] driver on a Linux/BSD platform, the version is in the format [code]510.85.02[/code]. For Windows, the driver's format is [code]31.0.15.1659[/code].
		[b]Note:[/b] This method is only supported on Linux/BSD and Windows when not running in headless mode. On other platforms, it returns an empty array.
		[b]Note:[/b] This method will run slowly the first time it is called in a session; it can take several seconds depending on the operating system and hardware. It is blocking if called on the main thread, so it's recommended to call it on a separate thread using [Thread]. This allows the engine to keep running while the information is being retrieved. However, [method get_video_adapter_driver_info] is [i]not[/i] thread-safe, so it should not be called from multiple threads at the same time.
		[codeblocks]
		[gdscript]
		var thread = Thread.new()
		
		func _ready():
			thread.start(
				func():
					var driver_info = OS.get_video_adapter_driver_info()
					if not driver_info.is_empty():
						print("Driver: %s %s" % [driver_info[0], driver_info[1]])
					else:
						print("Driver: (unknown)")
			)
		
		func _exit_tree():
			thread.wait_to_finish()
		[/gdscript]
		[/codeblocks]
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_video_adapter_driver_info")
	public static function get_video_adapter_driver_info():godot.PackedStringArray;
	/**
		If [param restart] is [code]true[/code], restarts the project automatically when it is exited with [method SceneTree.quit] or [constant Node.NOTIFICATION_WM_CLOSE_REQUEST]. Command-line [param arguments] can be supplied. To restart the project with the same command line arguments as originally used to run the project, pass [method get_cmdline_args] as the value for [param arguments].
		This method can be used to apply setting changes that require a restart. See also [method is_restart_on_exit_set] and [method get_restart_on_exit_arguments].
		[b]Note:[/b] This method is only effective on desktop platforms, and only when the project isn't started from the editor. It will have no effect on mobile and Web platforms, or when the project is started from the editor.
		[b]Note:[/b] If the project process crashes or is [i]killed[/i] by the user (by sending [code]SIGKILL[/code] instead of the usual [code]SIGTERM[/code]), the project won't restart automatically.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3331453935.)
	@:hash_compatibility([611198603])
	@:nativeName("set_restart_on_exit")
	@:argMeta(1, ":default_value"("PackedStringArray()"))
	#if gdscript @:argMeta(1, ":noNullPad"("PackedStringArray()")) #end
	public static function set_restart_on_exit(restart:Bool, @:default_value("PackedStringArray()") #if gdscript @:noNullPad("PackedStringArray()") #end ?arguments:godot.PackedStringArray):Void;
	/**
		Returns [code]true[/code] if the project will automatically restart when it exits for any reason, [code]false[/code] otherwise. See also [method set_restart_on_exit] and [method get_restart_on_exit_arguments].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_restart_on_exit_set")
	public static function is_restart_on_exit_set():Bool;
	/**
		Returns the list of command line arguments that will be used when the project automatically restarts using [method set_restart_on_exit]. See also [method is_restart_on_exit_set].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_restart_on_exit_arguments")
	public static function get_restart_on_exit_arguments():godot.PackedStringArray;
	/**
		Delays execution of the current thread by [param usec] microseconds. [param usec] must be greater than or equal to [code]0[/code]. Otherwise, [method delay_usec] does nothing and prints an error message.
		[b]Note:[/b] [method delay_usec] is a [i]blocking[/i] way to delay code execution. To delay code execution in a non-blocking way, you may use [method SceneTree.create_timer]. Awaiting with a [SceneTreeTimer] delays the execution of code placed below the [code]await[/code] without affecting the rest of the project (or editor, for [EditorPlugin]s and [EditorScript]s).
		[b]Note:[/b] When [method delay_usec] is called on the main thread, it will freeze the project and will prevent it from redrawing and registering input until the delay has passed. When using [method delay_usec] as part of an [EditorPlugin] or [EditorScript], it will freeze the editor but won't freeze the project if it is currently running (since the project is an independent child process).
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(998575451)
	@:hash_compatibility(null)
	@:nativeName("delay_usec")
	@:argMeta(0, ":meta"("int32"))
	public static function delay_usec(@:meta("int32") usec:Int):Void;
	/**
		Delays execution of the current thread by [param msec] milliseconds. [param msec] must be greater than or equal to [code]0[/code]. Otherwise, [method delay_msec] does nothing and prints an error message.
		[b]Note:[/b] [method delay_msec] is a [i]blocking[/i] way to delay code execution. To delay code execution in a non-blocking way, you may use [method SceneTree.create_timer]. Awaiting with [SceneTreeTimer] delays the execution of code placed below the [code]await[/code] without affecting the rest of the project (or editor, for [EditorPlugin]s and [EditorScript]s).
		[b]Note:[/b] When [method delay_msec] is called on the main thread, it will freeze the project and will prevent it from redrawing and registering input until the delay has passed. When using [method delay_msec] as part of an [EditorPlugin] or [EditorScript], it will freeze the editor but won't freeze the project if it is currently running (since the project is an independent child process).
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(998575451)
	@:hash_compatibility(null)
	@:nativeName("delay_msec")
	@:argMeta(0, ":meta"("int32"))
	public static function delay_msec(@:meta("int32") msec:Int):Void;
	/**
		Returns the host OS locale as a [String] of the form [code]language_Script_COUNTRY_VARIANT@extra[/code]. Every substring after [code]language[/code] is optional and may not exist.
		- [code]language[/code] - 2 or 3-letter [url=https://en.wikipedia.org/wiki/List_of_ISO_639-1_codes]language code[/url], in lower case.
		- [code skip-lint]Script[/code] - 4-letter [url=https://en.wikipedia.org/wiki/ISO_15924]script code[/url], in title case.
		- [code]COUNTRY[/code] - 2 or 3-letter [url=https://en.wikipedia.org/wiki/ISO_3166-1]country code[/url], in upper case.
		- [code]VARIANT[/code] - language variant, region and sort order. The variant can have any number of underscored keywords.
		- [code]extra[/code] - semicolon separated list of additional key words. This may include currency, calendar, sort order and numbering system information.
		If you want only the language code and not the fully specified locale from the OS, you can use [method get_locale_language].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_locale")
	public static function get_locale():String;
	/**
		Returns the host OS locale's 2 or 3-letter [url=https://en.wikipedia.org/wiki/List_of_ISO_639-1_codes]language code[/url] as a string which should be consistent on all platforms. This is equivalent to extracting the [code]language[/code] part of the [method get_locale] string.
		This can be used to narrow down fully specified locale strings to only the "common" language code, when you don't need the additional information about country code or variants. For example, for a French Canadian user with [code]fr_CA[/code] locale, this would return [code]fr[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_locale_language")
	public static function get_locale_language():String;
	/**
		Returns the model name of the current device.
		[b]Note:[/b] This method is implemented on Android, iOS, macOS, and Windows. Returns [code]"GenericDevice"[/code] on unsupported platforms.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_model_name")
	public static function get_model_name():String;
	/**
		Returns [code]true[/code] if the [code]user://[/code] file system is persistent, that is, its state is the same after a player quits and starts the game again. Relevant to the Web platform, where this persistence may be unavailable.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_userfs_persistent")
	public static function is_userfs_persistent():Bool;
	/**
		Returns [code]true[/code] if the engine was executed with the [code]--verbose[/code] or [code]-v[/code] command line argument, or if [member ProjectSettings.debug/settings/stdout/verbose_stdout] is [code]true[/code]. See also [method @GlobalScope.print_verbose].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_stdout_verbose")
	public static function is_stdout_verbose():Bool;
	/**
		Returns [code]true[/code] if the Godot binary used to run the project is a [i]debug[/i] export template, or when running in the editor.
		Returns [code]false[/code] if the Godot binary used to run the project is a [i]release[/i] export template.
		[b]Note:[/b] To check whether the Godot binary used to run the project is an export template (debug or release), use [code]OS.has_feature("template")[/code] instead.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_debug_build")
	public static function is_debug_build():Bool;
	/**
		Returns the amount of static memory being used by the program in bytes. Only works in debug builds.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_static_memory_usage")
	public static function get_static_memory_usage():Int;
	/**
		Returns the maximum amount of static memory used. Only works in debug builds.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_static_memory_peak_usage")
	public static function get_static_memory_peak_usage():Int;
	/**
		Returns a [Dictionary] containing information about the current memory with the following entries:
		- [code]"physical"[/code] - total amount of usable physical memory in bytes. This value can be slightly less than the actual physical memory amount, since it does not include memory reserved by the kernel and devices.
		- [code]"free"[/code] - amount of physical memory, that can be immediately allocated without disk access or other costly operations, in bytes. The process might be able to allocate more physical memory, but this action will require moving inactive pages to disk, which can be expensive.
		- [code]"available"[/code] - amount of memory that can be allocated without extending the swap file(s), in bytes. This value includes both physical memory and swap.
		- [code]"stack"[/code] - size of the current thread stack in bytes.
		[b]Note:[/b] Each entry's value may be [code]-1[/code] if it is unknown.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3102165223.)
	@:hash_compatibility(null)
	@:nativeName("get_memory_info")
	public static function get_memory_info():godot.Dictionary;
	/**
		Moves the file or directory at the given [param path] to the system's recycle bin. See also [method DirAccess.remove].
		The method takes only global paths, so you may need to use [method ProjectSettings.globalize_path]. Do not use it for files in [code]res://[/code] as it will not work in exported projects.
		Returns [constant FAILED] if the file or directory cannot be found, or the system does not support this method.
		[codeblocks]
		[gdscript]
		var file_to_remove = "user://slot1.save"
		OS.move_to_trash(ProjectSettings.globalize_path(file_to_remove))
		[/gdscript]
		[csharp]
		var fileToRemove = "user://slot1.save";
		OS.MoveToTrash(ProjectSettings.GlobalizePath(fileToRemove));
		[/csharp]
		[/codeblocks]
		[b]Note:[/b] This method is implemented on Android, Linux, macOS and Windows.
		[b]Note:[/b] If the user has disabled the recycle bin on their system, the file will be permanently deleted instead.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2113323047)
	@:hash_compatibility(null)
	@:nativeName("move_to_trash")
	public static function move_to_trash(path:String):godot.Error;
	/**
		Returns the absolute directory path where user data is written (the [code]user://[/code] directory in Godot). The path depends on the project name and [member ProjectSettings.application/config/use_custom_user_dir].
		- On Windows, this is [code]%AppData%\Godot\app_userdata\[project_name][/code], or [code]%AppData%\[custom_name][/code] if [code]use_custom_user_dir[/code] is set. [code]%AppData%[/code] expands to [code]%UserProfile%\AppData\Roaming[/code].
		- On macOS, this is [code]~/Library/Application Support/Godot/app_userdata/[project_name][/code], or [code]~/Library/Application Support/[custom_name][/code] if [code]use_custom_user_dir[/code] is set.
		- On Linux and BSD, this is [code]~/.local/share/godot/app_userdata/[project_name][/code], or [code]~/.local/share/[custom_name][/code] if [code]use_custom_user_dir[/code] is set.
		- On Android and iOS, this is a sandboxed directory in either internal or external storage, depending on the user's configuration.
		- On Web, this is a virtual directory managed by the browser.
		If the project name is empty, [code][project_name][/code] falls back to [code][unnamed project][/code].
		Not to be confused with [method get_data_dir], which returns the [i]global[/i] (non-project-specific) user home directory.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_user_data_dir")
	public static function get_user_data_dir():String;
	/**
		Returns the path to commonly used folders across different platforms, as defined by [param dir]. See the [enum SystemDir] constants for available locations.
		[b]Note:[/b] This method is implemented on Android, Linux, macOS and Windows.
		[b]Note:[/b] Shared storage is implemented on Android and allows to differentiate between app specific and shared directories, if [param shared_storage] is [code]true[/code]. Shared directories have additional restrictions on Android.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3073895123.)
	@:hash_compatibility([1965199849])
	@:nativeName("get_system_dir")
	@:argMeta(1, ":default_value"("true"))
	#if gdscript @:argMeta(1, ":noNullPad"("true")) #end
	public static function get_system_dir(dir:godot.OS_SystemDir, @:default_value("true") #if gdscript @:noNullPad("true") #end shared_storage:Bool = true):String;
	/**
		Returns the [i]global[/i] user configuration directory according to the operating system's standards.
		On the Linux/BSD platform, this path can be overridden by setting the [code]XDG_CONFIG_HOME[/code] environment variable before starting the project. See [url=$DOCS_URL/tutorials/io/data_paths.html]File paths in Godot projects[/url] in the documentation for more information. See also [method get_cache_dir] and [method get_data_dir].
		Not to be confused with [method get_user_data_dir], which returns the [i]project-specific[/i] user data path.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_config_dir")
	public static function get_config_dir():String;
	/**
		Returns the [i]global[/i] user data directory according to the operating system's standards.
		On the Linux/BSD platform, this path can be overridden by setting the [code]XDG_DATA_HOME[/code] environment variable before starting the project. See [url=$DOCS_URL/tutorials/io/data_paths.html]File paths in Godot projects[/url] in the documentation for more information. See also [method get_cache_dir] and [method get_config_dir].
		Not to be confused with [method get_user_data_dir], which returns the [i]project-specific[/i] user data path.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_data_dir")
	public static function get_data_dir():String;
	/**
		Returns the [i]global[/i] cache data directory according to the operating system's standards.
		On the Linux/BSD platform, this path can be overridden by setting the [code]XDG_CACHE_HOME[/code] environment variable before starting the project. See [url=$DOCS_URL/tutorials/io/data_paths.html]File paths in Godot projects[/url] in the documentation for more information. See also [method get_config_dir] and [method get_data_dir].
		Not to be confused with [method get_user_data_dir], which returns the [i]project-specific[/i] user data path.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_cache_dir")
	public static function get_cache_dir():String;
	/**
		Returns the [i]global[/i] temporary data directory according to the operating system's standards.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_temp_dir")
	public static function get_temp_dir():String;
	/**
		Returns a string that is unique to the device.
		[b]Note:[/b] This string may change without notice if the user reinstalls their operating system, upgrades it, or modifies their hardware. This means it should generally not be used to encrypt persistent data, as the data saved before an unexpected ID change would become inaccessible. The returned string may also be falsified using external programs, so do not rely on the string returned by this method for security purposes.
		[b]Note:[/b] On Web, returns an empty string and generates an error, as this method cannot be implemented for security reasons.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_unique_id")
	public static function get_unique_id():String;
	/**
		Returns the given keycode as a [String].
		[codeblocks]
		[gdscript]
		print(OS.get_keycode_string(KEY_C))                    # Prints "C"
		print(OS.get_keycode_string(KEY_ESCAPE))               # Prints "Escape"
		print(OS.get_keycode_string(KEY_MASK_SHIFT | KEY_TAB)) # Prints "Shift+Tab"
		[/gdscript]
		[csharp]
		GD.Print(OS.GetKeycodeString(Key.C));                                    // Prints "C"
		GD.Print(OS.GetKeycodeString(Key.Escape));                               // Prints "Escape"
		GD.Print(OS.GetKeycodeString((Key)KeyModifierMask.MaskShift | Key.Tab)); // Prints "Shift+Tab"
		[/csharp]
		[/codeblocks]
		See also [method find_keycode_from_string], [member InputEventKey.keycode], and [method InputEventKey.get_keycode_with_modifiers].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2261993717.)
	@:hash_compatibility(null)
	@:nativeName("get_keycode_string")
	public static function get_keycode_string(code:godot.Key):String;
	/**
		Returns [code]true[/code] if the input keycode corresponds to a Unicode character. For a list of codes, see the [enum Key] constants.
		[codeblocks]
		[gdscript]
		print(OS.is_keycode_unicode(KEY_G))      # Prints true
		print(OS.is_keycode_unicode(KEY_KP_4))   # Prints true
		print(OS.is_keycode_unicode(KEY_TAB))    # Prints false
		print(OS.is_keycode_unicode(KEY_ESCAPE)) # Prints false
		[/gdscript]
		[csharp]
		GD.Print(OS.IsKeycodeUnicode((long)Key.G));      // Prints True
		GD.Print(OS.IsKeycodeUnicode((long)Key.Kp4));    // Prints True
		GD.Print(OS.IsKeycodeUnicode((long)Key.Tab));    // Prints False
		GD.Print(OS.IsKeycodeUnicode((long)Key.Escape)); // Prints False
		[/csharp]
		[/codeblocks]
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_keycode_unicode")
	@:argMeta(0, ":meta"("char32"))
	public static function is_keycode_unicode(@:meta("char32") code:Int):Bool;
	/**
		Finds the keycode for the given string. The returned values are equivalent to the [enum Key] constants.
		[codeblocks]
		[gdscript]
		print(OS.find_keycode_from_string("C"))         # Prints 67 (KEY_C)
		print(OS.find_keycode_from_string("Escape"))    # Prints 4194305 (KEY_ESCAPE)
		print(OS.find_keycode_from_string("Shift+Tab")) # Prints 37748738 (KEY_MASK_SHIFT | KEY_TAB)
		print(OS.find_keycode_from_string("Unknown"))   # Prints 0 (KEY_NONE)
		[/gdscript]
		[csharp]
		GD.Print(OS.FindKeycodeFromString("C"));         // Prints C (Key.C)
		GD.Print(OS.FindKeycodeFromString("Escape"));    // Prints Escape (Key.Escape)
		GD.Print(OS.FindKeycodeFromString("Shift+Tab")); // Prints 37748738 (KeyModifierMask.MaskShift | Key.Tab)
		GD.Print(OS.FindKeycodeFromString("Unknown"));   // Prints None (Key.None)
		[/csharp]
		[/codeblocks]
		See also [method get_keycode_string].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1084858572)
	@:hash_compatibility(null)
	@:nativeName("find_keycode_from_string")
	public static function find_keycode_from_string(string:String):godot.Key;
	/**
		If [param enabled] is [code]true[/code], when opening a file for writing, a temporary file is used in its place. When closed, it is automatically applied to the target file.
		This can useful when files may be opened by other applications, such as antiviruses, text editors, or even the Godot editor itself.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_use_file_access_save_and_swap")
	public static function set_use_file_access_save_and_swap(enabled:Bool):Void;
	/**
		Assigns the given name to the current thread. Returns [constant ERR_UNAVAILABLE] if unavailable on the current platform.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(166001499)
	@:hash_compatibility(null)
	@:nativeName("set_thread_name")
	public static function set_thread_name(name:String):godot.Error;
	/**
		Returns the ID of the current thread. This can be used in logs to ease debugging of multi-threaded applications.
		[b]Note:[/b] Thread IDs are not deterministic and may be reused across application restarts.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_thread_caller_id")
	public static function get_thread_caller_id():Int;
	/**
		Returns the ID of the main thread. See [method get_thread_caller_id].
		[b]Note:[/b] Thread IDs are not deterministic and may be reused across application restarts.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_main_thread_id")
	public static function get_main_thread_id():Int;
	/**
		Returns [code]true[/code] if the feature for the given feature tag is supported in the currently running instance, depending on the platform, build, etc. Can be used to check whether you're currently running a debug build, on a certain platform or arch, etc. Refer to the [url=$DOCS_URL/tutorials/export/feature_tags.html]Feature Tags[/url] documentation for more details.
		[b]Note:[/b] Tag names are case-sensitive.
		[b]Note:[/b] On the Web platform, one of the following additional tags is defined to indicate the host platform: [code]web_android[/code], [code]web_ios[/code], [code]web_linuxbsd[/code], [code]web_macos[/code], or [code]web_windows[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3927539163.)
	@:hash_compatibility(null)
	@:nativeName("has_feature")
	public static function has_feature(tag_name:String):Bool;
	/**
		Returns [code]true[/code] if the application is running in the sandbox.
		[b]Note:[/b] This method is only implemented on macOS and Linux.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_sandboxed")
	public static function is_sandboxed():Bool;
	/**
		Requests permission from the OS for the given [param name]. Returns [code]true[/code] if the permission has already been granted. See also [signal MainLoop.on_request_permissions_result].
		The [param name] must be the full permission name. For example:
		- [code]OS.request_permission("android.permission.READ_EXTERNAL_STORAGE")[/code]
		- [code]OS.request_permission("android.permission.POST_NOTIFICATIONS")[/code]
		- [code]OS.request_permission("macos.permission.RECORD_SCREEN")[/code]
		- [code]OS.request_permission("appleembedded.permission.AUDIO_RECORD")[/code]
		[b]Note:[/b] On Android, permission must be checked during export.
		[b]Note:[/b] This method is implemented on Android, macOS, and visionOS platforms.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2323990056.)
	@:hash_compatibility(null)
	@:nativeName("request_permission")
	public static function request_permission(name:String):Bool;
	/**
		Requests [i]dangerous[/i] permissions from the OS. Returns [code]true[/code] if permissions have already been granted. See also [signal MainLoop.on_request_permissions_result].
		[b]Note:[/b] Permissions must be checked during export.
		[b]Note:[/b] This method is only implemented on Android. Normal permissions are automatically granted at install time in Android applications.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("request_permissions")
	public static function request_permissions():Bool;
	/**
		On Android devices: Returns the list of dangerous permissions that have been granted.
		On macOS: Returns the list of granted permissions and user selected folders accessible to the application (sandboxed applications only). Use the native file dialog to request folder access permission.
		On iOS, visionOS: Returns the list of granted permissions.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_granted_permissions")
	public static function get_granted_permissions():godot.PackedStringArray;
	/**
		On macOS (sandboxed applications only), this function clears list of user selected folders accessible to the application.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("revoke_granted_permissions")
	public static function revoke_granted_permissions():Void;
	/**
		Add a custom logger to intercept the internal message stream.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4261188958.)
	@:hash_compatibility(null)
	@:nativeName("add_logger")
	@:argMeta(0, ":meta"("required"))
	public static function add_logger(@:meta("required") logger:godot.Logger):Void;
	/**
		Remove a custom logger added by [method add_logger].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4261188958.)
	@:hash_compatibility(null)
	@:nativeName("remove_logger")
	@:argMeta(0, ":meta"("required"))
	public static function remove_logger(@:meta("required") logger:godot.Logger):Void;
}