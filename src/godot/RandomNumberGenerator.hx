/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	RandomNumberGenerator is a class for generating pseudo-random numbers. It currently uses [url=https://www.pcg-random.org/]PCG32[/url].
	[b]Note:[/b] The underlying algorithm is an implementation detail and should not be depended upon.
	To generate a random float number (within a given range) based on a time-dependent seed:
	[codeblock]
	var rng = RandomNumberGenerator.new()
	func _ready():
		var my_random_number = rng.randf_range(-10.0, 10.0)
	[/codeblock]
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class RandomNumberGenerator extends godot.RefCounted {
	public function new();
#if use_properties
	/**
		Initializes the random number generator state based on the given seed value. A given seed will give a reproducible sequence of pseudo-random numbers.
		[b]Note:[/b] The RNG does not have an avalanche effect, and can output similar random streams given similar seeds. Consider using a hash function to improve your seed quality if they're sourced externally.
		[b]Note:[/b] The default value of this property is pseudo-random, and changes when calling [method randomize]. The [code]0[/code] value documented here is a placeholder, and not the actual default seed.
		[b]Note:[/b] Setting this property produces a side effect of changing the internal [member state], so make sure to initialize the seed [i]before[/i] modifying the [member state]:
		[codeblock]
		var rng = RandomNumberGenerator.new()
		rng.seed = hash("Godot")
		rng.state = 100 # Restore to some previously saved state.
		[/codeblock]
	**/
	@:index(null)
	@:getter("get_seed")
	@:setter("set_seed")
	public var seed(get, set) : Int;
#else

	/**
		Initializes the random number generator state based on the given seed value. A given seed will give a reproducible sequence of pseudo-random numbers.
		[b]Note:[/b] The RNG does not have an avalanche effect, and can output similar random streams given similar seeds. Consider using a hash function to improve your seed quality if they're sourced externally.
		[b]Note:[/b] The default value of this property is pseudo-random, and changes when calling [method randomize]. The [code]0[/code] value documented here is a placeholder, and not the actual default seed.
		[b]Note:[/b] Setting this property produces a side effect of changing the internal [member state], so make sure to initialize the seed [i]before[/i] modifying the [member state]:
		[codeblock]
		var rng = RandomNumberGenerator.new()
		rng.seed = hash("Godot")
		rng.state = 100 # Restore to some previously saved state.
		[/codeblock]
	**/
	@:index(null)
	@:getter("get_seed")
	@:setter("set_seed")
	public var seed : Int;
#end
#if use_properties
	/**
		The current state of the random number generator. Save and restore this property to restore the generator to a previous state:
		[codeblock]
		var rng = RandomNumberGenerator.new()
		print(rng.randf())
		var saved_state = rng.state # Store current state.
		print(rng.randf()) # Advance internal state.
		rng.state = saved_state # Restore the state.
		print(rng.randf()) # Prints the same value as previously.
		[/codeblock]
		[b]Note:[/b] Do not set state to arbitrary values, since the random number generator requires the state to have certain qualities to behave properly. It should only be set to values that came from the state property itself. To initialize the random number generator with arbitrary input, use [member seed] instead.
		[b]Note:[/b] The default value of this property is pseudo-random, and changes when calling [method randomize]. The [code]0[/code] value documented here is a placeholder, and not the actual default state.
	**/
	@:index(null)
	@:getter("get_state")
	@:setter("set_state")
	public var state(get, set) : Int;
#else

	/**
		The current state of the random number generator. Save and restore this property to restore the generator to a previous state:
		[codeblock]
		var rng = RandomNumberGenerator.new()
		print(rng.randf())
		var saved_state = rng.state # Store current state.
		print(rng.randf()) # Advance internal state.
		rng.state = saved_state # Restore the state.
		print(rng.randf()) # Prints the same value as previously.
		[/codeblock]
		[b]Note:[/b] Do not set state to arbitrary values, since the random number generator requires the state to have certain qualities to behave properly. It should only be set to values that came from the state property itself. To initialize the random number generator with arbitrary input, use [member seed] instead.
		[b]Note:[/b] The default value of this property is pseudo-random, and changes when calling [method randomize]. The [code]0[/code] value documented here is a placeholder, and not the actual default state.
	**/
	@:index(null)
	@:getter("get_state")
	@:setter("set_state")
	public var state : Int;
#end
#if use_properties
	public extern inline function set_seed(v: Int): Int {
		set_seed_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_seed")
	@:native("set_seed")
	@:argMeta(0, ":meta"("uint64"))
	public function set_seed_impl(@:meta("uint64") seed:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_seed")
	@:argMeta(0, ":meta"("uint64"))
	public function set_seed(@:meta("uint64") seed:Int):Void;

#end
	@:return_value_meta("uint64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_seed")
	public function get_seed():Int;
#if use_properties
	public extern inline function set_state(v: Int): Int {
		set_state_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_state")
	@:native("set_state")
	@:argMeta(0, ":meta"("uint64"))
	public function set_state_impl(@:meta("uint64") state:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_state")
	@:argMeta(0, ":meta"("uint64"))
	public function set_state(@:meta("uint64") state:Int):Void;

#end
	@:return_value_meta("uint64")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_state")
	public function get_state():Int;
	/**
		Returns a pseudo-random 32-bit unsigned integer between [code]0[/code] and [code]4294967295[/code] (inclusive).
	**/
	@:return_value_meta("uint32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("randi")
	public function randi():Int;
	/**
		Returns a pseudo-random float between [code]0.0[/code] and [code]1.0[/code] (inclusive).
	**/
	@:return_value_meta("float")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(191475506)
	@:hash_compatibility(null)
	@:nativeName("randf")
	public function randf():Float;
	/**
		Returns a [url=https://en.wikipedia.org/wiki/Normal_distribution]normally-distributed[/url], pseudo-random floating-point number from the specified [param mean] and a standard [param deviation]. This is also known as a Gaussian distribution.
		[b]Note:[/b] This method uses the [url=https://en.wikipedia.org/wiki/Box%E2%80%93Muller_transform]Box-Muller transform[/url] algorithm.
	**/
	@:return_value_meta("float")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(837325100)
	@:hash_compatibility(null)
	@:nativeName("randfn")
	@:argMeta(0, ":meta"("float"))
	@:argMeta(0, ":default_value"("0.0"))
	#if gdscript @:argMeta(0, ":noNullPad"("0.0")) #end
	@:argMeta(1, ":meta"("float"))
	@:argMeta(1, ":default_value"("1.0"))
	#if gdscript @:argMeta(1, ":noNullPad"("1.0")) #end
	public function randfn(@:meta("float") @:default_value("0.0") #if gdscript @:noNullPad("0.0") #end mean:Float = 0., @:meta("float") @:default_value("1.0") #if gdscript @:noNullPad("1.0") #end deviation:Float = 1.):Float;
	/**
		Returns a pseudo-random float between [param from] and [param to] (inclusive).
	**/
	@:return_value_meta("float")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4269894367.)
	@:hash_compatibility(null)
	@:nativeName("randf_range")
	@:argMeta(0, ":meta"("float"))
	@:argMeta(1, ":meta"("float"))
	public function randf_range(@:meta("float") from:Float, @:meta("float") to:Float):Float;
	/**
		Returns a pseudo-random 32-bit signed integer between [param from] and [param to] (inclusive).
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(50157827)
	@:hash_compatibility(null)
	@:nativeName("randi_range")
	@:argMeta(0, ":meta"("int32"))
	@:argMeta(1, ":meta"("int32"))
	public function randi_range(@:meta("int32") from:Int, @:meta("int32") to:Int):Int;
	/**
		Returns a random integer between [code]0[/code] and the size of the array that is passed as a parameter. Each value in the array should be a floating-point number that represents the relative likelihood that it will be returned as an index. A higher value means the value is more likely to be returned as an index, while a value of [code]0[/code] means it will never be returned as an index.
		For example, if [code skip-lint][0.5, 1, 1, 2][/code] is passed as a parameter, then the method is twice as likely to return [code]3[/code] (the index of the value [code]2[/code]) and twice as unlikely to return [code]0[/code] (the index of the value [code]0.5[/code]) compared to the indices [code]1[/code] and [code]2[/code].
		Prints an error and returns [code]-1[/code] if the array is empty.
		[codeblocks]
		[gdscript]
		var rng = RandomNumberGenerator.new()
		
		var my_array = ["one", "two", "three", "four"]
		var weights = PackedFloat32Array([0.5, 1, 1, 2])
		
		# Prints one of the four elements in `my_array`.
		# It is more likely to print "four", and less likely to print "one".
		print(my_array[rng.rand_weighted(weights)])
		[/gdscript]
		[/codeblocks]
	**/
	@:return_value_meta("int64")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4189642986.)
	@:hash_compatibility(null)
	@:nativeName("rand_weighted")
	public function rand_weighted(weights:godot.PackedFloat32Array):Int;
	/**
		Sets up a time-based seed for this [RandomNumberGenerator] instance. Unlike the [@GlobalScope] random number generation functions, different [RandomNumberGenerator] instances can use different seeds.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("randomize")
	public function randomize():Void;
}