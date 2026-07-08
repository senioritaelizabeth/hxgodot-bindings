/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Represents an object from the Java Native Interface. It can be returned from Java methods called on [JavaClass] or other [JavaObject]s. See [JavaClassWrapper] for an example.
	[b]Note:[/b] This class only works on Android. On any other platform, this class does nothing.
	[b]Note:[/b] This class is not to be confused with [JavaScriptObject].
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class JavaObject extends godot.RefCounted {
	public function new();
	/**
		Returns the [JavaClass] that this object is an instance of.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(541536347)
	@:hash_compatibility(null)
	@:nativeName("get_java_class")
	public function get_java_class():godot.JavaClass;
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