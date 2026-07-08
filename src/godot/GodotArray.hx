/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	An array data structure that can contain a sequence of elements of any [Variant] type by default. Values can optionally be constrained to a specific type by creating a [i]typed array[/i]. Elements are accessed by a numerical index starting at [code]0[/code]. Negative indices are used to count from the back ([code]-1[/code] is the last element, [code]-2[/code] is the second to last, etc.).
	[codeblocks]
	[gdscript]
	var array = ["First", 2, 3, "Last"]
	print(array[0])  # Prints "First"
	print(array[2])  # Prints 3
	print(array[-1]) # Prints "Last"
	
	array[1] = "Second"
	print(array[1])  # Prints "Second"
	print(array[-3]) # Prints "Second"
	
	# This typed array can only contain integers.
	# Attempting to add any other type will result in an error.
	var typed_array: Array[int] = [1, 2, 3]
	[/gdscript]
	[csharp]
	Godot.Collections.Array array = ["First", 2, 3, "Last"];
	GD.Print(array[0]); // Prints "First"
	GD.Print(array[2]); // Prints 3
	GD.Print(array[^1]); // Prints "Last"
	
	array[1] = "Second";
	GD.Print(array[1]); // Prints "Second"
	GD.Print(array[^3]); // Prints "Second"
	
	// This typed array can only contain integers.
	// Attempting to add any other type will result in an error.
	Godot.Collections.Array<int> typedArray = [1, 2, 3];
	[/csharp]
	[/codeblocks]
	[b]Note:[/b] Arrays are always passed by [b]reference[/b]. To get a copy of an array that can be modified independently of the original array, use [method duplicate].
	[b]Note:[/b] Erasing elements while iterating over arrays is [b]not[/b] supported and will result in unpredictable behavior.
	[b]Note:[/b] In a boolean context, an array will evaluate to [code]false[/code] if it's empty ([code][][/code]). Otherwise, an array will always evaluate to [code]true[/code].
	[b]Differences between packed arrays, typed arrays, and untyped arrays:[/b] Packed arrays are generally faster to iterate on and modify compared to a typed array of the same type (e.g. [PackedInt64Array] versus [code]Array[int][/code]). Also, packed arrays consume less memory. As a downside, packed arrays are less flexible as they don't offer as many convenience methods such as [method Array.map]. Typed arrays are in turn faster to iterate on and modify than untyped arrays.
**/
@:forward @:forward.new @:forwardStatics @:copyType extern abstract GodotArray(godot.GodotArray_Fields) {
	@:arrayAccess
	public inline function arrayAccessGet(key:Int):Dynamic {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("({0}[{1}])", this, key);
	}
	@:arrayAccess
	public inline function arrayAccessSet(key:Int, value:Dynamic):Dynamic {
		untyped #if gdscript __gdscript__ #else __cpp__ #end("{0}[{1}] = {2}", this, key, value);
		return value;
	}
	@:op(A == B)
	public static inline function eq(self:godot.GodotArray, other:Dynamic):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) == ({1}))", self, other);
	}
	@:op(A != B)
	public static inline function notEq(self:godot.GodotArray, other:Dynamic):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) != ({1}))", self, other);
	}
	@:op(!A)
	public static inline function not(self:godot.GodotArray):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(!{0})", self);
	}
	@:op(A in B)
	public static inline function inOp(self:godot.GodotArray, other:godot.Dictionary):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) in ({1}))", self, other);
	}
	/**
		Compares the left operand [Array] against the [param right] [Array]. Returns [code]true[/code] if the sizes and contents of the arrays are equal, [code]false[/code] otherwise.
	**/
	@:op(A == B)
	public static inline function eq2(self:godot.GodotArray, other:GodotArray):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) == ({1}))", self, other);
	}
	/**
		Returns [code]true[/code] if the array's size or its elements are different than [param right]'s.
	**/
	@:op(A != B)
	public static inline function notEq2(self:godot.GodotArray, other:GodotArray):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) != ({1}))", self, other);
	}
	/**
		Compares the elements of both arrays in order, starting from index [code]0[/code] and ending on the last index in common between both arrays. For each pair of elements, returns [code]true[/code] if this array's element is less than [param right]'s, [code]false[/code] if this element is greater. Otherwise, continues to the next pair.
		If all searched elements are equal, returns [code]true[/code] if this array's size is less than [param right]'s, otherwise returns [code]false[/code].
	**/
	@:op(A < B)
	public static inline function lt(self:godot.GodotArray, other:GodotArray):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) < ({1}))", self, other);
	}
	/**
		Compares the elements of both arrays in order, starting from index [code]0[/code] and ending on the last index in common between both arrays. For each pair of elements, returns [code]true[/code] if this array's element is less than [param right]'s, [code]false[/code] if this element is greater. Otherwise, continues to the next pair.
		If all searched elements are equal, returns [code]true[/code] if this array's size is less or equal to [param right]'s, otherwise returns [code]false[/code].
	**/
	@:op(A <= B)
	public static inline function lte(self:godot.GodotArray, other:GodotArray):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) <= ({1}))", self, other);
	}
	/**
		Compares the elements of both arrays in order, starting from index [code]0[/code] and ending on the last index in common between both arrays. For each pair of elements, returns [code]true[/code] if this array's element is greater than [param right]'s, [code]false[/code] if this element is less. Otherwise, continues to the next pair.
		If all searched elements are equal, returns [code]true[/code] if this array's size is greater than [param right]'s, otherwise returns [code]false[/code].
	**/
	@:op(A > B)
	public static inline function gt(self:godot.GodotArray, other:GodotArray):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) > ({1}))", self, other);
	}
	/**
		Compares the elements of both arrays in order, starting from index [code]0[/code] and ending on the last index in common between both arrays. For each pair of elements, returns [code]true[/code] if this array's element is greater than [param right]'s, [code]false[/code] if this element is less. Otherwise, continues to the next pair.
		If all searched elements are equal, returns [code]true[/code] if this array's size is greater or equal to [param right]'s, otherwise returns [code]false[/code].
	**/
	@:op(A >= B)
	public static inline function gte(self:godot.GodotArray, other:GodotArray):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) >= ({1}))", self, other);
	}
	/**
		Appends the [param right] array to the left operand, creating a new [Array]. This is also known as an array concatenation.
		[codeblocks]
		[gdscript]
		var array1 = ["One", 2]
		var array2 = [3, "Four"]
		print(array1 + array2) # Prints ["One", 2, 3, "Four"]
		[/gdscript]
		[csharp]
		// Note that concatenation is not possible with C#'s native Array type.
		Godot.Collections.Array array1 = ["One", 2];
		Godot.Collections.Array array2 = [3, "Four"];
		GD.Print(array1 + array2); // Prints ["One", 2, 3, "Four"]
		[/csharp]
		[/codeblocks]
		[b]Note:[/b] For existing arrays, [method append_array] is much more efficient than concatenation and assignment with the [code]+=[/code] operator.
	**/
	@:op(A + B)
	public static inline function add(self:godot.GodotArray, other:GodotArray):GodotArray {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) + ({1}))", self, other);
	}
	@:op(A in B)
	public static inline function inOp2(self:godot.GodotArray, other:GodotArray):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) in ({1}))", self, other);
	}
}