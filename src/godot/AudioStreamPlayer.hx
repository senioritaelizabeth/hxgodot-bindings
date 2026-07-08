/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The [AudioStreamPlayer] node plays an audio stream non-positionally. It is ideal for user interfaces, menus, or background music.
	To use this node, [member stream] needs to be set to a valid [AudioStream] resource. Playing more than one sound at the same time is also supported, see [member max_polyphony].
	If you need to play audio at a specific position, use [AudioStreamPlayer2D] or [AudioStreamPlayer3D] instead.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class AudioStreamPlayer extends godot.Node {
	public function new();
#if use_properties
	/**
		The [AudioStream] resource to be played. Setting this property stops all currently playing sounds. If left empty, the [AudioStreamPlayer] does not work.
	**/
	@:index(null)
	@:getter("get_stream")
	@:setter("set_stream")
	public var stream(get, set) : godot.AudioStream;
#else

	/**
		The [AudioStream] resource to be played. Setting this property stops all currently playing sounds. If left empty, the [AudioStreamPlayer] does not work.
	**/
	@:index(null)
	@:getter("get_stream")
	@:setter("set_stream")
	public var stream : godot.AudioStream;
#end
#if use_properties
	/**
		Volume of sound, in decibels. This is an offset of the [member stream]'s volume.
		[b]Note:[/b] To convert between decibel and linear energy (like most volume sliders do), use [member volume_linear], or [method @GlobalScope.db_to_linear] and [method @GlobalScope.linear_to_db].
	**/
	@:index(null)
	@:getter("get_volume_db")
	@:setter("set_volume_db")
	public var volume_db(get, set) : Float;
#else

	/**
		Volume of sound, in decibels. This is an offset of the [member stream]'s volume.
		[b]Note:[/b] To convert between decibel and linear energy (like most volume sliders do), use [member volume_linear], or [method @GlobalScope.db_to_linear] and [method @GlobalScope.linear_to_db].
	**/
	@:index(null)
	@:getter("get_volume_db")
	@:setter("set_volume_db")
	public var volume_db : Float;
#end
#if use_properties
	/**
		Volume of sound, as a linear value.
		[b]Note:[/b] This member modifies [member volume_db] for convenience. The returned value is equivalent to the result of [method @GlobalScope.db_to_linear] on [member volume_db]. Setting this member is equivalent to setting [member volume_db] to the result of [method @GlobalScope.linear_to_db] on a value.
	**/
	@:index(null)
	@:getter("get_volume_linear")
	@:setter("set_volume_linear")
	public var volume_linear(get, set) : Float;
#else

	/**
		Volume of sound, as a linear value.
		[b]Note:[/b] This member modifies [member volume_db] for convenience. The returned value is equivalent to the result of [method @GlobalScope.db_to_linear] on [member volume_db]. Setting this member is equivalent to setting [member volume_db] to the result of [method @GlobalScope.linear_to_db] on a value.
	**/
	@:index(null)
	@:getter("get_volume_linear")
	@:setter("set_volume_linear")
	public var volume_linear : Float;
#end
#if use_properties
	/**
		The audio's pitch and tempo, as a multiplier of the [member stream]'s sample rate. A value of [code]2.0[/code] doubles the audio's pitch, while a value of [code]0.5[/code] halves the pitch.
	**/
	@:index(null)
	@:getter("get_pitch_scale")
	@:setter("set_pitch_scale")
	public var pitch_scale(get, set) : Float;
#else

	/**
		The audio's pitch and tempo, as a multiplier of the [member stream]'s sample rate. A value of [code]2.0[/code] doubles the audio's pitch, while a value of [code]0.5[/code] halves the pitch.
	**/
	@:index(null)
	@:getter("get_pitch_scale")
	@:setter("set_pitch_scale")
	public var pitch_scale : Float;
#end
#if use_properties
	/**
		If [code]true[/code], this node is playing sounds. Setting this property has the same effect as [method play] and [method stop].
	**/
	@:index(null)
	@:getter("is_playing")
	@:setter("set_playing")
	public var playing(get, set) : Bool;
#else

	/**
		If [code]true[/code], this node is playing sounds. Setting this property has the same effect as [method play] and [method stop].
	**/
	@:index(null)
	@:getter("is_playing")
	@:setter("set_playing")
	public var playing : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], this node calls [method play] when entering the tree.
	**/
	@:index(null)
	@:getter("is_autoplay_enabled")
	@:setter("set_autoplay")
	public var autoplay(get, set) : Bool;
