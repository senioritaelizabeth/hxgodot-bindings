/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The translation server is the API backend that manages all language translations.
	Translations are stored in [TranslationDomain]s, which can be accessed by name. The most commonly used translation domain is the main translation domain. It always exists and can be accessed using an empty [StringName]. The translation server provides wrapper methods for accessing the main translation domain directly, without having to fetch the translation domain first. Custom translation domains are mainly for advanced usages like editor plugins. Names starting with [code]godot.[/code] are reserved for engine internals.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class TranslationServer extends godot.Object {
#if use_properties
	/**
		If [code]true[/code], enables the use of pseudolocalization on the main translation domain. See [member ProjectSettings.internationalization/pseudolocalization/use_pseudolocalization] for details.
	**/
	@:index(null)
	@:getter("is_pseudolocalization_enabled")
	@:setter("set_pseudolocalization_enabled")
	public static var pseudolocalization_enabled(get, set) : Bool;
#else

	/**
		If [code]true[/code], enables the use of pseudolocalization on the main translation domain. See [member ProjectSettings.internationalization/pseudolocalization/use_pseudolocalization] for details.
	**/
	@:index(null)
	@:getter("is_pseudolocalization_enabled")
	@:setter("set_pseudolocalization_enabled")
	public static var pseudolocalization_enabled : Bool;
#end
	/**
		Sets the locale of the project. The [param locale] string will be standardized to match known locales (e.g. [code]en-US[/code] would be matched to [code]en_US[/code]).
		If translations have been loaded beforehand for the new locale, they will be applied.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(83702148)
	@:hash_compatibility(null)
	@:nativeName("set_locale")
	public static function set_locale(locale:String):Void;
	/**
		Returns the current locale of the project.
		See also [method OS.get_locale] and [method OS.get_locale_language] to query the locale of the user system.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_locale")
	public static function get_locale():String;
	/**
		Returns the current locale of the editor.
		[b]Note:[/b] When called from an exported project returns the same value as [method get_locale].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2841200299.)
	@:hash_compatibility(null)
	@:nativeName("get_tool_locale")
	public static function get_tool_locale():String;
	/**
		Compares two locales and returns a similarity score between [code]0[/code] (no match) and [code]10[/code] (full match).
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2878152881.)
	@:hash_compatibility(null)
	@:nativeName("compare_locales")
	public static function compare_locales(locale_a:String, locale_b:String):Int;
	/**
		Returns a [param locale] string standardized to match known locales (e.g. [code]en-US[/code] would be matched to [code]en_US[/code]). If [param add_defaults] is [code]true[/code], the locale may have a default script or country added.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4216441673.)
	@:hash_compatibility([3135753539.])
	@:nativeName("standardize_locale")
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	public static function standardize_locale(locale:String, @:default_value("false") #if gdscript @:noNullPad("false") #end add_defaults:Bool = false):String;
	/**
		Returns array of known language codes.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_all_languages")
	public static function get_all_languages():godot.PackedStringArray;
	/**
		Returns a readable language name for the [param language] code.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3135753539.)
	@:hash_compatibility(null)
	@:nativeName("get_language_name")
	public static function get_language_name(language:String):String;
	/**
		Returns an array of known script codes.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_all_scripts")
	public static function get_all_scripts():godot.PackedStringArray;
	/**
		Returns a readable script name for the [param script] code.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3135753539.)
	@:hash_compatibility(null)
	@:nativeName("get_script_name")
	public static function get_script_name(script:String):String;
	/**
		Returns an array of known country codes.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_all_countries")
	public static function get_all_countries():godot.PackedStringArray;
	/**
		Returns a readable country name for the [param country] code.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3135753539.)
	@:hash_compatibility(null)
	@:nativeName("get_country_name")
	public static function get_country_name(country:String):String;
	/**
		Returns a locale's language and its variant (e.g. [code]"en_US"[/code] would return [code]"English (United States)"[/code]).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3135753539.)
	@:hash_compatibility(null)
	@:nativeName("get_locale_name")
	public static function get_locale_name(locale:String):String;
	/**
		Returns the default plural rules for the [param locale].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3135753539.)
	@:hash_compatibility(null)
	@:nativeName("get_plural_rules")
	public static function get_plural_rules(locale:String):String;
	/**
		Returns the current locale's translation for the given message and context.
		[b]Note:[/b] This method always uses the main translation domain.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1829228469)
	@:hash_compatibility([58037827])
	@:nativeName("translate")
	@:argMeta(1, ":default_value"("&\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("&\"\"")) #end
	public static function translate(message:godot.StringName, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?context:godot.StringName):godot.StringName;
	/**
		Returns the current locale's translation for the given message, plural message and context.
		The number [param n] is the number or quantity of the plural object. It will be used to guide the translation system to fetch the correct plural form for the selected language.
		[b]Note:[/b] This method always uses the main translation domain.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(229954002)
	@:hash_compatibility([1333931916])
	@:nativeName("translate_plural")
	@:argMeta(2, ":meta"("int32"))
	@:argMeta(3, ":default_value"("&\"\""))
	#if gdscript @:argMeta(3, ":noNullPad"("&\"\"")) #end
	public static function translate_plural(message:godot.StringName, plural_message:godot.StringName, @:meta("int32") n:Int, @:default_value("&\"\"") #if gdscript @:noNullPad("&\"\"") #end ?context:godot.StringName):godot.StringName;
	/**
		Adds a translation to the main translation domain.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1466479800)
	@:hash_compatibility(null)
	@:nativeName("add_translation")
	public static function add_translation(translation:godot.Translation):Void;
	/**
		Removes the given translation from the main translation domain.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1466479800)
	@:hash_compatibility(null)
	@:nativeName("remove_translation")
	public static function remove_translation(translation:godot.Translation):Void;
	/**
		Returns the [Translation] instance that best matches [param locale] in the main translation domain. Returns [code]null[/code] if there are no matches.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2065240175)
	@:hash_compatibility(null)
	@:nativeName("get_translation_object")
	public static function get_translation_object(locale:String):godot.Translation;
	/**
		Returns all available [Translation] instances in the main translation domain as added by [method add_translation].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_translations")
	public static function get_translations():Array<godot.Translation>;
	/**
		Returns the [Translation] instances in the main translation domain that match [param locale] (see [method compare_locales]). If [param exact] is [code]true[/code], only instances whose locale exactly equals [param locale] will be returned.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2109650934)
	@:hash_compatibility(null)
	@:nativeName("find_translations")
	public static function find_translations(locale:String, exact:Bool):Array<godot.Translation>;
	/**
		Returns [code]true[/code] if there are any [Translation] instances in the main translation domain that match [param locale] (see [method compare_locales]). If [param exact] is [code]true[/code], only instances whose locale exactly equals [param locale] are considered.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2034713381)
	@:hash_compatibility(null)
	@:nativeName("has_translation_for_locale")
	public static function has_translation_for_locale(locale:String, exact:Bool):Bool;
	/**
		Returns [code]true[/code] if the main translation domain contains the given [param translation].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2696976312.)
	@:hash_compatibility(null)
	@:nativeName("has_translation")
	public static function has_translation(translation:godot.Translation):Bool;
	/**
		Returns [code]true[/code] if a translation domain with the specified name exists.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("has_domain")
	public static function has_domain(domain:godot.StringName):Bool;
	/**
		Returns the translation domain with the specified name. An empty translation domain will be created and added if it does not exist.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(397200075)
	@:hash_compatibility(null)
	@:nativeName("get_or_add_domain")
	public static function get_or_add_domain(domain:godot.StringName):godot.TranslationDomain;
	/**
		Removes the translation domain with the specified name.
		[b]Note:[/b] Trying to remove the main translation domain is an error.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3304788590.)
	@:hash_compatibility(null)
	@:nativeName("remove_domain")
	public static function remove_domain(domain:godot.StringName):Void;
	/**
		Removes all translations from the main translation domain.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("clear")
	public static function clear():Void;
	/**
		Returns an array of all loaded locales of the project.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_loaded_locales")
	public static function get_loaded_locales():godot.PackedStringArray;
	/**
		Converts a number from Western Arabic (0..9) to the numeral system used in the given [param locale].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(315676799)
	@:hash_compatibility(null)
	@:nativeName("format_number")
	public static function format_number(number:String, locale:String):String;
	/**
		Returns the percent sign used in the given [param locale].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3135753539.)
	@:hash_compatibility(null)
	@:nativeName("get_percent_sign")
	public static function get_percent_sign(locale:String):String;
	/**
		Converts [param number] from the numeral system used in the given [param locale] to Western Arabic (0..9).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(315676799)
	@:hash_compatibility(null)
	@:nativeName("parse_number")
	public static function parse_number(number:String, locale:String):String;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_pseudolocalization_enabled")
	public static function get_pseudolocalization_enabled():Bool;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_pseudolocalization_enabled")
	public static function set_pseudolocalization_enabled(enabled:Bool):Void;
	/**
		Reparses the pseudolocalization options and reloads the translation for the main translation domain.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("reload_pseudolocalization")
	public static function reload_pseudolocalization():Void;
	/**
		Returns the pseudolocalized string based on the [param message] passed in.
		[b]Note:[/b] This method always uses the main translation domain.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1965194235)
	@:hash_compatibility(null)
	@:nativeName("pseudolocalize")
	public static function pseudolocalize(message:godot.StringName):godot.StringName;
}