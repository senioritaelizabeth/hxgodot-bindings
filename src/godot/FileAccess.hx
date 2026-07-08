/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This class can be used to permanently store data in the user device's file system and to read from it. This is useful for storing game save data or player configuration files.
	[b]Example:[/b] How to write and read from a file. The file named [code]"save_game.dat"[/code] will be stored in the user data folder, as specified in the [url=$DOCS_URL/tutorials/io/data_paths.html]Data paths[/url] documentation:
	[codeblocks]
	[gdscript]
	func save_to_file(content):
		var file = FileAccess.open("user://save_game.dat", FileAccess.WRITE)
		file.store_string(content)
	
	func load_from_file():
		var file = FileAccess.open("user://save_game.dat", FileAccess.READ)
		var content = file.get_as_text()
		return content
	[/gdscript]
	[csharp]
	public void SaveToFile(string content)
	{
		using var file = FileAccess.Open("user://save_game.dat", FileAccess.ModeFlags.Write);
		file.StoreString(content);
	}
	
	public string LoadFromFile()
	{
		using var file = FileAccess.Open("user://save_game.dat", FileAccess.ModeFlags.Read);
		string content = file.GetAsText();
		return content;
	}
	[/csharp]
	[/codeblocks]
	A [FileAccess] instance has its own file cursor, which is the position in bytes in the file where the next read/write operation will occur. Functions such as [method get_8], [method get_16], [method store_8], and [method store_16] will move the file cursor forward by the number of bytes read/written. The file cursor can be moved to a specific position using [method seek] or [method seek_end], and its position can be retrieved using [method get_position].
	A [FileAccess] instance will close its file when the instance is freed. Since it inherits [RefCounted], this happens automatically when it is no longer in use. [method close] can be called to close it earlier. In C#, the reference must be disposed manually, which can be done with the [code]using[/code] statement or by calling the [code]Dispose[/code] method directly.
	[b]Note:[/b] To access project resources once exported, it is recommended to use [ResourceLoader] instead of [FileAccess], as some files are converted to engine-specific formats and their original source files might not be present in the exported PCK package. If using [FileAccess], make sure the file is included in the export by changing its import mode to [b]Keep File (exported as is)[/b] in the Import dock, or, for files where this option is not available, change the non-resource export filter in the Export dialog to include the file's extension (e.g. [code]*.txt[/code]).
	[b]Note:[/b] Files are automatically closed only if the process exits "normally" (such as by clicking the window manager's close button or pressing [kbd]Alt + F4[/kbd]). If you stop the project execution by pressing [kbd]F8[/kbd] while the project is running, the file won't be closed as the game process will be killed. You can work around this by calling [method flush] at regular intervals.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(false) @:api_type("core") @:is_resource(true) @:is_node(false) extern class FileAccess extends godot.RefCounted {
	public function new();
#if use_properties
	/**
		If [code]true[/code], the file is read with big-endian [url=https://en.wikipedia.org/wiki/Endianness]endianness[/url]. If [code]false[/code], the file is read with little-endian endianness. If in doubt, leave this to [code]false[/code] as most files are written with little-endian endianness.
		[b]Note:[/b] This is always reset to system endianness, which is little-endian on all supported platforms, whenever you open the file. Therefore, you must set [member big_endian] [i]after[/i] opening the file, not before.
	**/
	@:index(null)
	@:getter("is_big_endian")
	@:setter("set_big_endian")
	public var big_endian(get, set) : Bool;
#else

	/**
		If [code]true[/code], the file is read with big-endian [url=https://en.wikipedia.org/wiki/Endianness]endianness[/url]. If [code]false[/code], the file is read with little-endian endianness. If in doubt, leave this to [code]false[/code] as most files are written with little-endian endianness.
		[b]Note:[/b] This is always reset to system endianness, which is little-endian on all supported platforms, whenever you open the file. Therefore, you must set [member big_endian] [i]after[/i] opening the file, not before.
	**/
	@:index(null)
	@:getter("is_big_endian")
	@:setter("set_big_endian")
	public var big_endian : Bool;
#end
	/**
		Creates a new [FileAccess] object and opens the file for writing or reading, depending on the flags.
		Returns [code]null[/code] if opening the file failed. You can use [method get_open_error] to check the error that occurred.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1247358404)
	@:hash_compatibility(null)
	@:nativeName("open")
	public static function open(path:String, flags:godot.FileAccess_ModeFlags):godot.FileAccess;
	/**
		Creates a new [FileAccess] object and opens an encrypted file in write or read mode. You need to pass a binary key to encrypt/decrypt it.
		[b]Note:[/b] The provided key must be 32 bytes long.
		Returns [code]null[/code] if opening the file failed. You can use [method get_open_error] to check the error that occurred.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(788003459)
	@:hash_compatibility([1482131466])
	@:nativeName("open_encrypted")
	@:argMeta(3, ":default_value"("PackedByteArray()"))
	#if gdscript @:argMeta(3, ":noNullPad"("PackedByteArray()")) #end
	public static function open_encrypted(path:String, mode_flags:godot.FileAccess_ModeFlags, key:godot.PackedByteArray, @:default_value("PackedByteArray()") #if gdscript @:noNullPad("PackedByteArray()") #end ?iv:godot.PackedByteArray):godot.FileAccess;
	/**
		Creates a new [FileAccess] object and opens an encrypted file in write or read mode. You need to pass a password to encrypt/decrypt it.
		Returns [code]null[/code] if opening the file failed. You can use [method get_open_error] to check the error that occurred.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(790283377)
	@:hash_compatibility(null)
	@:nativeName("open_encrypted_with_pass")
	public static function open_encrypted_with_pass(path:String, mode_flags:godot.FileAccess_ModeFlags, pass:String):godot.FileAccess;
	/**
		Creates a new [FileAccess] object and opens a compressed file for reading or writing.
		[b]Note:[/b] [method open_compressed] can only read files that were saved by Godot, not third-party compression formats. See [url=https://github.com/godotengine/godot/issues/28999]GitHub issue #28999[/url] for a workaround.
		Returns [code]null[/code] if opening the file failed. You can use [method get_open_error] to check the error that occurred.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3686439335.)
	@:hash_compatibility([2874458257.])
	@:nativeName("open_compressed")
	@:argMeta(2, ":default_value"("FileAccess.CompressionMode.COMPRESSION_FASTLZ"))
	#if gdscript @:argMeta(2, ":noNullPad"("FileAccess.CompressionMode.COMPRESSION_FASTLZ")) #end
	public static function open_compressed(path:String, mode_flags:godot.FileAccess_ModeFlags, @:default_value("FileAccess.CompressionMode.COMPRESSION_FASTLZ") #if gdscript @:noNullPad("FileAccess.CompressionMode.COMPRESSION_FASTLZ") #end compression_mode:godot.FileAccess_CompressionMode = godot.FileAccess_CompressionMode.COMPRESSION_FASTLZ):godot.FileAccess;
	/**
		Returns the result of the last [method open] call in the current thread.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(166280745)
	@:hash_compatibility(null)
	@:nativeName("get_open_error")
	public static function get_open_error():godot.Error;
	/**
		Creates a temporary file. This file will be freed when the returned [FileAccess] is freed.
		If [param prefix] is not empty, it will be prefixed to the file name, separated by a [code]-[/code].
		If [param extension] is not empty, it will be appended to the temporary file name.
		If [param keep] is [code]true[/code], the file is not deleted when the returned [FileAccess] is freed.
		Returns [code]null[/code] if opening the file failed. You can use [method get_open_error] to check the error that occurred.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(171914364)
	@:hash_compatibility([3075606245.])
	@:nativeName("create_temp")
	@:argMeta(1, ":default_value"("\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("\"\"")) #end
	@:argMeta(2, ":default_value"("\"\""))
	#if gdscript @:argMeta(2, ":noNullPad"("\"\"")) #end
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	public static function create_temp(mode_flags:godot.FileAccess_ModeFlags, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end prefix:String = "\"\"", @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end extension:String = "\"\"", @:default_value("false") #if gdscript @:noNullPad("false") #end keep:Bool = false):godot.FileAccess;
	/**
		Returns the whole [param path] file contents as a [PackedByteArray] without any decoding.
		Returns an empty [PackedByteArray] if an error occurred while opening the file. You can use [method get_open_error] to check the error that occurred.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(659035735)
	@:hash_compatibility(null)
	@:nativeName("get_file_as_bytes")
	public static function get_file_as_bytes(path:String):godot.PackedByteArray;
	/**
		Returns the whole [param path] file contents as a [String]. Text is interpreted as being UTF-8 encoded.
		Returns an empty [String] if an error occurred while opening the file. You can use [method get_open_error] to check the error that occurred.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1703090593)
	@:hash_compatibility(null)
	@:nativeName("get_file_as_string")
	public static function get_file_as_string(path:String):String;
	/**
		Resizes the file to a specified length. The file must be open in a mode that permits writing. If the file is extended, NUL characters are appended. If the file is truncated, all data from the end file to the original length of the file is lost.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844576869)
	@:hash_compatibility(null)
	@:nativeName("resize")
	@:argMeta(0, ":meta"("int64"))
	public function resize(@:meta("int64") length:Int):godot.Error;
	/**
		Writes the file's buffer to disk. Flushing is automatically performed when the file is closed. This means you don't need to call [method flush] manually before closing a file. Still, calling [method flush] can be used to ensure the data is safe even if the project crashes instead of being closed gracefully.
		[b]Note:[/b] Only call [method flush] when you actually need it. Otherwise, it will decrease performance due to constant disk writes.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("flush")
	public function flush():Void;
	/**
		Returns the path as a [String] for the current open file.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_path")
	public function get_path():String;
	/**
		Returns the absolute path as a [String] for the current open file.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_path_absolute")
	public function get_path_absolute():String;
	/**
		Returns [code]true[/code] if the file is currently opened.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_open")
	public function is_open():Bool;
	/**
		Sets the file cursor to the specified position in bytes, from the beginning of the file. This changes the value returned by [method get_position].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("seek")
	@:argMeta(0, ":meta"("uint64"))
	public function seek(@:meta("uint64") position:Int):Void;
	/**
		Sets the file cursor to the specified position in bytes, from the end of the file. This changes the value returned by [method get_position].
		[b]Note:[/b] This is an offset, so you should use negative numbers otherwise the file cursor will move past the end of the file.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1995695955)
	@:hash_compatibility(null)
	@:nativeName("seek_end")
	@:argMeta(0, ":meta"("int64"))
	@:argMeta(0, ":default_value"("0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0")) #end
	public function seek_end(@:meta("int64") @:default_value("0") #if gdscript @:noNullPad("0") #end position:Int = 0):Void;
	/**
		Returns the file cursor's position in bytes from the beginning of the file. This is the file reading/writing cursor set by [method seek] or [method seek_end] and advanced by read/write operations.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_position")
	public function get_position():Int;
	/**
		Returns the size of the file in bytes. For a pipe, returns the number of bytes available for reading from the pipe.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_length")
	public function get_length():Int;
	/**
		Returns [code]true[/code] if the file cursor has already read past the end of the file.
		[b]Note:[/b] [code]eof_reached() == false[/code] cannot be used to check whether there is more data available. To loop while there is more data available, use:
		[codeblocks]
		[gdscript]
		while file.get_position() < file.get_length():
			# Read data
		[/gdscript]
		[csharp]
		while (file.GetPosition() < file.GetLength())
		{
			// Read data
		}
		[/csharp]
		[/codeblocks]
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("eof_reached")
	public function eof_reached():Bool;
	/**
		Returns the next 8 bits from the file as an integer. This advances the file cursor by 1 byte. See [method store_8] for details on what values can be stored and retrieved this way.
	**/
	@:return_value_meta("uint8")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_8")
	public function get_8():Int;
	/**
		Returns the next 16 bits from the file as an integer. This advances the file cursor by 2 bytes. See [method store_16] for details on what values can be stored and retrieved this way.
	**/
	@:return_value_meta("uint16")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_16")
	public function get_16():Int;
	/**
		Returns the next 32 bits from the file as an integer. This advances the file cursor by 4 bytes. See [method store_32] for details on what values can be stored and retrieved this way.
	**/
	@:return_value_meta("uint32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_32")
	public function get_32():Int;
	/**
		Returns the next 64 bits from the file as an integer. This advances the file cursor by 8 bytes. See [method store_64] for details on what values can be stored and retrieved this way.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_64")
	public function get_64():Int;
	/**
		Returns the next 16 bits from the file as a half-precision floating-point number. This advances the file cursor by 2 bytes.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_half")
	public function get_half():Float;
	/**
		Returns the next 32 bits from the file as a floating-point number. This advances the file cursor by 4 bytes.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_float")
	public function get_float():Float;
	/**
		Returns the next 64 bits from the file as a floating-point number. This advances the file cursor by 8 bytes.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_double")
	public function get_double():Float;
	/**
		Returns the next bits from the file as a floating-point number. This advances the file cursor by either 4 or 8 bytes, depending on the precision used by the Godot build that saved the file.
		If the file was saved by a Godot build compiled with the [code]precision=single[/code] option (the default), the number of read bits for that file is 32. Otherwise, if compiled with the [code]precision=double[/code] option, the number of read bits is 64.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_real")
	public function get_real():Float;
	/**
		Returns next [param length] bytes of the file as a [PackedByteArray]. This advances the file cursor by [param length] bytes.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4131300905.)
	@:hash_compatibility(null)
	@:nativeName("get_buffer")
	@:argMeta(0, ":meta"("int64"))
	public function get_buffer(@:meta("int64") length:Int):godot.PackedByteArray;
	/**
		Returns the next line of the file as a [String]. The returned string doesn't include newline ([code]\n[/code]) or carriage return ([code]\r[/code]) characters, but does include any other leading or trailing whitespace. This advances the file cursor to after the newline character at the end of the line.
		Text is interpreted as being UTF-8 encoded.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_line")
	public function get_line():String;
	/**
		Returns the next value of the file in CSV (Comma-Separated Values) format. You can pass a different delimiter [param delim] to use other than the default [code]","[/code] (comma). This delimiter must be one-character long, and cannot be a double quotation mark.
		Text is interpreted as being UTF-8 encoded. Text values must be enclosed in double quotes if they include the delimiter character. Double quotes within a text value can be escaped by doubling their occurrence. This advances the file cursor to after the newline character at the end of the line.
		For example, the following CSV lines are valid and will be properly parsed as two strings each:
		[codeblock lang=text]
		Alice,"Hello, Bob!"
		Bob,Alice! What a surprise!
		Alice,"I thought you'd reply with ""Hello, world""."
		[/codeblock]
		Note how the second line can omit the enclosing quotes as it does not include the delimiter. However it [i]could[/i] very well use quotes, it was only written without for demonstration purposes. The third line must use [code]""[/code] for each quotation mark that needs to be interpreted as such instead of the end of a text value.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2358116058.)
	@:hash_compatibility(null)
	@:nativeName("get_csv_line")
	@:argMeta(0, ":default_value"("\",\""))
	#if gdscript @:argMeta(0, ":noNullPad"("\",\"")) #end
	public function get_csv_line(@:default_value("\",\"") #if gdscript @:noNullPad("\",\"") #end delim:String = "\",\""):godot.PackedStringArray;
	/**
		Returns the whole file as a [String]. Text is interpreted as being UTF-8 encoded. This ignores the file cursor and does not affect it.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility([1162154673])
	@:nativeName("get_as_text")
	public function get_as_text():String;
	/**
		Returns an MD5 String representing the file at the given path or an empty [String] on failure.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1703090593)
	@:hash_compatibility(null)
	@:nativeName("get_md5")
	public static function get_md5(path:String):String;
	/**
		Returns an SHA-256 [String] representing the file at the given path or an empty [String] on failure.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1703090593)
	@:hash_compatibility(null)
	@:nativeName("get_sha256")
	public static function get_sha256(path:String):String;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_big_endian")
	@:native("is_big_endian")
	public function get_big_endian():Bool;
#if use_properties
	public extern inline function set_big_endian(v: Bool): Bool {
		set_big_endian_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_big_endian")
	@:native("set_big_endian")
	public function set_big_endian_impl(big_endian:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_big_endian")
	public function set_big_endian(big_endian:Bool):Void;

#end
	/**
		Returns the last error that happened when trying to perform operations. Compare with the [code]ERR_FILE_*[/code] constants from [enum Error].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3185525595.)
	@:hash_compatibility(null)
	@:nativeName("get_error")
	public function get_error():godot.Error;
	/**
		Returns the next [Variant] value from the file. If [param allow_objects] is [code]true[/code], decoding objects is allowed. This advances the file cursor by the number of bytes read.
		Internally, this uses the same decoding mechanism as the [method @GlobalScope.bytes_to_var] method, as described in the [url=$DOCS_URL/tutorials/io/binary_serialization_api.html]Binary serialization API[/url] documentation.
		[b]Warning:[/b] Deserialized objects can contain code which gets executed. Do not use this option if the serialized object comes from untrusted sources to avoid potential security threats such as remote code execution.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(189129690)
	@:hash_compatibility(null)
	@:nativeName("get_var")
	@:argMeta(0, ":default_value"("false"))
	#if gdscript @:argMeta(0, ":noNullPad"("false")) #end
	public function get_var(@:default_value("false") #if gdscript @:noNullPad("false") #end allow_objects:Bool = false):Dynamic;
	/**
		Stores an integer as 8 bits in the file. This advances the file cursor by 1 byte. Returns [code]true[/code] if the operation is successful.
		[b]Note:[/b] The [param value] should lie in the interval [code][0, 255][/code]. Any other value will overflow and wrap around.
		[b]Note:[/b] If an error occurs, the resulting value of the file position indicator is indeterminate.
		To store a signed integer, use [method store_64], or convert it manually (see [method store_16] for an example).
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3067735520.)
	@:hash_compatibility([1286410249])
	@:nativeName("store_8")
	@:argMeta(0, ":meta"("uint8"))
	public function store_8(@:meta("uint8") value:Int):Bool;
	/**
		Stores an integer as 16 bits in the file. This advances the file cursor by 2 bytes. Returns [code]true[/code] if the operation is successful.
		[b]Note:[/b] The [param value] should lie in the interval [code][0, 2^16 - 1][/code]. Any other value will overflow and wrap around.
		[b]Note:[/b] If an error occurs, the resulting value of the file position indicator is indeterminate.
		To store a signed integer, use [method store_64] or store a signed integer from the interval [code][-2^15, 2^15 - 1][/code] (i.e. keeping one bit for the signedness) and compute its sign manually when reading. For example:
		[codeblocks]
		[gdscript]
		const MAX_15B = 1 << 15
		const MAX_16B = 1 << 16
		
		func unsigned16_to_signed(unsigned):
			return (unsigned + MAX_15B) % MAX_16B - MAX_15B
		
		func _ready():
			var f = FileAccess.open("user://file.dat", FileAccess.WRITE_READ)
			f.store_16(-42) # This wraps around and stores 65494 (2^16 - 42).
			f.store_16(121) # In bounds, will store 121.
			f.seek(0) # Go back to start to read the stored value.
			var read1 = f.get_16() # 65494
			var read2 = f.get_16() # 121
			var converted1 = unsigned16_to_signed(read1) # -42
			var converted2 = unsigned16_to_signed(read2) # 121
		[/gdscript]
		[csharp]
		public override void _Ready()
		{
			using var f = FileAccess.Open("user://file.dat", FileAccess.ModeFlags.WriteRead);
			f.Store16(unchecked((ushort)-42)); // This wraps around and stores 65494 (2^16 - 42).
			f.Store16(121); // In bounds, will store 121.
			f.Seek(0); // Go back to start to read the stored value.
			ushort read1 = f.Get16(); // 65494
			ushort read2 = f.Get16(); // 121
			short converted1 = (short)read1; // -42
			short converted2 = (short)read2; // 121
		}
		[/csharp]
		[/codeblocks]
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3067735520.)
	@:hash_compatibility([1286410249])
	@:nativeName("store_16")
	@:argMeta(0, ":meta"("uint16"))
	public function store_16(@:meta("uint16") value:Int):Bool;
	/**
		Stores an integer as 32 bits in the file. This advances the file cursor by 4 bytes. Returns [code]true[/code] if the operation is successful.
		[b]Note:[/b] The [param value] should lie in the interval [code][0, 2^32 - 1][/code]. Any other value will overflow and wrap around.
		[b]Note:[/b] If an error occurs, the resulting value of the file position indicator is indeterminate.
		To store a signed integer, use [method store_64], or convert it manually (see [method store_16] for an example).
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3067735520.)
	@:hash_compatibility([1286410249])
	@:nativeName("store_32")
	@:argMeta(0, ":meta"("uint32"))
	public function store_32(@:meta("uint32") value:Int):Bool;
	/**
		Stores an integer as 64 bits in the file. This advances the file cursor by 8 bytes. Returns [code]true[/code] if the operation is successful.
		[b]Note:[/b] The [param value] must lie in the interval [code][-2^63, 2^63 - 1][/code] (i.e. be a valid [int] value).
		[b]Note:[/b] If an error occurs, the resulting value of the file position indicator is indeterminate.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3067735520.)
	@:hash_compatibility([1286410249])
	@:nativeName("store_64")
	@:argMeta(0, ":meta"("uint64"))
	public function store_64(@:meta("uint64") value:Int):Bool;
	/**
		Stores a half-precision floating-point number as 16 bits in the file. This advances the file cursor by 2 bytes. Returns [code]true[/code] if the operation is successful.
		[b]Note:[/b] If an error occurs, the resulting value of the file position indicator is indeterminate.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(330693286)
	@:hash_compatibility([373806689])
	@:nativeName("store_half")
	@:argMeta(0, ":meta"("float"))
	public function store_half(@:meta("float") value:Float):Bool;
	/**
		Stores a floating-point number as 32 bits in the file. This advances the file cursor by 4 bytes. Returns [code]true[/code] if the operation is successful.
		[b]Note:[/b] If an error occurs, the resulting value of the file position indicator is indeterminate.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(330693286)
	@:hash_compatibility([373806689])
	@:nativeName("store_float")
	@:argMeta(0, ":meta"("float"))
	public function store_float(@:meta("float") value:Float):Bool;
	/**
		Stores a floating-point number as 64 bits in the file. This advances the file cursor by 8 bytes. Returns [code]true[/code] if the operation is successful.
		[b]Note:[/b] If an error occurs, the resulting value of the file position indicator is indeterminate.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(330693286)
	@:hash_compatibility([373806689])
	@:nativeName("store_double")
	@:argMeta(0, ":meta"("double"))
	public function store_double(@:meta("double") value:Float):Bool;
	/**
		Stores a floating-point number in the file. This advances the file cursor by either 4 or 8 bytes, depending on the precision used by the current Godot build.
		If using a Godot build compiled with the [code]precision=single[/code] option (the default), this method will save a 32-bit float. Otherwise, if compiled with the [code]precision=double[/code] option, this will save a 64-bit float. Returns [code]true[/code] if the operation is successful.
		[b]Note:[/b] If an error occurs, the resulting value of the file position indicator is indeterminate.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(330693286)
	@:hash_compatibility([373806689])
	@:nativeName("store_real")
	@:argMeta(0, ":meta"("float"))
	public function store_real(@:meta("float") value:Float):Bool;
	/**
		Stores the given array of bytes in the file. This advances the file cursor by the number of bytes written. Returns [code]true[/code] if the operation is successful.
		[b]Note:[/b] If an error occurs, the resulting value of the file position indicator is indeterminate.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(114037665)
	@:hash_compatibility([2971499966.])
	@:nativeName("store_buffer")
	public function store_buffer(buffer:godot.PackedByteArray):Bool;
	/**
		Stores [param line] in the file followed by a newline character ([code]\n[/code]), encoding the text as UTF-8. This advances the file cursor by the length of the line, after the newline character. The amount of bytes written depends on the UTF-8 encoded bytes, which may be different from [method String.length] which counts the number of UTF-32 codepoints. Returns [code]true[/code] if the operation is successful.
		[b]Note:[/b] If an error occurs, the resulting value of the file position indicator is indeterminate.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2323990056.)
	@:hash_compatibility([83702148])
	@:nativeName("store_line")
	public function store_line(line:String):Bool;
	/**
		Stores the given [PackedStringArray] in the file as a line formatted in the CSV (Comma-Separated Values) format. You can pass a different delimiter [param delim] to use other than the default [code]","[/code] (comma). This delimiter must be one-character long.
		Text will be encoded as UTF-8. Returns [code]true[/code] if the operation is successful.
		[b]Note:[/b] If an error occurs, the resulting value of the file position indicator is indeterminate.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1611473434)
	@:hash_compatibility([2173791505., 2217842308.])
	@:nativeName("store_csv_line")
	@:argMeta(1, ":default_value"("\",\""))
	#if gdscript @:argMeta(1, ":noNullPad"("\",\"")) #end
	public function store_csv_line(values:godot.PackedStringArray, @:default_value("\",\"") #if gdscript @:noNullPad("\",\"") #end delim:String = "\",\""):Bool;
	/**
		Stores [param string] in the file without a newline character ([code]\n[/code]), encoding the text as UTF-8. This advances the file cursor by the length of the string in UTF-8 encoded bytes, which may be different from [method String.length] which counts the number of UTF-32 codepoints. Returns [code]true[/code] if the operation is successful.
		[b]Note:[/b] This method is intended to be used to write text files. The string is stored as a UTF-8 encoded buffer without string length or terminating zero, which means that it can't be loaded back easily. If you want to store a retrievable string in a binary file, consider using [method store_pascal_string] instead. For retrieving strings from a text file, you can use [code]get_buffer(length).get_string_from_utf8()[/code] (if you know the length) or [method get_as_text].
		[b]Note:[/b] If an error occurs, the resulting value of the file position indicator is indeterminate.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2323990056.)
	@:hash_compatibility([83702148])
	@:nativeName("store_string")
	public function store_string(string:String):Bool;
	/**
		Stores any Variant value in the file. If [param full_objects] is [code]true[/code], encoding objects is allowed (and can potentially include code). This advances the file cursor by the number of bytes written. Returns [code]true[/code] if the operation is successful.
		Internally, this uses the same encoding mechanism as the [method @GlobalScope.var_to_bytes] method, as described in the [url=$DOCS_URL/tutorials/io/binary_serialization_api.html]Binary serialization API[/url] documentation.
		[b]Note:[/b] Not all properties are included. Only properties that are configured with the [constant PROPERTY_USAGE_STORAGE] flag set will be serialized. You can add a new usage flag to a property by overriding the [method Object._get_property_list] method in your class. You can also check how property usage is configured by calling [method Object._get_property_list]. See [enum PropertyUsageFlags] for the possible usage flags.
		[b]Note:[/b] If an error occurs, the resulting value of the file position indicator is indeterminate.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(117357437)
	@:hash_compatibility([738511890])
	@:nativeName("store_var")
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	public function store_var(value:Dynamic, @:default_value("false") #if gdscript @:noNullPad("false") #end full_objects:Bool = false):Bool;
	/**
		Stores the given [String] as a line in the file in Pascal format (i.e. also store the length of the string). Text will be encoded as UTF-8. This advances the file cursor by the number of bytes written depending on the UTF-8 encoded bytes, which may be different from [method String.length] which counts the number of UTF-32 codepoints. Returns [code]true[/code] if the operation is successful.
		[b]Note:[/b] If an error occurs, the resulting value of the file position indicator is indeterminate.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2323990056.)
	@:hash_compatibility([83702148])
	@:nativeName("store_pascal_string")
	public function store_pascal_string(string:String):Bool;
	/**
		Returns a [String] saved in Pascal format from the file, meaning that the length of the string is explicitly stored at the start. See [method store_pascal_string]. This may include newline characters. The file cursor is advanced after the bytes read.
		Text is interpreted as being UTF-8 encoded.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2841200299.)
	@:hash_compatibility(null)
	@:nativeName("get_pascal_string")
	public function get_pascal_string():String;
	/**
		Closes the currently opened file and prevents subsequent read/write operations. Use [method flush] to persist the data to disk without closing the file.
		[b]Note:[/b] [FileAccess] will automatically close when it's freed, which happens when it goes out of scope or when it gets assigned with [code]null[/code]. In C# the reference must be disposed after we are done using it, this can be done with the [code]using[/code] statement or calling the [code]Dispose[/code] method directly.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("close")
	public function close():Void;
	/**
		Returns [code]true[/code] if the file exists in the given path.
		[b]Note:[/b] Many resources types are imported (e.g. textures or sound files), and their source asset will not be included in the exported game, as only the imported version is used. See [method ResourceLoader.exists] for an alternative approach that takes resource remapping into account.
		For a non-static, relative equivalent, use [method DirAccess.file_exists].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2323990056.)
	@:hash_compatibility(null)
	@:nativeName("file_exists")
	public static function file_exists(path:String):Bool;
	/**
		Returns the last time the [param file] was modified in Unix timestamp format, or [code]0[/code] on error. This Unix timestamp can be converted to another format using the [Time] singleton.
	**/
	@:return_value_meta("uint64")
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1597066294)
	@:hash_compatibility(null)
	@:nativeName("get_modified_time")
	public static function get_modified_time(file:String):Int;
	/**
		Returns the last time the [param file] was accessed in Unix timestamp format, or [code]0[/code] on error. This Unix timestamp can be converted to another format using the [Time] singleton.
	**/
	@:return_value_meta("uint64")
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1597066294)
	@:hash_compatibility(null)
	@:nativeName("get_access_time")
	public static function get_access_time(file:String):Int;
	/**
		Returns the size of the file at the given path, in bytes, or [code]-1[/code] on error.
	**/
	@:return_value_meta("int64")
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1597066294)
	@:hash_compatibility(null)
	@:nativeName("get_size")
	public static function get_size(file:String):Int;
	/**
		Returns the UNIX permissions of the file at the given path.
		[b]Note:[/b] This method is implemented on iOS, Linux/BSD, and macOS.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(524341837)
	@:hash_compatibility(null)
	@:nativeName("get_unix_permissions")
	public static function get_unix_permissions(file:String):godot.FileAccess_UnixPermissionFlags;
	/**
		Sets file UNIX permissions.
		[b]Note:[/b] This method is implemented on iOS, Linux/BSD, and macOS.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(846038644)
	@:hash_compatibility(null)
	@:nativeName("set_unix_permissions")
	public static function set_unix_permissions(file:String, permissions:godot.FileAccess_UnixPermissionFlags):godot.Error;
	/**
		Returns [code]true[/code] if the [b]hidden[/b] attribute is set on the file at the given path.
		[b]Note:[/b] This method is implemented on iOS, BSD, macOS, and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2323990056.)
	@:hash_compatibility(null)
	@:nativeName("get_hidden_attribute")
	public static function get_hidden_attribute(file:String):Bool;
	/**
		Sets file [b]hidden[/b] attribute.
		[b]Note:[/b] This method is implemented on iOS, BSD, macOS, and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2892558115.)
	@:hash_compatibility(null)
	@:nativeName("set_hidden_attribute")
	public static function set_hidden_attribute(file:String, hidden:Bool):godot.Error;
	/**
		Sets file [b]read only[/b] attribute.
		[b]Note:[/b] This method is implemented on iOS, BSD, macOS, and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2892558115.)
	@:hash_compatibility(null)
	@:nativeName("set_read_only_attribute")
	public static function set_read_only_attribute(file:String, ro:Bool):godot.Error;
	/**
		Returns [code]true[/code] if the [b]read only[/b] attribute is set on the file at the given path.
		[b]Note:[/b] This method is implemented on iOS, BSD, macOS, and Windows.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2323990056.)
	@:hash_compatibility(null)
	@:nativeName("get_read_only_attribute")
	public static function get_read_only_attribute(file:String):Bool;
	/**
		Reads the file extended attribute with name [param attribute_name] as a byte array.
		[b]Note:[/b] This method is implemented on Linux, macOS, and Windows.
		[b]Note:[/b] Extended attributes support depends on the file system. Attributes will be lost when the file is moved between incompatible file systems.
		[b]Note:[/b] On Linux, only "user" namespace attributes are accessible, namespace prefix should not be included.
		[b]Note:[/b] On Windows, alternate data streams are used to store extended attributes.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(955893464)
	@:hash_compatibility(null)
	@:nativeName("get_extended_attribute")
	public static function get_extended_attribute(file:String, attribute_name:String):godot.PackedByteArray;
	/**
		Reads the file extended attribute with name [param attribute_name] as a UTF-8 encoded string.
		[b]Note:[/b] This method is implemented on Linux, macOS, and Windows.
		[b]Note:[/b] Extended attributes support depends on the file system. Attributes will be lost when the file is moved between incompatible file systems.
		[b]Note:[/b] On Linux, only "user" namespace attributes are accessible, namespace prefix should not be included.
		[b]Note:[/b] On Windows, alternate data streams are used to store extended attributes.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1218461987)
	@:hash_compatibility(null)
	@:nativeName("get_extended_attribute_string")
	public static function get_extended_attribute_string(file:String, attribute_name:String):String;
	/**
		Writes file extended attribute with name [param attribute_name] as a byte array.
		[b]Note:[/b] This method is implemented on Linux, macOS, and Windows.
		[b]Note:[/b] Extended attributes support depends on the file system. Attributes will be lost when the file is moved between incompatible file systems.
		[b]Note:[/b] On Linux, only "user" namespace attributes are accessible, namespace prefix should not be included.
		[b]Note:[/b] On Windows, alternate data streams are used to store extended attributes.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2643421469.)
	@:hash_compatibility(null)
	@:nativeName("set_extended_attribute")
	public static function set_extended_attribute(file:String, attribute_name:String, data:godot.PackedByteArray):godot.Error;
	/**
		Writes file extended attribute with name [param attribute_name] as a UTF-8 encoded string.
		[b]Note:[/b] This method is implemented on Linux, macOS, and Windows.
		[b]Note:[/b] Extended attributes support depends on the file system. Attributes will be lost when the file is moved between incompatible file systems.
		[b]Note:[/b] On Linux, only "user" namespace attributes are accessible, namespace prefix should not be included.
		[b]Note:[/b] On Windows, alternate data streams are used to store extended attributes.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(699024349)
	@:hash_compatibility(null)
	@:nativeName("set_extended_attribute_string")
	public static function set_extended_attribute_string(file:String, attribute_name:String, data:String):godot.Error;
	/**
		Removes file extended attribute with name [param attribute_name].
		[b]Note:[/b] This method is implemented on Linux, macOS, and Windows.
		[b]Note:[/b] Extended attributes support depends on the file system. Attributes will be lost when the file is moved between incompatible file systems.
		[b]Note:[/b] On Linux, only "user" namespace attributes are accessible, namespace prefix should not be included.
		[b]Note:[/b] On Windows, alternate data streams are used to store extended attributes.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(852856452)
	@:hash_compatibility(null)
	@:nativeName("remove_extended_attribute")
	public static function remove_extended_attribute(file:String, attribute_name:String):godot.Error;
	/**
		Returns a list of file extended attributes.
		[b]Note:[/b] This method is implemented on Linux, macOS, and Windows.
		[b]Note:[/b] Extended attributes support depends on the file system. Attributes will be lost when the file is moved between incompatible file systems.
		[b]Note:[/b] On Linux, only "user" namespace attributes are accessible, namespace prefix should not be included.
		[b]Note:[/b] On Windows, alternate data streams are used to store extended attributes.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3538744774.)
	@:hash_compatibility(null)
	@:nativeName("get_extended_attributes_list")
	public static function get_extended_attributes_list(file:String):godot.PackedStringArray;
}