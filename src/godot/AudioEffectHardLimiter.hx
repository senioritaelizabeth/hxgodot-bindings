/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A "limiter" disallows audio signals from exceeding a given volume threshold level in dB. Hard limiters predict volume peaks, and will smoothly apply gain reduction when a peak crosses the ceiling threshold level to prevent clipping. It preserves the waveform and prevents it from crossing the ceiling threshold level. Adding one in the Master bus is recommended as a safety measure to prevent sudden volume peaks from occurring, and to prevent distortion caused by clipping, when the volume exceeds 0 dB.
	If clipping is desired, consider [constant AudioEffectDistortion.MODE_CLIP].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class AudioEffectHardLimiter extends godot.AudioEffect {
	public function new();
#if use_properties
	/**
		Gain before limiting, in dB. Value can range from -24 to 24.
	**/
	@:index(null)
	@:getter("get_pre_gain_db")
	@:setter("set_pre_gain_db")
	public var pre_gain_db(get, set) : Float;
#else

	/**
		Gain before limiting, in dB. Value can range from -24 to 24.
	**/
	@:index(null)
	@:getter("get_pre_gain_db")
	@:setter("set_pre_gain_db")
	public var pre_gain_db : Float;
#end
#if use_properties
	/**
		The waveform's maximum allowed value, in dB. This value can range from -24 to 0.
		The default value of -0.3 prevents potential inter-sample peaks (ISP) from crossing over 0 dB, which can cause slight distortion on some older hardware.
	**/
	@:index(null)
	@:getter("get_ceiling_db")
	@:setter("set_ceiling_db")
	public var ceiling_db(get, set) : Float;
#else

	/**
		The waveform's maximum allowed value, in dB. This value can range from -24 to 0.
		The default value of -0.3 prevents potential inter-sample peaks (ISP) from crossing over 0 dB, which can cause slight distortion on some older hardware.
	**/
	@:index(null)
	@:getter("get_ceiling_db")
	@:setter("set_ceiling_db")
	public var ceiling_db : Float;
#end
#if use_properties
	/**
		Time it takes in seconds for the gain reduction to fully release. Value can range from 0.01 to 3.
	**/
	@:index(null)
	@:getter("get_release")
	@:setter("set_release")
	public var release(get, set) : Float;
#else

	/**
		Time it takes in seconds for the gain reduction to fully release. Value can range from 0.01 to 3.
	**/
	@:index(null)
	@:getter("get_release")
	@:setter("set_release")
	public var release : Float;
#end
#if use_properties
	public extern inline function set_ceiling_db(v: Float): Float {
		set_ceiling_db_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_ceiling_db")
	@:native("set_ceiling_db")
	@:argMeta(0, ":meta"("float"))
	public function set_ceiling_db_impl(@:meta("float") ceiling:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_ceiling_db")
	@:argMeta(0, ":meta"("float"))
	public function set_ceiling_db(@:meta("float") ceiling:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_ceiling_db")
	public function get_ceiling_db():Float;
#if use_properties
	public extern inline function set_pre_gain_db(v: Float): Float {
		set_pre_gain_db_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_pre_gain_db")
	@:native("set_pre_gain_db")
	@:argMeta(0, ":meta"("float"))
	public function set_pre_gain_db_impl(@:meta("float") pre_gain:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_pre_gain_db")
	@:argMeta(0, ":meta"("float"))
	public function set_pre_gain_db(@:meta("float") pre_gain:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_pre_gain_db")
	public function get_pre_gain_db():Float;
#if use_properties
	public extern inline function set_release(v: Float): Float {
		set_release_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_release")
	@:native("set_release")
	@:argMeta(0, ":meta"("float"))
	public function set_release_impl(@:meta("float") release:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_release")
	@:argMeta(0, ":meta"("float"))
	public function set_release(@:meta("float") release:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_release")
	public function get_release():Float;
}