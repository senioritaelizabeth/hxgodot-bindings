/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("OpenXRInterface.SessionState") #end @:is_bitfield(false) extern enum OpenXRInterface_SessionState {
	/**
		The state of the session is unknown, we haven't tried setting up OpenXR yet.
	**/
	SESSION_STATE_UNKNOWN();
	/**
		The initial state after the OpenXR session is created or after the session is destroyed.
	**/
	SESSION_STATE_IDLE();
	/**
		OpenXR is ready to begin our session. [signal session_begun] is emitted when we change to this state.
	**/
	SESSION_STATE_READY();
	/**
		The application has synched its frame loop with the runtime but we're not rendering anything. [signal session_synchronized] is emitted when we change to this state.
	**/
	SESSION_STATE_SYNCHRONIZED();
	/**
		The application has synched its frame loop with the runtime and we're rendering output to the user, however we receive no user input. [signal session_visible] is emitted when we change to this state.
		[b]Note:[/b] This is the current state just before we get the focused state, whenever the user opens a system menu, switches to another application, or takes off their headset.
	**/
	SESSION_STATE_VISIBLE();
	/**
		The application has synched its frame loop with the runtime, we're rendering output to the user and we're receiving XR input. [signal session_focussed] is emitted when we change to this state.
		[b]Note:[/b] This is the state OpenXR will be in when the user can fully interact with your game.
	**/
	SESSION_STATE_FOCUSED();
	/**
		Our session is being stopped. [signal session_stopping] is emitted when we change to this state.
	**/
	SESSION_STATE_STOPPING();
	/**
		The session is about to be lost. [signal session_loss_pending] is emitted when we change to this state.
	**/
	SESSION_STATE_LOSS_PENDING();
	/**
		The OpenXR instance is about to be destroyed and we're exiting. [signal instance_exiting] is emitted when we change to this state.
	**/
	SESSION_STATE_EXITING();
}