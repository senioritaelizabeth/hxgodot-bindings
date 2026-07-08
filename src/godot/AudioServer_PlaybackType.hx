/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("AudioServer.PlaybackType") #end @:is_bitfield(false) extern enum AudioServer_PlaybackType {
	/**
		The playback will be considered of the type declared at [member ProjectSettings.audio/general/default_playback_type].
	**/
	PLAYBACK_TYPE_DEFAULT();
	/**
		Force the playback to be considered as a stream.
	**/
	PLAYBACK_TYPE_STREAM();
	/**
		Force the playback to be considered as a sample. This can provide lower latency and more stable playback (with less risk of audio crackling), at the cost of having less flexibility.
		[b]Note:[/b] Only currently supported on the web platform.
		[b]Note:[/b] [AudioEffect]s are not supported when playback is considered as a sample.
	**/
	PLAYBACK_TYPE_SAMPLE();
	/**
		Represents the size of the [enum PlaybackType] enum.
	**/
	PLAYBACK_TYPE_MAX();
}