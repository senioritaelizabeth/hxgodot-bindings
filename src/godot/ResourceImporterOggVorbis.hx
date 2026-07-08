/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Ogg Vorbis is a lossy audio format, with better audio quality compared to [ResourceImporterMP3] at a given bitrate.
	In most cases, it's recommended to use Ogg Vorbis over MP3. However, if you're using an MP3 sound source with no higher quality source available, then it's recommended to use the MP3 file directly to avoid double lossy compression.
	Ogg Vorbis requires more CPU to decode than [ResourceImporterWAV]. If you need to play a lot of simultaneous sounds, it's recommended to use WAV for those sounds instead, especially if targeting low-end devices.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("editor") @:is_resource(true) @:is_node(false) extern class ResourceImporterOggVorbis extends godot.ResourceImporter {
	public function new();
	/**
		Creates a new [AudioStreamOggVorbis] instance from the given buffer. The buffer must contain Ogg Vorbis data.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(354904730)
	@:hash_compatibility(null)
	@:nativeName("load_from_buffer")
	public static function load_from_buffer(stream_data:godot.PackedByteArray):godot.AudioStreamOggVorbis;
	/**
		Creates a new [AudioStreamOggVorbis] instance from the given file path. The file must be in Ogg Vorbis format.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(797568536)
	@:hash_compatibility(null)
	@:nativeName("load_from_file")
	public static function load_from_file(path:String):godot.AudioStreamOggVorbis;
}