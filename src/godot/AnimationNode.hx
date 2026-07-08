/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Base resource for [AnimationTree] nodes. In general, it's not used directly, but you can create custom ones with custom blending formulas.
	Inherit this when creating animation nodes mainly for use in [AnimationNodeBlendTree], otherwise [AnimationRootNode] should be used instead.
	You can access the time information as read-only parameter which is processed and stored in the previous frame for all nodes except [AnimationNodeOutput].
	[b]Note:[/b] If multiple inputs exist in the [AnimationNode], which time information takes precedence depends on the type of [AnimationNode].
	[codeblock]
	var current_length = $AnimationTree["parameters/AnimationNodeName/current_length"]
	var current_position = $AnimationTree["parameters/AnimationNodeName/current_position"]
	var current_delta = $AnimationTree["parameters/AnimationNodeName/current_delta"]
	[/codeblock]
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class AnimationNode extends godot.Resource {
	public function new();
#if use_properties
	/**
		If [code]true[/code], filtering is enabled.
	**/
	@:index(null)
	@:getter("is_filter_enabled")
	@:setter("set_filter_enabled")
	public var filter_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code], filtering is enabled.
	**/
	@:index(null)
	@:getter("is_filter_enabled")
	@:setter("set_filter_enabled")
	public var filter_enabled : Bool;
#end
#if !use_properties
	@:index(null)
	@:getter("_get_filters")
	@:setter("_set_filters")
	public var filters : GodotArray;
