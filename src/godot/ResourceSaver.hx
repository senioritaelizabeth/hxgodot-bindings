/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A singleton for saving resource types to the filesystem.
	It uses the many [ResourceFormatSaver] classes registered in the engine (either built-in or from a plugin) to save resource data to text-based (e.g. [code].tres[/code] or [code].tscn[/code]) or binary files (e.g. [code].res[/code] or [code].scn[/code]).
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class ResourceSaver extends godot.Object {
	/**
		Saves a resource to disk to the given path, using a [ResourceFormatSaver] that recognizes the resource object. If [param path] is empty, [ResourceSaver] will try to use [member Resource.resource_path].
		The [param flags] bitmask can be specified to customize the save behavior.
		Returns [constant OK] on success.
		[b]Note:[/b] When the project is running, any generated UID associated with the resource will not be saved as the required code is only executed in editor mode.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2983274697.)
	@:hash_compatibility([2303056517.])
	@:nativeName("save")
	@:argMeta(0, ":meta"("required"))
	@:argMeta(1, ":default_value"("\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("\"\"")) #end
	@:argMeta(2, ":default_value"("0"))
	#if gdscript @:argMeta(2, ":noNullPad"("0")) #end
	public static function save(@:meta("required") resource:godot.Resource, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end path:String = "\"\"", @:default_value("0") #if gdscript @:noNullPad("0") #end ?flags:godot.ResourceSaver_SaverFlags):godot.Error;
	/**
		Sets the UID of the given [param resource] path to [param uid]. You can generate a new UID using [method ResourceUID.create_id].
		Since resources will normally get a UID automatically, this method is only useful in very specific cases.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(993915709)
	@:hash_compatibility(null)
	@:nativeName("set_uid")
	@:argMeta(1, ":meta"("int64"))
	public static function set_uid(resource:String, @:meta("int64") uid:Int):godot.Error;
	/**
		Returns the list of extensions available for saving a resource of a given type.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4223597960.)
	@:hash_compatibility(null)
	@:nativeName("get_recognized_extensions")
	@:argMeta(0, ":meta"("required"))
	public static function get_recognized_extensions(@:meta("required") type:godot.Resource):godot.PackedStringArray;
	/**
		Registers a new [ResourceFormatSaver]. The ResourceSaver will use the ResourceFormatSaver as described in [method save].
		This method is performed implicitly for ResourceFormatSavers written in GDScript (see [ResourceFormatSaver] for more information).
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(362894272)
	@:hash_compatibility(null)
	@:nativeName("add_resource_format_saver")
	@:argMeta(0, ":meta"("required"))
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	public static function add_resource_format_saver(@:meta("required") format_saver:godot.ResourceFormatSaver, @:default_value("false") #if gdscript @:noNullPad("false") #end at_front:Bool = false):Void;
	/**
		Unregisters the given [ResourceFormatSaver].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3373026878.)
	@:hash_compatibility(null)
	@:nativeName("remove_resource_format_saver")
	@:argMeta(0, ":meta"("required"))
	public static function remove_resource_format_saver(@:meta("required") format_saver:godot.ResourceFormatSaver):Void;
	/**
		Returns the resource ID for the given path. If [param generate] is [code]true[/code], a new resource ID will be generated if one for the path is not found. If [param generate] is [code]false[/code] and the path is not found, [constant ResourceUID.INVALID_ID] is returned.
	**/
	@:return_value_meta("int64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(150756522)
	@:hash_compatibility(null)
	@:nativeName("get_resource_id_for_path")
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	public static function get_resource_id_for_path(path:String, @:default_value("false") #if gdscript @:noNullPad("false") #end generate:Bool = false):Int;
}