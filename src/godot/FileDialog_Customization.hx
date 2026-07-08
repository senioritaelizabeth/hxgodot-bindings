/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("FileDialog.Customization") #end @:is_bitfield(false) extern enum FileDialog_Customization {
	/**
		Toggles visibility of the favorite button, and the favorite list on the left side of the dialog.
		Equivalent to [member hidden_files_toggle_enabled].
	**/
	CUSTOMIZATION_HIDDEN_FILES();
	/**
		If enabled, shows the button for creating new directories (when using [constant FILE_MODE_OPEN_DIR], [constant FILE_MODE_OPEN_ANY], or [constant FILE_MODE_SAVE_FILE]).
		Equivalent to [member folder_creation_enabled].
	**/
	CUSTOMIZATION_CREATE_FOLDER();
	/**
		If enabled, shows the toggle file filter button.
		Equivalent to [member file_filter_toggle_enabled].
	**/
	CUSTOMIZATION_FILE_FILTER();
	/**
		If enabled, shows the file sorting options button.
		Equivalent to [member file_sort_options_enabled].
	**/
	CUSTOMIZATION_FILE_SORT();
	/**
		If enabled, shows the toggle favorite button and favorite list on the left side of the dialog.
		Equivalent to [member favorites_enabled].
	**/
	CUSTOMIZATION_FAVORITES();
	/**
		If enabled, shows the recent directories list on the left side of the dialog.
		Equivalent to [member recent_list_enabled].
	**/
	CUSTOMIZATION_RECENT();
	/**
		If enabled, shows the layout switch buttons (list/thumbnails).
		Equivalent to [member layout_toggle_enabled].
	**/
	CUSTOMIZATION_LAYOUT();
	/**
		If enabled, the [FileDialog] will warn the user before overwriting files in save mode.
		Equivalent to [member overwrite_warning_enabled].
	**/
	CUSTOMIZATION_OVERWRITE_WARNING();
	/**
		If enabled, the context menu will show the "Delete" option, which allows moving files and folders to trash.
		Equivalent to [member deleting_enabled].
	**/
	CUSTOMIZATION_DELETE();
}