#else

	/**
		If [code]true[/code], this node calls [method play] when entering the tree.
	**/
	@:index(null)
	@:getter("is_autoplay_enabled")
	@:setter("set_autoplay")
	public var autoplay : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the sounds are paused. Setting [member stream_paused] to [code]false[/code] resumes all sounds.
		[b]Note:[/b] This property is automatically changed when exiting or entering the tree, or this node is paused (see [member Node.process_mode]).
	**/
	@:index(null)
	@:getter("get_stream_paused")
	@:setter("set_stream_paused")
	public var stream_paused(get, set) : Bool;
#else

	/**
		If [code]true[/code], the sounds are paused. Setting [member stream_paused] to [code]false[/code] resumes all sounds.
		[b]Note:[/b] This property is automatically changed when exiting or entering the tree, or this node is paused (see [member Node.process_mode]).
	**/
	@:index(null)
	@:getter("get_stream_paused")
	@:setter("set_stream_paused")
	public var stream_paused : Bool;
#end
#if !use_properties
	/**
		The mix target channels, as one of the [enum MixTarget] constants. Has no effect when two speakers or less are detected (see [enum AudioServer.SpeakerMode]).
	**/
	@:index(null)
	@:getter("get_mix_target")
	@:setter("set_mix_target")
	public var mix_target : Int;
#end
#if use_properties
	/**
		The maximum number of sounds this node can play at the same time. Calling [method play] after this value is reached will cut off the oldest sounds.
	**/
	@:index(null)
	@:getter("get_max_polyphony")
	@:setter("set_max_polyphony")
	public var max_polyphony(get, set) : Int;
#else

	/**
		The maximum number of sounds this node can play at the same time. Calling [method play] after this value is reached will cut off the oldest sounds.
	**/
	@:index(null)
	@:getter("get_max_polyphony")
	@:setter("set_max_polyphony")
	public var max_polyphony : Int;
#end
#if use_properties
	/**
		The target bus name. All sounds from this node will be playing on this bus.
		[b]Note:[/b] At runtime, if no bus with the given name exists, all sounds will fall back on [code]"Master"[/code]. See also [method AudioServer.get_bus_name].
	**/
	@:index(null)
	@:getter("get_bus")
	@:setter("set_bus")
	@:reassignOnSubfieldEdit(set_bus_impl)
	public var bus(get, set) : godot.StringName;
#else

	/**
		The target bus name. All sounds from this node will be playing on this bus.
		[b]Note:[/b] At runtime, if no bus with the given name exists, all sounds will fall back on [code]"Master"[/code]. See also [method AudioServer.get_bus_name].
	**/
	@:index(null)
	@:getter("get_bus")
	@:setter("set_bus")
	public var bus : godot.StringName;
#end
#if !use_properties
	/**
		The playback type of the stream player. If set other than to the default value, it will force that playback type.
	**/
	@:index(null)
	@:getter("get_playback_type")
	@:setter("set_playback_type")
	public var playback_type : Int;
#end
#if use_properties
	public extern inline function set_stream(v: godot.AudioStream): godot.AudioStream {
		set_stream_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2210767741.)
	@:hash_compatibility(null)
	@:nativeName("set_stream")
	@:native("set_stream")
	public function set_stream_impl(stream:godot.AudioStream):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2210767741.)
	@:hash_compatibility(null)
	@:nativeName("set_stream")
	public function set_stream(stream:godot.AudioStream):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(160907539)
	@:hash_compatibility(null)
	@:nativeName("get_stream")
	public function get_stream():godot.AudioStream;
