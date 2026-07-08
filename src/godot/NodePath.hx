/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The [NodePath] built-in [Variant] type represents a path to a node or property in a hierarchy of nodes. It is designed to be efficiently passed into many built-in methods (such as [method Node.get_node], [method Object.set_indexed], [method Tween.tween_property], etc.) without a hard dependence on the node or property they point to.
	A node path is represented as a [String] composed of slash-separated ([code]/[/code]) node names and colon-separated ([code]:[/code]) property names (also called "subnames"). Similar to a filesystem path, [code]".."[/code] and [code]"."[/code] are special node names. They refer to the parent node and the current node, respectively.
	The following examples are paths relative to the current node:
	[codeblock]
	^"A"     # Points to the direct child A.
	^"A/B"   # Points to A's child B.
	^"."     # Points to the current node.
	^".."    # Points to the parent node.
	^"../C"  # Points to the sibling node C.
	^"../.." # Points to the grandparent node.
	[/codeblock]
	A leading slash means the path is absolute, and begins from the [SceneTree]:
	[codeblock]
	^"/root"            # Points to the SceneTree's root Window.
	^"/root/Title"      # May point to the main scene's root node named "Title".
	^"/root/Global"     # May point to an autoloaded node or scene named "Global".
	[/codeblock]
	Despite their name, node paths may also point to a property:
	[codeblock]
	^":position"           # Points to this object's position.
	^":position:x"         # Points to this object's position in the x axis.
	^"Camera3D:rotation:y" # Points to the child Camera3D and its y rotation.
	^"/root:size:x"        # Points to the root Window and its width.
	[/codeblock]
	In some situations, it's possible to omit the leading [code]:[/code] when pointing to an object's property. As an example, this is the case with [method Object.set_indexed] and [method Tween.tween_property], as those methods call [method NodePath.get_as_property_path] under the hood. However, it's generally recommended to keep the [code]:[/code] prefix.
	Node paths cannot check whether they are valid and may point to nodes or properties that do not exist. Their meaning depends entirely on the context in which they're used.
	You usually do not have to worry about the [NodePath] type, as strings are automatically converted to the type when necessary. There are still times when defining node paths is useful. For example, exported [NodePath] properties allow you to easily select any node within the currently edited scene. They are also automatically updated when moving, renaming or deleting nodes in the scene tree editor. See also [annotation @GDScript.@export_node_path].
	See also [StringName], which is a similar type designed for optimized strings.
	[b]Note:[/b] In a boolean context, a [NodePath] will evaluate to [code]false[/code] if it is empty ([code]NodePath("")[/code]). Otherwise, a [NodePath] will always evaluate to [code]true[/code].
**/
@:forward @:forward.new @:forwardStatics @:copyType extern abstract NodePath(godot.NodePath_Fields) {
	@:op(A == B)
	public static inline function eq(self:godot.NodePath, other:Dynamic):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) == ({1}))", self, other);
	}
	@:op(A != B)
	public static inline function notEq(self:godot.NodePath, other:Dynamic):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) != ({1}))", self, other);
	}
	@:op(!A)
	public static inline function not(self:godot.NodePath):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(!{0})", self);
	}
	/**
		Returns [code]true[/code] if two node paths are equal, that is, they are composed of the same node names and subnames in the same order.
	**/
	@:op(A == B)
	public static inline function eq2(self:godot.NodePath, other:godot.NodePath):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) == ({1}))", self, other);
	}
	/**
		Returns [code]true[/code] if two node paths are not equal.
	**/
	@:op(A != B)
	public static inline function notEq2(self:godot.NodePath, other:godot.NodePath):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) != ({1}))", self, other);
	}
	@:op(A in B)
	public static inline function inOp(self:godot.NodePath, other:godot.Dictionary):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) in ({1}))", self, other);
	}
	@:op(A in B)
	public static inline function inOp2(self:godot.NodePath, other:GodotArray):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) in ({1}))", self, other);
	}
	@:from
	public static inline extern function fromString(s:String):godot.NodePath return new godot.NodePath(s);
}