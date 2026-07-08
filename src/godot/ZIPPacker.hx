/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This class implements a writer that allows storing the multiple blobs in a ZIP archive. See also [ZIPReader] and [PCKPacker].
	[codeblock]
	# Create a ZIP archive with a single file at its root.
	func write_zip_file():
	    var writer = ZIPPacker.new()
	    var err = writer.open("user://archive.zip")
	    if err != OK:
	        return err
	    writer.start_file("hello.txt")
	    writer.write_file("Hello World".to_utf8_buffer())
	    writer.close_file()
	
	    writer.close()
	    return OK
	[/codeblock]
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class ZIPPacker extends godot.RefCounted {
	public function new();
	/**
		Opens a zip file for writing at the given path using the specified write mode.
		This must be called before everything else.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1936816515)
	@:hash_compatibility([3715508516.])
	@:nativeName("open")
	@:argMeta(1, ":default_value"("ZIPPacker.ZipAppend.APPEND_CREATE"))
	#if gdscript @:argMeta(1, ":noNullPad"("ZIPPacker.ZipAppend.APPEND_CREATE")) #end
	public function open(path:String, @:default_value("ZIPPacker.ZipAppend.APPEND_CREATE") #if gdscript @:noNullPad("ZIPPacker.ZipAppend.APPEND_CREATE") #end append:godot.ZIPPacker_ZipAppend = godot.ZIPPacker_ZipAppend.APPEND_CREATE):godot.Error;
	/**
		Starts writing to a file within the archive. Only one file can be written at the same time.
		Must be called after [method open].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(166001499)
	@:hash_compatibility(null)
	@:nativeName("start_file")
	public function start_file(path:String):godot.Error;
	/**
		Write the given [param data] to the file.
		Needs to be called after [method start_file].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(680677267)
	@:hash_compatibility(null)
	@:nativeName("write_file")
	public function write_file(data:godot.PackedByteArray):godot.Error;
	/**
		Stops writing to a file within the archive.
		It will fail if there is no open file.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(166280745)
	@:hash_compatibility(null)
	@:nativeName("close_file")
	public function close_file():godot.Error;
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
}