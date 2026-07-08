/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A "filter" controls the gain of frequencies, using [member cutoff_hz] as a frequency threshold. Filters can help to give room for each sound, and create interesting effects.
	There are different types of filter that inherit this class:
	Shelf filters: [AudioEffectLowShelfFilter] and [AudioEffectHighShelfFilter]
	Band-pass and notch filters: [AudioEffectBandPassFilter], [AudioEffectBandLimitFilter], and [AudioEffectNotchFilter]
	Low/high-pass filters: [AudioEffectLowPassFilter] and [AudioEffectHighPassFilter]
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class AudioEffectFilter extends godot.AudioEffect {
	public function new();
#if use_properties
	/**
		Frequency threshold for the filter, in Hz. Value can range from 1 to 20500.
	**/
	@:index(null)
	@:getter("get_cutoff")
	@:setter("set_cutoff")
	public var cutoff_hz(get, set) : Float;
#else

	/**
		Frequency threshold for the filter, in Hz. Value can range from 1 to 20500.
	**/
	@:index(null)
	@:getter("get_cutoff")
	@:setter("set_cutoff")
	public var cutoff_hz : Float;
#end
#if use_properties
	/**
		Gain at or directly next to the [member cutoff_hz] frequency threshold. Value can range from 0 to 1.
		Its exact behavior depends on the selected filter type:
		- For shelf filters, it accentuates or masks the order by increasing frequencies right next to the [member cutoff_hz] frequency and decreasing frequencies on the opposite side.
		- For the band-pass and notch filters, it widens or narrows the filter at the [member cutoff_hz] frequency threshold.
		- For low/high-pass filters, it increases or decreases frequencies at the [member cutoff_hz] frequency threshold.
	**/
	@:index(null)
	@:getter("get_resonance")
	@:setter("set_resonance")
	public var resonance(get, set) : Float;
#else

	/**
		Gain at or directly next to the [member cutoff_hz] frequency threshold. Value can range from 0 to 1.
		Its exact behavior depends on the selected filter type:
		- For shelf filters, it accentuates or masks the order by increasing frequencies right next to the [member cutoff_hz] frequency and decreasing frequencies on the opposite side.
		- For the band-pass and notch filters, it widens or narrows the filter at the [member cutoff_hz] frequency threshold.
		- For low/high-pass filters, it increases or decreases frequencies at the [member cutoff_hz] frequency threshold.
	**/
	@:index(null)
	@:getter("get_resonance")
	@:setter("set_resonance")
	public var resonance : Float;
#end
#if use_properties
	/**
		Gain of the frequencies affected by the filter. This property is only available for [AudioEffectLowShelfFilter] and [AudioEffectHighShelfFilter]. Value can range from 0 to 4.
	**/
	@:index(null)
	@:getter("get_gain")
	@:setter("set_gain")
	public var gain(get, set) : Float;
#else

	/**
		Gain of the frequencies affected by the filter. This property is only available for [AudioEffectLowShelfFilter] and [AudioEffectHighShelfFilter]. Value can range from 0 to 4.
	**/
	@:index(null)
	@:getter("get_gain")
	@:setter("set_gain")
	public var gain : Float;
#end
#if !use_properties
	/**
		Steepness of the cutoff curve in dB per octave (twice the frequency above [member cutoff_hz], or half the frequency below [member cutoff_hz]), also known as the "order" of the filter. Higher orders have a more aggressive cutoff.
	**/
	@:index(null)
	@:getter("get_db")
	@:setter("set_db")
	public var db : Int;
#end
#if use_properties
	public extern inline function set_cutoff_hz(v: Float): Float {
		set_cutoff_hz_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_cutoff")
	@:native("set_cutoff_hz")
	@:argMeta(0, ":meta"("float"))
	public function set_cutoff_hz_impl(@:meta("float") freq:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_cutoff")
	@:native("set_cutoff")
	@:argMeta(0, ":meta"("float"))
	public function set_cutoff_hz(@:meta("float") freq:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_cutoff")
	@:native("get_cutoff")
	public function get_cutoff_hz():Float;
#if use_properties
	public extern inline function set_resonance(v: Float): Float {
		set_resonance_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_resonance")
	@:native("set_resonance")
	@:argMeta(0, ":meta"("float"))
	public function set_resonance_impl(@:meta("float") amount:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_resonance")
	@:argMeta(0, ":meta"("float"))
	public function set_resonance(@:meta("float") amount:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_resonance")
	public function get_resonance():Float;
#if use_properties
	public extern inline function set_gain(v: Float): Float {
		set_gain_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_gain")
	@:native("set_gain")
	@:argMeta(0, ":meta"("float"))
	public function set_gain_impl(@:meta("float") amount:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_gain")
	@:argMeta(0, ":meta"("float"))
	public function set_gain(@:meta("float") amount:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_gain")
	public function get_gain():Float;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(771740901)
	@:hash_compatibility(null)
	@:nativeName("set_db")
	public function set_db(amount:godot.AudioEffectFilter_FilterDB):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3981721890.)
	@:hash_compatibility(null)
	@:nativeName("get_db")
	public function get_db():godot.AudioEffectFilter_FilterDB;
}