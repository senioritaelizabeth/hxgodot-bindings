/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	InputEventMIDI stores information about messages from [url=https://en.wikipedia.org/wiki/MIDI]MIDI[/url] (Musical Instrument Digital Interface) devices. These may include musical keyboards, synthesizers, and drum machines.
	MIDI messages can be received over a 5-pin MIDI connector or over USB. If your device supports both be sure to check the settings in the device to see which output it is using.
	By default, Godot does not detect MIDI devices. You need to call [method OS.open_midi_inputs], first. You can check which devices are detected with [method OS.get_connected_midi_inputs], and close the connection with [method OS.close_midi_inputs].
	[codeblocks]
	[gdscript]
	func _ready():
	    OS.open_midi_inputs()
	    print(OS.get_connected_midi_inputs())
	
	func _input(input_event):
	    if input_event is InputEventMIDI:
	        _print_midi_info(input_event)
	
	func _print_midi_info(midi_event):
	    print(midi_event)
	    print("Channel ", midi_event.channel)
	    print("Message ", midi_event.message)
	    print("Pitch ", midi_event.pitch)
	    print("Velocity ", midi_event.velocity)
	    print("Instrument ", midi_event.instrument)
	    print("Pressure ", midi_event.pressure)
	    print("Controller number: ", midi_event.controller_number)
	    print("Controller value: ", midi_event.controller_value)
	[/gdscript]
	[csharp]
	public override void _Ready()
	{
	    OS.OpenMidiInputs();
	    GD.Print(OS.GetConnectedMidiInputs());
	}
	
	public override void _Input(InputEvent inputEvent)
	{
	    if (inputEvent is InputEventMidi midiEvent)
	    {
	        PrintMIDIInfo(midiEvent);
	    }
	}
	
	private void PrintMIDIInfo(InputEventMidi midiEvent)
	{
	    GD.Print(midiEvent);
	    GD.Print($"Channel {midiEvent.Channel}");
	    GD.Print($"Message {midiEvent.Message}");
	    GD.Print($"Pitch {midiEvent.Pitch}");
	    GD.Print($"Velocity {midiEvent.Velocity}");
	    GD.Print($"Instrument {midiEvent.Instrument}");
	    GD.Print($"Pressure {midiEvent.Pressure}");
	    GD.Print($"Controller number: {midiEvent.ControllerNumber}");
	    GD.Print($"Controller value: {midiEvent.ControllerValue}");
	}
	[/csharp]
	[/codeblocks]
	[b]Note:[/b] Godot does not support MIDI output, so there is no way to emit MIDI messages from Godot. Only MIDI input is supported.
	[b]Note:[/b] On the Web platform, using MIDI input requires a browser permission to be granted first. This permission request is performed when calling [method OS.open_midi_inputs]. MIDI input will not work until the user accepts the permission request.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class InputEventMIDI extends godot.InputEvent {
	public function new();
#if use_properties
	/**
		The MIDI channel of this message, ranging from [code]0[/code] to [code]15[/code]. MIDI channel [code]9[/code] is reserved for percussion instruments.
	**/
	@:index(null)
	@:getter("get_channel")
	@:setter("set_channel")
	public var channel(get, set) : Int;
#else

	/**
		The MIDI channel of this message, ranging from [code]0[/code] to [code]15[/code]. MIDI channel [code]9[/code] is reserved for percussion instruments.
	**/
	@:index(null)
	@:getter("get_channel")
	@:setter("set_channel")
	public var channel : Int;
#end
#if !use_properties
	/**
		Represents the type of MIDI message (see the [enum MIDIMessage] enum).
		For more information, see the [url=https://www.midi.org/specifications-old/item/table-2-expanded-messages-list-status-bytes]MIDI message status byte list chart[/url].
	**/
	@:index(null)
	@:getter("get_message")
	@:setter("set_message")
	public var message : Int;
#end
#if use_properties
	/**
		The pitch index number of this MIDI message. This value ranges from [code]0[/code] to [code]127[/code].
		On a piano, the [b]middle C[/b] is [code]60[/code], followed by a [b]C-sharp[/b] ([code]61[/code]), then a [b]D[/b] ([code]62[/code]), and so on. Each octave is split in offsets of 12. See the "MIDI note number" column of the [url=https://en.wikipedia.org/wiki/Piano_key_frequencies]piano key frequency chart[/url] a full list.
	**/
	@:index(null)
	@:getter("get_pitch")
	@:setter("set_pitch")
	public var pitch(get, set) : Int;
#else

	/**
		The pitch index number of this MIDI message. This value ranges from [code]0[/code] to [code]127[/code].
		On a piano, the [b]middle C[/b] is [code]60[/code], followed by a [b]C-sharp[/b] ([code]61[/code]), then a [b]D[/b] ([code]62[/code]), and so on. Each octave is split in offsets of 12. See the "MIDI note number" column of the [url=https://en.wikipedia.org/wiki/Piano_key_frequencies]piano key frequency chart[/url] a full list.
	**/
	@:index(null)
	@:getter("get_pitch")
	@:setter("set_pitch")
	public var pitch : Int;
#end
#if use_properties
	/**
		The velocity of the MIDI message. This value ranges from [code]0[/code] to [code]127[/code]. For a musical keyboard, this corresponds to how quickly the key was pressed, and is rarely above [code]110[/code] in practice.
		[b]Note:[/b] Some MIDI devices may send a [constant MIDI_MESSAGE_NOTE_ON] message with [code]0[/code] velocity and expect it to be treated the same as a [constant MIDI_MESSAGE_NOTE_OFF] message. If necessary, this can be handled with a few lines of code:
		[codeblock]
		func _input(event):
		    if event is InputEventMIDI:
		        if event.message == MIDI_MESSAGE_NOTE_ON and event.velocity > 0:
		            print("Note pressed!")
		[/codeblock]
	**/
	@:index(null)
	@:getter("get_velocity")
	@:setter("set_velocity")
	public var velocity(get, set) : Int;
#else

	/**
		The velocity of the MIDI message. This value ranges from [code]0[/code] to [code]127[/code]. For a musical keyboard, this corresponds to how quickly the key was pressed, and is rarely above [code]110[/code] in practice.
		[b]Note:[/b] Some MIDI devices may send a [constant MIDI_MESSAGE_NOTE_ON] message with [code]0[/code] velocity and expect it to be treated the same as a [constant MIDI_MESSAGE_NOTE_OFF] message. If necessary, this can be handled with a few lines of code:
		[codeblock]
		func _input(event):
		    if event is InputEventMIDI:
		        if event.message == MIDI_MESSAGE_NOTE_ON and event.velocity > 0:
		            print("Note pressed!")
		[/codeblock]
	**/
	@:index(null)
	@:getter("get_velocity")
	@:setter("set_velocity")
	public var velocity : Int;
#end
#if use_properties
	/**
		The instrument (also called [i]program[/i] or [i]preset[/i]) used on this MIDI message. This value ranges from [code]0[/code] to [code]127[/code].
		To see what each value means, refer to the [url=https://en.wikipedia.org/wiki/General_MIDI#Program_change_events]General MIDI's instrument list[/url]. Keep in mind that the list is off by 1 because it does not begin from 0. A value of [code]0[/code] corresponds to the acoustic grand piano.
	**/
	@:index(null)
	@:getter("get_instrument")
	@:setter("set_instrument")
	public var instrument(get, set) : Int;
#else

	/**
		The instrument (also called [i]program[/i] or [i]preset[/i]) used on this MIDI message. This value ranges from [code]0[/code] to [code]127[/code].
		To see what each value means, refer to the [url=https://en.wikipedia.org/wiki/General_MIDI#Program_change_events]General MIDI's instrument list[/url]. Keep in mind that the list is off by 1 because it does not begin from 0. A value of [code]0[/code] corresponds to the acoustic grand piano.
	**/
	@:index(null)
	@:getter("get_instrument")
	@:setter("set_instrument")
	public var instrument : Int;
#end
#if use_properties
	/**
		The strength of the key being pressed. This value ranges from [code]0[/code] to [code]127[/code].
		[b]Note:[/b] For many devices, this value is always [code]0[/code]. Other devices such as musical keyboards may simulate pressure by changing the [member velocity], instead.
	**/
	@:index(null)
	@:getter("get_pressure")
	@:setter("set_pressure")
	public var pressure(get, set) : Int;
#else

	/**
		The strength of the key being pressed. This value ranges from [code]0[/code] to [code]127[/code].
		[b]Note:[/b] For many devices, this value is always [code]0[/code]. Other devices such as musical keyboards may simulate pressure by changing the [member velocity], instead.
	**/
	@:index(null)
	@:getter("get_pressure")
	@:setter("set_pressure")
	public var pressure : Int;
#end
#if use_properties
	/**
		The unique number of the controller, if [member message] is [constant MIDI_MESSAGE_CONTROL_CHANGE], otherwise this is [code]0[/code]. This value can be used to identify sliders for volume, balance, and panning, as well as switches and pedals on the MIDI device. See the [url=https://en.wikipedia.org/wiki/General_MIDI#Controller_events]General MIDI specification[/url] for a small list.
	**/
	@:index(null)
	@:getter("get_controller_number")
	@:setter("set_controller_number")
	public var controller_number(get, set) : Int;
#else

	/**
		The unique number of the controller, if [member message] is [constant MIDI_MESSAGE_CONTROL_CHANGE], otherwise this is [code]0[/code]. This value can be used to identify sliders for volume, balance, and panning, as well as switches and pedals on the MIDI device. See the [url=https://en.wikipedia.org/wiki/General_MIDI#Controller_events]General MIDI specification[/url] for a small list.
	**/
	@:index(null)
	@:getter("get_controller_number")
	@:setter("set_controller_number")
	public var controller_number : Int;
#end
#if use_properties
	/**
		The value applied to the controller. If [member message] is [constant MIDI_MESSAGE_CONTROL_CHANGE], this value ranges from [code]0[/code] to [code]127[/code], otherwise it is [code]0[/code]. See also [member controller_value].
	**/
	@:index(null)
	@:getter("get_controller_value")
	@:setter("set_controller_value")
	public var controller_value(get, set) : Int;
#else

	/**
		The value applied to the controller. If [member message] is [constant MIDI_MESSAGE_CONTROL_CHANGE], this value ranges from [code]0[/code] to [code]127[/code], otherwise it is [code]0[/code]. See also [member controller_value].
	**/
	@:index(null)
	@:getter("get_controller_value")
	@:setter("set_controller_value")
	public var controller_value : Int;
#end
#if use_properties
	public extern inline function set_channel(v: Int): Int {
		set_channel_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_channel")
	@:native("set_channel")
	@:argMeta(0, ":meta"("int32"))
	public function set_channel_impl(@:meta("int32") channel:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_channel")
	@:argMeta(0, ":meta"("int32"))
	public function set_channel(@:meta("int32") channel:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_channel")
	public function get_channel():Int;
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1064271510)
	@:hash_compatibility(null)
	@:nativeName("set_message")
	public function set_message(message:godot.MIDIMessage):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1936512097)
	@:hash_compatibility(null)
	@:nativeName("get_message")
	public function get_message():godot.MIDIMessage;
#if use_properties
	public extern inline function set_pitch(v: Int): Int {
		set_pitch_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_pitch")
	@:native("set_pitch")
	@:argMeta(0, ":meta"("int32"))
	public function set_pitch_impl(@:meta("int32") pitch:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_pitch")
	@:argMeta(0, ":meta"("int32"))
	public function set_pitch(@:meta("int32") pitch:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_pitch")
	public function get_pitch():Int;
#if use_properties
	public extern inline function set_velocity(v: Int): Int {
		set_velocity_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_velocity")
	@:native("set_velocity")
	@:argMeta(0, ":meta"("int32"))
	public function set_velocity_impl(@:meta("int32") velocity:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_velocity")
	@:argMeta(0, ":meta"("int32"))
	public function set_velocity(@:meta("int32") velocity:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_velocity")
	public function get_velocity():Int;
#if use_properties
	public extern inline function set_instrument(v: Int): Int {
		set_instrument_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_instrument")
	@:native("set_instrument")
	@:argMeta(0, ":meta"("int32"))
	public function set_instrument_impl(@:meta("int32") instrument:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_instrument")
	@:argMeta(0, ":meta"("int32"))
	public function set_instrument(@:meta("int32") instrument:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_instrument")
	public function get_instrument():Int;
#if use_properties
	public extern inline function set_pressure(v: Int): Int {
		set_pressure_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_pressure")
	@:native("set_pressure")
	@:argMeta(0, ":meta"("int32"))
	public function set_pressure_impl(@:meta("int32") pressure:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_pressure")
	@:argMeta(0, ":meta"("int32"))
	public function set_pressure(@:meta("int32") pressure:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_pressure")
	public function get_pressure():Int;
#if use_properties
	public extern inline function set_controller_number(v: Int): Int {
		set_controller_number_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_controller_number")
	@:native("set_controller_number")
	@:argMeta(0, ":meta"("int32"))
	public function set_controller_number_impl(@:meta("int32") controller_number:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_controller_number")
	@:argMeta(0, ":meta"("int32"))
	public function set_controller_number(@:meta("int32") controller_number:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_controller_number")
	public function get_controller_number():Int;
#if use_properties
	public extern inline function set_controller_value(v: Int): Int {
		set_controller_value_impl(cast v);
		return v;
	}

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_controller_value")
	@:native("set_controller_value")
	@:argMeta(0, ":meta"("int32"))
	public function set_controller_value_impl(@:meta("int32") controller_value:Int):Void;

#else

	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1286410249)
	@:hash_compatibility(null)
	@:nativeName("set_controller_value")
	@:argMeta(0, ":meta"("int32"))
	public function set_controller_value(@:meta("int32") controller_value:Int):Void;

#end
	@:return_value_meta("int32")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3905245786.)
	@:hash_compatibility(null)
	@:nativeName("get_controller_value")
	public function get_controller_value():Int;
}