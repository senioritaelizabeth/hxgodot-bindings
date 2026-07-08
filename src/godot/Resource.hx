/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Resource is the base class for all Godot-specific resource types, serving primarily as data containers. Since they inherit from [RefCounted], resources are reference-counted and freed when no longer in use. They can also be nested within other resources, and saved on disk. [PackedScene], one of the most common [Object]s in a Godot project, is also a resource, uniquely capable of storing and instantiating the [Node]s it contains as many times as desired.
	In GDScript, resources can loaded from disk by their [member resource_path] using [method @GDScript.load] or [method @GDScript.preload].
	The engine keeps a global cache of all loaded resources, referenced by paths (see [method ResourceLoader.has_cached]). A resource will be cached when loaded for the first time and removed from cache once all references are released. When a resource is cached, subsequent loads using its path will return the cached reference.
	[b]Note:[/b] In C#, resources will not be freed instantly after they are no longer in use. Instead, garbage collection will run periodically and will free resources that are no longer in use. This means that unused resources will remain in memory for a while before being removed.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class Resource extends godot.RefCounted {
	public function new();
#if use_properties
	/**
		If [code]true[/code], the resource is duplicated for each instance of all scenes using it. At run-time, the resource can be modified in one scene without affecting other instances (see [method PackedScene.instantiate]).
		[b]Note:[/b] Changing this property at run-time has no effect on already created duplicate resources.
	**/
	@:index(null)
	@:getter("is_local_to_scene")
	@:setter("set_local_to_scene")
	public var resource_local_to_scene(get, set) : Bool;
#else

	/**
		If [code]true[/code], the resource is duplicated for each instance of all scenes using it. At run-time, the resource can be modified in one scene without affecting other instances (see [method PackedScene.instantiate]).
		[b]Note:[/b] Changing this property at run-time has no effect on already created duplicate resources.
	**/
	@:index(null)
	@:getter("is_local_to_scene")
	@:setter("set_local_to_scene")
	public var resource_local_to_scene : Bool;
#end
#if use_properties
	/**
		The unique path to this resource. If it has been saved to disk, the value will be its filepath. If the resource is exclusively contained within a scene, the value will be the [PackedScene]'s filepath, followed by a unique identifier.
		[b]Note:[/b] Setting this property manually may fail if a resource with the same path has already been previously loaded. If necessary, use [method take_over_path].
	**/
	@:index(null)
	@:getter("get_path")
	@:setter("set_path")
	@:reassignOnSubfieldEdit(set_resource_path_impl)
	public var resource_path(get, set) : String;
#else

	/**
		The unique path to this resource. If it has been saved to disk, the value will be its filepath. If the resource is exclusively contained within a scene, the value will be the [PackedScene]'s filepath, followed by a unique identifier.
		[b]Note:[/b] Setting this property manually may fail if a resource with the same path has already been previously loaded. If necessary, use [method take_over_path].
	**/
	@:index(null)
	@:getter("get_path")
	@:setter("set_path")
	public var resource_path : String;
#end
#if use_properties
	/**
		An optional name for this resource. When defined, its value is displayed to represent the resource in the Inspector dock. For built-in scripts, the name is displayed as part of the tab name in the script editor.
		[b]Note:[/b] Some resource formats do not support resource names. You can still set the name in the editor or via code, but it will be lost when the resource is reloaded. For example, only built-in scripts can have a resource name, while scripts stored in separate files cannot.
	**/
	@:index(null)
	@:getter("get_name")
	@:setter("set_name")
	@:reassignOnSubfieldEdit(set_resource_name_impl)
	public var resource_name(get, set) : String;
#else

	/**
		An optional name for this resource. When defined, its value is displayed to represent the resource in the Inspector dock. For built-in scripts, the name is displayed as part of the tab name in the script editor.
		[b]Note:[/b] Some resource formats do not support resource names. You can still set the name in the editor or via code, but it will be lost when the resource is reloaded. For example, only built-in scripts can have a resource name, while scripts stored in separate files cannot.
	**/
	@:index(null)
	@:getter("get_name")
	@:setter("set_name")
	public var resource_name : String;
