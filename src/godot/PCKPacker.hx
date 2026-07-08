/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The [PCKPacker] is used to create packages that can be loaded into a running project using [method ProjectSettings.load_resource_pack].
	[codeblocks]
	[gdscript]
	var packer = PCKPacker.new()
	packer.pck_start("test.pck")
	packer.add_file("res://text.txt", "text.txt")
	packer.flush()
	[/gdscript]
	[csharp]
	var packer = new PckPacker();
	packer.PckStart("test.pck");
	packer.AddFile("res://text.txt", "text.txt");
	packer.Flush();
	[/csharp]
	[/codeblocks]
	The above [PCKPacker] creates package [code]test.pck[/code], then adds a file named [code]text.txt[/code] at the root of the package.
	[b]Note:[/b] PCK is Godot's own pack file format. To create ZIP archives that can be read by any program, use [ZIPPacker] instead.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class PCKPacker extends godot.RefCounted {
	public function new();
	/**
		Creates a new PCK file at the file path [param pck_path]. The [code].pck[/code] file extension isn't added automatically, so it should be part of [param pck_path] (even though it's not required).
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(508410629)
	@:hash_compatibility([3232891339.])
	@:nativeName("pck_start")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("32"))
	#if gdscript @:argMeta(1, ":noNullPad"("32")) #end
	@:argMeta(2, ":default_value"("\"0000000000000000000000000000000000000000000000000000000000000000\""))
	#if gdscript @:argMeta(2, ":noNullPad"("\"0000000000000000000000000000000000000000000000000000000000000000\"")) #end
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	public function pck_start(pck_path:String, @:meta("int32") @:default_value("32") #if gdscript @:noNullPad("32") #end alignment:Int = 32, @:default_value("\"0000000000000000000000000000000000000000000000000000000000000000\"") #if gdscript @:noNullPad("\"0000000000000000000000000000000000000000000000000000000000000000\"") #end key:String = "\"0000000000000000000000000000000000000000000000000000000000000000\"", @:default_value("false") #if gdscript @:noNullPad("false") #end encrypt_directory:Bool = false):godot.Error;
	/**
		Adds the [param source_path] file to the current PCK package at the [param target_path] internal path. The [code]res://[/code] prefix for [param target_path] is optional and stripped internally. File content is immediately written to the PCK.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2215643711.)
	@:hash_compatibility(null)
	@:nativeName("add_file")
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public function add_file(target_path:String, source_path:String, @:default_value("false") #if gdscript @:noNullPad("false") #end encrypt:Bool = false):godot.Error;
	/**
		Adds the [param data] to the current PCK package at the [param target_path] internal path. The [code]res://[/code] prefix for [param target_path] is optional and stripped internally. File content is immediately written to the PCK.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1131482346)
	@:hash_compatibility(null)
	@:nativeName("add_file_from_buffer")
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public function add_file_from_buffer(target_path:String, data:godot.PackedByteArray, @:default_value("false") #if gdscript @:noNullPad("false") #end encrypt:Bool = false):godot.Error;
	/**
		Registers a file removal of the [param target_path] internal path to the PCK. This is mainly used for patches. If the file at this path has been loaded from a previous PCK, it will be removed. The [code]res://[/code] prefix for [param target_path] is optional and stripped internally.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(166001499)
	@:hash_compatibility(null)
	@:nativeName("add_file_removal")
	public function add_file_removal(target_path:String):godot.Error;
	/**
		Writes the file directory and closes the PCK. If [param verbose] is [code]true[/code], a list of files added will be printed to the console for easier debugging.
		[b]Note:[/b] [PCKPacker] will automatically flush when it's freed, which happens when it goes out of scope or when it gets assigned with [code]null[/code]. In C# the reference must be disposed after use, either with the [code]using[/code] statement or by calling the [code]Dispose[/code] method directly.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1633102583)
	@:hash_compatibility(null)
	@:nativeName("flush")
	@:argMeta(0, ":default_value"("false"))
	#if gdscript @:argMeta(0, ":noNullPad"("false")) #end
	public function flush(@:default_value("false") #if gdscript @:noNullPad("false") #end verbose:Bool = false):godot.Error;
}