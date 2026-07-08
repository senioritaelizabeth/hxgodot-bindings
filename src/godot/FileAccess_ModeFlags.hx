/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("FileAccess.ModeFlags") #end @:is_bitfield(false) extern enum FileAccess_ModeFlags {
	/**
		Opens the file for read operations. The file cursor is positioned at the beginning of the file.
	**/
	READ();
	/**
		Opens the file for write operations. If the file exists, it is truncated to zero length and its contents are cleared. Otherwise, it is created.
		[b]Note:[/b] When creating a file it must be in an already existing directory. To recursively create directories for a file path, see [method DirAccess.make_dir_recursive].
	**/
	WRITE();
	/**
		Opens the file for read and write operations. Does not truncate the file. The file cursor is positioned at the beginning of the file.
	**/
	READ_WRITE();
	/**
		Opens the file for read and write operations. If the file exists, it is truncated to zero length and its contents are cleared. Otherwise, it is created. The file cursor is positioned at the beginning of the file.
		[b]Note:[/b] When creating a file it must be in an already existing directory. To recursively create directories for a file path, see [method DirAccess.make_dir_recursive].
	**/
	WRITE_READ();
}