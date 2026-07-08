/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[b]Note:[/b] This class can only be used for editor plugins because it relies on editor settings.
	[codeblocks]
	[gdscript]
	var code_preview = TextEdit.new()
	var highlighter = GDScriptSyntaxHighlighter.new()
	code_preview.syntax_highlighter = highlighter
	[/gdscript]
	[csharp]
	var codePreview = new TextEdit();
	var highlighter = new GDScriptSyntaxHighlighter();
	codePreview.SyntaxHighlighter = highlighter;
	[/csharp]
	[/codeblocks]
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("editor") @:is_resource(true) @:is_node(false) extern class GDScriptSyntaxHighlighter extends godot.EditorSyntaxHighlighter {
	public function new();
}