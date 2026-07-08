/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Translated to [code]uniform sampler2DArray[/code] in the shader language.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class VisualShaderNodeTexture2DArray extends godot.VisualShaderNodeSample3D {
	public function new();
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1278366092)
	@:hash_compatibility([2206200446.])
	@:nativeName("set_texture_array")
	public function set_texture_array(value:godot.TextureLayered):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3984243839.)
	@:hash_compatibility([146117123])
	@:nativeName("get_texture_array")
	public function get_texture_array():godot.TextureLayered;
}