/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("ScrollContainer.ScrollMode") #end @:is_bitfield(false) extern enum ScrollContainer_ScrollMode {
	/**
		Scrolling disabled, scrollbar will be invisible.
	**/
	SCROLL_MODE_DISABLED();
	/**
		Scrolling enabled, scrollbar will be visible only if necessary, i.e. container's content is bigger than the container.
	**/
	SCROLL_MODE_AUTO();
	/**
		Scrolling enabled, scrollbar will be always visible.
	**/
	SCROLL_MODE_SHOW_ALWAYS();
	/**
		Scrolling enabled, scrollbar will be hidden.
	**/
	SCROLL_MODE_SHOW_NEVER();
	/**
		Combines [constant SCROLL_MODE_AUTO] and [constant SCROLL_MODE_SHOW_ALWAYS]. The scrollbar is only visible if necessary, but the content size is adjusted as if it was always visible. It's useful for ensuring that content size stays the same regardless if the scrollbar is visible.
	**/
	SCROLL_MODE_RESERVE();
	/**
		Behaves like [constant SCROLL_MODE_AUTO], but makes the [ScrollContainer] report a minimum size based on its content (limited by [member Control.custom_maximum_size] when set on the corresponding axis). This allows it to grow first and only start scrolling once constrained.
	**/
	SCROLL_MODE_MAXIMIZE_FIRST();
}