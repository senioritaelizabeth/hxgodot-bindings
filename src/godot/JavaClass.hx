/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Represents a class from the Java Native Interface. It is returned from [method JavaClassWrapper.wrap].
	[b]Note:[/b] This class only works on Android. On any other platform, this class does nothing.
	[b]Note:[/b] This class is not to be confused with [JavaScriptObject].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class JavaClass extends godot.RefCounted {
	public function new();
	/**
		Returns the Java class name.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_java_class_name")
	public function get_java_class_name():String;
	/**
		Returns the object's Java methods and their signatures as an [Array] of dictionaries, in the same format as [method Object.get_method_list].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_java_method_list")
	public function get_java_method_list():Array<godot.Dictionary>;
	/**
		Returns a [JavaClass] representing the Java parent class of this class.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(541536347)
	@:hash_compatibility(null)
	@:nativeName("get_java_parent_class")
	public function get_java_parent_class():godot.JavaClass;
	/**
		Returns [code]true[/code] if the given [param method] name exists in the object's Java methods.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("has_java_method")
	public function has_java_method(method:godot.StringName):Bool;
}