#if use_properties
	public extern inline function set_volume_db(v: Float): Float {
		set_volume_db_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_volume_db")
	@:native("set_volume_db")
	@:argMeta(0, ":meta"("float"))
	public function set_volume_db_impl(@:meta("float") volume_db:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_volume_db")
	@:argMeta(0, ":meta"("float"))
	public function set_volume_db(@:meta("float") volume_db:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_volume_db")
	public function get_volume_db():Float;
#if use_properties
	public extern inline function set_volume_linear(v: Float): Float {
		set_volume_linear_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_volume_linear")
	@:native("set_volume_linear")
	@:argMeta(0, ":meta"("float"))
	public function set_volume_linear_impl(@:meta("float") volume_linear:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_volume_linear")
	@:argMeta(0, ":meta"("float"))
	public function set_volume_linear(@:meta("float") volume_linear:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_volume_linear")
	public function get_volume_linear():Float;
#if use_properties
	public extern inline function set_pitch_scale(v: Float): Float {
		set_pitch_scale_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_pitch_scale")
	@:native("set_pitch_scale")
	@:argMeta(0, ":meta"("float"))
	public function set_pitch_scale_impl(@:meta("float") pitch_scale:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_pitch_scale")
	@:argMeta(0, ":meta"("float"))
	public function set_pitch_scale(@:meta("float") pitch_scale:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_pitch_scale")
	public function get_pitch_scale():Float;
	/**
		Plays a sound from the beginning, or the given [param from_position] in seconds.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1958160172)
	@:hash_compatibility(null)
	@:nativeName("play")
	@:argMeta(0, ":meta"("float"))
	@:argMeta(0, ":default_value"("0.0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0.0")) #end
	public function play(@:meta("float") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end from_position:Float = 0.):Void;
	/**
		Restarts all sounds to be played from the given [param to_position], in seconds. Does nothing if no sounds are playing.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("seek")
	@:argMeta(0, ":meta"("float"))
	public function seek(@:meta("float") to_position:Float):Void;
	/**
		Stops all sounds from this node.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("stop")
	public function stop():Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_playing")
	@:native("is_playing")
	public function get_playing():Bool;
	/**
		Returns the position in the [AudioStream] of the latest sound, in seconds. Returns [code]0.0[/code] if no sounds are playing.
		[b]Note:[/b] The position is not always accurate, as the [AudioServer] does not mix audio every processed frame. To get more accurate results, add [method AudioServer.get_time_since_last_mix] to the returned position.
		[b]Note:[/b] This method always returns [code]0.0[/code] if the [member stream] is an [AudioStreamInteractive], since it can have multiple clips playing at once.
	**/
	@:return_value_meta("float")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(191475506)
	@:hash_compatibility(null)
	@:nativeName("get_playback_position")
	public function get_playback_position():Float;
#if use_properties
	public extern inline function set_bus(v: godot.StringName): godot.StringName {
		set_bus_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("set_bus")
	@:native("set_bus")
	public function set_bus_impl(bus:godot.StringName):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("set_bus")
	public function set_bus(bus:godot.StringName):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2002593661)
	@:hash_compatibility(null)
	@:nativeName("get_bus")
	public function get_bus():godot.StringName;
#if use_properties
	public extern inline function set_autoplay(v: Bool): Bool {
		set_autoplay_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_autoplay")
	@:native("set_autoplay")
	public function set_autoplay_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_autoplay")
	public function set_autoplay(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility([2240911060.])
	@:nativeName("is_autoplay_enabled")
	@:native("is_autoplay_enabled")
	public function get_autoplay():Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2300306138.)
	@:hash_compatibility(null)
	@:nativeName("set_mix_target")
	public function set_mix_target(mix_target:godot.AudioStreamPlayer_MixTarget):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(172807476)
	@:hash_compatibility(null)
	@:nativeName("get_mix_target")
	public function get_mix_target():godot.AudioStreamPlayer_MixTarget;
#if use_properties
	public extern inline function set_playing(v: Bool): Bool {
		set_playing_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_playing")
	@:native("set_playing")
	public function set_playing_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_playing")
	public function set_playing(enable:Bool):Void;

#end
#if use_properties
	public extern inline function set_stream_paused(v: Bool): Bool {
		set_stream_paused_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_stream_paused")
	@:native("set_stream_paused")
	public function set_stream_paused_impl(pause:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_stream_paused")
	public function set_stream_paused(pause:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("get_stream_paused")
	public function get_stream_paused():Bool;
#if use_properties
	public extern inline function set_max_polyphony(v: Int): Int {
		set_max_polyphony_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_max_polyphony")
	@:native("set_max_polyphony")
	@:argMeta(0, ":meta"("int32"))
	public function set_max_polyphony_impl(@:meta("int32") max_polyphony:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_max_polyphony")
	@:argMeta(0, ":meta"("int32"))
	public function set_max_polyphony(@:meta("int32") max_polyphony:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_max_polyphony")
	public function get_max_polyphony():Int;
	/**
		Returns [code]true[/code] if any sound is active, even if [member stream_paused] is set to [code]true[/code]. See also [member playing] and [method get_stream_playback].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2240911060.)
	@:hash_compatibility(null)
	@:nativeName("has_stream_playback")
	public function has_stream_playback():Bool;
	/**
		Returns the latest [AudioStreamPlayback] of this node, usually the most recently created by [method play]. If no sounds are playing, this method fails and returns an empty playback.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(210135309)
	@:hash_compatibility(null)
	@:nativeName("get_stream_playback")
	public function get_stream_playback():godot.AudioStreamPlayback;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(725473817)
	@:hash_compatibility(null)
	@:nativeName("set_playback_type")
	public function set_playback_type(playback_type:godot.AudioServer_PlaybackType):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4011264623.)
	@:hash_compatibility(null)
	@:nativeName("get_playback_type")
	public function get_playback_type():godot.AudioServer_PlaybackType;
	/**
		Emitted when a sound finishes playing without interruptions. This signal is [i]not[/i] emitted when calling [method stop], or when exiting the tree while sounds are playing.
	**/
	@:signal
	@:nativeName("finished")
	public var finished : godot.Signal;
}