/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Uniform set cache manager for [RenderingDevice]-based renderers. Provides a way to create a uniform set and reuse it in subsequent calls for as long as the uniform set exists. Uniform set will automatically be cleaned up when dependent objects are freed.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class UniformSetCacheRD extends godot.Object {
	public function new();
	/**
		Creates/returns a cached uniform set based on the provided uniforms for a given shader.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(658571723)
	@:hash_compatibility(null)
	@:nativeName("get_cache")
	@:argMeta(1, ":meta"("uint32"))
	public static function get_cache(shader:godot.RID, @:meta("uint32") set:Int, uniforms:Array<godot.RDUniform>):godot.RID;
}