/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("ZIPPacker.CompressionLevel") #end @:is_bitfield(false) extern enum ZIPPacker_CompressionLevel {
	/**
		Start a file with the default Deflate compression level ([code]6[/code]). This is a good compromise between speed and file size.
	**/
	COMPRESSION_DEFAULT();
	/**
		Start a file with no compression. This is also known as the "Store" compression mode and is the fastest method of packing files inside a ZIP archive. Consider using this mode for files that are already compressed (such as JPEG, PNG, MP3, or Ogg Vorbis files).
	**/
	COMPRESSION_NONE();
	/**
		Start a file with the fastest Deflate compression level ([code]1[/code]). This is fast to compress, but results in larger file sizes than [constant COMPRESSION_DEFAULT]. Decompression speed is generally unaffected by the chosen compression level.
	**/
	COMPRESSION_FAST();
	/**
		Start a file with the best Deflate compression level ([code]9[/code]). This is slow to compress, but results in smaller file sizes than [constant COMPRESSION_DEFAULT]. Decompression speed is generally unaffected by the chosen compression level.
	**/
	COMPRESSION_BEST();
}