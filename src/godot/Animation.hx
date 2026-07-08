/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This resource holds data that can be used to animate anything in the engine. Animations are divided into tracks and each track must be linked to a node. The state of that node can be changed through time, by adding timed keys (events) to the track.
	[codeblocks]
	[gdscript]
	# This creates an animation that makes the node "Enemy" move to the right by
	# 100 pixels in 2.0 seconds.
	var animation = Animation.new()
	var track_index = animation.add_track(Animation.TYPE_VALUE)
	animation.track_set_path(track_index, "Enemy:position:x")
	animation.track_insert_key(track_index, 0.0, 0)
	animation.track_insert_key(track_index, 2.0, 100)
	animation.length = 2.0
	[/gdscript]
	[csharp]
	// This creates an animation that makes the node "Enemy" move to the right by
	// 100 pixels in 2.0 seconds.
	var animation = new Animation();
	int trackIndex = animation.AddTrack(Animation.TrackType.Value);
	animation.TrackSetPath(trackIndex, "Enemy:position:x");
	animation.TrackInsertKey(trackIndex, 0.0f, 0);
	animation.TrackInsertKey(trackIndex, 2.0f, 100);
	animation.Length = 2.0f;
	[/csharp]
	[/codeblocks]
	Animations are just data containers, and must be added to nodes such as an [AnimationPlayer] to be played back. Animation tracks have different types, each with its own set of dedicated methods. Check [enum TrackType] to see available types.
	[b]Note:[/b] For 3D position/rotation/scale, using the dedicated [constant TYPE_POSITION_3D], [constant TYPE_ROTATION_3D] and [constant TYPE_SCALE_3D] track types instead of [constant TYPE_VALUE] is recommended for performance reasons.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class Animation extends godot.Resource {
	public function new();
#if use_properties
	/**
		The total length of the animation (in seconds).
		[b]Note:[/b] Length is not delimited by the last key, as this one may be before or after the end to ensure correct interpolation and looping.
	**/
	@:index(null)
	@:getter("get_length")
	@:setter("set_length")
	public var length(get, set) : Float;
#else

	/**
		The total length of the animation (in seconds).
		[b]Note:[/b] Length is not delimited by the last key, as this one may be before or after the end to ensure correct interpolation and looping.
	**/
	@:index(null)
	@:getter("get_length")
	@:setter("set_length")
	public var length : Float;
#end
#if !use_properties
	/**
		Determines the behavior of both ends of the animation timeline during animation playback. This is used for correct interpolation of animation cycles, and for hinting the player that it must restart the animation.
	**/
	@:index(null)
	@:getter("get_loop_mode")
	@:setter("set_loop_mode")
	public var loop_mode : Int;
#end
#if use_properties
	/**
		The animation step value.
	**/
	@:index(null)
	@:getter("get_step")
	@:setter("set_step")
	public var step(get, set) : Float;
#else

	/**
		The animation step value.
	**/
	@:index(null)
	@:getter("get_step")
	@:setter("set_step")
	public var step : Float;
#end
#if use_properties
	/**
		Returns [code]true[/code] if the capture track is included. This is a cached readonly value for performance.
	**/
	@:index(null)
	@:getter("is_capture_included")
	@:setter(null)
	public var capture_included(get, never) : Bool;
#else

	/**
		Returns [code]true[/code] if the capture track is included. This is a cached readonly value for performance.
	**/
	@:index(null)
	@:getter("is_capture_included")
	@:setter(null)
	public var capture_included : Bool;
#end
	/**
		Adds a track to the Animation.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3843682357.)
	@:hash_compatibility([2393815928.])
	@:nativeName("add_track")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(1, ":default_value"("-1"))
	#if gdscript @:argMeta(1, ":noNullPad"("-1")) #end
	public function add_track(type:godot.Animation_TrackType, @:meta("int32") @:default_value("-1") #if gdscript @:noNullPad("-1") #end at_position:Int = -1):Int;
	/**
		Removes a track by specifying the track index.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("remove_track")
	@:argMeta(0, ":meta"("int32"))
	public function remove_track(@:meta("int32") track_idx:Int):Void;
	/**
		Returns the amount of tracks in the animation.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_track_count")
	public function get_track_count():Int;
	/**
		Gets the type of a track.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3445944217.)
	@:hash_compatibility(null)
	@:nativeName("track_get_type")
	@:argMeta(0, ":meta"("int32"))
	public function track_get_type(@:meta("int32") track_idx:Int):godot.Animation_TrackType;
	/**
		Gets the path of a track. For more information on the path format, see [method track_set_path].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(408788394)
	@:hash_compatibility(null)
	@:nativeName("track_get_path")
	@:argMeta(0, ":meta"("int32"))
	public function track_get_path(@:meta("int32") track_idx:Int):godot.NodePath;
	/**
		Sets the path of a track. Paths must be valid scene-tree paths to a node and must be specified starting from the [member AnimationMixer.root_node] that will reproduce the animation. Tracks that control properties or bones must append their name after the path, separated by [code]":"[/code].
		For example, [code]"character/skeleton:ankle"[/code] or [code]"character/mesh:transform/local"[/code].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2761262315.)
	@:hash_compatibility(null)
	@:nativeName("track_set_path")
	@:argMeta(0, ":meta"("int32"))
	public function track_set_path(@:meta("int32") track_idx:Int, path:godot.NodePath):Void;
	/**
		Returns the index of the specified track. If the track is not found, return -1.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(245376003)
	@:hash_compatibility(null)
	@:nativeName("find_track")
	public function find_track(path:godot.NodePath, type:godot.Animation_TrackType):Int;
	/**
		Moves a track up.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("track_move_up")
	@:argMeta(0, ":meta"("int32"))
	public function track_move_up(@:meta("int32") track_idx:Int):Void;
	/**
		Moves a track down.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("track_move_down")
	@:argMeta(0, ":meta"("int32"))
	public function track_move_down(@:meta("int32") track_idx:Int):Void;
	/**
		Changes the index position of track [param track_idx] to the one defined in [param to_idx].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("track_move_to")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function track_move_to(@:meta("int32") track_idx:Int, @:meta("int32") to_idx:Int):Void;
	/**
		Swaps the track [param track_idx]'s index position with the track [param with_idx].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("track_swap")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function track_swap(@:meta("int32") track_idx:Int, @:meta("int32") with_idx:Int):Void;
	/**
		Sets the given track as imported or not.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("track_set_imported")
	@:argMeta(0, ":meta"("int32"))
	public function track_set_imported(@:meta("int32") track_idx:Int, imported:Bool):Void;
	/**
		Returns [code]true[/code] if the given track is imported. Else, return [code]false[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("track_is_imported")
	@:argMeta(0, ":meta"("int32"))
	public function track_is_imported(@:meta("int32") track_idx:Int):Bool;
	/**
		Enables/disables the given track. Tracks are enabled by default.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("track_set_enabled")
	@:argMeta(0, ":meta"("int32"))
	public function track_set_enabled(@:meta("int32") track_idx:Int, enabled:Bool):Void;
	/**
		Returns [code]true[/code] if the track at index [param track_idx] is enabled.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("track_is_enabled")
	@:argMeta(0, ":meta"("int32"))
	public function track_is_enabled(@:meta("int32") track_idx:Int):Bool;
	/**
		Inserts a key in a given 3D position track. Returns the key index.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2540608232.)
	@:hash_compatibility(null)
	@:nativeName("position_track_insert_key")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("double"))
	public function position_track_insert_key(@:meta("int32") track_idx:Int, @:meta("double") time:Float, position:godot.Vector3):Int;
	/**
		Inserts a key in a given 3D rotation track. Returns the key index.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4165004800.)
	@:hash_compatibility(null)
	@:nativeName("rotation_track_insert_key")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("double"))
	public function rotation_track_insert_key(@:meta("int32") track_idx:Int, @:meta("double") time:Float, rotation:godot.Quaternion):Int;
	/**
		Inserts a key in a given 3D scale track. Returns the key index.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2540608232.)
	@:hash_compatibility(null)
	@:nativeName("scale_track_insert_key")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("double"))
	public function scale_track_insert_key(@:meta("int32") track_idx:Int, @:meta("double") time:Float, scale:godot.Vector3):Int;
	/**
		Inserts a key in a given blend shape track. Returns the key index.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1534913637)
	@:hash_compatibility(null)
	@:nativeName("blend_shape_track_insert_key")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("double"))
	@:argMeta(2, ":meta"("float"))
	public function blend_shape_track_insert_key(@:meta("int32") track_idx:Int, @:meta("double") time:Float, @:meta("float") amount:Float):Int;
	/**
		Returns the interpolated position value at the given time (in seconds). The [param track_idx] must be the index of a 3D position track.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3530011197.)
	@:hash_compatibility([3285246857.])
	@:nativeName("position_track_interpolate")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("double"))
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public function position_track_interpolate(@:meta("int32") track_idx:Int, @:meta("double") time_sec:Float, @:default_value("false") #if gdscript @:noNullPad("false") #end backward:Bool = false):godot.Vector3;
	/**
		Returns the interpolated rotation value at the given time (in seconds). The [param track_idx] must be the index of a 3D rotation track.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2915876792.)
	@:hash_compatibility([1988711975])
	@:nativeName("rotation_track_interpolate")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("double"))
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public function rotation_track_interpolate(@:meta("int32") track_idx:Int, @:meta("double") time_sec:Float, @:default_value("false") #if gdscript @:noNullPad("false") #end backward:Bool = false):godot.Quaternion;
	/**
		Returns the interpolated scale value at the given time (in seconds). The [param track_idx] must be the index of a 3D scale track.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3530011197.)
	@:hash_compatibility([3285246857.])
	@:nativeName("scale_track_interpolate")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("double"))
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public function scale_track_interpolate(@:meta("int32") track_idx:Int, @:meta("double") time_sec:Float, @:default_value("false") #if gdscript @:noNullPad("false") #end backward:Bool = false):godot.Vector3;
	/**
		Returns the interpolated blend shape value at the given time (in seconds). The [param track_idx] must be the index of a blend shape track.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2482365182.)
	@:hash_compatibility([1900462983])
	@:nativeName("blend_shape_track_interpolate")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("double"))
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public function blend_shape_track_interpolate(@:meta("int32") track_idx:Int, @:meta("double") time_sec:Float, @:default_value("false") #if gdscript @:noNullPad("false") #end backward:Bool = false):Float;
	/**
		Inserts a generic key in a given track. Returns the key index.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(808952278)
	@:hash_compatibility([1985425300])
	@:nativeName("track_insert_key")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("double"))
	@:argMeta(3, ":meta"("float"))
	@:argMeta(3, ":default_value"("1"))
	#if gdscript @:argMeta(3, ":noNullPad"("1")) #end
	public function track_insert_key(@:meta("int32") track_idx:Int, @:meta("double") time:Float, key:Dynamic, @:meta("float") @:default_value("1") #if gdscript @:noNullPad("1") #end transition:Float = 1.):Int;
	/**
		Removes a key by index in a given track.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3937882851.)
	@:hash_compatibility(null)
	@:nativeName("track_remove_key")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function track_remove_key(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int):Void;
	/**
		Removes a key at [param time] in a given track.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1602489585)
	@:hash_compatibility(null)
	@:nativeName("track_remove_key_at_time")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("double"))
	public function track_remove_key_at_time(@:meta("int32") track_idx:Int, @:meta("double") time:Float):Void;
	/**
		Sets the value of an existing key.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2060538656)
	@:hash_compatibility(null)
	@:nativeName("track_set_key_value")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function track_set_key_value(@:meta("int32") track_idx:Int, @:meta("int32") key:Int, value:Dynamic):Void;
	/**
		Sets the transition curve (easing) for a specific key (see the built-in math function [method @GlobalScope.ease]).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3506521499.)
	@:hash_compatibility(null)
	@:nativeName("track_set_key_transition")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("float"))
	public function track_set_key_transition(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int, @:meta("float") transition:Float):Void;
	/**
		Sets the time of an existing key.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3506521499.)
	@:hash_compatibility(null)
	@:nativeName("track_set_key_time")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("double"))
	public function track_set_key_time(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int, @:meta("double") time:Float):Void;
	/**
		Returns the transition curve (easing) for a specific key (see the built-in math function [method @GlobalScope.ease]).
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3085491603.)
	@:hash_compatibility(null)
	@:nativeName("track_get_key_transition")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function track_get_key_transition(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int):Float;
	/**
		Returns the number of keys in a given track.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(923996154)
	@:hash_compatibility(null)
	@:nativeName("track_get_key_count")
	@:argMeta(0, ":meta"("int32"))
	public function track_get_key_count(@:meta("int32") track_idx:Int):Int;
	/**
		Returns the value of a given key in a given track.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(678354945)
	@:hash_compatibility(null)
	@:nativeName("track_get_key_value")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function track_get_key_value(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int):Dynamic;
	/**
		Returns the time at which the key is located.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3085491603.)
	@:hash_compatibility(null)
	@:nativeName("track_get_key_time")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function track_get_key_time(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int):Float;
	/**
		Finds the key index by time in a given track. Optionally, only find it if the approx/exact time is given.
		If [param limit] is [code]true[/code], it does not return keys outside the animation range.
		If [param backward] is [code]true[/code], the direction is reversed in methods that rely on one directional processing.
		For example, in case [param find_mode] is [constant FIND_MODE_NEAREST], if there is no key in the current position just after seeked, the first key found is retrieved by searching before the position, but if [param backward] is [code]true[/code], the first key found is retrieved after the position.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4230953007.)
	@:hash_compatibility([3245197284., 3898229885.])
	@:nativeName("track_find_key")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("double"))
	@:argMeta(2, ":default_value"("Animation.FindMode.FIND_MODE_NEAREST"))
	#if gdscript @:argMeta(2, ":noNullPad"("Animation.FindMode.FIND_MODE_NEAREST")) #end
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	@:argMeta(4, ":default_value"("false"))
	#if gdscript @:argMeta(4, ":noNullPad"("false")) #end
	public function track_find_key(@:meta("int32") track_idx:Int, @:meta("double") time:Float, @:default_value("Animation.FindMode.FIND_MODE_NEAREST") #if gdscript @:noNullPad("Animation.FindMode.FIND_MODE_NEAREST") #end find_mode:godot.Animation_FindMode = godot.Animation_FindMode.FIND_MODE_NEAREST, @:default_value("false") #if gdscript @:noNullPad("false") #end limit:Bool = false, @:default_value("false") #if gdscript @:noNullPad("false") #end backward:Bool = false):Int;
	/**
		Sets the interpolation type of a given track.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4112932513.)
	@:hash_compatibility(null)
	@:nativeName("track_set_interpolation_type")
	@:argMeta(0, ":meta"("int32"))
	public function track_set_interpolation_type(@:meta("int32") track_idx:Int, interpolation:godot.Animation_InterpolationType):Void;
	/**
		Returns the interpolation type of a given track.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1530756894)
	@:hash_compatibility(null)
	@:nativeName("track_get_interpolation_type")
	@:argMeta(0, ":meta"("int32"))
	public function track_get_interpolation_type(@:meta("int32") track_idx:Int):godot.Animation_InterpolationType;
	/**
		If [code]true[/code], the track at [param track_idx] wraps the interpolation loop.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("track_set_interpolation_loop_wrap")
	@:argMeta(0, ":meta"("int32"))
	public function track_set_interpolation_loop_wrap(@:meta("int32") track_idx:Int, interpolation:Bool):Void;
	/**
		Returns [code]true[/code] if the track at [param track_idx] wraps the interpolation loop. New tracks wrap the interpolation loop by default.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("track_get_interpolation_loop_wrap")
	@:argMeta(0, ":meta"("int32"))
	public function track_get_interpolation_loop_wrap(@:meta("int32") track_idx:Int):Bool;
	/**
		Returns [code]true[/code] if the track is compressed, [code]false[/code] otherwise. See also [method compress].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("track_is_compressed")
	@:argMeta(0, ":meta"("int32"))
	public function track_is_compressed(@:meta("int32") track_idx:Int):Bool;
	/**
		Sets the update mode (see [enum UpdateMode]) of a value track.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2854058312.)
	@:hash_compatibility(null)
	@:nativeName("value_track_set_update_mode")
	@:argMeta(0, ":meta"("int32"))
	public function value_track_set_update_mode(@:meta("int32") track_idx:Int, mode:godot.Animation_UpdateMode):Void;
	/**
		Returns the update mode of a value track.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1440326473)
	@:hash_compatibility(null)
	@:nativeName("value_track_get_update_mode")
	@:argMeta(0, ":meta"("int32"))
	public function value_track_get_update_mode(@:meta("int32") track_idx:Int):godot.Animation_UpdateMode;
	/**
		Returns the interpolated value at the given time (in seconds). The [param track_idx] must be the index of a value track.
		A [param backward] mainly affects the direction of key retrieval of the track with [constant UPDATE_DISCRETE] converted by [constant AnimationMixer.ANIMATION_CALLBACK_MODE_DISCRETE_FORCE_CONTINUOUS] to match the result with [method track_find_key].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(747269075)
	@:hash_compatibility([491147702])
	@:nativeName("value_track_interpolate")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("double"))
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public function value_track_interpolate(@:meta("int32") track_idx:Int, @:meta("double") time_sec:Float, @:default_value("false") #if gdscript @:noNullPad("false") #end backward:Bool = false):Dynamic;
	/**
		Returns the method name of a method track.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(351665558)
	@:hash_compatibility(null)
	@:nativeName("method_track_get_name")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function method_track_get_name(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int):godot.StringName;
	/**
		Returns the arguments values to be called on a method track for a given key in a given track.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2345056839.)
	@:hash_compatibility(null)
	@:nativeName("method_track_get_params")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function method_track_get_params(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int):GodotArray;
	/**
		Inserts a Bezier Track key at the given [param time] in seconds. The [param track_idx] must be the index of a Bezier Track.
		[param in_handle] is the left-side weight of the added Bezier curve point, [param out_handle] is the right-side one, while [param value] is the actual value at this point.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3656773645.)
	@:hash_compatibility([1057544502])
	@:nativeName("bezier_track_insert_key")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("double"))
	@:argMeta(2, ":meta"("float"))
	@:argMeta(3, ":default_value"("Vector2(0, 0)"))
	#if gdscript @:argMeta(3, ":noNullPad"("Vector2(0, 0)")) #end
	@:argMeta(4, ":default_value"("Vector2(0, 0)"))
	#if gdscript @:argMeta(4, ":noNullPad"("Vector2(0, 0)")) #end
	public function bezier_track_insert_key(@:meta("int32") track_idx:Int, @:meta("double") time:Float, @:meta("float") value:Float, @:default_value("Vector2(0, 0)") #if gdscript @:noNullPad("Vector2(0, 0)") #end ?in_handle:godot.Vector2, @:default_value("Vector2(0, 0)") #if gdscript @:noNullPad("Vector2(0, 0)") #end ?out_handle:godot.Vector2):Int;
	/**
		Sets the value of the key identified by [param key_idx] to the given value. The [param track_idx] must be the index of a Bezier Track.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3506521499.)
	@:hash_compatibility(null)
	@:nativeName("bezier_track_set_key_value")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("float"))
	public function bezier_track_set_key_value(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int, @:meta("float") value:Float):Void;
	/**
		Sets the in handle of the key identified by [param key_idx] to value [param in_handle]. The [param track_idx] must be the index of a Bezier Track.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1719223284)
	@:hash_compatibility([1028302688])
	@:nativeName("bezier_track_set_key_in_handle")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(3, ":meta"("float"))
	@:argMeta(3, ":default_value"("1.0"))
	#if gdscript @:argMeta(3, ":noNullPad"("1.0")) #end
	public function bezier_track_set_key_in_handle(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int, in_handle:godot.Vector2, @:meta("float") @:default_value("1.0") #if gdscript @:noNullPad("1.0") #end balanced_value_time_ratio:Float = 1.):Void;
	/**
		Sets the out handle of the key identified by [param key_idx] to value [param out_handle]. The [param track_idx] must be the index of a Bezier Track.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1719223284)
	@:hash_compatibility([1028302688])
	@:nativeName("bezier_track_set_key_out_handle")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(3, ":meta"("float"))
	@:argMeta(3, ":default_value"("1.0"))
	#if gdscript @:argMeta(3, ":noNullPad"("1.0")) #end
	public function bezier_track_set_key_out_handle(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int, out_handle:godot.Vector2, @:meta("float") @:default_value("1.0") #if gdscript @:noNullPad("1.0") #end balanced_value_time_ratio:Float = 1.):Void;
	/**
		Returns the value of the key identified by [param key_idx]. The [param track_idx] must be the index of a Bezier Track.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3085491603.)
	@:hash_compatibility(null)
	@:nativeName("bezier_track_get_key_value")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function bezier_track_get_key_value(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int):Float;
	/**
		Returns the in handle of the key identified by [param key_idx]. The [param track_idx] must be the index of a Bezier Track.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3016396712.)
	@:hash_compatibility(null)
	@:nativeName("bezier_track_get_key_in_handle")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function bezier_track_get_key_in_handle(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int):godot.Vector2;
	/**
		Returns the out handle of the key identified by [param key_idx]. The [param track_idx] must be the index of a Bezier Track.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3016396712.)
	@:hash_compatibility(null)
	@:nativeName("bezier_track_get_key_out_handle")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function bezier_track_get_key_out_handle(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int):godot.Vector2;
	/**
		Returns the interpolated value at the given [param time] (in seconds). The [param track_idx] must be the index of a Bezier Track.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1900462983)
	@:hash_compatibility(null)
	@:nativeName("bezier_track_interpolate")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("double"))
	public function bezier_track_interpolate(@:meta("int32") track_idx:Int, @:meta("double") time:Float):Float;
	/**
		Inserts an Audio Track key at the given [param time] in seconds. The [param track_idx] must be the index of an Audio Track.
		[param stream] is the [AudioStream] resource to play. [param start_offset] is the number of seconds cut off at the beginning of the audio stream, while [param end_offset] is at the ending.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4021027286.)
	@:hash_compatibility([3489962123.])
	@:nativeName("audio_track_insert_key")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("double"))
	@:argMeta(3, ":meta"("float"))
	@:argMeta(3, ":default_value"("0"))
	#if gdscript @:argMeta(3, ":noNullPad"("0")) #end
	@:argMeta(4, ":meta"("float"))
	@:argMeta(4, ":default_value"("0"))
	#if gdscript @:argMeta(4, ":noNullPad"("0")) #end
	public function audio_track_insert_key(@:meta("int32") track_idx:Int, @:meta("double") time:Float, stream:godot.Resource, @:meta("float") @:default_value("0") #if gdscript @:noNullPad("0") #end start_offset:Float = 0., @:meta("float") @:default_value("0") #if gdscript @:noNullPad("0") #end end_offset:Float = 0.):Int;
	/**
		Sets the stream of the key identified by [param key_idx] to value [param stream]. The [param track_idx] must be the index of an Audio Track.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3886397084.)
	@:hash_compatibility(null)
	@:nativeName("audio_track_set_key_stream")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function audio_track_set_key_stream(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int, stream:godot.Resource):Void;
	/**
		Sets the start offset of the key identified by [param key_idx] to value [param offset]. The [param track_idx] must be the index of an Audio Track.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3506521499.)
	@:hash_compatibility(null)
	@:nativeName("audio_track_set_key_start_offset")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("float"))
	public function audio_track_set_key_start_offset(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int, @:meta("float") offset:Float):Void;
	/**
		Sets the end offset of the key identified by [param key_idx] to value [param offset]. The [param track_idx] must be the index of an Audio Track.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3506521499.)
	@:hash_compatibility(null)
	@:nativeName("audio_track_set_key_end_offset")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(2, ":meta"("float"))
	public function audio_track_set_key_end_offset(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int, @:meta("float") offset:Float):Void;
	/**
		Returns the audio stream of the key identified by [param key_idx]. The [param track_idx] must be the index of an Audio Track.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(635277205)
	@:hash_compatibility(null)
	@:nativeName("audio_track_get_key_stream")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function audio_track_get_key_stream(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int):godot.Resource;
	/**
		Returns the start offset of the key identified by [param key_idx]. The [param track_idx] must be the index of an Audio Track.
		Start offset is the number of seconds cut off at the beginning of the audio stream.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3085491603.)
	@:hash_compatibility(null)
	@:nativeName("audio_track_get_key_start_offset")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function audio_track_get_key_start_offset(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int):Float;
	/**
		Returns the end offset of the key identified by [param key_idx]. The [param track_idx] must be the index of an Audio Track.
		End offset is the number of seconds cut off at the ending of the audio stream.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3085491603.)
	@:hash_compatibility(null)
	@:nativeName("audio_track_get_key_end_offset")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function audio_track_get_key_end_offset(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int):Float;
	/**
		Sets whether the track will be blended with other animations. If [code]true[/code], the audio playback volume changes depending on the blend value.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(300928843)
	@:hash_compatibility(null)
	@:nativeName("audio_track_set_use_blend")
	@:argMeta(0, ":meta"("int32"))
	public function audio_track_set_use_blend(@:meta("int32") track_idx:Int, enable:Bool):Void;
	/**
		Returns [code]true[/code] if the track at [param track_idx] will be blended with other animations.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1116898809)
	@:hash_compatibility(null)
	@:nativeName("audio_track_is_use_blend")
	@:argMeta(0, ":meta"("int32"))
	public function audio_track_is_use_blend(@:meta("int32") track_idx:Int):Bool;
	/**
		Inserts a key with value [param animation] at the given [param time] (in seconds). The [param track_idx] must be the index of an Animation Track.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(158676774)
	@:hash_compatibility(null)
	@:nativeName("animation_track_insert_key")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("double"))
	public function animation_track_insert_key(@:meta("int32") track_idx:Int, @:meta("double") time:Float, animation:godot.StringName):Int;
	/**
		Sets the key identified by [param key_idx] to value [param animation]. The [param track_idx] must be the index of an Animation Track.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(117615382)
	@:hash_compatibility(null)
	@:nativeName("animation_track_set_key_animation")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function animation_track_set_key_animation(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int, animation:godot.StringName):Void;
	/**
		Returns the animation name at the key identified by [param key_idx]. The [param track_idx] must be the index of an Animation Track.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(351665558)
	@:hash_compatibility(null)
	@:nativeName("animation_track_get_key_animation")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function animation_track_get_key_animation(@:meta("int32") track_idx:Int, @:meta("int32") key_idx:Int):godot.StringName;
	/**
		Adds a marker to this Animation.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4135858297.)
	@:hash_compatibility(null)
	@:nativeName("add_marker")
	@:argMeta(1, ":meta"("double"))
	public function add_marker(name:godot.StringName, @:meta("double") time:Float):Void;
	/**
		Removes the marker with the given name from this Animation.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("remove_marker")
	public function remove_marker(name:godot.StringName):Void;
	/**
		Returns [code]true[/code] if this Animation contains a marker with the given name.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("has_marker")
	public function has_marker(name:godot.StringName):Bool;
	/**
		Returns the name of the marker located at the given time.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4079494655.)
	@:hash_compatibility(null)
	@:nativeName("get_marker_at_time")
	@:argMeta(0, ":meta"("double"))
	public function get_marker_at_time(@:meta("double") time:Float):godot.StringName;
	/**
		Returns the closest marker that comes after the given time. If no such marker exists, an empty string is returned.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4079494655.)
	@:hash_compatibility(null)
	@:nativeName("get_next_marker")
	@:argMeta(0, ":meta"("double"))
	public function get_next_marker(@:meta("double") time:Float):godot.StringName;
	/**
		Returns the closest marker that comes before the given time. If no such marker exists, an empty string is returned.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4079494655.)
	@:hash_compatibility(null)
	@:nativeName("get_prev_marker")
	@:argMeta(0, ":meta"("double"))
	public function get_prev_marker(@:meta("double") time:Float):godot.StringName;
	/**
		Returns the given marker's time.
	**/
	@:return_value_meta("double")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2349060816.)
	@:hash_compatibility(null)
	@:nativeName("get_marker_time")
	public function get_marker_time(name:godot.StringName):Float;
	/**
		Returns every marker in this Animation, sorted ascending by time.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_marker_names")
	public function get_marker_names():godot.PackedStringArray;
	/**
		Returns the given marker's color.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3742943038.)
	@:hash_compatibility(null)
	@:nativeName("get_marker_color")
	public function get_marker_color(name:godot.StringName):godot.Color;
	/**
		Sets the given marker's color.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4260178595.)
	@:hash_compatibility(null)
	@:nativeName("set_marker_color")
	public function set_marker_color(name:godot.StringName, color:godot.Color):Void;
#if use_properties
	public extern inline function set_length(v: Float): Float {
		set_length_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_length")
	@:native("set_length")
	@:argMeta(0, ":meta"("float"))
	public function set_length_impl(@:meta("float") time_sec:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_length")
	@:argMeta(0, ":meta"("float"))
	public function set_length(@:meta("float") time_sec:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_length")
	public function get_length():Float;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3155355575.)
	@:hash_compatibility(null)
	@:nativeName("set_loop_mode")
	public function set_loop_mode(loop_mode:godot.Animation_LoopMode):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1988889481)
	@:hash_compatibility(null)
	@:nativeName("get_loop_mode")
	public function get_loop_mode():godot.Animation_LoopMode;
#if use_properties
	public extern inline function set_step(v: Float): Float {
		set_step_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_step")
	@:native("set_step")
	@:argMeta(0, ":meta"("float"))
	public function set_step_impl(@:meta("float") size_sec:Float):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("set_step")
	@:argMeta(0, ":meta"("float"))
	public function set_step(@:meta("float") size_sec:Float):Void;

#end
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1740695150)
	@:hash_compatibility(null)
	@:nativeName("get_step")
	public function get_step():Float;
	/**
		Clear the animation (clear all tracks and reset all).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear")
	public function clear():Void;
	/**
		Adds a new track to [param to_animation] that is a copy of the given track from this animation.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(148001024)
	@:hash_compatibility(null)
	@:nativeName("copy_track")
	@:argMeta(0, ":meta"("int32"))
	public function copy_track(@:meta("int32") track_idx:Int, to_animation:godot.Animation):Void;
	/**
		Optimize the animation and all its tracks in-place. This will preserve only as many keys as are necessary to keep the animation within the specified bounds.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3303583852.)
	@:hash_compatibility(null)
	@:nativeName("optimize")
	@:argMeta(0, ":meta"("float"))
	@:argMeta(0, ":default_value"("0.01"))
	#if gdscript @:argMeta(0, ":noNullPad"("0.01")) #end
	@:argMeta(1, ":meta"("float"))
	@:argMeta(1, ":default_value"("0.01"))
	#if gdscript @:argMeta(1, ":noNullPad"("0.01")) #end
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(2, ":default_value"("3"))
	#if gdscript @:argMeta(2, ":noNullPad"("3")) #end
	public function optimize(@:meta("float") @:default_value("0.01") #if gdscript @:noNullPad("0.01") #end allowed_velocity_err:Float = 0.01, @:meta("float") @:default_value("0.01") #if gdscript @:noNullPad("0.01") #end allowed_angular_err:Float = 0.01, @:meta("int32") @:default_value("3") #if gdscript @:noNullPad("3") #end precision:Int = 3):Void;
	/**
		Compress the animation and all its tracks in-place. This will make [method track_is_compressed] return [code]true[/code] once called on this [Animation]. Compressed tracks require less memory to be played, and are designed to be used for complex 3D animations (such as cutscenes) imported from external 3D software. Compression is lossy, but the difference is usually not noticeable in real world conditions.
		[b]Note:[/b] Compressed tracks have various limitations (such as not being editable from the editor), so only use compressed animations if you actually need them.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3608408117.)
	@:hash_compatibility(null)
	@:nativeName("compress")
	@:argMeta(0, ":meta"("uint32"))
	@:argMeta(0, ":default_value"("8192"))
	#if gdscript @:argMeta(0, ":noNullPad"("8192")) #end
	@:argMeta(1, ":meta"("uint32"))
	@:argMeta(1, ":default_value"("120"))
	#if gdscript @:argMeta(1, ":noNullPad"("120")) #end
	@:argMeta(2, ":meta"("float"))
	@:argMeta(2, ":default_value"("4.0"))
	#if gdscript @:argMeta(2, ":noNullPad"("4.0")) #end
	public function compress(@:meta("uint32") @:default_value("8192") #if gdscript @:noNullPad("8192") #end page_size:Int = 8192, @:meta("uint32") @:default_value("120") #if gdscript @:noNullPad("120") #end fps:Int = 120, @:meta("float") @:default_value("4.0") #if gdscript @:noNullPad("4.0") #end split_tolerance:Float = 4.):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_capture_included")
	@:native("is_capture_included")
	public function get_capture_included():Bool;
}