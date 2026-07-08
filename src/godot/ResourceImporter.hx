/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This is the base class for Godot's resource importers. To implement your own resource importers using editor plugins, see [EditorImportPlugin].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(false) @:api_type("core") @:is_resource(true) @:is_node(false) extern class ResourceImporter extends godot.RefCounted {
	public function new();
	/**
		Called when the engine compilation profile editor wants to check what build options an imported resource needs. For example, [ResourceImporterDynamicFont] has a property called [member ResourceImporterDynamicFont.multichannel_signed_distance_field], that depends on the engine to be build with the "msdfgen" module. If that resource happened to be a custom one, it would be handled like this:
		[codeblock]
		func _get_build_dependencies(path):
			var resource = load(path)
			var dependencies = PackedStringArray()
		
			if resource.multichannel_signed_distance_field:
				dependencies.push_back("module_msdfgen_enabled")
		
			return dependencies
		[/codeblock]
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(4291131558.)
	@:hash_compatibility(null)
	@:nativeName("_get_build_dependencies")
	public function _get_build_dependencies(path:String):godot.PackedStringArray;
}