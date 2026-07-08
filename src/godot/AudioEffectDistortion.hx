/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A "distortion" effect modifies the waveform via a nonlinear mathematical function (see available ones in [enum Mode]), based on the amplitude of the waveform's samples.
	[b]Note:[/b] In a nonlinear function, an input sample at [i]x[/i] amplitude value, will either have its amplitude increased or decreased to a [i]y[/i] value, based on the function value at [i]x[/i], which is why even at the same [member drive], the output sound will vary depending on the input's volume. To change the volume while maintaining the output waveform, use [member post_gain].
	In this effect, each type is a different nonlinear function. The different types available are: clip, atan, lofi (bitcrush), overdrive, and waveshape. Every distortion type available here is symmetric: negative amplitude values are affected the same way as positive ones.
	Although distortion will always change frequency content, usually by introducing high harmonics, different distortion types offer a range of sound qualities; from "soft" and "warm", to "crunchy" and "abrasive".
	For games, it can help simulate sound coming from some saturated device or speaker very efficiently. It can also help the audio stand out in a mix, by introducing higher frequencies and increasing the volume.
	[b]Note:[/b] Although usually imperceptible, an enabled distortion effect still changes the sound even when [member drive] is set to 0. This is not a bug. If this behavior is undesirable, consider disabling the effect using [method AudioServer.set_bus_effect_enabled].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class AudioEffectDistortion extends godot.AudioEffect {
	public function new();
#if !use_properties
	/**
		Distortion type. Changes the nonlinear function used to distort the waveform. See [enum Mode].
	**/
	@:index(null)
	@:getter("get_mode")
	@:setter("set_mode")
	public var mode : Int;
#end
#if use_properties
	/**
		Gain before the effect, in dB. Value can range from -60 to 60.
	**/
	@:index(null)
	@:getter("get_pre_gain")
	@:setter("set_pre_gain")
	public var pre_gain(get, set) : Float;
#else

	/**
		Gain before the effect, in dB. Value can range from -60 to 60.
	**/
	@:index(null)
	@:getter("get_pre_gain")
	@:setter("set_pre_gain")
	public var pre_gain : Float;
#end
#if use_properties
	/**
		High-pass filter, in Hz. Frequencies higher than this value will not be affected by the distortion. Value can range from 1 to 20000.
	**/
	@:index(null)
	@:getter("get_keep_hf_hz")
	@:setter("set_keep_hf_hz")
	public var keep_hf_hz(get, set) : Float;
#else

	/**
		High-pass filter, in Hz. Frequencies higher than this value will not be affected by the distortion. Value can range from 1 to 20000.
	**/
	@:index(null)
	@:getter("get_keep_hf_hz")
	@:setter("set_keep_hf_hz")
	public var keep_hf_hz : Float;
#end
#if use_properties
	/**
		Distortion intensity. Controls how much of the input audio is affected by the distortion curve by moving from a linear function to a nonlinear one. Value can range from 0 to 1.
	**/
	@:index(null)
	@:getter("get_drive")
	@:setter("set_drive")
	public var drive(get, set) : Float;
#else

	/**
		Distortion intensity. Controls how much of the input audio is affected by the distortion curve by moving from a linear function to a nonlinear one. Value can range from 0 to 1.
	**/
	@:index(null)
	@:getter("get_drive")
	@:setter("set_drive")
	public var drive : Float;
#end
#if use_properties
	/**
		Gain after the effect, in dB. Value can range from -80 to 24.
	**/
	@:index(null)
	@:getter("get_post_gain")
	@:setter("set_post_gain")
	public var post_gain(get, set) : Float;
#else

	/**
		Gain after the effect, in dB. Value can range from -80 to 24.
	**/
	@:index(null)
	@:getter("get_post_gain")
	@:setter("set_post_gain")
	public var post_gain : Float;
#end
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1314744793)
	@:hash_compatibility(null)
	@:nativeName("set_mode")
	public function set_mode(mode:godot.AudioEffectDistortion_Mode):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(809118343)
	@:hash_compatibility(null)
	@:nativeName("get_mode")
	public function get_mode():godot.AudioEffectDistortion_Mode;
#if use_properties
	public extern inline function set_pre_gain(v: Float): Float {
		set_pre_gain_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_pre_gain")
	@:native("set_pre_gain")
	@:argMeta(0, ":meta"("float"))
	public function set_pre_gain_impl(@:meta("float") pre_gain:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_pre_gain")
	@:argMeta(0, ":meta"("float"))
	public function set_pre_gain(@:meta("float") pre_gain:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_pre_gain")
	public function get_pre_gain():Float;
#if use_properties
	public extern inline function set_keep_hf_hz(v: Float): Float {
		set_keep_hf_hz_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_keep_hf_hz")
	@:native("set_keep_hf_hz")
	@:argMeta(0, ":meta"("float"))
	public function set_keep_hf_hz_impl(@:meta("float") keep_hf_hz:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_keep_hf_hz")
	@:argMeta(0, ":meta"("float"))
	public function set_keep_hf_hz(@:meta("float") keep_hf_hz:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_keep_hf_hz")
	public function get_keep_hf_hz():Float;
#if use_properties
	public extern inline function set_drive(v: Float): Float {
		set_drive_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_drive")
	@:native("set_drive")
	@:argMeta(0, ":meta"("float"))
	public function set_drive_impl(@:meta("float") drive:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_drive")
	@:argMeta(0, ":meta"("float"))
	public function set_drive(@:meta("float") drive:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_drive")
	public function get_drive():Float;
#if use_properties
	public extern inline function set_post_gain(v: Float): Float {
		set_post_gain_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_post_gain")
	@:native("set_post_gain")
	@:argMeta(0, ":meta"("float"))
	public function set_post_gain_impl(@:meta("float") post_gain:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_post_gain")
	@:argMeta(0, ":meta"("float"))
	public function set_post_gain(@:meta("float") post_gain:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_post_gain")
	public function get_post_gain():Float;
}