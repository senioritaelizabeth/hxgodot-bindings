/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A "chorus" effect creates multiple copies of the original audio (called "voices") with variations in pitch, and layers on top of the original, giving the impression that the sound comes from multiple sources. This creates spectral and spatial movement.
	Each voice is played a short period of time after the original audio, controlled by [code]delay[/code]. An internal low-frequency oscillator (LFO) controls their pitch, and [code]depth[/code] controls the LFO's maximum amount.
	In the real world, this kind of effect is found in pianos, choirs, and instrument ensembles.
	This effect can also be used to widen mono audio and make digital sounds have a more natural or analog quality.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class AudioEffectChorus extends godot.AudioEffect {
	public function new();
#if use_properties
	/**
		The number of voices in the effect. Value can range from 1 to 4.
	**/
	@:index(null)
	@:getter("get_voice_count")
	@:setter("set_voice_count")
	public var voice_count(get, set) : Int;
#else

	/**
		The number of voices in the effect. Value can range from 1 to 4.
	**/
	@:index(null)
	@:getter("get_voice_count")
	@:setter("set_voice_count")
	public var voice_count : Int;
#end
#if use_properties
	/**
		The volume ratio of the original audio. Value can range from 0 to 1.
	**/
	@:index(null)
	@:getter("get_dry")
	@:setter("set_dry")
	public var dry(get, set) : Float;
#else

	/**
		The volume ratio of the original audio. Value can range from 0 to 1.
	**/
	@:index(null)
	@:getter("get_dry")
	@:setter("set_dry")
	public var dry : Float;
#end
#if use_properties
	/**
		The volume ratio of all voices. Value can range from 0 to 1.
	**/
	@:index(null)
	@:getter("get_wet")
	@:setter("set_wet")
	public var wet(get, set) : Float;
#else

	/**
		The volume ratio of all voices. Value can range from 0 to 1.
	**/
	@:index(null)
	@:getter("get_wet")
	@:setter("set_wet")
	public var wet : Float;
#end
#if use_properties
	public extern inline function set_voice_count(v: Int): Int {
		set_voice_count_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_voice_count")
	@:native("set_voice_count")
	@:argMeta(0, ":meta"("int32"))
	public function set_voice_count_impl(@:meta("int32") voices:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_voice_count")
	@:argMeta(0, ":meta"("int32"))
	public function set_voice_count(@:meta("int32") voices:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_voice_count")
	public function get_voice_count():Int;
	/**
		Sets the delay of a given [param voice_idx] in milliseconds, compared to the original audio. Value can range from 0 to 50.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_voice_delay_ms")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_voice_delay_ms(@:meta("int32") voice_idx:Int, @:meta("float") delay_ms:Float):Void;
	/**
		Returns the delay of a given [param voice_idx] in milliseconds, compared to the original audio.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_voice_delay_ms")
	@:argMeta(0, ":meta"("int32"))
	public function get_voice_delay_ms(@:meta("int32") voice_idx:Int):Float;
	/**
		Sets the rate of a given [param voice_idx]'s low-frequency oscillator in Hz. Value can range from 0.1 to 20.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_voice_rate_hz")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_voice_rate_hz(@:meta("int32") voice_idx:Int, @:meta("float") rate_hz:Float):Void;
	/**
		Returns the rate of a given [param voice_idx]'s low-frequency oscillator in Hz.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_voice_rate_hz")
	@:argMeta(0, ":meta"("int32"))
	public function get_voice_rate_hz(@:meta("int32") voice_idx:Int):Float;
	/**
		Sets the depth of a given [param voice_idx]'s low-frequency oscillator in milliseconds. Value can range from 0 to 20.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_voice_depth_ms")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_voice_depth_ms(@:meta("int32") voice_idx:Int, @:meta("float") depth_ms:Float):Void;
	/**
		Returns the depth of a given [param voice_idx]'s low-frequency oscillator in milliseconds.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_voice_depth_ms")
	@:argMeta(0, ":meta"("int32"))
	public function get_voice_depth_ms(@:meta("int32") voice_idx:Int):Float;
	/**
		Sets the gain of a given [param voice_idx] in dB. Value can range from -60 to 24.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_voice_level_db")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_voice_level_db(@:meta("int32") voice_idx:Int, @:meta("float") level_db:Float):Void;
	/**
		Returns the gain of a given [param voice_idx] in dB.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_voice_level_db")
	@:argMeta(0, ":meta"("int32"))
	public function get_voice_level_db(@:meta("int32") voice_idx:Int):Float;
	/**
		Sets the frequency threshold of a given [param voice_idx]'s low-pass filter in Hz. Frequencies above [param cutoff_hz] are removed from [param voice_idx]. Value can range from 1 to 20500.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_voice_cutoff_hz")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_voice_cutoff_hz(@:meta("int32") voice_idx:Int, @:meta("float") cutoff_hz:Float):Void;
	/**
		Returns the frequency threshold of a given [param voice_idx]'s low-pass filter in Hz. Frequencies above this value are removed from the voice.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_voice_cutoff_hz")
	@:argMeta(0, ":meta"("int32"))
	public function get_voice_cutoff_hz(@:meta("int32") voice_idx:Int):Float;
	/**
		Sets the pan position of a given [param voice_idx]. Negative values pan the sound to the left, positive pan to the right. Value can range from -1 to 1.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("set_voice_pan")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("float"))
	public function set_voice_pan(@:meta("int32") voice_idx:Int, @:meta("float") pan:Float):Void;
	/**
		Returns the pan position of a given [param voice_idx]. Negative values mean the left channel, positive mean the right.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2339986948.)
	@:hash_compatibility(null)
	@:nativeName("get_voice_pan")
	@:argMeta(0, ":meta"("int32"))
	public function get_voice_pan(@:meta("int32") voice_idx:Int):Float;
#if use_properties
	public extern inline function set_wet(v: Float): Float {
		set_wet_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_wet")
	@:native("set_wet")
	@:argMeta(0, ":meta"("float"))
	public function set_wet_impl(@:meta("float") amount:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_wet")
	@:argMeta(0, ":meta"("float"))
	public function set_wet(@:meta("float") amount:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_wet")
	public function get_wet():Float;
#if use_properties
	public extern inline function set_dry(v: Float): Float {
		set_dry_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_dry")
	@:native("set_dry")
	@:argMeta(0, ":meta"("float"))
	public function set_dry_impl(@:meta("float") amount:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_dry")
	@:argMeta(0, ":meta"("float"))
	public function set_dry(@:meta("float") amount:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_dry")
	public function get_dry():Float;
}