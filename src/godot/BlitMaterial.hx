/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	A material resource that can be used by DrawableTextures when processing blit calls to draw.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class BlitMaterial extends godot.Material {
	public function new();
#if !use_properties
	/**
		The manner in which the newly blitted texture is blended with the original DrawableTexture.
	**/
	@:index(null)
	@:getter("get_blend_mode")
	@:setter("set_blend_mode")
	public var blend_mode : Int;
#end
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(80206916)
	@:hash_compatibility(null)
	@:nativeName("set_blend_mode")
	public function set_blend_mode(blend_mode:godot.BlitMaterial_BlendMode):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4234246416.)
	@:hash_compatibility(null)
	@:nativeName("get_blend_mode")
	public function get_blend_mode():godot.BlitMaterial_BlendMode;
}