/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	An animation player is used for general-purpose playback of animations. It contains a dictionary of [AnimationLibrary] resources and custom blend times between animation transitions.
	Some methods and properties use a single key to reference an animation directly. These keys are formatted as the key for the library, followed by a forward slash, then the key for the animation within the library, for example [code]"movement/run"[/code]. If the library's key is an empty string (known as the default library), the forward slash is omitted, being the same key used by the library.
	[AnimationPlayer] is better-suited than [Tween] for more complex animations, for example ones with non-trivial timings. It can also be used over [Tween] if the animation track editor is more convenient than doing it in code.
	Updating the target properties of animations occurs at the process frame.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class AnimationPlayer extends godot.AnimationMixer {
	public function new();
#if use_properties
	/**
		The key of the currently playing animation. If no animation is playing, the property's value is an empty string. Changing this value does not restart the animation. See [method play] for more information on playing animations.
		[b]Note:[/b] While this property appears in the Inspector, it's not meant to be edited, and it's not saved in the scene. This property is mainly used to get the currently playing animation, and internally for animation playback tracks. For more information, see [Animation].
	**/
	@:index(null)
	@:getter("get_current_animation")
	@:setter("set_current_animation")
	@:reassignOnSubfieldEdit(set_current_animation_impl)
	public var current_animation(get, set) : godot.StringName;
#else

	/**
		The key of the currently playing animation. If no animation is playing, the property's value is an empty string. Changing this value does not restart the animation. See [method play] for more information on playing animations.
		[b]Note:[/b] While this property appears in the Inspector, it's not meant to be edited, and it's not saved in the scene. This property is mainly used to get the currently playing animation, and internally for animation playback tracks. For more information, see [Animation].
	**/
	@:index(null)
	@:getter("get_current_animation")
	@:setter("set_current_animation")
	public var current_animation : godot.StringName;
#end
#if use_properties
	/**
		If playing, the current animation's key, otherwise, the animation last played. When set, this changes the animation, but will not play it unless already playing. See also [member current_animation].
	**/
	@:index(null)
	@:getter("get_assigned_animation")
	@:setter("set_assigned_animation")
	@:reassignOnSubfieldEdit(set_assigned_animation_impl)
	public var assigned_animation(get, set) : godot.StringName;
#else

	/**
		If playing, the current animation's key, otherwise, the animation last played. When set, this changes the animation, but will not play it unless already playing. See also [member current_animation].
	**/
	@:index(null)
	@:getter("get_assigned_animation")
	@:setter("set_assigned_animation")
	public var assigned_animation : godot.StringName;
#end
#if use_properties
	/**
		The key of the animation to play when the scene loads.
	**/
	@:index(null)
	@:getter("get_autoplay")
	@:setter("set_autoplay")
	@:reassignOnSubfieldEdit(set_autoplay_impl)
	public var autoplay(get, set) : godot.StringName;
#else

	/**
		The key of the animation to play when the scene loads.
	**/
	@:index(null)
	@:getter("get_autoplay")
	@:setter("set_autoplay")
	public var autoplay : godot.StringName;
#end
#if use_properties
	/**
		The length (in seconds) of the currently playing animation.
	**/
	@:index(null)
	@:getter("get_current_animation_length")
	@:setter(null)
	public var current_animation_length(get, never) : Float;
#else

	/**
		The length (in seconds) of the currently playing animation.
	**/
	@:index(null)
	@:getter("get_current_animation_length")
	@:setter(null)
	public var current_animation_length : Float;
#end
#if use_properties
	/**
		The position (in seconds) of the currently playing animation.
	**/
	@:index(null)
	@:getter("get_current_animation_position")
	@:setter(null)
	public var current_animation_position(get, never) : Float;
#else

	/**
		The position (in seconds) of the currently playing animation.
	**/
	@:index(null)
	@:getter("get_current_animation_position")
	@:setter(null)
	public var current_animation_position : Float;
#end
#if use_properties
	/**
		If [code]true[/code], performs [method AnimationMixer.capture] before playback automatically. This means just [method play_with_capture] is executed with default arguments instead of [method play].
		[b]Note:[/b] Capture interpolation is only performed if the animation contains a capture track. See also [constant Animation.UPDATE_CAPTURE].
	**/
	@:index(null)
	@:getter("is_auto_capture")
	@:setter("set_auto_capture")
	public var playback_auto_capture(get, set) : Bool;
#else

	/**
		If [code]true[/code], performs [method AnimationMixer.capture] before playback automatically. This means just [method play_with_capture] is executed with default arguments instead of [method play].
		[b]Note:[/b] Capture interpolation is only performed if the animation contains a capture track. See also [constant Animation.UPDATE_CAPTURE].
	**/
	@:index(null)
	@:getter("is_auto_capture")
	@:setter("set_auto_capture")
	public var playback_auto_capture : Bool;
#end
#if use_properties
	/**
		See also [method play_with_capture] and [method AnimationMixer.capture].
		If [member playback_auto_capture_duration] is negative value, the duration is set to the interval between the current position and the first key.
	**/
	@:index(null)
	@:getter("get_auto_capture_duration")
	@:setter("set_auto_capture_duration")
	public var playback_auto_capture_duration(get, set) : Float;
#else

	/**
		See also [method play_with_capture] and [method AnimationMixer.capture].
		If [member playback_auto_capture_duration] is negative value, the duration is set to the interval between the current position and the first key.
	**/
	@:index(null)
	@:getter("get_auto_capture_duration")
	@:setter("set_auto_capture_duration")
	public var playback_auto_capture_duration : Float;
#end
#if !use_properties
	/**
		The transition type of the capture interpolation. See also [enum Tween.TransitionType].
	**/
	@:index(null)
	@:getter("get_auto_capture_transition_type")
	@:setter("set_auto_capture_transition_type")
	public var playback_auto_capture_transition_type : Int;
#end
#if !use_properties
	/**
		The ease type of the capture interpolation. See also [enum Tween.EaseType].
	**/
	@:index(null)
	@:getter("get_auto_capture_ease_type")
	@:setter("set_auto_capture_ease_type")
	public var playback_auto_capture_ease_type : Int;
#end
#if use_properties
	/**
		The default time in which to blend animations. Ranges from 0 to 4096 with 0.01 precision.
	**/
	@:index(null)
	@:getter("get_default_blend_time")
	@:setter("set_default_blend_time")
	public var playback_default_blend_time(get, set) : Float;
#else

	/**
		The default time in which to blend animations. Ranges from 0 to 4096 with 0.01 precision.
	**/
	@:index(null)
	@:getter("get_default_blend_time")
	@:setter("set_default_blend_time")
	public var playback_default_blend_time : Float;
#end
#if use_properties
	/**
		The speed scaling ratio. For example, if this value is [code]1[/code], then the animation plays at normal speed. If it's [code]0.5[/code], then it plays at half speed. If it's [code]2[/code], then it plays at double speed.
		If set to a negative value, the animation is played in reverse. If set to [code]0[/code], the animation will not advance.
	**/
	@:index(null)
	@:getter("get_speed_scale")
	@:setter("set_speed_scale")
	public var speed_scale(get, set) : Float;
#else

	/**
		The speed scaling ratio. For example, if this value is [code]1[/code], then the animation plays at normal speed. If it's [code]0.5[/code], then it plays at half speed. If it's [code]2[/code], then it plays at double speed.
		If set to a negative value, the animation is played in reverse. If set to [code]0[/code], the animation will not advance.
	**/
	@:index(null)
	@:getter("get_speed_scale")
	@:setter("set_speed_scale")
	public var speed_scale : Float;
#end
#if use_properties
	/**
		If [code]true[/code] and the engine is running in Movie Maker mode (see [MovieWriter]), exits the engine with [method SceneTree.quit] as soon as an animation is done playing in this [AnimationPlayer]. A message is printed when the engine quits for this reason.
		[b]Note:[/b] This obeys the same logic as the [signal AnimationMixer.animation_finished] signal, so it will not quit the engine if the animation is set to be looping.
	**/
	@:index(null)
	@:getter("is_movie_quit_on_finish_enabled")
	@:setter("set_movie_quit_on_finish_enabled")
	public var movie_quit_on_finish(get, set) : Bool;
#else

	/**
		If [code]true[/code] and the engine is running in Movie Maker mode (see [MovieWriter]), exits the engine with [method SceneTree.quit] as soon as an animation is done playing in this [AnimationPlayer]. A message is printed when the engine quits for this reason.
		[b]Note:[/b] This obeys the same logic as the [signal AnimationMixer.animation_finished] signal, so it will not quit the engine if the animation is set to be looping.
	**/
	@:index(null)
	@:getter("is_movie_quit_on_finish_enabled")
	@:setter("set_movie_quit_on_finish_enabled")
	public var movie_quit_on_finish : Bool;
#end
	/**
		Triggers the [param animation_to] animation when the [param animation_from] animation completes.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3740211285.)
	@:hash_compatibility(null)
	@:nativeName("animation_set_next")
	public function animation_set_next(animation_from:godot.StringName, animation_to:godot.StringName):Void;
	/**
		Returns the key of the animation which is queued to play after the [param animation_from] animation.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1965194235)
	@:hash_compatibility(null)
	@:nativeName("animation_get_next")
	public function animation_get_next(animation_from:godot.StringName):godot.StringName;
	/**
		Specifies a blend time (in seconds) between two animations, referenced by their keys.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3231131886.)
	@:hash_compatibility(null)
	@:nativeName("set_blend_time")
	@:argMeta(2, ":meta"("double"))
	public function set_blend_time(animation_from:godot.StringName, animation_to:godot.StringName, @:meta("double") sec:Float):Void;
	/**
		Returns the blend time (in seconds) between two animations, referenced by their keys.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1958752504)
	@:hash_compatibility(null)
	@:nativeName("get_blend_time")
	public function get_blend_time(animation_from:godot.StringName, animation_to:godot.StringName):Float;
#if use_properties
	public extern inline function set_playback_default_blend_time(v: Float): Float {
		set_playback_default_blend_time_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_default_blend_time")
	@:native("set_playback_default_blend_time")
	@:argMeta(0, ":meta"("double"))
	public function set_playback_default_blend_time_impl(@:meta("double") sec:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_default_blend_time")
	@:native("set_default_blend_time")
	@:argMeta(0, ":meta"("double"))
	public function set_playback_default_blend_time(@:meta("double") sec:Float):Void;

#end
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_default_blend_time")
	@:native("get_default_blend_time")
	public function get_playback_default_blend_time():Float;
#if use_properties
	public extern inline function set_playback_auto_capture(v: Bool): Bool {
		set_playback_auto_capture_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_auto_capture")
	@:native("set_playback_auto_capture")
	public function set_playback_auto_capture_impl(auto_capture:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_auto_capture")
	@:native("set_auto_capture")
	public function set_playback_auto_capture(auto_capture:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_auto_capture")
	@:native("is_auto_capture")
	public function get_playback_auto_capture():Bool;
#if use_properties
	public extern inline function set_playback_auto_capture_duration(v: Float): Float {
		set_playback_auto_capture_duration_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_auto_capture_duration")
	@:native("set_playback_auto_capture_duration")
	@:argMeta(0, ":meta"("double"))
	public function set_playback_auto_capture_duration_impl(@:meta("double") auto_capture_duration:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_auto_capture_duration")
	@:native("set_auto_capture_duration")
	@:argMeta(0, ":meta"("double"))
	public function set_playback_auto_capture_duration(@:meta("double") auto_capture_duration:Float):Void;

#end
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_auto_capture_duration")
	@:native("get_auto_capture_duration")
	public function get_playback_auto_capture_duration():Float;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1058637742)
	@:hash_compatibility(null)
	@:nativeName("set_auto_capture_transition_type")
	public function set_auto_capture_transition_type(auto_capture_transition_type:godot.Tween_TransitionType):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3842314528.)
	@:hash_compatibility(null)
	@:nativeName("get_auto_capture_transition_type")
	public function get_auto_capture_transition_type():godot.Tween_TransitionType;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1208105857)
	@:hash_compatibility(null)
	@:nativeName("set_auto_capture_ease_type")
	public function set_auto_capture_ease_type(auto_capture_ease_type:godot.Tween_EaseType):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(631880200)
	@:hash_compatibility(null)
	@:nativeName("get_auto_capture_ease_type")
	public function get_auto_capture_ease_type():godot.Tween_EaseType;
	/**
		Plays the animation with key [param name]. Custom blend times and speed can be set.
		The [param from_end] option only affects when switching to a new animation track, or if the same track but at the start or end. It does not affect resuming playback that was paused in the middle of an animation. If [param custom_speed] is negative and [param from_end] is [code]true[/code], the animation will play backwards (which is equivalent to calling [method play_backwards]).
		The [AnimationPlayer] keeps track of its current or last played animation with [member assigned_animation]. If this method is called with that same animation [param name], or with no [param name] parameter, the assigned animation will resume playing if it was paused.
		[b]Note:[/b] The animation will be updated the next time the [AnimationPlayer] is processed. If other variables are updated at the same time this is called, they may be updated too early. To perform the update immediately, call [code]advance(0)[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3118260607.)
	@:hash_compatibility([3697947785., 2221377757.])
	@:nativeName("play")
	@:argMeta(0, ":default_value"("&\"\""))
	#if gdscript @:argMeta(0, ":noNullPad"("&\"\"")) #end
	@:argMeta(1, ":meta"("double"))
	@:argMeta(1, ":default_value"("-1"))
	#if gdscript @:argMeta(1, ":noNullPad"("-1")) #end
	@:argMeta(2, ":meta"("float"))
	@:argMeta(2, ":default_value"("1.0"))
	#if gdscript @:argMeta(2, ":noNullPad"("1.0")) #end
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	public function play(@:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?name:godot.StringName, @:meta("double") @:default_value("-1") #if gdscript @:noNullPad("-1") #end custom_blend:Float = -1., @:meta("float") @:default_value("1.0") #if gdscript @:noNullPad("1.0") #end custom_speed:Float = 1., @:default_value("false") #if gdscript @:noNullPad("false") #end from_end:Bool = false):Void;
	/**
		Plays the animation with key [param name] and the section starting from [param start_marker] and ending on [param end_marker].
		If the start marker is empty, the section starts from the beginning of the animation. If the end marker is empty, the section ends on the end of the animation. See also [method play].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1421431412)
	@:hash_compatibility(null)
	@:nativeName("play_section_with_markers")
	@:argMeta(0, ":default_value"("&\"\""))
	#if gdscript @:argMeta(0, ":noNullPad"("&\"\"")) #end
	@:argMeta(1, ":default_value"("&\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("&\"\"")) #end
	@:argMeta(2, ":default_value"("&\"\""))
	#if gdscript @:argMeta(2, ":noNullPad"("&\"\"")) #end
	@:argMeta(3, ":meta"("double"))
	@:argMeta(3, ":default_value"("-1"))
	#if gdscript @:argMeta(3, ":noNullPad"("-1")) #end
	@:argMeta(4, ":meta"("float"))
	@:argMeta(4, ":default_value"("1.0"))
	#if gdscript @:argMeta(4, ":noNullPad"("1.0")) #end
	@:argMeta(5, ":default_value"("false"))
	#if gdscript @:argMeta(5, ":noNullPad"("false")) #end
	public function play_section_with_markers(@:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?name:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?start_marker:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?end_marker:godot.StringName, @:meta("double") @:default_value("-1") #if gdscript @:noNullPad("-1") #end custom_blend:Float = -1., @:meta("float") @:default_value("1.0") #if gdscript @:noNullPad("1.0") #end custom_speed:Float = 1., @:default_value("false") #if gdscript @:noNullPad("false") #end from_end:Bool = false):Void;
	/**
		Plays the animation with key [param name] and the section starting from [param start_time] and ending on [param end_time]. See also [method play].
		Setting [param start_time] to a value outside the range of the animation means the start of the animation will be used instead, and setting [param end_time] to a value outside the range of the animation means the end of the animation will be used instead. [param start_time] cannot be equal to [param end_time].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(284774635)
	@:hash_compatibility(null)
	@:nativeName("play_section")
	@:argMeta(0, ":default_value"("&\"\""))
	#if gdscript @:argMeta(0, ":noNullPad"("&\"\"")) #end
	@:argMeta(1, ":meta"("double"))
	@:argMeta(1, ":default_value"("-1"))
	#if gdscript @:argMeta(1, ":noNullPad"("-1")) #end
	@:argMeta(2, ":meta"("double"))
	@:argMeta(2, ":default_value"("-1"))
	#if gdscript @:argMeta(2, ":noNullPad"("-1")) #end
	@:argMeta(3, ":meta"("double"))
	@:argMeta(3, ":default_value"("-1"))
	#if gdscript @:argMeta(3, ":noNullPad"("-1")) #end
	@:argMeta(4, ":meta"("float"))
	@:argMeta(4, ":default_value"("1.0"))
	#if gdscript @:argMeta(4, ":noNullPad"("1.0")) #end
	@:argMeta(5, ":default_value"("false"))
	#if gdscript @:argMeta(5, ":noNullPad"("false")) #end
	public function play_section(@:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?name:godot.StringName, @:meta("double") @:default_value("-1") #if gdscript @:noNullPad("-1") #end start_time:Float = -1., @:meta("double") @:default_value("-1") #if gdscript @:noNullPad("-1") #end end_time:Float = -1., @:meta("double") @:default_value("-1") #if gdscript @:noNullPad("-1") #end custom_blend:Float = -1., @:meta("float") @:default_value("1.0") #if gdscript @:noNullPad("1.0") #end custom_speed:Float = 1., @:default_value("false") #if gdscript @:noNullPad("false") #end from_end:Bool = false):Void;
	/**
		Plays the animation with key [param name] in reverse.
		This method is a shorthand for [method play] with [code]custom_speed = -1.0[/code] and [code]from_end = true[/code], so see its description for more information.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2787282401.)
	@:hash_compatibility([3890664824.])
	@:nativeName("play_backwards")
	@:argMeta(0, ":default_value"("&\"\""))
	#if gdscript @:argMeta(0, ":noNullPad"("&\"\"")) #end
	@:argMeta(1, ":meta"("double"))
	@:argMeta(1, ":default_value"("-1"))
	#if gdscript @:argMeta(1, ":noNullPad"("-1")) #end
	public function play_backwards(@:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?name:godot.StringName, @:meta("double") @:default_value("-1") #if gdscript @:noNullPad("-1") #end custom_blend:Float = -1.):Void;
	/**
		Plays the animation with key [param name] and the section starting from [param start_marker] and ending on [param end_marker] in reverse.
		This method is a shorthand for [method play_section_with_markers] with [code]custom_speed = -1.0[/code] and [code]from_end = true[/code], see its description for more information.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(910195100)
	@:hash_compatibility(null)
	@:nativeName("play_section_with_markers_backwards")
	@:argMeta(0, ":default_value"("&\"\""))
	#if gdscript @:argMeta(0, ":noNullPad"("&\"\"")) #end
	@:argMeta(1, ":default_value"("&\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("&\"\"")) #end
	@:argMeta(2, ":default_value"("&\"\""))
	#if gdscript @:argMeta(2, ":noNullPad"("&\"\"")) #end
	@:argMeta(3, ":meta"("double"))
	@:argMeta(3, ":default_value"("-1"))
	#if gdscript @:argMeta(3, ":noNullPad"("-1")) #end
	public function play_section_with_markers_backwards(@:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?name:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?start_marker:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?end_marker:godot.StringName, @:meta("double") @:default_value("-1") #if gdscript @:noNullPad("-1") #end custom_blend:Float = -1.):Void;
	/**
		Plays the animation with key [param name] and the section starting from [param start_time] and ending on [param end_time] in reverse.
		This method is a shorthand for [method play_section] with [code]custom_speed = -1.0[/code] and [code]from_end = true[/code], see its description for more information.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(831955981)
	@:hash_compatibility(null)
	@:nativeName("play_section_backwards")
	@:argMeta(0, ":default_value"("&\"\""))
	#if gdscript @:argMeta(0, ":noNullPad"("&\"\"")) #end
	@:argMeta(1, ":meta"("double"))
	@:argMeta(1, ":default_value"("-1"))
	#if gdscript @:argMeta(1, ":noNullPad"("-1")) #end
	@:argMeta(2, ":meta"("double"))
	@:argMeta(2, ":default_value"("-1"))
	#if gdscript @:argMeta(2, ":noNullPad"("-1")) #end
	@:argMeta(3, ":meta"("double"))
	@:argMeta(3, ":default_value"("-1"))
	#if gdscript @:argMeta(3, ":noNullPad"("-1")) #end
	public function play_section_backwards(@:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?name:godot.StringName, @:meta("double") @:default_value("-1") #if gdscript @:noNullPad("-1") #end start_time:Float = -1., @:meta("double") @:default_value("-1") #if gdscript @:noNullPad("-1") #end end_time:Float = -1., @:meta("double") @:default_value("-1") #if gdscript @:noNullPad("-1") #end custom_blend:Float = -1.):Void;
	/**
		See also [method AnimationMixer.capture].
		You can use this method to use more detailed options for capture than those performed by [member playback_auto_capture]. When [member playback_auto_capture] is [code]false[/code], this method is almost the same as the following:
		[codeblock]
		capture(name, duration, trans_type, ease_type)
		play(name, custom_blend, custom_speed, from_end)
		[/codeblock]
		If [param name] is blank, it specifies [member assigned_animation].
		If [param duration] is a negative value, the duration is set to the interval between the current position and the first key, when [param from_end] is [code]true[/code], uses the interval between the current position and the last key instead.
		[b]Note:[/b] The [param duration] takes [member speed_scale] into account, but [param custom_speed] does not, because the capture cache is interpolated with the blend result and the result may contain multiple animations.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1572969103)
	@:hash_compatibility([3180464118.])
	@:nativeName("play_with_capture")
	@:argMeta(0, ":default_value"("&\"\""))
	#if gdscript @:argMeta(0, ":noNullPad"("&\"\"")) #end
	@:argMeta(1, ":meta"("double"))
	@:argMeta(1, ":default_value"("-1.0"))
	#if gdscript @:argMeta(1, ":noNullPad"("-1.0")) #end
	@:argMeta(2, ":meta"("double"))
	@:argMeta(2, ":default_value"("-1"))
	#if gdscript @:argMeta(2, ":noNullPad"("-1")) #end
	@:argMeta(3, ":meta"("float"))
	@:argMeta(3, ":default_value"("1.0"))
	#if gdscript @:argMeta(3, ":noNullPad"("1.0")) #end
	@:argMeta(4, ":default_value"("false"))
	#if gdscript @:argMeta(4, ":noNullPad"("false")) #end
	@:argMeta(5, ":default_value"("Tween.TransitionType.TRANS_LINEAR"))
	#if gdscript @:argMeta(5, ":noNullPad"("Tween.TransitionType.TRANS_LINEAR")) #end
	@:argMeta(6, ":default_value"("Tween.EaseType.EASE_IN"))
	#if gdscript @:argMeta(6, ":noNullPad"("Tween.EaseType.EASE_IN")) #end
	public function play_with_capture(@:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?name:godot.StringName, @:meta("double") @:default_value("-1.0") #if gdscript @:noNullPad("-1.0") #end duration:Float = -1., @:meta("double") @:default_value("-1") #if gdscript @:noNullPad("-1") #end custom_blend:Float = -1., @:meta("float") @:default_value("1.0") #if gdscript @:noNullPad("1.0") #end custom_speed:Float = 1., @:default_value("false") #if gdscript @:noNullPad("false") #end from_end:Bool = false, @:default_value("Tween.TransitionType.TRANS_LINEAR") #if gdscript @:noNullPad("Tween.TransitionType.TRANS_LINEAR") #end trans_type:godot.Tween_TransitionType = godot.Tween_TransitionType.TRANS_LINEAR, @:default_value("Tween.EaseType.EASE_IN") #if gdscript @:noNullPad("Tween.EaseType.EASE_IN") #end ease_type:godot.Tween_EaseType = godot.Tween_EaseType.EASE_IN):Void;
	/**
		Pauses the currently playing animation. The [member current_animation_position] will be kept and calling [method play] or [method play_backwards] without arguments or with the same animation name as [member assigned_animation] will resume the animation.
		See also [method stop].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("pause")
	public function pause():Void;
	/**
		Stops the currently playing animation. The animation position is reset to [code]0[/code] and the [code]custom_speed[/code] is reset to [code]1.0[/code]. See also [method pause].
		If [param keep_state] is [code]true[/code], the animation state is not updated visually.
		[b]Note:[/b] The method / audio / animation playback tracks will not be processed by this method.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(107499316)
	@:hash_compatibility(null)
	@:nativeName("stop")
	@:argMeta(0, ":default_value"("false"))
	#if gdscript @:argMeta(0, ":noNullPad"("false")) #end
	public function stop(@:default_value("false") #if gdscript @:noNullPad("false") #end keep_state:Bool = false):Void;
	/**
		Returns [code]true[/code] if an animation is currently playing (even if [member speed_scale] and/or [code]custom_speed[/code] are [code]0[/code]).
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
	/**
		Returns [code]true[/code] if the an animation is currently active. An animation is active if it was played by calling [method play] and was not finished yet, or was stopped by calling [method stop].
		This can be used to check whether an animation is currently paused or stopped.
		[codeblock]
		var is_paused = not is_playing() and is_animation_active()
		var is_stopped = not is_playing() and not is_animation_active()
		[/codeblock]
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_animation_active")
	public function is_animation_active():Bool;
#if use_properties
	public extern inline function set_current_animation(v: godot.StringName): godot.StringName {
		set_current_animation_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility([83702148])
	@:nativeName("set_current_animation")
	@:native("set_current_animation")
	public function set_current_animation_impl(animation:godot.StringName):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility([83702148])
	@:nativeName("set_current_animation")
	public function set_current_animation(animation:godot.StringName):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2002593661)
	@:hash_compatibility([201670096])
	@:nativeName("get_current_animation")
	public function get_current_animation():godot.StringName;
#if use_properties
	public extern inline function set_assigned_animation(v: godot.StringName): godot.StringName {
		set_assigned_animation_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility([83702148])
	@:nativeName("set_assigned_animation")
	@:native("set_assigned_animation")
	public function set_assigned_animation_impl(animation:godot.StringName):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility([83702148])
	@:nativeName("set_assigned_animation")
	public function set_assigned_animation(animation:godot.StringName):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2002593661)
	@:hash_compatibility([201670096])
	@:nativeName("get_assigned_animation")
	public function get_assigned_animation():godot.StringName;
	/**
		Queues an animation for playback once the current animation and all previously queued animations are done.
		[b]Note:[/b] If a looped animation is currently playing, the queued animation will never play unless the looped animation is stopped somehow.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("queue")
	public function queue(name:godot.StringName):Void;
	/**
		Returns a list of the animation keys that are currently queued to play.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2915620761.)
	@:hash_compatibility([2981934095.])
	@:nativeName("get_queue")
	public function get_queue():Array<godot.StringName>;
	/**
		Clears all queued, unplayed animations.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_queue")
	public function clear_queue():Void;
#if use_properties
	public extern inline function set_speed_scale(v: Float): Float {
		set_speed_scale_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_speed_scale")
	@:native("set_speed_scale")
	@:argMeta(0, ":meta"("float"))
	public function set_speed_scale_impl(@:meta("float") speed:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_speed_scale")
	@:argMeta(0, ":meta"("float"))
	public function set_speed_scale(@:meta("float") speed:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_speed_scale")
	public function get_speed_scale():Float;
	/**
		Returns the actual playing speed of current animation or [code]0[/code] if not playing. This speed is the [member speed_scale] property multiplied by [code]custom_speed[/code] argument specified when calling the [method play] method.
		Returns a negative value if the current animation is playing backwards.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_playing_speed")
	public function get_playing_speed():Float;
#if use_properties
	public extern inline function set_autoplay(v: godot.StringName): godot.StringName {
		set_autoplay_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility([83702148])
	@:nativeName("set_autoplay")
	@:native("set_autoplay")
	public function set_autoplay_impl(name:godot.StringName):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility([83702148])
	@:nativeName("set_autoplay")
	public function set_autoplay(name:godot.StringName):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2002593661)
	@:hash_compatibility([201670096])
	@:nativeName("get_autoplay")
	public function get_autoplay():godot.StringName;
#if use_properties
	public extern inline function set_movie_quit_on_finish(v: Bool): Bool {
		set_movie_quit_on_finish_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_movie_quit_on_finish_enabled")
	@:native("set_movie_quit_on_finish")
	public function set_movie_quit_on_finish_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_movie_quit_on_finish_enabled")
	@:native("set_movie_quit_on_finish_enabled")
	public function set_movie_quit_on_finish(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_movie_quit_on_finish_enabled")
	@:native("is_movie_quit_on_finish_enabled")
	public function get_movie_quit_on_finish():Bool;
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_current_animation_position")
	public function get_current_animation_position():Float;
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_current_animation_length")
	public function get_current_animation_length():Float;
	/**
		Changes the start and end markers of the section being played. The current playback position will be clamped within the new section. See also [method play_section_with_markers].
		If the argument is empty, the section uses the beginning or end of the animation. If both are empty, it means that the section is not set.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(794792241)
	@:hash_compatibility(null)
	@:nativeName("set_section_with_markers")
	@:argMeta(0, ":default_value"("&\"\""))
	#if gdscript @:argMeta(0, ":noNullPad"("&\"\"")) #end
	@:argMeta(1, ":default_value"("&\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("&\"\"")) #end
	public function set_section_with_markers(@:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?start_marker:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?end_marker:godot.StringName):Void;
	/**
		Changes the start and end times of the section being played. The current playback position will be clamped within the new section. See also [method play_section].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3749779719.)
	@:hash_compatibility(null)
	@:nativeName("set_section")
	@:argMeta(0, ":meta"("double"))
	@:argMeta(0, ":default_value"("-1"))
	#if gdscript @:argMeta(0, ":noNullPad"("-1")) #end
	@:argMeta(1, ":meta"("double"))
	@:argMeta(1, ":default_value"("-1"))
	#if gdscript @:argMeta(1, ":noNullPad"("-1")) #end
	public function set_section(@:meta("double") @:default_value("-1") #if gdscript @:noNullPad("-1") #end start_time:Float = -1., @:meta("double") @:default_value("-1") #if gdscript @:noNullPad("-1") #end end_time:Float = -1.):Void;
	/**
		Resets the current section. Does nothing if a section has not been set.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("reset_section")
	public function reset_section():Void;
	/**
		Returns the start time of the section currently being played.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_section_start_time")
	public function get_section_start_time():Float;
	/**
		Returns the end time of the section currently being played.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_section_end_time")
	public function get_section_end_time():Float;
	/**
		Returns [code]true[/code] if an animation is currently playing with a section.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("has_section")
	public function has_section():Bool;
	/**
		Seeks the animation to the [param seconds] point in time (in seconds). If [param update] is [code]true[/code], the animation updates too, otherwise it updates at process time. Events between the current frame and [param seconds] are skipped.
		If [param update_only] is [code]true[/code], the method / audio / animation playback tracks will not be processed.
		[b]Note:[/b] Seeking to the end of the animation doesn't emit [signal AnimationMixer.animation_finished]. If you want to skip animation and emit the signal, use [method AnimationMixer.advance].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1807872683)
	@:hash_compatibility([2087892650])
	@:nativeName("seek")
	@:argMeta(0, ":meta"("double"))
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public function seek(@:meta("double") seconds:Float, @:default_value("false") #if gdscript @:noNullPad("false") #end update:Bool = false, @:default_value("false") #if gdscript @:noNullPad("false") #end update_only:Bool = false):Void;
	/**
		Sets the process notification in which to update animations.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1663839457)
	@:hash_compatibility(null)
	@:nativeName("set_process_callback")
	public function set_process_callback(mode:godot.AnimationPlayer_AnimationProcessCallback):Void;
	/**
		Returns the process notification in which to update animations.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4207496604.)
	@:hash_compatibility(null)
	@:nativeName("get_process_callback")
	public function get_process_callback():godot.AnimationPlayer_AnimationProcessCallback;
	/**
		Sets the call mode used for "Call Method" tracks.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3413514846.)
	@:hash_compatibility(null)
	@:nativeName("set_method_call_mode")
	public function set_method_call_mode(mode:godot.AnimationPlayer_AnimationMethodCallMode):Void;
	/**
		Returns the call mode used for "Call Method" tracks.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3583380054.)
	@:hash_compatibility(null)
	@:nativeName("get_method_call_mode")
	public function get_method_call_mode():godot.AnimationPlayer_AnimationMethodCallMode;
	/**
		Sets the node which node path references will travel from.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1348162250)
	@:hash_compatibility(null)
	@:nativeName("set_root")
	public function set_root(path:godot.NodePath):Void;
	/**
		Returns the node which node path references will travel from.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4075236667.)
	@:hash_compatibility(null)
	@:nativeName("get_root")
	public function get_root():godot.NodePath;
	/**
		Signal arguments: (anim_name: StringName)
		
		Emitted when [member current_animation] changes.
	**/
	@:signal
	@:nativeName("current_animation_changed")
	@:signal_arg(0, "anim_name", "StringName")
	public var current_animation_changed : godot.Signal;
	/**
		Signal arguments: (old_name: StringName, new_name: StringName)
		
		Emitted when a queued animation plays after the previous animation finished. See also [method AnimationPlayer.queue].
		[b]Note:[/b] The signal is not emitted when the animation is changed via [method AnimationPlayer.play] or by an [AnimationTree].
	**/
	@:signal
	@:nativeName("animation_changed")
	@:signal_arg(0, "old_name", "StringName")
	@:signal_arg(1, "new_name", "StringName")
	public var animation_changed : godot.Signal;
}