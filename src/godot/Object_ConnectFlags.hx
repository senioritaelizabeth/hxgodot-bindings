/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("Object.ConnectFlags") #end @:is_bitfield(false) extern enum Object_ConnectFlags {
	/**
		Deferred connections trigger their [Callable]s on idle time (at the end of the frame), rather than instantly.
	**/
	CONNECT_DEFERRED();
	/**
		Persisting connections are stored when the object is serialized (such as when using [method PackedScene.pack]). In the editor, connections created through the Signals dock are always persisting.
		[b]Note:[/b] Connections to lambda functions (that is, when the function code is embedded in the [method connect] call) cannot be made persistent.
	**/
	CONNECT_PERSIST();
	/**
		One-shot connections disconnect themselves after emission.
	**/
	CONNECT_ONE_SHOT();
	/**
		Reference-counted connections can be assigned to the same [Callable] multiple times. Each disconnection decreases the internal counter. The signal fully disconnects only when the counter reaches 0.
	**/
	CONNECT_REFERENCE_COUNTED();
	/**
		On signal emission, the source object is automatically appended after the original arguments of the signal, regardless of the connected [Callable]'s unbinds which affect only the original arguments of the signal (see [method Callable.unbind], [method Callable.get_unbound_arguments_count]).
		[codeblock]
		extends Object
		
		signal test_signal
		
		func test():
			print(self) # Prints e.g. <Object#35332818393>
			test_signal.connect(prints.unbind(1), CONNECT_APPEND_SOURCE_OBJECT)
			test_signal.emit("emit_arg_1", "emit_arg_2") # Prints emit_arg_1 <Object#35332818393>
		[/codeblock]
	**/
	CONNECT_APPEND_SOURCE_OBJECT();
}