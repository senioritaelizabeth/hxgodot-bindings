/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:generated_godot_api @:bindings_api_type("builtin_classes") @:indexing_return_type(null) @:is_keyed(false) @:has_destructor(true) @:copyType @:noCompletion @:avoid_temporaries @:nativeName("NodePath") extern class NodePath_Fields {
	/**
		Constructs an empty [NodePath].
	**/
	@:overload(function(from:godot.NodePath):Void { })
	@:overload(function(from:String):Void { })
	public function new();
	/**
		Returns [code]true[/code] if the node path is absolute. Unlike a relative path, an absolute path is represented by a leading slash character ([code]/[/code]) and always begins from the [SceneTree]. It can be used to reliably access nodes from the root node (e.g. [code]"/root/Global"[/code] if an autoload named "Global" exists).
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3918633141.)
	@:nativeName("is_absolute")
	public function is_absolute():Bool;
	/**
		Returns the number of node names in the path. Property subnames are not included.
		For example, [code]"../RigidBody2D/Sprite2D:texture"[/code] contains 3 node names.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3173160232.)
	@:nativeName("get_name_count")
	public function get_name_count():Int;
	/**
		Returns the node name indicated by [param idx], starting from 0. If [param idx] is out of bounds, an error is generated. See also [method get_subname_count] and [method get_name_count].
		[codeblocks]
		[gdscript]
		var sprite_path = NodePath("../RigidBody2D/Sprite2D")
		print(sprite_path.get_name(0)) # Prints ".."
		print(sprite_path.get_name(1)) # Prints "RigidBody2D"
		print(sprite_path.get_name(2)) # Prints "Sprite"
		[/gdscript]
		[csharp]
		var spritePath = new NodePath("../RigidBody2D/Sprite2D");
		GD.Print(spritePath.GetName(0)); // Prints ".."
		GD.Print(spritePath.GetName(1)); // Prints "PathFollow2D"
		GD.Print(spritePath.GetName(2)); // Prints "Sprite"
		[/csharp]
		[/codeblocks]
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(2948586938.)
	@:nativeName("get_name")
	public function get_name(@:default_value(null) idx:Int):godot.StringName;
	/**
		Returns the number of property names ("subnames") in the path. Each subname in the node path is listed after a colon character ([code]:[/code]).
		For example, [code]"Level/RigidBody2D/Sprite2D:texture:resource_name"[/code] contains 2 subnames.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3173160232.)
	@:nativeName("get_subname_count")
	public function get_subname_count():Int;
	/**
		Returns the 32-bit hash value representing the node path's contents.
		[b]Note:[/b] Node paths with equal hash values are [i]not[/i] guaranteed to be the same, as a result of hash collisions. Node paths with different hash values are guaranteed to be different.
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3173160232.)
	@:nativeName("hash")
	public function hash():Int;
	/**
		Returns the property name indicated by [param idx], starting from 0. If [param idx] is out of bounds, an error is generated. See also [method get_subname_count].
		[codeblocks]
		[gdscript]
		var path_to_name = NodePath("Sprite2D:texture:resource_name")
		print(path_to_name.get_subname(0)) # Prints "texture"
		print(path_to_name.get_subname(1)) # Prints "resource_name"
		[/gdscript]
		[csharp]
		var pathToName = new NodePath("Sprite2D:texture:resource_name");
		GD.Print(pathToName.GetSubname(0)); // Prints "texture"
		GD.Print(pathToName.GetSubname(1)); // Prints "resource_name"
		[/csharp]
		[/codeblocks]
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(2948586938.)
	@:nativeName("get_subname")
	public function get_subname(@:default_value(null) idx:Int):godot.StringName;
	/**
		Returns all node names concatenated with a slash character ([code]/[/code]) as a single [StringName].
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1825232092)
	@:nativeName("get_concatenated_names")
	public function get_concatenated_names():godot.StringName;
	/**
		Returns all property subnames concatenated with a colon character ([code]:[/code]) as a single [StringName].
		[codeblocks]
		[gdscript]
		var node_path = ^"Sprite2D:texture:resource_name"
		print(node_path.get_concatenated_subnames()) # Prints "texture:resource_name"
		[/gdscript]
		[csharp]
		var nodePath = new NodePath("Sprite2D:texture:resource_name");
		GD.Print(nodePath.GetConcatenatedSubnames()); // Prints "texture:resource_name"
		[/csharp]
		[/codeblocks]
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1825232092)
	@:nativeName("get_concatenated_subnames")
	public function get_concatenated_subnames():godot.StringName;
	/**
		Returns the slice of the [NodePath], from [param begin] (inclusive) to [param end] (exclusive), as a new [NodePath].
		The absolute value of [param begin] and [param end] will be clamped to the sum of [method get_name_count] and [method get_subname_count], so the default value for [param end] makes it slice to the end of the [NodePath] by default (i.e. [code]path.slice(1)[/code] is a shorthand for [code]path.slice(1, path.get_name_count() + path.get_subname_count())[/code]).
		If either [param begin] or [param end] are negative, they will be relative to the end of the [NodePath] (i.e. [code]path.slice(0, -2)[/code] is a shorthand for [code]path.slice(0, path.get_name_count() + path.get_subname_count() - 2)[/code]).
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(421628484)
	@:nativeName("slice")
	public function slice(@:default_value(null) begin:Int, @:default_value("2147483647") ?end:Int):godot.NodePath;
	/**
		Returns a copy of this node path with a colon character ([code]:[/code]) prefixed, transforming it to a pure property path with no node names (relative to the current node).
		[codeblocks]
		[gdscript]
		# node_path points to the "x" property of the child node named "position".
		var node_path = ^"position:x"
		
		# property_path points to the "position" in the "x" axis of this node.
		var property_path = node_path.get_as_property_path()
		print(property_path) # Prints ":position:x"
		[/gdscript]
		[csharp]
		// nodePath points to the "x" property of the child node named "position".
		var nodePath = new NodePath("position:x");
		
		// propertyPath points to the "position" in the "x" axis of this node.
		NodePath propertyPath = nodePath.GetAsPropertyPath();
		GD.Print(propertyPath); // Prints ":position:x"
		[/csharp]
		[/codeblocks]
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(1598598043)
	@:nativeName("get_as_property_path")
	public function get_as_property_path():godot.NodePath;
	/**
		Returns [code]true[/code] if the node path has been constructed from an empty [String] ([code]""[/code]).
	**/
	@:is_vararg(false)
	@:is_const(true)
	@:is_static(false)
	@:hash(3918633141.)
	@:nativeName("is_empty")
	public function is_empty():Bool;
}