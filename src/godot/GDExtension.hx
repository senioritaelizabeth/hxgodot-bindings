/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The [GDExtension] resource type represents a [url=https://en.wikipedia.org/wiki/Shared_library]shared library[/url] which can expand the functionality of the engine. The [GDExtensionManager] singleton is responsible for loading, reloading, and unloading [GDExtension] resources.
	[b]Note:[/b] GDExtension itself is not a scripting language and has no relation to [GDScript] resources.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class GDExtension extends godot.Resource {
	public function new();
	/**
		Returns [code]true[/code] if this extension's library has been opened.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_library_open")
	public function is_library_open():Bool;
	/**
		Returns the lowest level required for this extension to be properly initialized (see the [enum InitializationLevel] enum).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(964858755)
	@:hash_compatibility(null)
	@:nativeName("get_minimum_library_initialization_level")
	public function get_minimum_library_initialization_level():godot.GDExtension_InitializationLevel;
}