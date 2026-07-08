/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Provides access to metadata stored for every available engine class.
	[b]Note:[/b] Script-defined classes with [code]class_name[/code] are not part of [ClassDB], so they will not return reflection data such as a method or property list. However, [GDExtension]-defined classes [i]are[/i] part of [ClassDB], so they will return reflection data.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class ClassDB extends godot.Object {
	/**
		Returns the names of all engine classes available.
		[b]Note:[/b] Script-defined classes with [code]class_name[/code] are not included in this list. Use [method ProjectSettings.get_global_class_list] to get a list of script-defined classes instead.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1139954409)
	@:hash_compatibility(null)
	@:nativeName("get_class_list")
	public static function get_class_list():godot.PackedStringArray;
	/**
		Returns the names of all engine classes that directly or indirectly inherit from [param class].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1761182771)
	@:hash_compatibility(null)
	@:nativeName("get_inheriters_from_class")
	public static function get_inheriters_from_class(_class:godot.StringName):godot.PackedStringArray;
	/**
		Returns the parent class of [param class].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1965194235)
	@:hash_compatibility(null)
	@:nativeName("get_parent_class")
	public static function get_parent_class(_class:godot.StringName):godot.StringName;
	/**
		Returns whether the specified [param class] is available or not.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("class_exists")
	public static function class_exists(_class:godot.StringName):Bool;
	/**
		Returns whether [param inherits] is an ancestor of [param class] or not.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(471820014)
	@:hash_compatibility(null)
	@:nativeName("is_parent_class")
	public static function is_parent_class(_class:godot.StringName, inherits:godot.StringName):Bool;
	/**
		Returns [code]true[/code] if objects can be instantiated from the specified [param class], otherwise returns [code]false[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("can_instantiate")
	public static function can_instantiate(_class:godot.StringName):Bool;
	/**
		Creates an instance of [param class].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2760726917.)
	@:hash_compatibility(null)
	@:nativeName("instantiate")
	public static function instantiate(_class:godot.StringName):Dynamic;
	/**
		Returns the API type of the specified [param class].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2475317043.)
	@:hash_compatibility(null)
	@:nativeName("class_get_api_type")
	public static function class_get_api_type(_class:godot.StringName):godot.ClassDB_APIType;
	/**
		Returns whether [param class] or its ancestry has a signal called [param signal] or not.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(471820014)
	@:hash_compatibility(null)
	@:nativeName("class_has_signal")
	public static function class_has_signal(_class:godot.StringName, signal:godot.StringName):Bool;
	/**
		Returns the [param signal] data of [param class] or its ancestry. The returned value is a [Dictionary] with the following keys: [code]args[/code], [code]default_args[/code], [code]flags[/code], [code]id[/code], [code]name[/code], [code]return: (class_name, hint, hint_string, name, type, usage)[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3061114238.)
	@:hash_compatibility(null)
	@:nativeName("class_get_signal")
	public static function class_get_signal(_class:godot.StringName, signal:godot.StringName):godot.Dictionary;
	/**
		Returns an array with all the signals of [param class] or its ancestry if [param no_inheritance] is [code]false[/code]. Every element of the array is a [Dictionary] as described in [method class_get_signal].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3504980660.)
	@:hash_compatibility(null)
	@:nativeName("class_get_signal_list")
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	public static function class_get_signal_list(_class:godot.StringName, @:default_value("false") #if gdscript @:noNullPad("false") #end no_inheritance:Bool = false):Array<godot.Dictionary>;
	/**
		Returns an array with all the properties of [param class] or its ancestry if [param no_inheritance] is [code]false[/code].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3504980660.)
	@:hash_compatibility(null)
	@:nativeName("class_get_property_list")
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	public static function class_get_property_list(_class:godot.StringName, @:default_value("false") #if gdscript @:noNullPad("false") #end no_inheritance:Bool = false):Array<godot.Dictionary>;
	/**
		Returns the getter method name of [param property] of [param class].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3770832642.)
	@:hash_compatibility(null)
	@:nativeName("class_get_property_getter")
	public static function class_get_property_getter(_class:godot.StringName, property:godot.StringName):godot.StringName;
	/**
		Returns the setter method name of [param property] of [param class].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3770832642.)
	@:hash_compatibility(null)
	@:nativeName("class_get_property_setter")
	public static function class_get_property_setter(_class:godot.StringName, property:godot.StringName):godot.StringName;
	/**
		Returns the value of [param property] of [param object] or its ancestry.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2498641674.)
	@:hash_compatibility(null)
	@:nativeName("class_get_property")
	@:argMeta(0, ":meta"("required"))
	public static function class_get_property(@:meta("required") object:godot.Object, property:godot.StringName):Dynamic;
	/**
		Sets [param property] value of [param object] to [param value].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1690314931)
	@:hash_compatibility(null)
	@:nativeName("class_set_property")
	@:argMeta(0, ":meta"("required"))
	public static function class_set_property(@:meta("required") object:godot.Object, property:godot.StringName, value:Dynamic):godot.Error;
	/**
		Returns the default value of [param property] of [param class] or its ancestor classes.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2718203076.)
	@:hash_compatibility(null)
	@:nativeName("class_get_property_default_value")
	public static function class_get_property_default_value(_class:godot.StringName, property:godot.StringName):Dynamic;
	/**
		Returns whether [param class] (or its ancestry if [param no_inheritance] is [code]false[/code]) has a method called [param method] or not.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3860701026.)
	@:hash_compatibility(null)
	@:nativeName("class_has_method")
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public static function class_has_method(_class:godot.StringName, method:godot.StringName, @:default_value("false") #if gdscript @:noNullPad("false") #end no_inheritance:Bool = false):Bool;
	/**
		Returns the number of arguments of the method [param method] of [param class] or its ancestry if [param no_inheritance] is [code]false[/code].
	**/
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3885694822.)
	@:hash_compatibility(null)
	@:nativeName("class_get_method_argument_count")
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public static function class_get_method_argument_count(_class:godot.StringName, method:godot.StringName, @:default_value("false") #if gdscript @:noNullPad("false") #end no_inheritance:Bool = false):Int;
	/**
		Returns an array with all the methods of [param class] or its ancestry if [param no_inheritance] is [code]false[/code]. Every element of the array is a [Dictionary] with the following keys: [code]args[/code], [code]default_args[/code], [code]flags[/code], [code]id[/code], [code]name[/code], [code]return: (class_name, hint, hint_string, name, type, usage)[/code].
		[b]Note:[/b] In exported release builds the debug info is not available, so the returned dictionaries will contain only method names.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3504980660.)
	@:hash_compatibility(null)
	@:nativeName("class_get_method_list")
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	public static function class_get_method_list(_class:godot.StringName, @:default_value("false") #if gdscript @:noNullPad("false") #end no_inheritance:Bool = false):Array<godot.Dictionary>;
	/**
		Calls a static method on a class.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(true)
	@:is_virtual(false)
	@:hash(3344196419.)
	@:hash_compatibility(null)
	@:nativeName("class_call_static")
	public static function class_call_static(_class:godot.StringName, method:godot.StringName):Dynamic;
	/**
		Returns an array with the names all the integer constants of [param class] or its ancestry.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3031669221.)
	@:hash_compatibility(null)
	@:nativeName("class_get_integer_constant_list")
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	public static function class_get_integer_constant_list(_class:godot.StringName, @:default_value("false") #if gdscript @:noNullPad("false") #end no_inheritance:Bool = false):godot.PackedStringArray;
	/**
		Returns whether [param class] or its ancestry has an integer constant called [param name] or not.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(471820014)
	@:hash_compatibility(null)
	@:nativeName("class_has_integer_constant")
	public static function class_has_integer_constant(_class:godot.StringName, name:godot.StringName):Bool;
	/**
		Returns the value of the integer constant [param name] of [param class] or its ancestry. Always returns 0 when the constant could not be found.
	**/
	@:return_value_meta("int64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2419549490.)
	@:hash_compatibility(null)
	@:nativeName("class_get_integer_constant")
	public static function class_get_integer_constant(_class:godot.StringName, name:godot.StringName):Int;
	/**
		Returns whether [param class] or its ancestry has an enum called [param name] or not.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3860701026.)
	@:hash_compatibility(null)
	@:nativeName("class_has_enum")
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public static function class_has_enum(_class:godot.StringName, name:godot.StringName, @:default_value("false") #if gdscript @:noNullPad("false") #end no_inheritance:Bool = false):Bool;
	/**
		Returns an array with all the enums of [param class] or its ancestry.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3031669221.)
	@:hash_compatibility(null)
	@:nativeName("class_get_enum_list")
	@:argMeta(1, ":default_value"("false"))
	#if gdscript @:argMeta(1, ":noNullPad"("false")) #end
	public static function class_get_enum_list(_class:godot.StringName, @:default_value("false") #if gdscript @:noNullPad("false") #end no_inheritance:Bool = false):godot.PackedStringArray;
	/**
		Returns an array with all the keys in [param enum] of [param class] or its ancestry.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(661528303)
	@:hash_compatibility(null)
	@:nativeName("class_get_enum_constants")
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public static function class_get_enum_constants(_class:godot.StringName, _enum:godot.StringName, @:default_value("false") #if gdscript @:noNullPad("false") #end no_inheritance:Bool = false):godot.PackedStringArray;
	/**
		Returns which enum the integer constant [param name] of [param class] or its ancestry belongs to.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2457504236.)
	@:hash_compatibility(null)
	@:nativeName("class_get_integer_constant_enum")
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public static function class_get_integer_constant_enum(_class:godot.StringName, name:godot.StringName, @:default_value("false") #if gdscript @:noNullPad("false") #end no_inheritance:Bool = false):godot.StringName;
	/**
		Returns whether [param class] (or its ancestor classes if [param no_inheritance] is [code]false[/code]) has an enum called [param enum] that is a bitfield.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3860701026.)
	@:hash_compatibility(null)
	@:nativeName("is_class_enum_bitfield")
	@:argMeta(2, ":default_value"("false"))
	#if gdscript @:argMeta(2, ":noNullPad"("false")) #end
	public static function is_class_enum_bitfield(_class:godot.StringName, _enum:godot.StringName, @:default_value("false") #if gdscript @:noNullPad("false") #end no_inheritance:Bool = false):Bool;
	/**
		Returns whether this [param class] is enabled or not.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("is_class_enabled")
	public static function is_class_enabled(_class:godot.StringName):Bool;
}