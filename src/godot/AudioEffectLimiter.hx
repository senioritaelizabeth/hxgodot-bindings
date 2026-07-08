/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A "limiter" is an audio effect designed to stop audio signals from exceeding a specified volume threshold level, and usually works by decreasing the volume or soft-clipping the audio. Adding one in the Master bus is always recommended to prevent clipping when the volume goes above 0 dB.
	Soft clipping starts to decrease the peaks a little below the volume threshold level and progressively increases its effect as the input volume increases such that the threshold level is never exceeded.
	If hard clipping is desired, consider [constant AudioEffectDistortion.MODE_CLIP].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class AudioEffectLimiter extends godot.AudioEffect {
	public function new();
#if use_properties
	/**
		The waveform's maximum allowed value, in dB. Value can range from -20 to -0.1.
	**/
	@:index(null)
	@:getter("get_ceiling_db")
	@:setter("set_ceiling_db")
	public var ceiling_db(get, set) : Float;
#else

	/**
		The waveform's maximum allowed value, in dB. Value can range from -20 to -0.1.
	**/
	@:index(null)
	@:getter("get_ceiling_db")
	@:setter("set_ceiling_db")
	public var ceiling_db : Float;
#end
#if use_properties
	/**
		The volume threshold level from which the limiter begins to be active, in dB. Value can range from -30 to 0.
	**/
	@:index(null)
	@:getter("get_threshold_db")
	@:setter("set_threshold_db")
	public var threshold_db(get, set) : Float;
#else

	/**
		The volume threshold level from which the limiter begins to be active, in dB. Value can range from -30 to 0.
	**/
	@:index(null)
	@:getter("get_threshold_db")
	@:setter("set_threshold_db")
	public var threshold_db : Float;
#end
#if use_properties
	/**
		Modifies the volume of the limited waves, in dB. Value can range from 0 to 6.
	**/
	@:index(null)
	@:getter("get_soft_clip_db")
	@:setter("set_soft_clip_db")
	public var soft_clip_db(get, set) : Float;
#else

	/**
		Modifies the volume of the limited waves, in dB. Value can range from 0 to 6.
	**/
	@:index(null)
	@:getter("get_soft_clip_db")
	@:setter("set_soft_clip_db")
	public var soft_clip_db : Float;
#end
#if use_properties
	/**
		This property has no effect on the audio. Use [AudioEffectHardLimiter] instead, as this Limiter effect is deprecated.
	**/
	@:index(null)
	@:getter("get_soft_clip_ratio")
	@:setter("set_soft_clip_ratio")
	public var soft_clip_ratio(get, set) : Float;
#else

	/**
		This property has no effect on the audio. Use [AudioEffectHardLimiter] instead, as this Limiter effect is deprecated.
	**/
	@:index(null)
	@:getter("get_soft_clip_ratio")
	@:setter("set_soft_clip_ratio")
	public var soft_clip_ratio : Float;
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
	public extern inline function set_threshold_db(v: Float): Float {
		set_threshold_db_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_threshold_db")
	@:native("set_threshold_db")
	@:argMeta(0, ":meta"("float"))
	public function set_threshold_db_impl(@:meta("float") threshold:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_threshold_db")
	@:argMeta(0, ":meta"("float"))
	public function set_threshold_db(@:meta("float") threshold:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_threshold_db")
	public function get_threshold_db():Float;
#if use_properties
	public extern inline function set_soft_clip_db(v: Float): Float {
		set_soft_clip_db_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_soft_clip_db")
	@:native("set_soft_clip_db")
	@:argMeta(0, ":meta"("float"))
	public function set_soft_clip_db_impl(@:meta("float") soft_clip:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_soft_clip_db")
	@:argMeta(0, ":meta"("float"))
	public function set_soft_clip_db(@:meta("float") soft_clip:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_soft_clip_db")
	public function get_soft_clip_db():Float;
#if use_properties
	public extern inline function set_soft_clip_ratio(v: Float): Float {
		set_soft_clip_ratio_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_soft_clip_ratio")
	@:native("set_soft_clip_ratio")
	@:argMeta(0, ":meta"("float"))
	public function set_soft_clip_ratio_impl(@:meta("float") soft_clip:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_soft_clip_ratio")
	@:argMeta(0, ":meta"("float"))
	public function set_soft_clip_ratio(@:meta("float") soft_clip:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_soft_clip_ratio")
	public function get_soft_clip_ratio():Float;
}