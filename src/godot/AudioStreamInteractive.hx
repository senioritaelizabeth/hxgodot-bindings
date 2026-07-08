/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This is an audio stream that can playback music interactively, combining clips and a transition table. Clips must be added first, and then the transition rules via the [method add_transition]. Additionally, this stream exports a property parameter to control the playback via [AudioStreamPlayer], [AudioStreamPlayer2D], or [AudioStreamPlayer3D].
	The way this is used is by filling a number of clips, then configuring the transition table. From there, clips are selected for playback and the music will smoothly go from the current to the new one while using the corresponding transition rule defined in the transition table.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class AudioStreamInteractive extends godot.AudioStream {
	public function new();
	/**
		This constant describes that any clip is valid for a specific transition as either source or destination.
	**/
	public static var CLIP_ANY : Int;
#if use_properties
	/**
		Amount of clips contained in this interactive player.
	**/
	@:index(null)
	@:getter("get_clip_count")
	@:setter("set_clip_count")
	public var clip_count(get, set) : Int;
#else

	/**
		Amount of clips contained in this interactive player.
	**/
	@:index(null)
	@:getter("get_clip_count")
	@:setter("set_clip_count")
	public var clip_count : Int;
#end
#if use_properties
	/**
		Index of the initial clip, which will be played first when this stream is played.
	**/
	@:index(null)
	@:getter("get_initial_clip")
	@:setter("set_initial_clip")
	public var initial_clip(get, set) : Int;
#else

	/**
		Index of the initial clip, which will be played first when this stream is played.
	**/
	@:index(null)
	@:getter("get_initial_clip")
	@:setter("set_initial_clip")
	public var initial_clip : Int;
#end
#if use_properties
	public extern inline function set_clip_count(v: Int): Int {
		set_clip_count_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_clip_count")
	@:native("set_clip_count")
	@:argMeta(0, ":meta"("int32"))
	public function set_clip_count_impl(@:meta("int32") clip_count:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_clip_count")
	@:argMeta(0, ":meta"("int32"))
	public function set_clip_count(@:meta("int32") clip_count:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_clip_count")
	public function get_clip_count():Int;
#if use_properties
	public extern inline function set_initial_clip(v: Int): Int {
		set_initial_clip_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_initial_clip")
	@:native("set_initial_clip")
	@:argMeta(0, ":meta"("int32"))
	public function set_initial_clip_impl(@:meta("int32") clip_index:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_initial_clip")
	@:argMeta(0, ":meta"("int32"))
	public function set_initial_clip(@:meta("int32") clip_index:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_initial_clip")
	public function get_initial_clip():Int;
	/**
		Set the name of the current clip (for easier identification).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3780747571.)
	@:hash_compatibility(null)
	@:nativeName("set_clip_name")
	@:argMeta(0, ":meta"("int32"))
	public function set_clip_name(@:meta("int32") clip_index:Int, name:godot.StringName):Void;
	/**
		Return the name of a clip.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(659327637)
	@:hash_compatibility(null)
	@:nativeName("get_clip_name")
	@:argMeta(0, ":meta"("int32"))
	public function get_clip_name(@:meta("int32") clip_index:Int):godot.StringName;
	/**
		Set the [AudioStream] associated with the current clip.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(111075094)
	@:hash_compatibility(null)
	@:nativeName("set_clip_stream")
	@:argMeta(0, ":meta"("int32"))
	public function set_clip_stream(@:meta("int32") clip_index:Int, stream:godot.AudioStream):Void;
	/**
		Return the [AudioStream] associated with a clip.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2739380747.)
	@:hash_compatibility(null)
	@:nativeName("get_clip_stream")
	@:argMeta(0, ":meta"("int32"))
	public function get_clip_stream(@:meta("int32") clip_index:Int):godot.AudioStream;
	/**
		Set whether a clip will auto-advance by changing the auto-advance mode.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(57217598)
	@:hash_compatibility(null)
	@:nativeName("set_clip_auto_advance")
	@:argMeta(0, ":meta"("int32"))
	public function set_clip_auto_advance(@:meta("int32") clip_index:Int, mode:godot.AudioStreamInteractive_AutoAdvanceMode):Void;
	/**
		Return whether a clip has auto-advance enabled. See [method set_clip_auto_advance].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1778634807)
	@:hash_compatibility(null)
	@:nativeName("get_clip_auto_advance")
	@:argMeta(0, ":meta"("int32"))
	public function get_clip_auto_advance(@:meta("int32") clip_index:Int):godot.AudioStreamInteractive_AutoAdvanceMode;
	/**
		Set the index of the next clip towards which this clip will auto advance to when finished. If the clip being played loops, then auto-advance will be ignored.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("set_clip_auto_advance_next_clip")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function set_clip_auto_advance_next_clip(@:meta("int32") clip_index:Int, @:meta("int32") auto_advance_next_clip:Int):Void;
	/**
		Return the clip towards which the clip referenced by [param clip_index] will auto-advance to.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("get_clip_auto_advance_next_clip")
	@:argMeta(0, ":meta"("int32"))
	public function get_clip_auto_advance_next_clip(@:meta("int32") clip_index:Int):Int;
	/**
		Add a transition between two clips. Provide the indices of the source and destination clips, or use the [constant CLIP_ANY] constant to indicate that transition happens to/from any clip to this one.
		* [param from_time] indicates the moment in the current clip the transition will begin after triggered.
		* [param to_time] indicates the time in the next clip that the playback will start from.
		* [param fade_mode] indicates how the fade will happen between clips. If unsure, just use [constant FADE_AUTOMATIC] which uses the most common type of fade for each situation.
		* [param fade_beats] indicates how many beats the fade will take. Using decimals is allowed.
		* [param use_filler_clip] indicates that there will be a filler clip used between the source and destination clips.
		* [param filler_clip] the index of the filler clip.
		* If [param hold_previous] is used, then this clip will be remembered. This can be used together with [constant AUTO_ADVANCE_RETURN_TO_HOLD] to return to this clip after another is done playing.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1630280552)
	@:hash_compatibility(null)
	@:nativeName("add_transition")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(5, ":meta"("float"))
	@:argMeta(6, ":default_value"("false"))
	#if gdscript @:argMeta(6, ":noNullPad"("false")) #end
	@:argMeta(7, ":meta"("int32"))
	@:argMeta(7, ":default_value"("-1"))
	#if gdscript @:argMeta(7, ":noNullPad"("-1")) #end
	@:argMeta(8, ":default_value"("false"))
	#if gdscript @:argMeta(8, ":noNullPad"("false")) #end
	public function add_transition(@:meta("int32") from_clip:Int, @:meta("int32") to_clip:Int, from_time:godot.AudioStreamInteractive_TransitionFromTime, to_time:godot.AudioStreamInteractive_TransitionToTime, fade_mode:godot.AudioStreamInteractive_FadeMode, @:meta("float") fade_beats:Float, @:default_value("false") #if gdscript @:noNullPad("false") #end use_filler_clip:Bool = false, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end filler_clip:Int = -1, @:default_value("false") #if gdscript @:noNullPad("false") #end hold_previous:Bool = false):Void;
	/**
		Returns [code]true[/code] if a given transition exists (was added via [method add_transition]).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2522259332.)
	@:hash_compatibility(null)
	@:nativeName("has_transition")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function has_transition(@:meta("int32") from_clip:Int, @:meta("int32") to_clip:Int):Bool;
	/**
		Erase a transition by providing [param from_clip] and [param to_clip] clip indices. [constant CLIP_ANY] can be used for either argument or both.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("erase_transition")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function erase_transition(@:meta("int32") from_clip:Int, @:meta("int32") to_clip:Int):Void;
	/**
		Return the list of transitions (from, to interleaved).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1930428628)
	@:hash_compatibility(null)
	@:nativeName("get_transition_list")
	public function get_transition_list():godot.PackedInt32Array;
	/**
		Return the source time position for a transition (see [method add_transition]).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3453338158.)
	@:hash_compatibility(null)
	@:nativeName("get_transition_from_time")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_transition_from_time(@:meta("int32") from_clip:Int, @:meta("int32") to_clip:Int):godot.AudioStreamInteractive_TransitionFromTime;
	/**
		Return the destination time position for a transition (see [method add_transition]).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1369651373)
	@:hash_compatibility(null)
	@:nativeName("get_transition_to_time")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_transition_to_time(@:meta("int32") from_clip:Int, @:meta("int32") to_clip:Int):godot.AudioStreamInteractive_TransitionToTime;
	/**
		Return the mode for a transition (see [method add_transition]).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4065396087.)
	@:hash_compatibility(null)
	@:nativeName("get_transition_fade_mode")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_transition_fade_mode(@:meta("int32") from_clip:Int, @:meta("int32") to_clip:Int):godot.AudioStreamInteractive_FadeMode;
	/**
		Return the time (in beats) for a transition (see [method add_transition]).
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3085491603.)
	@:hash_compatibility(null)
	@:nativeName("get_transition_fade_beats")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_transition_fade_beats(@:meta("int32") from_clip:Int, @:meta("int32") to_clip:Int):Float;
	/**
		Return whether a transition uses the [i]filler clip[/i] functionality (see [method add_transition]).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2522259332.)
	@:hash_compatibility(null)
	@:nativeName("is_transition_using_filler_clip")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function is_transition_using_filler_clip(@:meta("int32") from_clip:Int, @:meta("int32") to_clip:Int):Bool;
	/**
		Return the filler clip for a transition (see [method add_transition]).
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3175239445.)
	@:hash_compatibility(null)
	@:nativeName("get_transition_filler_clip")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function get_transition_filler_clip(@:meta("int32") from_clip:Int, @:meta("int32") to_clip:Int):Int;
	/**
		Return whether a transition uses the [i]hold previous[/i] functionality (see [method add_transition]).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2522259332.)
	@:hash_compatibility(null)
	@:nativeName("is_transition_holding_previous")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function is_transition_holding_previous(@:meta("int32") from_clip:Int, @:meta("int32") to_clip:Int):Bool;
}