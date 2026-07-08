/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[Translation] maps a collection of strings to their individual translations, and also provides convenience methods for pluralization.
	A [Translation] consists of messages. A message is identified by its context and untranslated string. Unlike [url=https://www.gnu.org/software/gettext/]gettext[/url], using an empty context string in Godot means not using any context.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class Translation extends godot.Resource {
	public function new();
#if !use_properties
	@:index(null)
	@:getter("_get_messages")
	@:setter("_set_messages")
	public var messages : godot.Dictionary;
#end
#if use_properties
	/**
		The locale of the translation.
	**/
	@:index(null)
	@:getter("get_locale")
	@:setter("set_locale")
	@:reassignOnSubfieldEdit(set_locale_impl)
	public var locale(get, set) : String;
#else

	/**
		The locale of the translation.
	**/
	@:index(null)
	@:getter("get_locale")
	@:setter("set_locale")
	public var locale : String;
#end
#if use_properties
	/**
		The plural rules string to enforce. See [url=https://www.gnu.org/software/gettext/manual/html_node/Plural-forms.html]GNU gettext[/url] for examples and more info.
		If empty or invalid, default plural rules from [method TranslationServer.get_plural_rules] are used. The English plural rules are used as a fallback.
	**/
	@:index(null)
	@:getter("get_plural_rules_override")
	@:setter("set_plural_rules_override")
	@:reassignOnSubfieldEdit(set_plural_rules_override_impl)
	public var plural_rules_override(get, set) : String;
#else

	/**
		The plural rules string to enforce. See [url=https://www.gnu.org/software/gettext/manual/html_node/Plural-forms.html]GNU gettext[/url] for examples and more info.
		If empty or invalid, default plural rules from [method TranslationServer.get_plural_rules] are used. The English plural rules are used as a fallback.
	**/
	@:index(null)
	@:getter("get_plural_rules_override")
	@:setter("set_plural_rules_override")
	public var plural_rules_override : String;
#end
	/**
		Virtual method to override [method get_plural_message].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(1970324172)
	@:hash_compatibility(null)
	@:nativeName("_get_plural_message")
	@:argMeta(2, ":meta"("int32"))
	public function _get_plural_message(src_message:godot.StringName, src_plural_message:godot.StringName, @:meta("int32") n:Int, context:godot.StringName):godot.StringName;
	/**
		Virtual method to override [method get_message].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3639719779.)
	@:hash_compatibility(null)
	@:nativeName("_get_message")
	public function _get_message(src_message:godot.StringName, context:godot.StringName):godot.StringName;
#if use_properties
	public extern inline function set_locale(v: String): String {
		set_locale_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_locale")
	@:native("set_locale")
	public function set_locale_impl(locale:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_locale")
	public function set_locale(locale:String):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_locale")
	public function get_locale():String;
	/**
		Adds a message if nonexistent, followed by its translation.
		An additional context could be used to specify the translation context or differentiate polysemic words.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3898530326.)
	@:hash_compatibility([971803314])
	@:nativeName("add_message")
	@:argMeta(2, ":default_value"("&\"\""))
	#if gdscript @:argMeta(2, ":noNullPad"("&\"\"")) #end
	public function add_message(src_message:godot.StringName, xlated_message:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?context:godot.StringName):Void;
	/**
		Adds a message involving plural translation if nonexistent, followed by its translation.
		An additional context could be used to specify the translation context or differentiate polysemic words.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2356982266.)
	@:hash_compatibility([360316719])
	@:nativeName("add_plural_message")
	@:argMeta(2, ":default_value"("&\"\""))
	#if gdscript @:argMeta(2, ":noNullPad"("&\"\"")) #end
	public function add_plural_message(src_message:godot.StringName, xlated_messages:godot.PackedStringArray, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?context:godot.StringName):Void;
	/**
		Returns a message's translation.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1829228469)
	@:hash_compatibility([58037827])
	@:nativeName("get_message")
	@:argMeta(1, ":default_value"("&\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("&\"\"")) #end
	public function get_message(src_message:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?context:godot.StringName):godot.StringName;
	/**
		Returns a message's translation involving plurals.
		The number [param n] is the number or quantity of the plural object. It will be used to guide the translation system to fetch the correct plural form for the selected language.
		[b]Note:[/b] Plurals are only supported in [url=$DOCS_URL/tutorials/i18n/localization_using_gettext.html]gettext-based translations (PO)[/url], not CSV.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(229954002)
	@:hash_compatibility([1333931916])
	@:nativeName("get_plural_message")
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(3, ":default_value"("&\"\""))
	#if gdscript @:argMeta(3, ":noNullPad"("&\"\"")) #end
	public function get_plural_message(src_message:godot.StringName, src_plural_message:godot.StringName, @:meta("int32") n:Int, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?context:godot.StringName):godot.StringName;
	/**
		Erases a message.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3959009644.)
	@:hash_compatibility([3919944288.])
	@:nativeName("erase_message")
	@:argMeta(1, ":default_value"("&\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("&\"\"")) #end
	public function erase_message(src_message:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?context:godot.StringName):Void;
	/**
		Returns the keys of all messages, that is, the context and untranslated strings of each message.
		[b]Note:[/b] If a message does not use a context, the corresponding element is the untranslated string. Otherwise, the corresponding element is the context and untranslated string separated by the EOT character ([code]U+0004[/code]). This is done for compatibility purposes.
		[codeblock]
		for key in translation.get_message_list():
			var p = key.find("\u0004")
			if p == -1:
				var untranslated = key
				print("Message %s" % untranslated)
			else:
				var context = key.substr(0, p)
				var untranslated = key.substr(p + 1)
				print("Message %s with context %s" % [untranslated, context])
		[/codeblock]
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_message_list")
	public function get_message_list():godot.PackedStringArray;
	/**
		Returns all the translated strings.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_translated_message_list")
	public function get_translated_message_list():godot.PackedStringArray;
	/**
		Returns the number of existing messages.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_message_count")
	public function get_message_count():Int;
#if use_properties
	public extern inline function set_plural_rules_override(v: String): String {
		set_plural_rules_override_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_plural_rules_override")
	@:native("set_plural_rules_override")
	public function set_plural_rules_override_impl(rules:String):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_plural_rules_override")
	public function set_plural_rules_override(rules:String):Void;

#end
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_plural_rules_override")
	public function get_plural_rules_override():String;
}