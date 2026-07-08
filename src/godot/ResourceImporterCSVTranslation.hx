/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Comma-separated values are a plain text table storage format. The format's simplicity makes it easy to edit in any text editor or spreadsheet software. This makes it a common choice for game localization.
	In the CSV file used for translation, the first column contains string identifiers, and the first row serves as the header. The first column's header can be any value. The remaining headers indicate the locale for that column. Columns whose headers begin with an underscore ([code]_[/code]) will be ignored.
	[b]Example CSV file:[/b]
	[codeblock lang=text]
	keys,en,es,ja
	GREET,"Hello, friend!","Hola, amigo!",こんにちは
	ASK,How are you?,Cómo está?,元気ですか
	BYE,Goodbye,Adiós,さようなら
	QUOTE,"""Hello"" said the man.","""Hola"" dijo el hombre.",「こんにちは」男は言いました
	[/codeblock]
	Although keys in the first column typically use uppercase string identifiers, it is not uncommon to directly use strings appearing in the game as keys. To avoid string ambiguity, you can use a special [code]?context[/code] column to specify the context to use with [method Object.tr].
	[codeblock lang=text]
	en,?context,fr,ja,zh
	Letter,Alphabet,Lettre,字母,字母
	Letter,Message,Courrier,手紙,信件
	[/codeblock]
	To set the plural form of a string to use with [method Object.tr_n], add a special [code]?plural[/code] column. After setting the plural form of the source string in this column, you can add additional rows to provide translations for more plural forms. The first column and all special columns in these plural form rows must be empty.
	Godot includes built-in plural rules for some languages. You can also customize them using a special [code]?pluralrule[/code] row. See [url=https://www.gnu.org/software/gettext/manual/html_node/Plural-forms.html]GNU gettext[/url] for examples and more info.
	[codeblock lang=text]
	en,?plural,fr,ru,zh,_Comment
	?pluralrule,,nplurals=2; plural=(n >= 2);,,,Customize the plural rule for French
	There is %d apple,There are %d apples,Il y a %d pomme,Есть %d яблоко,那里有%d个苹果,
	,,Il y a %d pommes,Есть %d яблока,,
	,,,Есть %d яблок,,
	[/codeblock]
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("editor") @:is_resource(true) @:is_node(false) extern class ResourceImporterCSVTranslation extends godot.ResourceImporter {
	public function new();
}