#end
	/**
		When inheriting from [AnimationRootNode], implement this virtual method to return all child animation nodes in order as a [code]name: node[/code] dictionary.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3102165223.)
	@:hash_compatibility(null)
	@:nativeName("_get_child_nodes")
	public function _get_child_nodes():godot.Dictionary;
	/**
		When inheriting from [AnimationRootNode], implement this virtual method to return a list of the properties on this animation node. Parameters are custom local memory used for your animation nodes, given a resource can be reused in multiple trees. Format is similar to [method Object.get_property_list].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("_get_parameter_list")
	public function _get_parameter_list():GodotArray;
	/**
		When inheriting from [AnimationRootNode], implement this virtual method to return a child animation node by its [param name].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(625644256)
	@:hash_compatibility(null)
	@:nativeName("_get_child_by_name")
	public function _get_child_by_name(name:godot.StringName):godot.AnimationNode;
	/**
		When inheriting from [AnimationRootNode], implement this virtual method to return the default value of a [param parameter]. Parameters are custom local memory used for your animation nodes, given a resource can be reused in multiple trees.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2760726917.)
	@:hash_compatibility(null)
	@:nativeName("_get_parameter_default_value")
	public function _get_parameter_default_value(parameter:godot.StringName):Dynamic;
	/**
		When inheriting from [AnimationRootNode], implement this virtual method to return whether the [param parameter] is read-only. Parameters are custom local memory used for your animation nodes, given a resource can be reused in multiple trees.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("_is_parameter_read_only")
	public function _is_parameter_read_only(parameter:godot.StringName):Bool;
	/**
		When inheriting from [AnimationRootNode], implement this virtual method to run some code when this animation node is processed. The [param time] parameter is a relative delta, unless [param seek] is [code]true[/code], in which case it is absolute.
		Here, call the [method blend_input], [method blend_node] or [method blend_animation] functions. You can also use [method get_parameter] and [method set_parameter] to modify local memory.
		This function should return the delta.
	**/
	@:return_value_meta("double")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2139827523)
	@:hash_compatibility(null)
	@:nativeName("_process")
	@:argMeta(0, ":meta"("double"))
	public function _process(@:meta("double") time:Float, seek:Bool, is_external_seeking:Bool, test_only:Bool):Float;
	/**
		When inheriting from [AnimationRootNode], implement this virtual method to override the text caption for this animation node.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("_get_caption")
	public function _get_caption():String;
	/**
		When inheriting from [AnimationRootNode], implement this virtual method to return whether the blend tree editor should display filter editing on this animation node.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("_has_filter")
	public function _has_filter():Bool;
	/**
		Adds an input to the animation node. This is only useful for animation nodes created for use in an [AnimationNodeBlendTree]. If the addition fails, returns [code]false[/code].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2323990056.)
	@:hash_compatibility(null)
	@:nativeName("add_input")
	public function add_input(name:String):Bool;
	/**
		Removes an input, call this only when inactive.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("remove_input")
	@:argMeta(0, ":meta"("int32"))
	public function remove_input(@:meta("int32") index:Int):Void;
	/**
		Sets the name of the input at the given [param input] index. If the setting fails, returns [code]false[/code].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(215573526)
	@:hash_compatibility(null)
	@:nativeName("set_input_name")
	@:argMeta(0, ":meta"("int32"))
	public function set_input_name(@:meta("int32") input:Int, name:String):Bool;
	/**
		Gets the name of an input by index.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(844755477)
	@:hash_compatibility(null)
	@:nativeName("get_input_name")
	@:argMeta(0, ":meta"("int32"))
	public function get_input_name(@:meta("int32") input:Int):String;
	/**
		Amount of inputs in this animation node, only useful for animation nodes that go into [AnimationNodeBlendTree].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_input_count")
	public function get_input_count():Int;
	/**
		Returns the input index which corresponds to [param name]. If not found, returns [code]-1[/code].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1321353865)
	@:hash_compatibility(null)
	@:nativeName("find_input")
	public function find_input(name:String):Int;
	/**
		Adds or removes a path for the filter.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3868023870.)
	@:hash_compatibility(null)
	@:nativeName("set_filter_path")
	public function set_filter_path(path:godot.NodePath, enable:Bool):Void;
	/**
		Returns [code]true[/code] if the given path is filtered.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(861721659)
	@:hash_compatibility(null)
	@:nativeName("is_path_filtered")
	public function is_path_filtered(path:godot.NodePath):Bool;
#if use_properties
	public extern inline function set_filter_enabled(v: Bool): Bool {
		set_filter_enabled_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_filter_enabled")
	@:native("set_filter_enabled")
	public function set_filter_enabled_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_filter_enabled")
	public function set_filter_enabled(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_filter_enabled")
	@:native("is_filter_enabled")
	public function get_filter_enabled():Bool;
	/**
		Returns the object id of the [AnimationTree] that owns this node.
		[b]Note:[/b] This method should only be called from within the [method AnimationNodeExtension._process_animation_node] method, and will return an invalid id otherwise.
	**/
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_processing_animation_tree_instance_id")
	public function get_processing_animation_tree_instance_id():Int;
	/**
		Returns [code]true[/code] if this animation node is being processed in test-only mode.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_process_testing")
	public function is_process_testing():Bool;
	/**
		Blends an animation by [param blend] amount (name must be valid in the linked [AnimationPlayer]). A [param time] and [param delta] may be passed, as well as whether [param seeked] happened.
		A [param looped_flag] is used by internal processing immediately after the loop.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1630801826)
	@:hash_compatibility([11797022])
	@:nativeName("blend_animation")
	@:argMeta(1, ":meta"("double"))
	@:argMeta(2, ":meta"("double"))
	@:argMeta(5, ":meta"("float"))
	@:argMeta(6, ":default_value"("Animation.LoopedFlag.LOOPED_FLAG_NONE"))
	#if gdscript @:argMeta(6, ":noNullPad"("Animation.LoopedFlag.LOOPED_FLAG_NONE")) #end
	public function blend_animation(animation:godot.StringName, @:meta("double") time:Float, @:meta("double") delta:Float, seeked:Bool, is_external_seeking:Bool, @:meta("float") blend:Float, @:default_value("Animation.LoopedFlag.LOOPED_FLAG_NONE") #if gdscript @:noNullPad("Animation.LoopedFlag.LOOPED_FLAG_NONE") #end looped_flag:godot.Animation_LoopedFlag = godot.Animation_LoopedFlag.LOOPED_FLAG_NONE):Void;
	/**
		Blend another animation node (in case this animation node contains child animation nodes). This function is only useful if you inherit from [AnimationRootNode] instead, otherwise editors will not display your animation node for addition.
	**/
	@:return_value_meta("double")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1746075988)
	@:hash_compatibility([263389446])
	@:nativeName("blend_node")
	@:argMeta(2, ":meta"("double"))
	@:argMeta(5, ":meta"("float"))
	@:argMeta(6, ":default_value"("AnimationNode.FilterAction.FILTER_IGNORE"))
	#if gdscript @:argMeta(6, ":noNullPad"("AnimationNode.FilterAction.FILTER_IGNORE")) #end
	@:argMeta(7, ":default_value"("true"))
	#if gdscript @:argMeta(7, ":noNullPad"("true")) #end
	@:argMeta(8, ":default_value"("false"))
	#if gdscript @:argMeta(8, ":noNullPad"("false")) #end
	public function blend_node(name:godot.StringName, node:godot.AnimationNode, @:meta("double") time:Float, seek:Bool, is_external_seeking:Bool, @:meta("float") blend:Float, @:default_value("AnimationNode.FilterAction.FILTER_IGNORE") #if gdscript @:noNullPad("AnimationNode.FilterAction.FILTER_IGNORE") #end filter:godot.AnimationNode_FilterAction = godot.AnimationNode_FilterAction.FILTER_IGNORE, @:default_value("true") #if gdscript @:noNullPad("true") #end sync:Bool = true, @:default_value("false") #if gdscript @:noNullPad("false") #end test_only:Bool = false):Float;
	/**
		Blends an input. This is only useful for animation nodes created for an [AnimationNodeBlendTree]. The [param time] parameter is a relative delta, unless [param seek] is [code]true[/code], in which case it is absolute. A filter mode may be optionally passed.
	**/
	@:return_value_meta("double")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1361527350)
	@:hash_compatibility([2709059328.])
	@:nativeName("blend_input")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("double"))
	@:argMeta(4, ":meta"("float"))
	@:argMeta(5, ":default_value"("AnimationNode.FilterAction.FILTER_IGNORE"))
	#if gdscript @:argMeta(5, ":noNullPad"("AnimationNode.FilterAction.FILTER_IGNORE")) #end
	@:argMeta(6, ":default_value"("true"))
	#if gdscript @:argMeta(6, ":noNullPad"("true")) #end
	@:argMeta(7, ":default_value"("false"))
	#if gdscript @:argMeta(7, ":noNullPad"("false")) #end
	public function blend_input(@:meta("int32") input_index:Int, @:meta("double") time:Float, seek:Bool, is_external_seeking:Bool, @:meta("float") blend:Float, @:default_value("AnimationNode.FilterAction.FILTER_IGNORE") #if gdscript @:noNullPad("AnimationNode.FilterAction.FILTER_IGNORE") #end filter:godot.AnimationNode_FilterAction = godot.AnimationNode_FilterAction.FILTER_IGNORE, @:default_value("true") #if gdscript @:noNullPad("true") #end sync:Bool = true, @:default_value("false") #if gdscript @:noNullPad("false") #end test_only:Bool = false):Float;
	/**
		Sets a custom parameter. These are used as local memory, because resources can be reused across the tree or scenes.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3776071444.)
	@:hash_compatibility(null)
	@:nativeName("set_parameter")
	public function set_parameter(name:godot.StringName, value:Dynamic):Void;
	/**
		Gets the value of a parameter. Parameters are custom local memory used for your animation nodes, given a resource can be reused in multiple trees.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2760726917.)
	@:hash_compatibility(null)
	@:nativeName("get_parameter")
	public function get_parameter(name:godot.StringName):Dynamic;
	/**
		Emitted by nodes that inherit from this class and that have an internal tree when one of their animation nodes changes. The animation nodes that emit this signal are [AnimationNodeBlendSpace1D], [AnimationNodeBlendSpace2D], [AnimationNodeStateMachine], [AnimationNodeBlendTree] and [AnimationNodeTransition].
	**/
	@:signal
	@:nativeName("tree_changed")
	public var tree_changed : godot.Signal;
	/**
		Signal arguments: (object_id: int)
		
		Emitted by [AnimationNodeAnimation] when its [member AnimationNodeAnimation.animation] resource is changed, or by [AnimationNodeBlendTree] when its connections change.
	**/
	@:signal
	@:nativeName("node_updated")
	@:signal_arg(0, "object_id", "int")
	public var node_updated : godot.Signal;
	/**
		Signal arguments: (object_id: int, old_name: String, new_name: String)
		
		Emitted by nodes that inherit from this class and that have an internal tree when one of their animation node names changes. The animation nodes that emit this signal are [AnimationNodeBlendSpace1D], [AnimationNodeBlendSpace2D], [AnimationNodeStateMachine], and [AnimationNodeBlendTree].
	**/
	@:signal
	@:nativeName("animation_node_renamed")
	@:signal_arg(0, "object_id", "int")
	@:signal_arg(1, "old_name", "String")
	@:signal_arg(2, "new_name", "String")
	public var animation_node_renamed : godot.Signal;
	/**
		Signal arguments: (object_id: int, node_name: String)
		
		Emitted by nodes that inherit from this class and that have an internal tree when one of their animation nodes removes. The animation nodes that emit this signal are [AnimationNodeBlendSpace1D], [AnimationNodeBlendSpace2D], [AnimationNodeStateMachine], and [AnimationNodeBlendTree].
	**/
	@:signal
	@:nativeName("animation_node_removed")
	@:signal_arg(0, "object_id", "int")
	@:signal_arg(1, "node_name", "String")
	public var animation_node_removed : godot.Signal;
}