#end
#if use_properties
	/**
		A unique identifier relative to this resource's scene. If left empty, the ID is automatically generated when this resource is saved inside a [PackedScene]. If the resource is not inside a scene, this property is empty by default.
		[b]Note:[/b] When the [PackedScene] is saved, if multiple resources in the same scene use the same ID, only the earliest resource in the scene hierarchy keeps the original ID. The other resources are assigned new IDs from [method generate_scene_unique_id].
		[b]Note:[/b] Setting this property does not emit the [signal changed] signal.
		[b]Warning:[/b] When setting, the ID must only consist of letters, numbers, and underscores. Otherwise, it will fail and default to a randomly generated ID.
	**/
	@:index(null)
	@:getter("get_scene_unique_id")
	@:setter("set_scene_unique_id")
	@:reassignOnSubfieldEdit(set_resource_scene_unique_id_impl)
	public var resource_scene_unique_id(get, set) : String;
#else

	/**
		A unique identifier relative to this resource's scene. If left empty, the ID is automatically generated when this resource is saved inside a [PackedScene]. If the resource is not inside a scene, this property is empty by default.
		[b]Note:[/b] When the [PackedScene] is saved, if multiple resources in the same scene use the same ID, only the earliest resource in the scene hierarchy keeps the original ID. The other resources are assigned new IDs from [method generate_scene_unique_id].
		[b]Note:[/b] Setting this property does not emit the [signal changed] signal.
		[b]Warning:[/b] When setting, the ID must only consist of letters, numbers, and underscores. Otherwise, it will fail and default to a randomly generated ID.
	**/
	@:index(null)
	@:getter("get_scene_unique_id")
	@:setter("set_scene_unique_id")
	public var resource_scene_unique_id : String;
#end
	/**
		Override this method to customize the newly duplicated resource created from [method PackedScene.instantiate], if the original's [member resource_local_to_scene] is set to [code]true[/code].
		[b]Example:[/b] Set a random [code]damage[/code] value to every local resource from an instantiated scene:
		[codeblock]
		extends Resource
		
		var damage = 0
		
		func _setup_local_to_scene():
			damage = randi_range(10, 40)
		[/codeblock]
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_setup_local_to_scene")
	public function _setup_local_to_scene():Void;
	/**
		Override this method to return a custom [RID] when [method get_rid] is called.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(2944877500.)
	@:hash_compatibility(null)
	@:nativeName("_get_rid")
	public function _get_rid():godot.RID;
	/**
		For resources that store state in non-exported properties, such as via [method Object._validate_property] or [method Object._get_property_list], this method must be implemented to clear them.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_reset_state")
	public function _reset_state():Void;
	/**
		Override this method to execute additional logic after [method set_path_cache] is called on this object.
	**/
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3089850668.)
	@:hash_compatibility(null)
	@:nativeName("_set_path_cache")
	public function _set_path_cache(path:String):Void;
