/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Base class for [AnimationPlayer] and [AnimationTree] to manage animation lists. It also has general properties and methods for playback and blending.
	After instantiating the playback information data within the extended class, the blending is processed by the [AnimationMixer].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(false) @:api_type("core") @:is_resource(false) @:is_node(true) extern class AnimationMixer extends godot.Node {
	public function new();
#if use_properties
	/**
		If [code]true[/code], the [AnimationMixer] will be processing.
	**/
	@:index(null)
	@:getter("is_active")
	@:setter("set_active")
	public var active(get, set) : Bool;
#else

	/**
		If [code]true[/code], the [AnimationMixer] will be processing.
	**/
	@:index(null)
	@:getter("is_active")
	@:setter("set_active")
	public var active : Bool;
#end
#if use_properties
	/**
		If [code]true[/code], the blending uses the deterministic algorithm. The total weight is not normalized and the result is accumulated with an initial value ([code]0[/code] or a [code]"RESET"[/code] animation if present).
		This means that if the total amount of blending is [code]0.0[/code], the result is equal to the [code]"RESET"[/code] animation.
		If the number of tracks between the blended animations is different, the animation with the missing track is treated as if it had the initial value.
		If [code]false[/code], The blend does not use the deterministic algorithm. The total weight is normalized and always [code]1.0[/code]. If the number of tracks between the blended animations is different, nothing is done about the animation that is missing a track.
		[b]Note:[/b] In [AnimationTree], the blending with [AnimationNodeAdd2], [AnimationNodeAdd3], [AnimationNodeSub2] or the weight greater than [code]1.0[/code] may produce unexpected results.
		For example, if [AnimationNodeAdd2] blends two nodes with the amount [code]1.0[/code], then total weight is [code]2.0[/code] but it will be normalized to make the total amount [code]1.0[/code] and the result will be equal to [AnimationNodeBlend2] with the amount [code]0.5[/code].
	**/
	@:index(null)
	@:getter("is_deterministic")
	@:setter("set_deterministic")
	public var deterministic(get, set) : Bool;
#else

	/**
		If [code]true[/code], the blending uses the deterministic algorithm. The total weight is not normalized and the result is accumulated with an initial value ([code]0[/code] or a [code]"RESET"[/code] animation if present).
		This means that if the total amount of blending is [code]0.0[/code], the result is equal to the [code]"RESET"[/code] animation.
		If the number of tracks between the blended animations is different, the animation with the missing track is treated as if it had the initial value.
		If [code]false[/code], The blend does not use the deterministic algorithm. The total weight is normalized and always [code]1.0[/code]. If the number of tracks between the blended animations is different, nothing is done about the animation that is missing a track.
		[b]Note:[/b] In [AnimationTree], the blending with [AnimationNodeAdd2], [AnimationNodeAdd3], [AnimationNodeSub2] or the weight greater than [code]1.0[/code] may produce unexpected results.
		For example, if [AnimationNodeAdd2] blends two nodes with the amount [code]1.0[/code], then total weight is [code]2.0[/code] but it will be normalized to make the total amount [code]1.0[/code] and the result will be equal to [AnimationNodeBlend2] with the amount [code]0.5[/code].
	**/
	@:index(null)
	@:getter("is_deterministic")
	@:setter("set_deterministic")
	public var deterministic : Bool;
#end
#if use_properties
	/**
		This is used by the editor. If set to [code]true[/code], the scene will be saved with the effects of the reset animation (the animation with the key [code]"RESET"[/code]) applied as if it had been seeked to time 0, with the editor keeping the values that the scene had before saving.
		This makes it more convenient to preview and edit animations in the editor, as changes to the scene will not be saved as long as they are set in the reset animation.
	**/
	@:index(null)
	@:getter("is_reset_on_save_enabled")
	@:setter("set_reset_on_save_enabled")
	public var reset_on_save(get, set) : Bool;
#else

	/**
		This is used by the editor. If set to [code]true[/code], the scene will be saved with the effects of the reset animation (the animation with the key [code]"RESET"[/code]) applied as if it had been seeked to time 0, with the editor keeping the values that the scene had before saving.
		This makes it more convenient to preview and edit animations in the editor, as changes to the scene will not be saved as long as they are set in the reset animation.
	**/
	@:index(null)
	@:getter("is_reset_on_save_enabled")
	@:setter("set_reset_on_save_enabled")
	public var reset_on_save : Bool;
#end
#if use_properties
	/**
		The node which node path references will travel from.
	**/
	@:index(null)
	@:getter("get_root_node")
	@:setter("set_root_node")
	@:reassignOnSubfieldEdit(set_root_node_impl)
	public var root_node(get, set) : godot.NodePath;
#else

	/**
		The node which node path references will travel from.
	**/
	@:index(null)
	@:getter("get_root_node")
	@:setter("set_root_node")
	public var root_node : godot.NodePath;
#end
#if use_properties
	/**
		The path to the Animation track used for root motion. Paths must be valid scene-tree paths to a node, and must be specified starting from the parent node of the node that will reproduce the animation. The [member root_motion_track] uses the same format as [method Animation.track_set_path], but note that a bone must be specified.
		If the track has type [constant Animation.TYPE_POSITION_3D], [constant Animation.TYPE_ROTATION_3D], or [constant Animation.TYPE_SCALE_3D] the transformation will be canceled visually, and the animation will appear to stay in place. See also [method get_root_motion_position], [method get_root_motion_rotation], [method get_root_motion_scale], and [RootMotionView].
	**/
	@:index(null)
	@:getter("get_root_motion_track")
	@:setter("set_root_motion_track")
	@:reassignOnSubfieldEdit(set_root_motion_track_impl)
	public var root_motion_track(get, set) : godot.NodePath;
#else

	/**
		The path to the Animation track used for root motion. Paths must be valid scene-tree paths to a node, and must be specified starting from the parent node of the node that will reproduce the animation. The [member root_motion_track] uses the same format as [method Animation.track_set_path], but note that a bone must be specified.
		If the track has type [constant Animation.TYPE_POSITION_3D], [constant Animation.TYPE_ROTATION_3D], or [constant Animation.TYPE_SCALE_3D] the transformation will be canceled visually, and the animation will appear to stay in place. See also [method get_root_motion_position], [method get_root_motion_rotation], [method get_root_motion_scale], and [RootMotionView].
	**/
	@:index(null)
	@:getter("get_root_motion_track")
	@:setter("set_root_motion_track")
	public var root_motion_track : godot.NodePath;
#end
#if use_properties
	/**
		If [code]true[/code], [method get_root_motion_position] value is extracted as a local translation value before blending. In other words, it is treated like the translation is done after the rotation.
	**/
	@:index(null)
	@:getter("is_root_motion_local")
	@:setter("set_root_motion_local")
	public var root_motion_local(get, set) : Bool;
#else

	/**
		If [code]true[/code], [method get_root_motion_position] value is extracted as a local translation value before blending. In other words, it is treated like the translation is done after the rotation.
	**/
	@:index(null)
	@:getter("is_root_motion_local")
	@:setter("set_root_motion_local")
	public var root_motion_local : Bool;
#end
#if use_properties
	/**
		The number of possible simultaneous sounds for each of the assigned AudioStreamPlayers.
		For example, if this value is [code]32[/code] and the animation has two audio tracks, the two [AudioStreamPlayer]s assigned can play simultaneously up to [code]32[/code] voices each.
	**/
	@:index(null)
	@:getter("get_audio_max_polyphony")
	@:setter("set_audio_max_polyphony")
	public var audio_max_polyphony(get, set) : Int;
#else

	/**
		The number of possible simultaneous sounds for each of the assigned AudioStreamPlayers.
		For example, if this value is [code]32[/code] and the animation has two audio tracks, the two [AudioStreamPlayer]s assigned can play simultaneously up to [code]32[/code] voices each.
	**/
	@:index(null)
	@:getter("get_audio_max_polyphony")
	@:setter("set_audio_max_polyphony")
	public var audio_max_polyphony : Int;
#end
#if !use_properties
	/**
		The process notification in which to update animations.
	**/
	@:index(null)
	@:getter("get_callback_mode_process")
	@:setter("set_callback_mode_process")
	public var callback_mode_process : Int;
#end
#if !use_properties
	/**
		The call mode used for "Call Method" tracks.
	**/
	@:index(null)
	@:getter("get_callback_mode_method")
	@:setter("set_callback_mode_method")
	public var callback_mode_method : Int;
#end
#if !use_properties
	/**
		Ordinarily, tracks can be set to [constant Animation.UPDATE_DISCRETE] to update infrequently, usually when using nearest interpolation.
		However, when blending with [constant Animation.UPDATE_CONTINUOUS] several results are considered. The [member callback_mode_discrete] specify it explicitly. See also [enum AnimationCallbackModeDiscrete].
		To make the blended results look good, it is recommended to set this to [constant ANIMATION_CALLBACK_MODE_DISCRETE_FORCE_CONTINUOUS] to update every frame during blending. Other values exist for compatibility and they are fine if there is no blending, but not so, may produce artifacts.
	**/
	@:index(null)
	@:getter("get_callback_mode_discrete")
	@:setter("set_callback_mode_discrete")
	public var callback_mode_discrete : Int;
#end
	/**
		A virtual function for processing after getting a key during playback.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2716908335.)
	@:hash_compatibility(null)
	@:nativeName("_post_process_key_value")
	@:argMeta(1, ":meta"("int32"))
	@:argMeta(3, ":meta"("uint64"))
	@:argMeta(4, ":meta"("int32"))
	public function _post_process_key_value(animation:godot.Animation, @:meta("int32") track:Int, value:Dynamic, @:meta("uint64") object_id:Int, @:meta("int32") object_sub_idx:Int):Dynamic;
	/**
		Adds [param library] to the animation player, under the key [param name].
		AnimationMixer has a global library by default with an empty string as key. For adding an animation to the global library:
		[codeblocks]
		[gdscript]
		var global_library = mixer.get_animation_library("")
		global_library.add_animation("animation_name", animation_resource)
		[/gdscript]
		[/codeblocks]
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(618909818)
	@:hash_compatibility(null)
	@:nativeName("add_animation_library")
	public function add_animation_library(name:godot.StringName, library:godot.AnimationLibrary):godot.Error;
	/**
		Removes the [AnimationLibrary] associated with the key [param name].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("remove_animation_library")
	public function remove_animation_library(name:godot.StringName):Void;
	/**
		Moves the [AnimationLibrary] associated with the key [param name] to the key [param newname].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3740211285.)
	@:hash_compatibility(null)
	@:nativeName("rename_animation_library")
	public function rename_animation_library(name:godot.StringName, newname:godot.StringName):Void;
	/**
		Returns [code]true[/code] if the [AnimationMixer] stores an [AnimationLibrary] with key [param name].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("has_animation_library")
	public function has_animation_library(name:godot.StringName):Bool;
	/**
		Returns the first [AnimationLibrary] with key [param name] or [code]null[/code] if not found.
		To get the [AnimationMixer]'s global animation library, use [code]get_animation_library("")[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(147342321)
	@:hash_compatibility(null)
	@:nativeName("get_animation_library")
	public function get_animation_library(name:godot.StringName):godot.AnimationLibrary;
	/**
		Returns the list of stored library keys.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_animation_library_list")
	public function get_animation_library_list():Array<godot.StringName>;
	/**
		Returns [code]true[/code] if the [AnimationMixer] stores an [Animation] with key [param name].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("has_animation")
	public function has_animation(name:godot.StringName):Bool;
	/**
		Returns the [Animation] with the key [param name]. If the animation does not exist, [code]null[/code] is returned and an error is logged.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2933122410.)
	@:hash_compatibility(null)
	@:nativeName("get_animation")
	public function get_animation(name:godot.StringName):godot.Animation;
	/**
		Returns the list of stored animation keys.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_animation_list")
	public function get_animation_list():godot.PackedStringArray;
#if use_properties
	public extern inline function set_active(v: Bool): Bool {
		set_active_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_active")
	@:native("set_active")
	public function set_active_impl(active:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_active")
	public function set_active(active:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_active")
	@:native("is_active")
	public function get_active():Bool;
#if use_properties
	public extern inline function set_deterministic(v: Bool): Bool {
		set_deterministic_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_deterministic")
	@:native("set_deterministic")
	public function set_deterministic_impl(deterministic:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_deterministic")
	public function set_deterministic(deterministic:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_deterministic")
	@:native("is_deterministic")
	public function get_deterministic():Bool;
#if use_properties
	public extern inline function set_root_node(v: godot.NodePath): godot.NodePath {
		set_root_node_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1348162250)
	@:hash_compatibility(null)
	@:nativeName("set_root_node")
	@:native("set_root_node")
	public function set_root_node_impl(path:godot.NodePath):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1348162250)
	@:hash_compatibility(null)
	@:nativeName("set_root_node")
	public function set_root_node(path:godot.NodePath):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4075236667.)
	@:hash_compatibility(null)
	@:nativeName("get_root_node")
	public function get_root_node():godot.NodePath;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2153733086.)
	@:hash_compatibility(null)
	@:nativeName("set_callback_mode_process")
	public function set_callback_mode_process(mode:godot.AnimationMixer_AnimationCallbackModeProcess):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1394468472)
	@:hash_compatibility(null)
	@:nativeName("get_callback_mode_process")
	public function get_callback_mode_process():godot.AnimationMixer_AnimationCallbackModeProcess;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(742218271)
	@:hash_compatibility(null)
	@:nativeName("set_callback_mode_method")
	public function set_callback_mode_method(mode:godot.AnimationMixer_AnimationCallbackModeMethod):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(489449656)
	@:hash_compatibility(null)
	@:nativeName("get_callback_mode_method")
	public function get_callback_mode_method():godot.AnimationMixer_AnimationCallbackModeMethod;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1998944670)
	@:hash_compatibility(null)
	@:nativeName("set_callback_mode_discrete")
	public function set_callback_mode_discrete(mode:godot.AnimationMixer_AnimationCallbackModeDiscrete):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3493168860.)
	@:hash_compatibility(null)
	@:nativeName("get_callback_mode_discrete")
	public function get_callback_mode_discrete():godot.AnimationMixer_AnimationCallbackModeDiscrete;
#if use_properties
	public extern inline function set_audio_max_polyphony(v: Int): Int {
		set_audio_max_polyphony_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_audio_max_polyphony")
	@:native("set_audio_max_polyphony")
	@:argMeta(0, ":meta"("int32"))
	public function set_audio_max_polyphony_impl(@:meta("int32") max_polyphony:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_audio_max_polyphony")
	@:argMeta(0, ":meta"("int32"))
	public function set_audio_max_polyphony(@:meta("int32") max_polyphony:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_audio_max_polyphony")
	public function get_audio_max_polyphony():Int;
#if use_properties
	public extern inline function set_root_motion_track(v: godot.NodePath): godot.NodePath {
		set_root_motion_track_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1348162250)
	@:hash_compatibility(null)
	@:nativeName("set_root_motion_track")
	@:native("set_root_motion_track")
	public function set_root_motion_track_impl(path:godot.NodePath):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1348162250)
	@:hash_compatibility(null)
	@:nativeName("set_root_motion_track")
	public function set_root_motion_track(path:godot.NodePath):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4075236667.)
	@:hash_compatibility(null)
	@:nativeName("get_root_motion_track")
	public function get_root_motion_track():godot.NodePath;
#if use_properties
	public extern inline function set_root_motion_local(v: Bool): Bool {
		set_root_motion_local_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_root_motion_local")
	@:native("set_root_motion_local")
	public function set_root_motion_local_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_root_motion_local")
	public function set_root_motion_local(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_root_motion_local")
	@:native("is_root_motion_local")
	public function get_root_motion_local():Bool;
	/**
		Retrieve the motion delta of position with the [member root_motion_track] as a [Vector3] that can be used elsewhere.
		If [member root_motion_track] is not a path to a track of type [constant Animation.TYPE_POSITION_3D], returns [code]Vector3(0, 0, 0)[/code].
		See also [member root_motion_track] and [RootMotionView].
		The most basic example is applying position to [CharacterBody3D]:
		[codeblocks]
		[gdscript]
		var current_rotation
		
		func _process(delta):
		    if Input.is_action_just_pressed("animate"):
		        current_rotation = get_quaternion()
		        state_machine.travel("Animate")
		    var velocity = current_rotation * animation_tree.get_root_motion_position() / delta
		    set_velocity(velocity)
		    move_and_slide()
		[/gdscript]
		[/codeblocks]
		By using this in combination with [method get_root_motion_rotation_accumulator], you can apply the root motion position more correctly to account for the rotation of the node.
		[codeblocks]
		[gdscript]
		func _process(delta):
		    if Input.is_action_just_pressed("animate"):
		        state_machine.travel("Animate")
		    set_quaternion(get_quaternion() * animation_tree.get_root_motion_rotation())
		    var velocity = (animation_tree.get_root_motion_rotation_accumulator().inverse() * get_quaternion()) * animation_tree.get_root_motion_position() / delta
		    set_velocity(velocity)
		    move_and_slide()
		[/gdscript]
		[/codeblocks]
		If [member root_motion_local] is [code]true[/code], return the pre-multiplied translation value with the inverted rotation.
		In this case, the code can be written as follows:
		[codeblocks]
		[gdscript]
		func _process(delta):
		    if Input.is_action_just_pressed("animate"):
		        state_machine.travel("Animate")
		    set_quaternion(get_quaternion() * animation_tree.get_root_motion_rotation())
		    var velocity = get_quaternion() * animation_tree.get_root_motion_position() / delta
		    set_velocity(velocity)
		    move_and_slide()
		[/gdscript]
		[/codeblocks]
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_root_motion_position")
	public function get_root_motion_position():godot.Vector3;
	/**
		Retrieve the motion delta of rotation with the [member root_motion_track] as a [Quaternion] that can be used elsewhere.
		If [member root_motion_track] is not a path to a track of type [constant Animation.TYPE_ROTATION_3D], returns [code]Quaternion(0, 0, 0, 1)[/code].
		See also [member root_motion_track] and [RootMotionView].
		The most basic example is applying rotation to [CharacterBody3D]:
		[codeblocks]
		[gdscript]
		func _process(delta):
		    if Input.is_action_just_pressed("animate"):
		        state_machine.travel("Animate")
		    set_quaternion(get_quaternion() * animation_tree.get_root_motion_rotation())
		[/gdscript]
		[/codeblocks]
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1222331677)
	@:hash_compatibility(null)
	@:nativeName("get_root_motion_rotation")
	public function get_root_motion_rotation():godot.Quaternion;
	/**
		Retrieve the motion delta of scale with the [member root_motion_track] as a [Vector3] that can be used elsewhere.
		If [member root_motion_track] is not a path to a track of type [constant Animation.TYPE_SCALE_3D], returns [code]Vector3(0, 0, 0)[/code].
		See also [member root_motion_track] and [RootMotionView].
		The most basic example is applying scale to [CharacterBody3D]:
		[codeblocks]
		[gdscript]
		var current_scale = Vector3(1, 1, 1)
		var scale_accum = Vector3(1, 1, 1)
		
		func _process(delta):
		    if Input.is_action_just_pressed("animate"):
		        current_scale = get_scale()
		        scale_accum = Vector3(1, 1, 1)
		        state_machine.travel("Animate")
		    scale_accum += animation_tree.get_root_motion_scale()
		    set_scale(current_scale * scale_accum)
		[/gdscript]
		[/codeblocks]
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_root_motion_scale")
	public function get_root_motion_scale():godot.Vector3;
	/**
		Retrieve the blended value of the position tracks with the [member root_motion_track] as a [Vector3] that can be used elsewhere.
		This is useful in cases where you want to respect the initial key values of the animation.
		For example, if an animation with only one key [code]Vector3(0, 0, 0)[/code] is played in the previous frame and then an animation with only one key [code]Vector3(1, 0, 1)[/code] is played in the next frame, the difference can be calculated as follows:
		[codeblocks]
		[gdscript]
		var prev_root_motion_position_accumulator
		
		func _process(delta):
		    if Input.is_action_just_pressed("animate"):
		        state_machine.travel("Animate")
		    var current_root_motion_position_accumulator = animation_tree.get_root_motion_position_accumulator()
		    var difference = current_root_motion_position_accumulator - prev_root_motion_position_accumulator
		    prev_root_motion_position_accumulator = current_root_motion_position_accumulator
		    transform.origin += difference
		[/gdscript]
		[/codeblocks]
		However, if the animation loops, an unintended discrete change may occur, so this is only useful for some simple use cases.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_root_motion_position_accumulator")
	public function get_root_motion_position_accumulator():godot.Vector3;
	/**
		Retrieve the blended value of the rotation tracks with the [member root_motion_track] as a [Quaternion] that can be used elsewhere.
		This is necessary to apply the root motion position correctly, taking rotation into account. See also [method get_root_motion_position].
		Also, this is useful in cases where you want to respect the initial key values of the animation.
		For example, if an animation with only one key [code]Quaternion(0, 0, 0, 1)[/code] is played in the previous frame and then an animation with only one key [code]Quaternion(0, 0.707, 0, 0.707)[/code] is played in the next frame, the difference can be calculated as follows:
		[codeblocks]
		[gdscript]
		var prev_root_motion_rotation_accumulator
		
		func _process(delta):
		    if Input.is_action_just_pressed("animate"):
		        state_machine.travel("Animate")
		    var current_root_motion_rotation_accumulator = animation_tree.get_root_motion_rotation_accumulator()
		    var difference = prev_root_motion_rotation_accumulator.inverse() * current_root_motion_rotation_accumulator
		    prev_root_motion_rotation_accumulator = current_root_motion_rotation_accumulator
		    transform.basis *=  Basis(difference)
		[/gdscript]
		[/codeblocks]
		However, if the animation loops, an unintended discrete change may occur, so this is only useful for some simple use cases.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1222331677)
	@:hash_compatibility(null)
	@:nativeName("get_root_motion_rotation_accumulator")
	public function get_root_motion_rotation_accumulator():godot.Quaternion;
	/**
		Retrieve the blended value of the scale tracks with the [member root_motion_track] as a [Vector3] that can be used elsewhere.
		For example, if an animation with only one key [code]Vector3(1, 1, 1)[/code] is played in the previous frame and then an animation with only one key [code]Vector3(2, 2, 2)[/code] is played in the next frame, the difference can be calculated as follows:
		[codeblocks]
		[gdscript]
		var prev_root_motion_scale_accumulator
		
		func _process(delta):
		    if Input.is_action_just_pressed("animate"):
		        state_machine.travel("Animate")
		    var current_root_motion_scale_accumulator = animation_tree.get_root_motion_scale_accumulator()
		    var difference = current_root_motion_scale_accumulator - prev_root_motion_scale_accumulator
		    prev_root_motion_scale_accumulator = current_root_motion_scale_accumulator
		    transform.basis = transform.basis.scaled(difference)
		[/gdscript]
		[/codeblocks]
		However, if the animation loops, an unintended discrete change may occur, so this is only useful for some simple use cases.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3360562783.)
	@:hash_compatibility(null)
	@:nativeName("get_root_motion_scale_accumulator")
	public function get_root_motion_scale_accumulator():godot.Vector3;
	/**
		[AnimationMixer] caches animated nodes. It may not notice if a node disappears; [method clear_caches] forces it to update the cache again.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_caches")
	public function clear_caches():Void;
	/**
		Manually advance the animations by the specified time (in seconds).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(373806689)
	@:hash_compatibility(null)
	@:nativeName("advance")
	@:argMeta(0, ":meta"("double"))
	public function advance(@:meta("double") delta:Float):Void;
	/**
		If the animation track specified by [param name] has an option [constant Animation.UPDATE_CAPTURE], stores current values of the objects indicated by the track path as a cache. If there is already a captured cache, the old cache is discarded.
		After this it will interpolate with current animation blending result during the playback process for the time specified by [param duration], working like a crossfade.
		You can specify [param trans_type] as the curve for the interpolation. For better results, it may be appropriate to specify [constant Tween.TRANS_LINEAR] for cases where the first key of the track begins with a non-zero value or where the key value does not change, and [constant Tween.TRANS_QUAD] for cases where the key value changes linearly.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1333632127)
	@:hash_compatibility(null)
	@:nativeName("capture")
	@:argMeta(1, ":meta"("double"))
	@:argMeta(2, ":default_value"("Tween.TransitionType.TRANS_LINEAR"))
	#if gdscript @:argMeta(2, ":noNullPad"("Tween.TransitionType.TRANS_LINEAR")) #end
	@:argMeta(3, ":default_value"("Tween.EaseType.EASE_IN"))
	#if gdscript @:argMeta(3, ":noNullPad"("Tween.EaseType.EASE_IN")) #end
	public function capture(name:godot.StringName, @:meta("double") duration:Float, @:default_value("Tween.TransitionType.TRANS_LINEAR") #if gdscript @:noNullPad("Tween.TransitionType.TRANS_LINEAR") #end trans_type:godot.Tween_TransitionType = godot.Tween_TransitionType.TRANS_LINEAR, @:default_value("Tween.EaseType.EASE_IN") #if gdscript @:noNullPad("Tween.EaseType.EASE_IN") #end ease_type:godot.Tween_EaseType = godot.Tween_EaseType.EASE_IN):Void;
#if use_properties
	public extern inline function set_reset_on_save(v: Bool): Bool {
		set_reset_on_save_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_reset_on_save_enabled")
	@:native("set_reset_on_save")
	public function set_reset_on_save_impl(enabled:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_reset_on_save_enabled")
	@:native("set_reset_on_save_enabled")
	public function set_reset_on_save(enabled:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_reset_on_save_enabled")
	@:native("is_reset_on_save_enabled")
	public function get_reset_on_save():Bool;
	/**
		Returns the key of [param animation] or an empty [StringName] if not found.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1559484580)
	@:hash_compatibility(null)
	@:nativeName("find_animation")
	public function find_animation(animation:godot.Animation):godot.StringName;
	/**
		Returns the key for the [AnimationLibrary] that contains [param animation] or an empty [StringName] if not found.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1559484580)
	@:hash_compatibility(null)
	@:nativeName("find_animation_library")
	public function find_animation_library(animation:godot.Animation):godot.StringName;
	/**
		Notifies when an animation list is changed.
	**/
	@:signal
	@:nativeName("animation_list_changed")
	public var animation_list_changed : godot.Signal;
	/**
		Notifies when the animation libraries have changed.
	**/
	@:signal
	@:nativeName("animation_libraries_updated")
	public var animation_libraries_updated : godot.Signal;
	/**
		Signal arguments: (anim_name: StringName)
		
		Notifies when an animation finished playing.
		[b]Note:[/b] This signal is not emitted if an animation is looping.
	**/
	@:signal
	@:nativeName("animation_finished")
	@:signal_arg(0, "anim_name", "StringName")
	public var animation_finished : godot.Signal;
	/**
		Signal arguments: (anim_name: StringName)
		
		Notifies when an animation starts playing.
	**/
	@:signal
	@:nativeName("animation_started")
	@:signal_arg(0, "anim_name", "StringName")
	public var animation_started : godot.Signal;
	/**
		Notifies when the caches have been cleared, either automatically, or manually via [method clear_caches].
	**/
	@:signal
	@:nativeName("caches_cleared")
	public var caches_cleared : godot.Signal;
	/**
		Notifies when the blending result related have been applied to the target objects.
	**/
	@:signal
	@:nativeName("mixer_applied")
	public var mixer_applied : godot.Signal;
	/**
		Notifies when the property related process have been updated.
	**/
	@:signal
	@:nativeName("mixer_updated")
	public var mixer_updated : godot.Signal;
}