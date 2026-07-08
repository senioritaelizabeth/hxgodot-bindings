/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("AccessibilityServer.AccessibilityRole") #end @:is_bitfield(false) extern enum AccessibilityServer_AccessibilityRole {
	/**
		Unknown or custom role.
	**/
	ROLE_UNKNOWN();
	/**
		Default dialog button element.
	**/
	ROLE_DEFAULT_BUTTON();
	/**
		Audio player element.
	**/
	ROLE_AUDIO();
	/**
		Video player element.
	**/
	ROLE_VIDEO();
	/**
		Non-editable text label.
	**/
	ROLE_STATIC_TEXT();
	/**
		Container element. Elements with this role are used for internal structure and ignored by screen readers.
	**/
	ROLE_CONTAINER();
	/**
		Panel container element.
	**/
	ROLE_PANEL();
	/**
		Button element.
	**/
	ROLE_BUTTON();
	/**
		Link element.
	**/
	ROLE_LINK();
	/**
		Check box element.
	**/
	ROLE_CHECK_BOX();
	/**
		Radio button element.
	**/
	ROLE_RADIO_BUTTON();
	/**
		Check button element.
	**/
	ROLE_CHECK_BUTTON();
	/**
		Scroll bar element.
	**/
	ROLE_SCROLL_BAR();
	/**
		Scroll container element.
	**/
	ROLE_SCROLL_VIEW();
	/**
		Container splitter handle element.
	**/
	ROLE_SPLITTER();
	/**
		Slider element.
	**/
	ROLE_SLIDER();
	/**
		Spin box element.
	**/
	ROLE_SPIN_BUTTON();
	/**
		Progress indicator element.
	**/
	ROLE_PROGRESS_INDICATOR();
	/**
		Editable text field element.
	**/
	ROLE_TEXT_FIELD();
	/**
		Multiline editable text field element.
	**/
	ROLE_MULTILINE_TEXT_FIELD();
	/**
		Color picker element.
	**/
	ROLE_COLOR_PICKER();
	/**
		Table element.
	**/
	ROLE_TABLE();
	/**
		Table/tree cell element.
	**/
	ROLE_CELL();
	/**
		Table/tree row element.
	**/
	ROLE_ROW();
	/**
		Table/tree row group element.
	**/
	ROLE_ROW_GROUP();
	/**
		Table/tree row header element.
	**/
	ROLE_ROW_HEADER();
	/**
		Table/tree column header element.
	**/
	ROLE_COLUMN_HEADER();
	/**
		Tree view element.
	**/
	ROLE_TREE();
	/**
		Tree view item element.
	**/
	ROLE_TREE_ITEM();
	/**
		List element.
	**/
	ROLE_LIST();
	/**
		List item element.
	**/
	ROLE_LIST_ITEM();
	/**
		List view element.
	**/
	ROLE_LIST_BOX();
	/**
		List view item element.
	**/
	ROLE_LIST_BOX_OPTION();
	/**
		Tab bar element.
	**/
	ROLE_TAB_BAR();
	/**
		Tab bar item element.
	**/
	ROLE_TAB();
	/**
		Tab panel element.
	**/
	ROLE_TAB_PANEL();
	/**
		Menu bar element.
	**/
	ROLE_MENU_BAR();
	/**
		Popup menu element.
	**/
	ROLE_MENU();
	/**
		Popup menu item element.
	**/
	ROLE_MENU_ITEM();
	/**
		Popup menu check button item element.
	**/
	ROLE_MENU_ITEM_CHECK_BOX();
	/**
		Popup menu radio button item element.
	**/
	ROLE_MENU_ITEM_RADIO();
	/**
		Image element.
	**/
	ROLE_IMAGE();
	/**
		Window element.
	**/
	ROLE_WINDOW();
	/**
		Embedded window title bar element.
	**/
	ROLE_TITLE_BAR();
	/**
		Dialog window element.
	**/
	ROLE_DIALOG();
	/**
		Tooltip element.
	**/
	ROLE_TOOLTIP();
	/**
		Region/landmark element. Screen readers can navigate between regions using landmark navigation.
	**/
	ROLE_REGION();
	/**
		Unifor text run.
		Note: This role is used for internal text elements, and should not be assigned to nodes.
	**/
	ROLE_TEXT_RUN();
}