#if use_properties
	public extern inline function set_resource_path(v: String): String {
		set_resource_path_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_path")
	@:native("set_resource_path")
	public function set_resource_path_impl(path:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_path")
	@:native("set_path")
	public function set_resource_path(path:String):Void;

#end
	/**
		Sets the [member resource_path] to [param path], potentially overriding an existing cache entry for this path. Further attempts to load an overridden resource by path will instead return this resource.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("take_over_path")
	public function take_over_path(path:String):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_path")
	@:native("get_path")
	public function get_resource_path():String;
	/**
		Sets the resource's path to [param path] without involving the resource cache. Useful for handling [enum ResourceFormatLoader.CacheMode] values when implementing a custom resource format by extending [ResourceFormatLoader] and [ResourceFormatSaver].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_path_cache")
	public function set_path_cache(path:String):Void;
#if use_properties
	public extern inline function set_resource_name(v: String): String {
		set_resource_name_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_name")
	@:native("set_resource_name")
	public function set_resource_name_impl(name:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_name")
	@:native("set_name")
	public function set_resource_name(name:String):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_name")
	@:native("get_name")
	public function get_resource_name():String;
	/**
		Returns the [RID] of this resource (or an empty RID). Many resources (such as [Texture2D], [Mesh], and so on) are high-level abstractions of resources stored in a specialized server ([DisplayServer], [RenderingServer], etc.), so this function will return the original [RID].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2944877500.)
	@:hash_compatibility(null)
	@:nativeName("get_rid")
	public function get_rid():godot.RID;
#if use_properties
	public extern inline function set_resource_local_to_scene(v: Bool): Bool {
		set_resource_local_to_scene_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_local_to_scene")
	@:native("set_resource_local_to_scene")
	public function set_resource_local_to_scene_impl(enable:Bool):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_local_to_scene")
	@:native("set_local_to_scene")
	public function set_resource_local_to_scene(enable:Bool):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_local_to_scene")
	@:native("is_local_to_scene")
	public function get_resource_local_to_scene():Bool;
	/**
		If [member resource_local_to_scene] is set to [code]true[/code] and the resource has been loaded from a [PackedScene] instantiation, returns the root [Node] of the scene where this resource is used. Otherwise, returns [code]null[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3160264692.)
	@:hash_compatibility(null)
	@:nativeName("get_local_scene")
	public function get_local_scene():godot.Node;
	/**
		Calls [method _setup_local_to_scene]. If [member resource_local_to_scene] is set to [code]true[/code], this method is automatically called from [method PackedScene.instantiate] by the newly duplicated resource within the scene instance.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("setup_local_to_scene")
	public function setup_local_to_scene():Void;
	/**
		Makes the resource clear its non-exported properties. See also [method _reset_state]. Useful when implementing a custom resource format by extending [ResourceFormatLoader] and [ResourceFormatSaver].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("reset_state")
	public function reset_state():Void;
	/**
		In the internal cache for scene-unique IDs, sets the ID of this resource to [param id] for the scene at [param path]. If [param id] is empty, the cache entry for [param path] is cleared. Useful to keep scene-unique IDs the same when implementing a VCS-friendly custom resource format by extending [ResourceFormatLoader] and [ResourceFormatSaver].
		[b]Note:[/b] This method is only implemented when running in an editor context.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3186203200.)
	@:hash_compatibility(null)
	@:nativeName("set_id_for_path")
	public function set_id_for_path(path:String, id:String):Void;
	/**
		From the internal cache for scene-unique IDs, returns the ID of this resource for the scene at [param path]. If there is no entry, an empty string is returned. Useful to keep scene-unique IDs the same when implementing a VCS-friendly custom resource format by extending [ResourceFormatLoader] and [ResourceFormatSaver].
		[b]Note:[/b] This method is only implemented when running in an editor context. At runtime, it returns an empty string.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3135753539.)
	@:hash_compatibility(null)
	@:nativeName("get_id_for_path")
	public function get_id_for_path(path:String):String;
	/**
		Returns [code]true[/code] if the resource is saved on disk as a part of another resource's file.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_built_in")
	public function is_built_in():Bool;
	/**
		Generates a unique identifier for a resource to be contained inside a [PackedScene], based on the current date, time, and a random value. The returned string is only composed of letters ([code]a[/code] to [code]y[/code]) and numbers ([code]0[/code] to [code]8[/code]). See also [member resource_scene_unique_id].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2841200299.)
	@:hash_compatibility(null)
	@:nativeName("generate_scene_unique_id")
	public static function generate_scene_unique_id():String;
#if use_properties
	public extern inline function set_resource_scene_unique_id(v: String): String {
		set_resource_scene_unique_id_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_scene_unique_id")
	@:native("set_resource_scene_unique_id")
	public function set_resource_scene_unique_id_impl(id:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_scene_unique_id")
	@:native("set_scene_unique_id")
	public function set_resource_scene_unique_id(id:String):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_scene_unique_id")
	@:native("get_scene_unique_id")
	public function get_resource_scene_unique_id():String;
	/**
		Emits the [signal changed] signal. This method is called automatically for some built-in resources.
		[b]Note:[/b] For custom resources, it's recommended to call this method whenever a meaningful change occurs, such as a modified property. This ensures that custom [Object]s depending on the resource are properly updated.
		[codeblock]
		var damage:
			set(new_value):
				if damage != new_value:
					damage = new_value
					emit_changed()
		[/codeblock]
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("emit_changed")
	public function emit_changed():Void;
	/**
		Duplicates this resource, returning a new resource with its [code]export[/code]ed or [constant PROPERTY_USAGE_STORAGE] properties copied from the original.
		If [param deep] is [code]false[/code], a [b]shallow[/b] copy is returned: nested [Array], [Dictionary], and [Resource] properties are not duplicated and are shared with the original resource.
		If [param deep] is [code]true[/code], a [b]deep[/b] copy is returned: all nested arrays, dictionaries, and packed arrays are also duplicated (recursively). Any [Resource] found inside will only be duplicated if it's local, like [constant DEEP_DUPLICATE_INTERNAL] used with [method duplicate_deep].
		The following exceptions apply:
		- Subresource properties with the [constant PROPERTY_USAGE_ALWAYS_DUPLICATE] flag are always duplicated (recursively or not, depending on [param deep]).
		- Subresource properties with the [constant PROPERTY_USAGE_NEVER_DUPLICATE] flag are never duplicated.
		[b]Note:[/b] For custom resources, this method will fail if [method Object._init] has been defined with required parameters.
		[b]Note:[/b] When duplicating with [param deep] set to [code]true[/code], each resource found, including the one on which this method is called, will be only duplicated once and referenced as many times as needed in the duplicate. For instance, if you are duplicating resource A that happens to have resource B referenced twice, you'll get a new resource A' referencing a new resource B' twice.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(482882304)
	@:hash_compatibility(null)
	@:nativeName("duplicate")
	@:argMeta(0, ":default_value"("false"))
	#if gdscript @:argMeta(0, ":noNullPad"("false")) #end
	public function duplicate(@:default_value("false") #if gdscript @:noNullPad("false") #end deep:Bool = false):godot.Resource;
	/**
		Duplicates this resource, deeply, like [method duplicate] when passing [code]true[/code], with extra control over how subresources are handled.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(905779109)
	@:hash_compatibility(null)
	@:nativeName("duplicate_deep")
	@:argMeta(0, ":default_value"("Resource.DeepDuplicateMode.DEEP_DUPLICATE_INTERNAL"))
	#if gdscript @:argMeta(0, ":noNullPad"("Resource.DeepDuplicateMode.DEEP_DUPLICATE_INTERNAL")) #end
	public function duplicate_deep(@:default_value("Resource.DeepDuplicateMode.DEEP_DUPLICATE_INTERNAL") #if gdscript @:noNullPad("Resource.DeepDuplicateMode.DEEP_DUPLICATE_INTERNAL") #end deep_subresources_mode:godot.Resource_DeepDuplicateMode = godot.Resource_DeepDuplicateMode.DEEP_DUPLICATE_INTERNAL):godot.Resource;
	/**
		Copies the data from [param resource] into this resource. Both resources must share the same class.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3338311164.)
	@:hash_compatibility(null)
	@:nativeName("copy_from_resource")
	public function copy_from_resource(resource:godot.Resource):godot.Error;
	/**
		Emitted when the resource changes, usually when one of its properties is modified. See also [method emit_changed].
		[b]Note:[/b] This signal is not emitted automatically for properties of custom resources. If necessary, a setter needs to be created to emit the signal.
	**/
	@:signal
	@:nativeName("changed")
	public var changed : godot.Signal;
	/**
		Emitted by a newly duplicated resource with [member resource_local_to_scene] set to [code]true[/code].
	**/
	@:signal
	@:nativeName("setup_local_to_scene_requested")
	public var setup_local_to_scene_requested : godot.Signal;
}