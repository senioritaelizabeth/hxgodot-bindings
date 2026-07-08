/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:generated_godot_api @:bindings_api_type("builtin_classes") @:indexing_return_type("Variant") @:is_keyed(true) @:has_destructor(true) @:copyType @:noCompletion @:avoid_temporaries @:nativeName("Dictionary") extern class Dictionary_Fields {
	/**
		Constructs an empty [Dictionary].
	**/
	@:overload(function(from:godot.Dictionary):Void { })
	@:overload(function(base:godot.Dictionary, key_type:Int, key_class_name:godot.StringName, key_script:Dynamic, value_type:Int, value_class_name:godot.StringName, value_script:Dynamic):Void { })
	public function new();
	/**
		Returns the number of entries in the dictionary. Empty dictionaries ([code]{ }[/code]) always return [code]0[/code]. See also [method is_empty].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3173160232.)
	@:nativeName("size")
	public function size():Int;
	/**
		Returns [code]true[/code] if the dictionary is empty (its size is [code]0[/code]). See also [method size].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3918633141.)
	@:nativeName("is_empty")
	public function is_empty():Bool;
	/**
		Clears the dictionary, removing all entries from it.
	**/
	@:is_vararg(false)
	@:is_const(false)
	@:is_static(false)
	@:hash(3218959716.)
	@:nativeName("clear")
	public function clear():Void;
	/**
		Assigns elements of another [param dictionary] into the dictionary. Resizes the dictionary to match [param dictionary]. Performs type conversions if the dictionary is typed.
	**/
	@:is_vararg(false)
	@:is_const(false)
	@:is_static(false)
	@:hash(3642266950.)
	@:nativeName("assign")
	public function assign(@:default_value(null) dictionary:godot.Dictionary):Void;
	/**
		Sorts the dictionary in ascending order, by key. The final order is dependent on the "less than" ([code]<[/code]) comparison between keys.
		[codeblocks]
		[gdscript]
		var numbers = { "c": 2, "a": 0, "b": 1 }
		numbers.sort()
		print(numbers) # Prints { "a": 0, "b": 1, "c": 2 }
		[/gdscript]
		[/codeblocks]
		This method ensures that the dictionary's entries are ordered consistently when [method keys] or [method values] are called, or when the dictionary needs to be converted to a string through [method @GlobalScope.str] or [method JSON.stringify].
	**/
	@:is_vararg(false)
	@:is_const(false)
	@:is_static(false)
	@:hash(3218959716.)
	@:nativeName("sort")
	public function sort():Void;
	/**
		Adds entries from [param dictionary] to this dictionary. By default, duplicate keys are not copied over, unless [param overwrite] is [code]true[/code].
		[codeblocks]
		[gdscript]
		var dict = { "item": "sword", "quantity": 2 }
		var other_dict = { "quantity": 15, "color": "silver" }
		
		# Overwriting of existing keys is disabled by default.
		dict.merge(other_dict)
		print(dict)  # { "item": "sword", "quantity": 2, "color": "silver" }
		
		# With overwriting of existing keys enabled.
		dict.merge(other_dict, true)
		print(dict)  # { "item": "sword", "quantity": 15, "color": "silver" }
		[/gdscript]
		[csharp]
		var dict = new Godot.Collections.Dictionary
		{
			["item"] = "sword",
			["quantity"] = 2,
		};
		
		var otherDict = new Godot.Collections.Dictionary
		{
			["quantity"] = 15,
			["color"] = "silver",
		};
		
		// Overwriting of existing keys is disabled by default.
		dict.Merge(otherDict);
		GD.Print(dict); // { "item": "sword", "quantity": 2, "color": "silver" }
		
		// With overwriting of existing keys enabled.
		dict.Merge(otherDict, true);
		GD.Print(dict); // { "item": "sword", "quantity": 15, "color": "silver" }
		[/csharp]
		[/codeblocks]
		[b]Note:[/b] [method merge] is [i]not[/i] recursive. Nested dictionaries are considered as keys that can be overwritten or not depending on the value of [param overwrite], but they will never be merged together.
	**/
	@:is_vararg(false)
	@:is_const(false)
	@:is_static(false)
	@:hash(2079548978)
	@:nativeName("merge")
	public function merge(@:default_value(null) dictionary:godot.Dictionary, @:default_value("false") ?overwrite:Bool):Void;
	/**
		Returns a copy of this dictionary merged with the other [param dictionary]. By default, duplicate keys are not copied over, unless [param overwrite] is [code]true[/code]. See also [method merge].
		This method is useful for quickly making dictionaries with default values:
		[codeblock]
		var base = { "fruit": "apple", "vegetable": "potato" }
		var extra = { "fruit": "orange", "dressing": "vinegar" }
		# Prints { "fruit": "orange", "vegetable": "potato", "dressing": "vinegar" }
		print(extra.merged(base))
		# Prints { "fruit": "apple", "vegetable": "potato", "dressing": "vinegar" }
		print(extra.merged(base, true))
		[/codeblock]
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(2271165639.)
	@:nativeName("merged")
	public function merged(@:default_value(null) dictionary:godot.Dictionary, @:default_value("false") ?overwrite:Bool):godot.Dictionary;
	/**
		Returns [code]true[/code] if the dictionary contains an entry with the given [param key].
		[codeblocks]
		[gdscript]
		var my_dict = {
			"Godot" : 4,
			210 : null,
		}
		
		print(my_dict.has("Godot")) # Prints true
		print(my_dict.has(210))     # Prints true
		print(my_dict.has(4))       # Prints false
		[/gdscript]
		[csharp]
		var myDict = new Godot.Collections.Dictionary
		{
			{ "Godot", 4 },
			{ 210, default },
		};
		
		GD.Print(myDict.ContainsKey("Godot")); // Prints True
		GD.Print(myDict.ContainsKey(210));     // Prints True
		GD.Print(myDict.ContainsKey(4));       // Prints False
		[/csharp]
		[/codeblocks]
		In GDScript, this is equivalent to the [code]in[/code] operator:
		[codeblock]
		if "Godot" in { "Godot": 4 }:
			print("The key is here!") # Will be printed.
		[/codeblock]
		[b]Note:[/b] This method returns [code]true[/code] as long as the [param key] exists, even if its corresponding value is [code]null[/code].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3680194679.)
	@:nativeName("has")
	public function has(@:default_value(null) key:Dynamic):Bool;
	/**
		Returns [code]true[/code] if the dictionary contains all keys in the given [param keys] array.
		[codeblock]
		var data = { "width": 10, "height": 20 }
		data.has_all(["height", "width"]) # Returns true
		[/codeblock]
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(2988181878.)
	@:nativeName("has_all")
	public function has_all(@:default_value(null) keys:GodotArray):Bool;
	/**
		Finds and returns the first key whose associated value is equal to [param value], or [code]null[/code] if it is not found.
		[b]Note:[/b] [code]null[/code] is also a valid key. If inside the dictionary, [method find_key] may give misleading results.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1988825835)
	@:nativeName("find_key")
	public function find_key(@:default_value(null) value:Dynamic):Dynamic;
	/**
		Removes the dictionary entry by key, if it exists. Returns [code]true[/code] if the given [param key] existed in the dictionary, otherwise [code]false[/code].
		[b]Note:[/b] Do not erase entries while iterating over the dictionary. You can iterate over the [method keys] array instead.
	**/
	@:is_vararg(false)
	@:is_const(false)
	@:is_static(false)
	@:hash(1776646889)
	@:nativeName("erase")
	public function erase(@:default_value(null) key:Dynamic):Bool;
	/**
		Returns a hashed 32-bit integer value representing the dictionary contents.
		[codeblocks]
		[gdscript]
		var dict1 = { "A": 10, "B": 2 }
		var dict2 = { "A": 10, "B": 2 }
		
		print(dict1.hash() == dict2.hash()) # Prints true
		[/gdscript]
		[csharp]
		var dict1 = new Godot.Collections.Dictionary { { "A", 10 }, { "B", 2 } };
		var dict2 = new Godot.Collections.Dictionary { { "A", 10 }, { "B", 2 } };
		
		// Godot.Collections.Dictionary has no Hash() method. Use GD.Hash() instead.
		GD.Print(GD.Hash(dict1) == GD.Hash(dict2)); // Prints True
		[/csharp]
		[/codeblocks]
		[b]Note:[/b] Dictionaries with the same entries but in a different order will not have the same hash.
		[b]Note:[/b] Dictionaries with equal hash values are [i]not[/i] guaranteed to be the same, because of hash collisions. On the contrary, dictionaries with different hash values are guaranteed to be different.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3173160232.)
	@:nativeName("hash")
	public function hash():Int;
	/**
		Returns the list of keys in the dictionary.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(4144163970.)
	@:nativeName("keys")
	public function keys():GodotArray;
	/**
		Returns the list of values in this dictionary.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(4144163970.)
	@:nativeName("values")
	public function values():GodotArray;
	/**
		Returns a new copy of the dictionary.
		By default, a [b]shallow[/b] copy is returned: all nested [Array], [Dictionary], and [Resource] keys and values are shared with the original dictionary. Modifying any of those in one dictionary will also affect them in the other.
		If [param deep] is [code]true[/code], a [b]deep[/b] copy is returned: all nested arrays and dictionaries are also duplicated (recursively). Any [Resource] is still shared with the original dictionary, though.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(830099069)
	@:nativeName("duplicate")
	public function duplicate(@:default_value("false") ?deep:Bool):godot.Dictionary;
	/**
		Duplicates this dictionary, deeply, like [method duplicate] when passing [code]true[/code], with extra control over how subresources are handled.
		[param deep_subresources_mode] must be one of the values from [enum Resource.DeepDuplicateMode]. By default, only internal resources will be duplicated (recursively).
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(2160600714.)
	@:nativeName("duplicate_deep")
	public function duplicate_deep(@:default_value("1") ?deep_subresources_mode:Int):godot.Dictionary;
	/**
		Returns the corresponding value for the given [param key] in the dictionary. If the [param key] does not exist, returns [param default], or [code]null[/code] if the parameter is omitted.
		[b]Note:[/b] If the [param default] argument is computationally expensive or has unwanted side effects, consider using the [method has] method instead:
		[codeblock]
		# Always calls `expensive_function()`.
		dict.get("key", expensive_function())
		# Calls `expensive_function()` only if the key does not exist.
		dict.get("key") if dict.has("key") else expensive_function()
		[/codeblock]
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(2205440559.)
	@:nativeName("get")
	public function get(@:default_value(null) key:Dynamic, @:default_value("null") ?_default:Dynamic):Dynamic;
	/**
		Gets a value and ensures the key is set. If the [param key] exists in the dictionary, this behaves like [method get]. Otherwise, the [param default] value is inserted into the dictionary and returned.
	**/
	@:is_vararg(false)
	@:is_const(false)
	@:is_static(false)
	@:hash(1052551076)
	@:nativeName("get_or_add")
	public function get_or_add(@:default_value(null) key:Dynamic, @:default_value("null") ?_default:Dynamic):Dynamic;
	/**
		Sets the value of the element at the given [param key] to the given [param value]. Returns [code]true[/code] if the value is set successfully. Fails and returns [code]false[/code] if the dictionary is read-only, or if [param key] and [param value] don't match the dictionary's types. This is the same as using the [code][][/code] operator ([code]dict[key] = value[/code]).
	**/
	@:is_vararg(false)
	@:is_const(false)
	@:is_static(false)
	@:hash(2175348267.)
	@:nativeName("set")
	public function set(@:default_value(null) key:Dynamic, @:default_value(null) value:Dynamic):Bool;
	/**
		Returns [code]true[/code] if the dictionary is typed. Typed dictionaries can only store keys/values of their associated type and provide type safety for the [code][][/code] operator. Methods of typed dictionary still return [Variant].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3918633141.)
	@:nativeName("is_typed")
	public function is_typed():Bool;
	/**
		Returns [code]true[/code] if the dictionary's keys are typed.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3918633141.)
	@:nativeName("is_typed_key")
	public function is_typed_key():Bool;
	/**
		Returns [code]true[/code] if the dictionary's values are typed.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3918633141.)
	@:nativeName("is_typed_value")
	public function is_typed_value():Bool;
	/**
		Returns [code]true[/code] if the dictionary is typed the same as [param dictionary].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3471775634.)
	@:nativeName("is_same_typed")
	public function is_same_typed(@:default_value(null) dictionary:godot.Dictionary):Bool;
	/**
		Returns [code]true[/code] if the dictionary's keys are typed the same as [param dictionary]'s keys.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3471775634.)
	@:nativeName("is_same_typed_key")
	public function is_same_typed_key(@:default_value(null) dictionary:godot.Dictionary):Bool;
	/**
		Returns [code]true[/code] if the dictionary's values are typed the same as [param dictionary]'s values.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3471775634.)
	@:nativeName("is_same_typed_value")
	public function is_same_typed_value(@:default_value(null) dictionary:godot.Dictionary):Bool;
	/**
		Returns the built-in [Variant] type of the typed dictionary's keys as a [enum Variant.Type] constant. If the keys are not typed, returns [constant TYPE_NIL]. See also [method is_typed_key].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3173160232.)
	@:nativeName("get_typed_key_builtin")
	public function get_typed_key_builtin():Int;
	/**
		Returns the built-in [Variant] type of the typed dictionary's values as a [enum Variant.Type] constant. If the values are not typed, returns [constant TYPE_NIL]. See also [method is_typed_value].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3173160232.)
	@:nativeName("get_typed_value_builtin")
	public function get_typed_value_builtin():Int;
	/**
		Returns the [b]built-in[/b] class name of the typed dictionary's keys, if the built-in [Variant] type is [constant TYPE_OBJECT]. Otherwise, returns an empty [StringName]. See also [method is_typed_key] and [method Object.get_class].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1825232092)
	@:nativeName("get_typed_key_class_name")
	public function get_typed_key_class_name():godot.StringName;
	/**
		Returns the [b]built-in[/b] class name of the typed dictionary's values, if the built-in [Variant] type is [constant TYPE_OBJECT]. Otherwise, returns an empty [StringName]. See also [method is_typed_value] and [method Object.get_class].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1825232092)
	@:nativeName("get_typed_value_class_name")
	public function get_typed_value_class_name():godot.StringName;
	/**
		Returns the [Script] instance associated with this typed dictionary's keys, or [code]null[/code] if it does not exist. See also [method is_typed_key].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1460142086)
	@:nativeName("get_typed_key_script")
	public function get_typed_key_script():Dynamic;
	/**
		Returns the [Script] instance associated with this typed dictionary's values, or [code]null[/code] if it does not exist. See also [method is_typed_value].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1460142086)
	@:nativeName("get_typed_value_script")
	public function get_typed_value_script():Dynamic;
	/**
		Makes the dictionary read-only, i.e. disables modification of the dictionary's contents. Does not apply to nested content, e.g. content of nested dictionaries.
	**/
	@:is_vararg(false)
	@:is_const(false)
	@:is_static(false)
	@:hash(3218959716.)
	@:nativeName("make_read_only")
	public function make_read_only():Void;
	/**
		Returns [code]true[/code] if the dictionary is read-only. See [method make_read_only]. Dictionaries are automatically read-only if declared with [code]const[/code] keyword.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3918633141.)
	@:nativeName("is_read_only")
	public function is_read_only():Bool;
	/**
		Returns [code]true[/code] if the two dictionaries contain the same keys and values, inner [Dictionary] and [Array] keys and values are compared recursively.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1404404751)
	@:nativeName("recursive_equal")
	public function recursive_equal(@:default_value(null) dictionary:godot.Dictionary, @:default_value(null) recursion_count:Int):Bool;
}