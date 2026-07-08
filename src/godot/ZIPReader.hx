/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This class implements a reader that can extract the content of individual files inside a ZIP archive. See also [ZIPPacker].
	[codeblock]
	# Read a single file from a ZIP archive.
	func read_zip_file():
		var reader = ZIPReader.new()
		var err = reader.open("user://archive.zip")
		if err != OK:
			return PackedByteArray()
		var res = reader.read_file("hello.txt")
		reader.close()
		return res
	
	# Extract all files from a ZIP archive, preserving the directories within.
	# This acts like the "Extract all" functionality from most archive managers.
	func extract_all_from_zip():
		var reader = ZIPReader.new()
		reader.open("res://archive.zip")
	
		# Destination directory for the extracted files (this folder must exist before extraction).
		# Not all ZIP archives put everything in a single root folder,
		# which means several files/folders may be created in `root_dir` after extraction.
		var root_dir = DirAccess.open("user://")
	
		var files = reader.get_files()
		for file_path in files:
			# If the current entry is a directory.
			if file_path.ends_with("/"):
				root_dir.make_dir_recursive(file_path)
				continue
	
			# Write file contents, creating folders automatically when needed.
			# Not all ZIP archives are strictly ordered, so we need to do this in case
			# the file entry comes before the folder entry.
			root_dir.make_dir_recursive(root_dir.get_current_dir().path_join(file_path).get_base_dir())
			var file = FileAccess.open(root_dir.get_current_dir().path_join(file_path), FileAccess.WRITE)
			var buffer = reader.read_file(file_path)
			file.store_buffer(buffer)
	[/codeblock]
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class ZIPReader extends godot.RefCounted {
	public function new();
	/**
		Opens the zip archive at the given [param path] and reads its file index.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(166001499)
	@:hash_compatibility(null)
	@:nativeName("open")
	public function open(path:String):godot.Error;
	/**
		Closes the underlying resources used by this instance.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(166280745)
	@:hash_compatibility(null)
	@:nativeName("close")
	public function close():godot.Error;
	/**
		Returns the list of names of all files in the loaded archive.
		Must be called after [method open].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2981934095.)
	@:hash_compatibility(null)
	@:nativeName("get_files")
	public function get_files():godot.PackedStringArray;
	/**
		Loads the whole content of a file in the loaded zip archive into memory and returns it.
		Must be called after [method open].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(740857591)
	@:hash_compatibility([156385007])
	@:nativeName("read_file")
	@:argMeta(1, ":default_value"("true"))
	#if gdscript @:argMeta(1, ":noNullPad"("true")) #end
	public function read_file(path:String, @:default_value("true") #if gdscript @:noNullPad("true") #end case_sensitive:Bool = true):godot.PackedByteArray;
	/**
		Returns [code]true[/code] if the file exists in the loaded zip archive.
		Must be called after [method open].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(35364943)
	@:hash_compatibility([1676256])
	@:nativeName("file_exists")
	@:argMeta(1, ":default_value"("true"))
	#if gdscript @:argMeta(1, ":noNullPad"("true")) #end
	public function file_exists(path:String, @:default_value("true") #if gdscript @:noNullPad("true") #end case_sensitive:Bool = true):Bool;
	/**
		Returns the compression level of the file in the loaded zip archive. Returns [code]-1[/code] if the file doesn't exist or any other error occurs. Must be called after [method open].
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3694577386.)
	@:hash_compatibility(null)
	@:nativeName("get_compression_level")
	@:argMeta(1, ":default_value"("true"))
	#if gdscript @:argMeta(1, ":noNullPad"("true")) #end
	public function get_compression_level(path:String, @:default_value("true") #if gdscript @:noNullPad("true") #end case_sensitive:Bool = true):Int;
}