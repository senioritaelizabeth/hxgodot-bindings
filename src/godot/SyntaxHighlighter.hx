/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Base class for syntax highlighters. Provides syntax highlighting data to a [TextEdit]. The associated [TextEdit] will call into the [SyntaxHighlighter] on an as-needed basis.
	[b]Note:[/b] A [SyntaxHighlighter] instance should not be used across multiple [TextEdit] nodes.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class SyntaxHighlighter extends godot.Resource {
	public function new();
	/**
		Virtual method which can be overridden to return syntax highlighting data.
		See [method get_line_syntax_highlighting] for more details.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3485342025.)
	@:hash_compatibility(null)
	@:nativeName("_get_line_syntax_highlighting")
	@:argMeta(0, ":meta"("int32"))
	public function _get_line_syntax_highlighting(@:meta("int32") line:Int):godot.Dictionary;
	/**
		Virtual method which can be overridden to clear any local caches.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_clear_highlighting_cache")
	public function _clear_highlighting_cache():Void;
	/**
		Virtual method which can be overridden to update any local caches.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_update_cache")
	public function _update_cache():Void;
	/**
		Returns the syntax highlighting data for the line at index [param line]. If the line is not cached, calls [method _get_line_syntax_highlighting] first to calculate the data.
		Each entry is a column number containing a nested [Dictionary]. The column number denotes the start of a region, the region will end if another region is found, or at the end of the line. The nested [Dictionary] contains the data for that region. Currently only the key [code]"color"[/code] is supported.
		[b]Example:[/b] Possible return value. This means columns [code]0[/code] to [code]4[/code] should be red, and columns [code]5[/code] to the end of the line should be green:
		[codeblock]
		{
		    0: {
		        "color": Color(1, 0, 0)
		    },
		    5: {
		        "color": Color(0, 1, 0)
		    }
		}
		[/codeblock]
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3554694381.)
	@:hash_compatibility(null)
	@:nativeName("get_line_syntax_highlighting")
	@:argMeta(0, ":meta"("int32"))
	public function get_line_syntax_highlighting(@:meta("int32") line:Int):godot.Dictionary;
	/**
		Clears then updates the [SyntaxHighlighter] caches. Override [method _update_cache] for a callback.
		[b]Note:[/b] This is called automatically when the associated [TextEdit] node, updates its own cache.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("update_cache")
	public function update_cache():Void;
	/**
		Clears all cached syntax highlighting data.
		Then calls overridable method [method _clear_highlighting_cache].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear_highlighting_cache")
	public function clear_highlighting_cache():Void;
	/**
		Returns the associated [TextEdit] node.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1893027089)
	@:hash_compatibility(null)
	@:nativeName("get_text_edit")
	public function get_text_edit():godot.TextEdit;
}