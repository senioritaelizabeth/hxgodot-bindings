/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The [JSON] class enables all data types to be converted to and from a JSON string. This is useful for serializing data, e.g. to save to a file or send over the network.
	[method stringify] is used to convert any data type into a JSON string.
	[method parse] is used to convert any existing JSON data into a [Variant] that can be used within Godot. If successfully parsed, use [member data] to retrieve the [Variant], and use [method @GlobalScope.typeof] to check if the Variant's type is what you expect. JSON Objects are converted into a [Dictionary], but JSON data can be used to store [Array]s, numbers, [String]s and even just a boolean.
	[codeblock]
	var data_to_send = ["a", "b", "c"]
	var json_string = JSON.stringify(data_to_send)
	# Save data
	# ...
	# Retrieve data
	var json = JSON.new()
	var error = json.parse(json_string)
	if error == OK:
		var data_received = json.data
		if typeof(data_received) == TYPE_ARRAY:
			print(data_received) # Prints the array.
		else:
			print("Unexpected data")
	else:
		print("JSON Parse Error: ", json.get_error_message(), " in ", json_string, " at line ", json.get_error_line())
	[/codeblock]
	Alternatively, you can parse strings using the static [method parse_string] method, but it doesn't handle errors.
	[codeblock]
	var data = JSON.parse_string(json_string) # Returns null if parsing failed.
	[/codeblock]
	[b]Note:[/b] Both parse methods do not fully comply with the JSON specification:
	- Trailing commas in arrays or objects are ignored, instead of causing a parser error.
	- New line and tab characters are accepted in string literals, and are treated like their corresponding escape sequences [code]\n[/code] and [code]\t[/code].
	- Numbers are parsed using [method String.to_float] which is generally more lax than the JSON specification.
	- Certain errors, such as invalid Unicode sequences, do not cause a parser error. Instead, the string is cleaned up and an error is logged to the console.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class JSON extends godot.Resource {
	public function new();
#if use_properties
	/**
		Contains the parsed JSON data in [Variant] form.
	**/
	@:index(null)
	@:getter("get_data")
	@:setter("set_data")
	public var data(get, set) : Dynamic;
#else

	/**
		Contains the parsed JSON data in [Variant] form.
	**/
	@:index(null)
	@:getter("get_data")
	@:setter("set_data")
	public var data : Dynamic;
#end
	/**
		Converts a [Variant] var to JSON text and returns the result. Useful for serializing data to store or send over the network.
		[b]Note:[/b] The JSON specification does not define integer or float types, but only a [i]number[/i] type. Therefore, converting a Variant to JSON text will convert all numerical values to [float] types.
		[b]Note:[/b] If [param full_precision] is [code]true[/code], when stringifying floats, the unreliable digits are stringified in addition to the reliable digits to guarantee exact decoding.
		The [param indent] parameter controls if and how something is indented; its contents will be used where there should be an indent in the output. Even spaces like [code]"   "[/code] will work. [code]\t[/code] and [code]\n[/code] can also be used for a tab indent, or to make a newline for each indent respectively.
		[b]Warning:[/b] Non-finite numbers are not supported in JSON. Any occurrences of [constant @GDScript.INF] will be replaced with [code]1e99999[/code], and negative [constant @GDScript.INF] will be replaced with [code]-1e99999[/code], but they will be interpreted correctly as infinity by most JSON parsers. [constant @GDScript.NAN] will be replaced with [code]null[/code], and it will not be interpreted as NaN in JSON parsers. If you expect non-finite numbers, consider passing your data through [method from_native] first.
		[b]Example output:[/b]
		[codeblock]
		## JSON.stringify(my_dictionary)
		{"name":"my_dictionary","version":"1.0.0","entities":[{"name":"entity_0","value":"value_0"},{"name":"entity_1","value":"value_1"}]}
		
		## JSON.stringify(my_dictionary, "\t")
		{
			"name": "my_dictionary",
			"version": "1.0.0",
			"entities": [
				{
					"name": "entity_0",
					"value": "value_0"
				},
				{
					"name": "entity_1",
					"value": "value_1"
				}
			]
		}
		
		## JSON.stringify(my_dictionary, "...")
		{
		..."name": "my_dictionary",
		..."version": "1.0.0",
		..."entities": [
		......{
		........."name": "entity_0",
		........."value": "value_0"
		......},
		......{
		........."name": "entity_1",
		........."value": "value_1"
		......}
		...]
		}
		[/codeblock]
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(462733549)
	@:hash_compatibility([2656701787.])
	@:nativeName("stringify")
	@:argMeta(1, ":default_value"("\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("\"\"")) #end
	@:argMeta(2, ":default_value"("true"))
	#if gdscript @:argMeta(2, ":noNullPad"("true")) #end
	@:argMeta(3, ":default_value"("false"))
	#if gdscript @:argMeta(3, ":noNullPad"("false")) #end
	public static function stringify(data:Dynamic, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end indent:String = "\"\"", @:default_value("true") #if gdscript @:noNullPad("true") #end sort_keys:Bool = true, @:default_value("false") #if gdscript @:noNullPad("false") #end full_precision:Bool = false):String;
	/**
		Attempts to parse the [param json_string] provided and returns the parsed data. Returns [code]null[/code] if parse failed.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(309047738)
	@:hash_compatibility(null)
	@:nativeName("parse_string")
	public static function parse_string(json_string:String):Dynamic;
	/**
		Attempts to parse the [param json_text] provided.
		Returns an [enum Error]. If the parse was successful, it returns [constant OK] and the result can be retrieved using [member data]. If unsuccessful, use [method get_error_line] and [method get_error_message] to identify the source of the failure.
		Non-static variant of [method parse_string], if you want custom error handling.
		The optional [param keep_text] argument instructs the parser to keep a copy of the original text. This text can be obtained later by using the [method get_parsed_text] function and is used when saving the resource (instead of generating new text from [member data]).
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(885841341)
	@:hash_compatibility(null)
	@:nativeName("parse")
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	public function parse(json_text:String, @:default_value("false") #if gdscript @:noNullPad("false") #end keep_text:Bool = false):godot.Error;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1214101251)
	@:hash_compatibility(null)
	@:nativeName("get_data")
	public function get_data():Dynamic;
#if use_properties
	public extern inline function set_data(v: Dynamic): Dynamic {
		set_data_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1114965689)
	@:hash_compatibility(null)
	@:nativeName("set_data")
	@:native("set_data")
	public function set_data_impl(data:Dynamic):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1114965689)
	@:hash_compatibility(null)
	@:nativeName("set_data")
	public function set_data(data:Dynamic):Void;

#end
	/**
		Return the text parsed by [method parse] (requires passing [code]keep_text[/code] to [method parse]).
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_parsed_text")
	public function get_parsed_text():String;
	/**
		Returns [code]0[/code] if the last call to [method parse] was successful, or the line number where the parse failed.
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_error_line")
	public function get_error_line():Int;
	/**
		Returns an empty string if the last call to [method parse] was successful, or the error message if it failed.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_error_message")
	public function get_error_message():String;
	/**
		Converts a native engine type to a JSON-compliant value.
		By default, objects are ignored for security reasons, unless [param full_objects] is [code]true[/code].
		You can convert a native value to a JSON string like this:
		[codeblock]
		func encode_data(value, full_objects = false):
			return JSON.stringify(JSON.from_native(value, full_objects))
		[/codeblock]
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2963479484.)
	@:hash_compatibility(null)
	@:nativeName("from_native")
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	public static function from_native(variant:Dynamic, @:default_value("false") #if gdscript @:noNullPad("false") #end full_objects:Bool = false):Dynamic;
	/**
		Converts a JSON-compliant value that was created with [method from_native] back to native engine types.
		By default, objects are ignored for security reasons, unless [param allow_objects] is [code]true[/code].
		You can convert a JSON string back to a native value like this:
		[codeblock]
		func decode_data(string, allow_objects = false):
			return JSON.to_native(JSON.parse_string(string), allow_objects)
		[/codeblock]
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2963479484.)
	@:hash_compatibility(null)
	@:nativeName("to_native")
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	public static function to_native(json:Dynamic, @:default_value("false") #if gdscript @:noNullPad("false") #end allow_objects:Bool = false):Dynamic;
}