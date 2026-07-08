/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("DisplayServer.ProgressState") #end @:is_bitfield(false) extern enum DisplayServer_ProgressState {
	/**
		Stops displaying progress and returns the button to its normal state.
	**/
	PROGRESS_STATE_NOPROGRESS();
	/**
		The progress indicator shows an indeterminate progress.
		On Windows, the progress indicator does not grow in size, but cycles repeatedly along the length of the taskbar button by default.
	**/
	PROGRESS_STATE_INDETERMINATE();
	/**
		The progress indicator shows progress normally.
	**/
	PROGRESS_STATE_NORMAL();
	/**
		The progress indicator shows that an error has occurred.
		On Windows, the progress indicator turns red by default to show that an error has occurred in one of the windows that is broadcasting progress.
	**/
	PROGRESS_STATE_ERROR();
	/**
		The progress indicator shows it was paused.
		On Windows, the progress indicator turns yellow by default to show that progress is currently stopped in one of the windows but can be resumed by the user.
	**/
	PROGRESS_STATE_PAUSED();
}