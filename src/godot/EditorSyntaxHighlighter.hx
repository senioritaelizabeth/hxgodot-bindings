/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Base class that all [SyntaxHighlighter]s used by the [ScriptEditor] extend from.
	Add a syntax highlighter to an individual script by calling [method ScriptEditorBase.add_syntax_highlighter]. To apply to all scripts on open, call [method ScriptEditor.register_syntax_highlighter].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("editor") @:is_resource(true) @:is_node(false) extern class EditorSyntaxHighlighter extends godot.SyntaxHighlighter {
	public function new();
	/**
		Virtual method which can be overridden to return the syntax highlighter name.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("_get_name")
	public function _get_name():String;
	/**
		Virtual method which can be overridden to return the supported language names.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("_get_supported_languages")
	public function _get_supported_languages():godot.PackedStringArray;
	/**
		Virtual method which creates a new instance of the syntax highlighter.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3789807118.)
	@:hash_compatibility(null)
	@:nativeName("_create")
	public function _create():godot.EditorSyntaxHighlighter;
}