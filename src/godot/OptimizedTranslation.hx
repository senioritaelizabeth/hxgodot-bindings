/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	An optimized translation. Uses real-time compressed translations, which results in very small dictionaries.
	This class does not store the untranslated strings for optimization purposes. Therefore, [method Translation.get_message_list] always returns an empty array, and [method Translation.get_message_count] always returns [code]0[/code].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class OptimizedTranslation extends godot.Translation {
	public function new();
	/**
		Generates and sets an optimized translation from the given [Translation] resource. Returns [code]true[/code] if successful.
		[b]Note:[/b] Messages in [param from] should not use context or plural forms.
		[b]Note:[/b] This method is intended to be used in the editor. It does nothing when called from an exported project.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2141509306)
	@:hash_compatibility([1466479800])
	@:nativeName("generate")
	public function generate(from:godot.Translation):Bool;
}