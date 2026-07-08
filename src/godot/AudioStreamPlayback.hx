/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Can play, loop, pause a scroll through audio. See [AudioStream] and [AudioStreamOggVorbis] for usage.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class AudioStreamPlayback extends godot.RefCounted {
	public function new();
	/**
		Override this method to customize what happens when the playback starts at the given position, such as by calling [method AudioStreamPlayer.play].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("_start")
	@:argMeta(0, ":meta"("double"))
	public function _start(@:meta("double") from_pos:Float):Void;
	/**
		Override this method to customize what happens when the playback is stopped, such as by calling [method AudioStreamPlayer.stop].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_stop")
	public function _stop():Void;
	/**
		Overridable method. Should return [code]true[/code] if this playback is active and playing its audio stream.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("_is_playing")
	public function _is_playing():Bool;
	/**
		Overridable method. Should return how many times this audio stream has looped. Most built-in playbacks always return [code]0[/code].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("_get_loop_count")
	public function _get_loop_count():Int;
	/**
		Overridable method. Should return the current progress along the audio stream, in seconds.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("_get_playback_position")
	public function _get_playback_position():Float;
	/**
		Override this method to customize what happens when seeking this audio stream at the given [param position], such as by calling [method AudioStreamPlayer.seek].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("_seek")
	@:argMeta(0, ":meta"("double"))
	public function _seek(@:meta("double") position:Float):Void;
	/**
		Overridable method. Called whenever the audio stream is mixed if the playback is active and [method AudioServer.set_enable_tagging_used_audio_streams] has been set to [code]true[/code]. Editor plugins may use this method to "tag" the current position along the audio stream and display it in a preview.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_tag_used_streams")
	public function _tag_used_streams():Void;
	/**
		Set the current value of a playback parameter by name (see [method AudioStream._get_parameter_list]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3776071444.)
	@:hash_compatibility(null)
	@:nativeName("_set_parameter")
	public function _set_parameter(name:godot.StringName, value:Dynamic):Void;
	/**
		Return the current value of a playback parameter by name (see [method AudioStream._get_parameter_list]).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2760726917.)
	@:hash_compatibility(null)
	@:nativeName("_get_parameter")
	public function _get_parameter(name:godot.StringName):Dynamic;
	/**
		Associates [AudioSamplePlayback] to this [AudioStreamPlayback] for playing back the audio sample of this stream.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3195455091.)
	@:hash_compatibility(null)
	@:nativeName("set_sample_playback")
	public function set_sample_playback(playback_sample:godot.AudioSamplePlayback):Void;
	/**
		Returns the [AudioSamplePlayback] associated with this [AudioStreamPlayback] for playing back the audio sample of this stream.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3482738536.)
	@:hash_compatibility(null)
	@:nativeName("get_sample_playback")
	public function get_sample_playback():godot.AudioSamplePlayback;
	/**
		Mixes up to [param frames] of audio from the stream from the current position, at a rate of [param rate_scale], advancing the stream.
		Returns a [PackedVector2Array] where each element holds the left and right channel volume levels of each frame.
		[b]Note:[/b] Can return fewer frames than requested, make sure to use the size of the return value.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3341291446.)
	@:hash_compatibility(null)
	@:nativeName("mix_audio")
	@:argMeta(0, ":meta"("float"))
	@:argMeta(1, ":meta"("int32"))
	public function mix_audio(@:meta("float") rate_scale:Float, @:meta("int32") frames:Int):godot.PackedVector2Array;
	/**
		Starts the stream from the given [param from_pos], in seconds.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1958160172)
	@:hash_compatibility(null)
	@:nativeName("start")
	@:argMeta(0, ":meta"("double"))
	@:argMeta(0, ":default_value"("0.0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0.0")) #end
	public function start(@:meta("double") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end from_pos:Float = 0.):Void;
	/**
		Seeks the stream at the given [param time], in seconds.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1958160172)
	@:hash_compatibility(null)
	@:nativeName("seek")
	@:argMeta(0, ":meta"("double"))
	@:argMeta(0, ":default_value"("0.0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0.0")) #end
	public function seek(@:meta("double") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end time:Float = 0.):Void;
	/**
		Stops the stream.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("stop")
	public function stop():Void;
	/**
		Returns the number of times the stream has looped.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_loop_count")
	public function get_loop_count():Int;
	/**
		Returns the current position in the stream, in seconds.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_playback_position")
	public function get_playback_position():Float;
	/**
		Returns [code]true[/code] if the stream is playing.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_playing")
	public function is_playing():Bool;
}