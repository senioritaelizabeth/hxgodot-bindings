/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("MIDIMessage") #end @:is_bitfield(false) extern enum MIDIMessage {
	/**
		Does not correspond to any MIDI message. This is the default value of [member InputEventMIDI.message].
	**/
	MIDI_MESSAGE_NONE();
	/**
		MIDI message sent when a note is released.
		[b]Note:[/b] Not all MIDI devices send this message; some may send [constant MIDI_MESSAGE_NOTE_ON] with [member InputEventMIDI.velocity] set to [code]0[/code].
	**/
	MIDI_MESSAGE_NOTE_OFF();
	/**
		MIDI message sent when a note is pressed.
	**/
	MIDI_MESSAGE_NOTE_ON();
	/**
		MIDI message sent to indicate a change in pressure while a note is being pressed down, also called aftertouch.
	**/
	MIDI_MESSAGE_AFTERTOUCH();
	/**
		MIDI message sent when a controller value changes. In a MIDI device, a controller is any input that doesn't play notes. These may include sliders for volume, balance, and panning, as well as switches and pedals. See the [url=https://en.wikipedia.org/wiki/General_MIDI#Controller_events]General MIDI specification[/url] for a small list.
	**/
	MIDI_MESSAGE_CONTROL_CHANGE();
	/**
		MIDI message sent when the MIDI device changes its current instrument (also called [i]program[/i] or [i]preset[/i]).
	**/
	MIDI_MESSAGE_PROGRAM_CHANGE();
	/**
		MIDI message sent to indicate a change in pressure for the whole channel. Some MIDI devices may send this instead of [constant MIDI_MESSAGE_AFTERTOUCH].
	**/
	MIDI_MESSAGE_CHANNEL_PRESSURE();
	/**
		MIDI message sent when the value of the pitch bender changes, usually a wheel on the MIDI device.
	**/
	MIDI_MESSAGE_PITCH_BEND();
	/**
		MIDI system exclusive (SysEx) message. This type of message is not standardized and it's highly dependent on the MIDI device sending it.
		[b]Note:[/b] Getting this message's data from [InputEventMIDI] is not implemented.
	**/
	MIDI_MESSAGE_SYSTEM_EXCLUSIVE();
	/**
		MIDI message sent every quarter frame to keep connected MIDI devices synchronized. Related to [constant MIDI_MESSAGE_TIMING_CLOCK].
		[b]Note:[/b] Getting this message's data from [InputEventMIDI] is not implemented.
	**/
	MIDI_MESSAGE_QUARTER_FRAME();
	/**
		MIDI message sent to jump onto a new position in the current sequence or song.
		[b]Note:[/b] Getting this message's data from [InputEventMIDI] is not implemented.
	**/
	MIDI_MESSAGE_SONG_POSITION_POINTER();
	/**
		MIDI message sent to select a sequence or song to play.
		[b]Note:[/b] Getting this message's data from [InputEventMIDI] is not implemented.
	**/
	MIDI_MESSAGE_SONG_SELECT();
	/**
		MIDI message sent to request a tuning calibration. Used on analog synthesizers. Most modern MIDI devices do not need this message.
	**/
	MIDI_MESSAGE_TUNE_REQUEST();
	/**
		MIDI message sent 24 times after [constant MIDI_MESSAGE_QUARTER_FRAME], to keep connected MIDI devices synchronized.
	**/
	MIDI_MESSAGE_TIMING_CLOCK();
	/**
		MIDI message sent to start the current sequence or song from the beginning.
	**/
	MIDI_MESSAGE_START();
	/**
		MIDI message sent to resume from the point the current sequence or song was paused.
	**/
	MIDI_MESSAGE_CONTINUE();
	/**
		MIDI message sent to pause the current sequence or song.
	**/
	MIDI_MESSAGE_STOP();
	/**
		MIDI message sent repeatedly while the MIDI device is idle, to tell the receiver that the connection is alive. Most MIDI devices do not send this message.
	**/
	MIDI_MESSAGE_ACTIVE_SENSING();
	/**
		MIDI message sent to reset a MIDI device to its default state, as if it was just turned on. It should not be sent when the MIDI device is being turned on.
	**/
	MIDI_MESSAGE_SYSTEM_RESET();
}