/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A singleton used to load resource files from the filesystem.
	It uses the many [ResourceFormatLoader] classes registered in the engine (either built-in or from a plugin) to load files into memory and convert them to a format that can be used by the engine.
	[b]Note:[/b] You have to import the files into the engine first to load them using [method load]. If you want to load [Image]s at run-time, you may use [method Image.load]. If you want to import audio files, you can use the snippet described in [member AudioStreamMP3.data].
	[b]Note:[/b] Non-resource files such as plain text files cannot be read using [ResourceLoader]. Use [FileAccess] for those files instead, and be aware that non-resource files are not exported by default (see notes in the [FileAccess] class description for instructions on exporting them).
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class ResourceLoader extends godot.Object {
	/**
		Loads the resource using threads. If [param use_sub_threads] is [code]true[/code], multiple threads will be used to load the resource, which makes loading faster, but may affect the main thread (and thus cause game slowdowns).
		The [param cache_mode] parameter defines whether and how the cache should be used or updated when loading the resource.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3614384323.)
	@:hash_compatibility([1939848623])
	@:nativeName("load_threaded_request")
	@:argMeta(1, ":default_value"("\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("\"\"")) #end
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	@:argMeta(3, ":default_value"("ResourceLoader.CacheMode.CACHE_MODE_REUSE"))
	#if gdscript @:argMeta(3, ":noNullPad"("ResourceLoader.CacheMode.CACHE_MODE_REUSE")) #end
	public static function load_threaded_request(path:String, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end type_hint:String = "\"\"", @:default_value("false") #if gdscript @:noNullPad("false") #end use_sub_threads:Bool = false, @:default_value("ResourceLoader.CacheMode.CACHE_MODE_REUSE") #if gdscript @:noNullPad("ResourceLoader.CacheMode.CACHE_MODE_REUSE") #end cache_mode:godot.ResourceLoader_CacheMode = godot.ResourceLoader_CacheMode.CACHE_MODE_REUSE):godot.Error;
	/**
		Returns the status of a threaded loading operation started with [method load_threaded_request] for the resource at [param path].
		An array variable can optionally be passed via [param progress], and will return a one-element array containing the ratio of completion of the threaded loading (between [code]0.0[/code] and [code]1.0[/code]).
		[b]Note:[/b] The recommended way of using this method is to call it during different frames (e.g., in [method Node._process], instead of a loop).
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4137685479.)
	@:hash_compatibility([3931021148.])
	@:nativeName("load_threaded_get_status")
	@:argMeta(1, ":default_value"("[]"))
	#if gdscript @:argMeta(1, ":noNullPad"("[]")) #end
	public static function load_threaded_get_status(path:String, @:default_value("[]") #if gdscript @:noNullPad("[]") #end ?progress:GodotArray):godot.ResourceLoader_ThreadLoadStatus;
	/**
		Returns the resource loaded by [method load_threaded_request].
		If this is called before the loading thread is done (i.e. [method load_threaded_get_status] is not [constant THREAD_LOAD_LOADED]), the calling thread will be blocked until the resource has finished loading. However, it's recommended to use [method load_threaded_get_status] to known when the load has actually completed.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1748875256)
	@:hash_compatibility(null)
	@:nativeName("load_threaded_get")
	public static function load_threaded_get(path:String):godot.Resource;
	/**
		Loads a resource at the given [param path], caching the result for further access.
		The registered [ResourceFormatLoader]s are queried sequentially to find the first one which can handle the file's extension, and then attempt loading. If loading fails, the remaining ResourceFormatLoaders are also attempted.
		An optional [param type_hint] can be used to further specify the [Resource] type that should be handled by the [ResourceFormatLoader]. Anything that inherits from [Resource] can be used as a type hint, for example [Image].
		The [param cache_mode] property defines whether and how the cache should be used or updated when loading the resource.
		Returns an empty resource if no [ResourceFormatLoader] could handle the file, and prints an error if no file is found at the specified path.
		GDScript has a simplified [method @GDScript.load] built-in method which can be used in most situations, leaving the use of [ResourceLoader] for more advanced scenarios.
		[b]Note:[/b] If [member ProjectSettings.editor/export/convert_text_resources_to_binary] is [code]true[/code], [method @GDScript.load] will not be able to read converted files in an exported project. If you rely on run-time loading of files present within the PCK, set [member ProjectSettings.editor/export/convert_text_resources_to_binary] to [code]false[/code].
		[b]Note:[/b] Relative paths will be prefixed with [code]"res://"[/code] before loading, to avoid unexpected results make sure your paths are absolute.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3358495409.)
	@:hash_compatibility([2622212233.])
	@:nativeName("load")
	@:argMeta(1, ":default_value"("\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("\"\"")) #end
	@:argMeta(2, ":default_value"("ResourceLoader.CacheMode.CACHE_MODE_REUSE"))
	#if gdscript @:argMeta(2, ":noNullPad"("ResourceLoader.CacheMode.CACHE_MODE_REUSE")) #end
	public static function load(path:String, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end type_hint:String = "\"\"", @:default_value("ResourceLoader.CacheMode.CACHE_MODE_REUSE") #if gdscript @:noNullPad("ResourceLoader.CacheMode.CACHE_MODE_REUSE") #end cache_mode:godot.ResourceLoader_CacheMode = godot.ResourceLoader_CacheMode.CACHE_MODE_REUSE):godot.Resource;
	/**
		Returns the list of recognized extensions for a resource type.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3538744774.)
	@:hash_compatibility(null)
	@:nativeName("get_recognized_extensions_for_type")
	public static function get_recognized_extensions_for_type(type:String):godot.PackedStringArray;
	/**
		Registers a new [ResourceFormatLoader]. The ResourceLoader will use the ResourceFormatLoader as described in [method load].
		This method is performed implicitly for ResourceFormatLoaders written in GDScript (see [ResourceFormatLoader] for more information).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2896595483.)
	@:hash_compatibility(null)
	@:nativeName("add_resource_format_loader")
	@:argMeta(0, ":meta"("required"))
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	public static function add_resource_format_loader(@:meta("required") format_loader:godot.ResourceFormatLoader, @:default_value("false") #if gdscript @:noNullPad("false") #end at_front:Bool = false):Void;
	/**
		Unregisters the given [ResourceFormatLoader].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(405397102)
	@:hash_compatibility(null)
	@:nativeName("remove_resource_format_loader")
	@:argMeta(0, ":meta"("required"))
	public static function remove_resource_format_loader(@:meta("required") format_loader:godot.ResourceFormatLoader):Void;
	/**
		Changes the behavior on missing sub-resources. The default behavior is to abort loading.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_abort_on_missing_resources")
	public static function set_abort_on_missing_resources(abort:Bool):Void;
	/**
		Returns the dependencies for the resource at the given [param path].
		Each dependency is a string that can be divided into sections by [code]::[/code]. There can be either one section or three sections, with the second section always being empty. When there is one section, it contains the file path. When there are three sections, the first section contains the UID and the third section contains the fallback path.
		[codeblock]
		for dependency in ResourceLoader.get_dependencies(path):
			if dependency.contains("::"):
				print(dependency.get_slice("::", 0)) # Prints the UID.
				print(dependency.get_slice("::", 2)) # Prints the fallback path.
			else:
				print(dependency) # Prints the path.
		[/codeblock]
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3538744774.)
	@:hash_compatibility(null)
	@:nativeName("get_dependencies")
	public static function get_dependencies(path:String):godot.PackedStringArray;
	/**
		Returns whether a cached resource is available for the given [param path].
		Once a resource has been loaded by the engine, it is cached in memory for faster access, and future calls to the [method load] method will use the cached version. The cached resource can be overridden by using [method Resource.take_over_path] on a new resource for that same path.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2323990056.)
	@:hash_compatibility(null)
	@:nativeName("has_cached")
	public static function has_cached(path:String):Bool;
	/**
		Returns the cached resource reference for the given [param path].
		[b]Note:[/b] If the resource is not cached, the returned [Resource] will be invalid.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1748875256)
	@:hash_compatibility(null)
	@:nativeName("get_cached_ref")
	public static function get_cached_ref(path:String):godot.Resource;
	/**
		Returns whether a recognized resource exists for the given [param path].
		An optional [param type_hint] can be used to further specify the [Resource] type that should be handled by the [ResourceFormatLoader]. Anything that inherits from [Resource] can be used as a type hint, for example [Image].
		[b]Note:[/b] If you use [method Resource.take_over_path], this method will return [code]true[/code] for the taken path even if the resource wasn't saved (i.e. exists only in resource cache).
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4185558881.)
	@:hash_compatibility([2220807150.])
	@:nativeName("exists")
	@:argMeta(1, ":default_value"("\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("\"\"")) #end
	public static function exists(path:String, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end type_hint:String = "\"\""):Bool;
	/**
		Returns the ID associated with a given resource path, or [code]-1[/code] when no such ID exists.
	**/
	@:return_value_meta("int64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1597066294)
	@:hash_compatibility(null)
	@:nativeName("get_resource_uid")
	public static function get_resource_uid(path:String):Int;
	/**
		Lists a directory, returning all resources and subdirectories contained within. The resource files have the original file names as visible in the editor before exporting. The directories have [code]"/"[/code] appended.
		[codeblock]
		# Prints ["extra_data/", "model.gltf", "model.tscn", "model_slime.png"]
		print(ResourceLoader.list_directory("res://assets/enemies/slime"))
		[/codeblock]
		[b]Note:[/b] The order of files and directories returned by this method is not deterministic, and can vary between operating systems.
		[b]Note:[/b] To normally traverse the filesystem, see [DirAccess].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3538744774.)
	@:hash_compatibility(null)
	@:nativeName("list_directory")
	public static function list_directory(directory_path:String):godot.PackedStringArray;
}