/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[AudioServer] is a low-level server interface for audio access. It is in charge of creating sample data (playable audio) as well as its playback via a voice interface.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class AudioServer extends godot.Object {
#if use_properties
	/**
		Number of available audio buses.
	**/
	@:index(null)
	@:getter("get_bus_count")
	@:setter("set_bus_count")
	public static var bus_count(get, set) : Int;
#else

	/**
		Number of available audio buses.
	**/
	@:index(null)
	@:getter("get_bus_count")
	@:setter("set_bus_count")
	public static var bus_count : Int;
#end
#if use_properties
	/**
		Name of the current device for audio output (see [method get_output_device_list]). On systems with multiple audio outputs (such as analog, USB and HDMI audio), this can be used to select the audio output device. The value [code]"Default"[/code] will play audio on the system-wide default audio output. If an invalid device name is set, the value will be reverted back to [code]"Default"[/code].
	**/
	@:index(null)
	@:getter("get_output_device")
	@:setter("set_output_device")
	@:reassignOnSubfieldEdit(set_output_device_impl)
	public static var output_device(get, set) : String;
#else

	/**
		Name of the current device for audio output (see [method get_output_device_list]). On systems with multiple audio outputs (such as analog, USB and HDMI audio), this can be used to select the audio output device. The value [code]"Default"[/code] will play audio on the system-wide default audio output. If an invalid device name is set, the value will be reverted back to [code]"Default"[/code].
	**/
	@:index(null)
	@:getter("get_output_device")
	@:setter("set_output_device")
	public static var output_device : String;
#end
#if use_properties
	/**
		Name of the current device for audio input (see [method get_input_device_list]). On systems with multiple audio inputs (such as analog, USB and HDMI audio), this can be used to select the audio input device. The value [code]"Default"[/code] will record audio on the system-wide default audio input. If an invalid device name is set, the value will be reverted back to [code]"Default"[/code].
		[b]Note:[/b] [member ProjectSettings.audio/driver/enable_input] must be [code]true[/code] for audio input to work. See also that setting's description for caveats related to permissions and operating system privacy settings.
	**/
	@:index(null)
	@:getter("get_input_device")
	@:setter("set_input_device")
	@:reassignOnSubfieldEdit(set_input_device_impl)
	public static var input_device(get, set) : String;
#else

	/**
		Name of the current device for audio input (see [method get_input_device_list]). On systems with multiple audio inputs (such as analog, USB and HDMI audio), this can be used to select the audio input device. The value [code]"Default"[/code] will record audio on the system-wide default audio input. If an invalid device name is set, the value will be reverted back to [code]"Default"[/code].
		[b]Note:[/b] [member ProjectSettings.audio/driver/enable_input] must be [code]true[/code] for audio input to work. See also that setting's description for caveats related to permissions and operating system privacy settings.
	**/
	@:index(null)
	@:getter("get_input_device")
	@:setter("set_input_device")
	public static var input_device : String;
#end
#if use_properties
	/**
		Scales the rate at which audio is played (i.e. setting it to [code]0.5[/code] will make the audio be played at half its speed). See also [member Engine.time_scale] to affect the general simulation speed, which is independent from [member AudioServer.playback_speed_scale].
	**/
	@:index(null)
	@:getter("get_playback_speed_scale")
	@:setter("set_playback_speed_scale")
	public static var playback_speed_scale(get, set) : Float;
#else

	/**
		Scales the rate at which audio is played (i.e. setting it to [code]0.5[/code] will make the audio be played at half its speed). See also [member Engine.time_scale] to affect the general simulation speed, which is independent from [member AudioServer.playback_speed_scale].
	**/
	@:index(null)
	@:getter("get_playback_speed_scale")
	@:setter("set_playback_speed_scale")
	public static var playback_speed_scale : Float;
#end
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_bus_count")
	@:argMeta(0, ":meta"("int32"))
	public static function set_bus_count(@:meta("int32") amount:Int):Void;
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_bus_count")
	public static function get_bus_count():Int;
	/**
		Removes the bus at index [param index].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("remove_bus")
	@:argMeta(0, ":meta"("int32"))
	public static function remove_bus(@:meta("int32") index:Int):Void;
	/**
		Adds a bus at [param at_position].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1025054187)
	@:hash_compatibility(null)
	@:nativeName("add_bus")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	public static function add_bus(@:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end at_position:Int = -1):Void;
	/**
		Moves the bus from index [param index] to index [param to_index].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("move_bus")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public static function move_bus(@:meta("int32") index:Int, @:meta("int32") to_index:Int):Void;
	/**
		Sets the name of the bus at index [param bus_idx] to [param name].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(501894301)
	@:hash_compatibility(null)
	@:nativeName("set_bus_name")
	@:argMeta(0, ":meta"("int32"))
	public static function set_bus_name(@:meta("int32") bus_idx:Int, name:String):Void;
	/**
		Returns the name of the bus with the index [param bus_idx].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_bus_name")
	@:argMeta(0, ":meta"("int32"))
	public static function get_bus_name(@:meta("int32") bus_idx:Int):String;
	/**
		Returns the index of the bus with the name [param bus_name]. Returns [code]-1[/code] if no bus with the specified name exist.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2458036349.)
	@:hash_compatibility(null)
	@:nativeName("get_bus_index")
	public static function get_bus_index(bus_name:godot.StringName):Int;
	/**
		Returns the number of channels of the bus at index [param bus_idx].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_bus_channels")
	@:argMeta(0, ":meta"("int32"))
	public static function get_bus_channels(@:meta("int32") bus_idx:Int):Int;
	/**
		Sets the volume in decibels of the bus at index [param bus_idx] to [param volume_db].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_bus_volume_db")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public static function set_bus_volume_db(@:meta("int32") bus_idx:Int, @:meta("float") volume_db:Float):Void;
	/**
		Returns the volume of the bus at index [param bus_idx] in dB.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_bus_volume_db")
	@:argMeta(0, ":meta"("int32"))
	public static function get_bus_volume_db(@:meta("int32") bus_idx:Int):Float;
	/**
		Sets the volume as a linear value of the bus at index [param bus_idx] to [param volume_linear].
		[b]Note:[/b] Using this method is equivalent to calling [method set_bus_volume_db] with the result of [method @GlobalScope.linear_to_db] on a value.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_bus_volume_linear")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public static function set_bus_volume_linear(@:meta("int32") bus_idx:Int, @:meta("float") volume_linear:Float):Void;
	/**
		Returns the volume of the bus at index [param bus_idx] as a linear value.
		[b]Note:[/b] The returned value is equivalent to the result of [method @GlobalScope.db_to_linear] on the result of [method get_bus_volume_db].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_bus_volume_linear")
	@:argMeta(0, ":meta"("int32"))
	public static function get_bus_volume_linear(@:meta("int32") bus_idx:Int):Float;
	/**
		Connects the output of the bus at [param bus_idx] to the bus named [param send].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3780747571.)
	@:hash_compatibility(null)
	@:nativeName("set_bus_send")
	@:argMeta(0, ":meta"("int32"))
	public static function set_bus_send(@:meta("int32") bus_idx:Int, send:godot.StringName):Void;
	/**
		Returns the name of the bus that the bus at index [param bus_idx] sends to.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(659327637)
	@:hash_compatibility(null)
	@:nativeName("get_bus_send")
	@:argMeta(0, ":meta"("int32"))
	public static function get_bus_send(@:meta("int32") bus_idx:Int):godot.StringName;
	/**
		If [code]true[/code], the bus at index [param bus_idx] is in solo mode.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_bus_solo")
	@:argMeta(0, ":meta"("int32"))
	public static function set_bus_solo(@:meta("int32") bus_idx:Int, enable:Bool):Void;
	/**
		If [code]true[/code], the bus at index [param bus_idx] is in solo mode.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_bus_solo")
	@:argMeta(0, ":meta"("int32"))
	public static function is_bus_solo(@:meta("int32") bus_idx:Int):Bool;
	/**
		If [code]true[/code], the bus at index [param bus_idx] is muted.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_bus_mute")
	@:argMeta(0, ":meta"("int32"))
	public static function set_bus_mute(@:meta("int32") bus_idx:Int, enable:Bool):Void;
	/**
		If [code]true[/code], the bus at index [param bus_idx] is muted.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_bus_mute")
	@:argMeta(0, ":meta"("int32"))
	public static function is_bus_mute(@:meta("int32") bus_idx:Int):Bool;
	/**
		If [code]true[/code], the bus at index [param bus_idx] is bypassing effects.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("set_bus_bypass_effects")
	@:argMeta(0, ":meta"("int32"))
	public static function set_bus_bypass_effects(@:meta("int32") bus_idx:Int, enable:Bool):Void;
	/**
		If [code]true[/code], the bus at index [param bus_idx] is bypassing effects.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("is_bus_bypassing_effects")
	@:argMeta(0, ":meta"("int32"))
	public static function is_bus_bypassing_effects(@:meta("int32") bus_idx:Int):Bool;
	/**
		Adds an [AudioEffect] effect to the bus [param bus_idx] at [param at_position].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4068819785.)
	@:hash_compatibility([4147765248.])
	@:nativeName("add_bus_effect")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(2, ":default_value"("-1"))
	#if gdscript @:argMeta(2, ":noNullPad"("-1")) #end
	public static function add_bus_effect(@:meta("int32") bus_idx:Int, effect:godot.AudioEffect, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end at_position:Int = -1):Void;
	/**
		Removes the effect at index [param effect_idx] from the bus at index [param bus_idx].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("remove_bus_effect")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public static function remove_bus_effect(@:meta("int32") bus_idx:Int, @:meta("int32") effect_idx:Int):Void;
	/**
		Returns the number of effects on the bus at [param bus_idx].
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3744713108.)
	@:hash_compatibility(null)
	@:nativeName("get_bus_effect_count")
	@:argMeta(0, ":meta"("int32"))
	public static function get_bus_effect_count(@:meta("int32") bus_idx:Int):Int;
	/**
		Returns the [AudioEffect] at position [param effect_idx] in bus [param bus_idx].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(726064442)
	@:hash_compatibility(null)
	@:nativeName("get_bus_effect")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public static function get_bus_effect(@:meta("int32") bus_idx:Int, @:meta("int32") effect_idx:Int):godot.AudioEffect;
	/**
		Returns the [AudioEffectInstance] assigned to the given bus and effect indices (and optionally channel).
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1829771234)
	@:hash_compatibility([2887144608.])
	@:nativeName("get_bus_effect_instance")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(2, ":default_value"("0"))
	#if gdscript @:argMeta(2, ":noNullPad"("0")) #end
	public static function get_bus_effect_instance(@:meta("int32") bus_idx:Int, @:meta("int32") effect_idx:Int, @:meta("int32") @:default_value("0") #if gdscript @:noNullPad("0") #end channel:Int = 0):godot.AudioEffectInstance;
	/**
		Swaps the position of two effects in bus [param bus_idx].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1649997291)
	@:hash_compatibility(null)
	@:nativeName("swap_bus_effects")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("int32"))
	public static function swap_bus_effects(@:meta("int32") bus_idx:Int, @:meta("int32") effect_idx:Int, @:meta("int32") by_effect_idx:Int):Void;
	/**
		If [code]true[/code], the effect at index [param effect_idx] on the bus at index [param bus_idx] is enabled.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1383440665)
	@:hash_compatibility(null)
	@:nativeName("set_bus_effect_enabled")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public static function set_bus_effect_enabled(@:meta("int32") bus_idx:Int, @:meta("int32") effect_idx:Int, enabled:Bool):Void;
	/**
		If [code]true[/code], the effect at index [param effect_idx] on the bus at index [param bus_idx] is enabled.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2522259332.)
	@:hash_compatibility(null)
	@:nativeName("is_bus_effect_enabled")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public static function is_bus_effect_enabled(@:meta("int32") bus_idx:Int, @:meta("int32") effect_idx:Int):Bool;
	/**
		Returns the peak volume of the left speaker at bus index [param bus_idx] and channel index [param channel].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3085491603.)
	@:hash_compatibility(null)
	@:nativeName("get_bus_peak_volume_left_db")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public static function get_bus_peak_volume_left_db(@:meta("int32") bus_idx:Int, @:meta("int32") channel:Int):Float;
	/**
		Returns the peak volume of the right speaker at bus index [param bus_idx] and channel index [param channel].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3085491603.)
	@:hash_compatibility(null)
	@:nativeName("get_bus_peak_volume_right_db")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public static function get_bus_peak_volume_right_db(@:meta("int32") bus_idx:Int, @:meta("int32") channel:Int):Float;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_playback_speed_scale")
	@:argMeta(0, ":meta"("float"))
	public static function set_playback_speed_scale(@:meta("float") scale:Float):Void;
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_playback_speed_scale")
	public static function get_playback_speed_scale():Float;
	/**
		Locks the audio driver's main loop.
		[b]Note:[/b] Remember to unlock it afterwards.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("lock")
	public static function lock():Void;
	/**
		Unlocks the audio driver's main loop. (After locking it, you should always unlock it.)
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("unlock")
	public static function unlock():Void;
	/**
		Returns the speaker configuration.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2549190337.)
	@:hash_compatibility(null)
	@:nativeName("get_speaker_mode")
	public static function get_speaker_mode():godot.AudioServer_SpeakerMode;
	/**
		Returns the sample rate at the output of the [AudioServer].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_mix_rate")
	public static function get_mix_rate():Float;
	/**
		Returns the sample rate at the input of the [AudioServer].
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_input_mix_rate")
	public static function get_input_mix_rate():Float;
	/**
		Returns the name of the current audio driver. The default usually depends on the operating system, but may be overridden via the [code]--audio-driver[/code] [url=$DOCS_URL/tutorials/editor/command_line_tutorial.html]command line argument[/url]. [code]--headless[/code] also automatically sets the audio driver to [code]Dummy[/code]. See also [member ProjectSettings.audio/driver/driver].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_driver_name")
	public static function get_driver_name():String;
	/**
		Returns the names of all audio output devices detected on the system.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2981934095.)
	@:hash_compatibility(null)
	@:nativeName("get_output_device_list")
	public static function get_output_device_list():godot.PackedStringArray;
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2841200299.)
	@:hash_compatibility(null)
	@:nativeName("get_output_device")
	public static function get_output_device():String;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_output_device")
	public static function set_output_device(name:String):Void;
	/**
		Returns the relative time until the next mix occurs, in seconds.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_time_to_next_mix")
	public static function get_time_to_next_mix():Float;
	/**
		Returns the relative time since the last mix occurred, in seconds.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_time_since_last_mix")
	public static function get_time_since_last_mix():Float;
	/**
		Returns the audio driver's effective output latency. This is based on [member ProjectSettings.audio/driver/output_latency], but the exact returned value will differ depending on the operating system and audio driver.
		[b]Note:[/b] This can be expensive; it is not recommended to call [method get_output_latency] every frame.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_output_latency")
	public static function get_output_latency():Float;
	/**
		Returns the names of all audio input devices detected on the system.
		[b]Note:[/b] [member ProjectSettings.audio/driver/enable_input] must be [code]true[/code] for audio input to work. See also that setting's description for caveats related to permissions and operating system privacy settings.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2981934095.)
	@:hash_compatibility(null)
	@:nativeName("get_input_device_list")
	public static function get_input_device_list():godot.PackedStringArray;
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2841200299.)
	@:hash_compatibility(null)
	@:nativeName("get_input_device")
	public static function get_input_device():String;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_input_device")
	public static function set_input_device(name:String):Void;
	/**
		If [param active] is [code]true[/code], starts the microphone input stream specified by [member input_device] or returns an error if it failed.
		If [param active] is [code]false[/code], stops the input stream if it is running.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1413768114)
	@:hash_compatibility(null)
	@:nativeName("set_input_device_active")
	public static function set_input_device_active(active:Bool):godot.Error;
	/**
		Returns the number of frames available to read using [method get_input_frames].
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_input_frames_available")
	public static function get_input_frames_available():Int;
	/**
		Returns the absolute size of the microphone input buffer. This is set to a multiple of the audio latency and can be used to estimate the minimum rate at which the frames need to be fetched.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_input_buffer_length_frames")
	public static function get_input_buffer_length_frames():Int;
	/**
		Returns a [PackedVector2Array] containing exactly [param frames] audio samples from the internal microphone buffer if available, otherwise returns an empty [PackedVector2Array].
		The buffer is filled at the rate of [method get_input_mix_rate] frames per second when [method set_input_device_active] has successfully been set to [code]true[/code].
		The samples are signed floating-point PCM values between [code]-1[/code] and [code]1[/code].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2649534757.)
	@:hash_compatibility(null)
	@:nativeName("get_input_frames")
	@:argMeta(0, ":meta"("int32"))
	public static function get_input_frames(@:meta("int32") frames:Int):godot.PackedVector2Array;
	/**
		Overwrites the currently used [AudioBusLayout].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3319058824.)
	@:hash_compatibility(null)
	@:nativeName("set_bus_layout")
	public static function set_bus_layout(bus_layout:godot.AudioBusLayout):Void;
	/**
		Generates an [AudioBusLayout] using the available buses and effects.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3769973890.)
	@:hash_compatibility(null)
	@:nativeName("generate_bus_layout")
	public static function generate_bus_layout():godot.AudioBusLayout;
	/**
		If set to [code]true[/code], all instances of [AudioStreamPlayback] will call [method AudioStreamPlayback._tag_used_streams] every mix step.
		[b]Note:[/b] This is enabled by default in the editor, as it is used by editor plugins for the audio stream previews.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_enable_tagging_used_audio_streams")
	public static function set_enable_tagging_used_audio_streams(enable:Bool):Void;
	/**
		If [code]true[/code], the stream is registered as a sample. The engine will not have to register it before playing the sample.
		If [code]false[/code], the stream will have to be registered before playing it. To prevent lag spikes, register the stream as sample with [method register_stream_as_sample].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(500225754)
	@:hash_compatibility(null)
	@:nativeName("is_stream_registered_as_sample")
	public static function is_stream_registered_as_sample(stream:godot.AudioStream):Bool;
	/**
		Forces the registration of a stream as a sample.
		[b]Note:[/b] Lag spikes may occur when calling this method, especially on single-threaded builds. It is suggested to call this method while loading assets, where the lag spike could be masked, instead of registering the sample right before it needs to be played.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2210767741.)
	@:hash_compatibility(null)
	@:nativeName("register_stream_as_sample")
	public static function register_stream_as_sample(stream:godot.AudioStream):Void;
	/**
		Emitted when an audio bus is added, deleted, or moved.
	**/
	@:signal
	@:nativeName("bus_layout_changed")
	public static var bus_layout_changed : godot.Signal;
	/**
		Signal arguments: (bus_index: int, old_name: StringName, new_name: StringName)
		
		Emitted when the audio bus at [param bus_index] is renamed from [param old_name] to [param new_name].
	**/
	@:signal
	@:nativeName("bus_renamed")
	@:signal_arg(0, "bus_index", "int")
	@:signal_arg(1, "old_name", "StringName")
	@:signal_arg(2, "new_name", "StringName")
	public static var bus_renamed : godot.Signal;
}