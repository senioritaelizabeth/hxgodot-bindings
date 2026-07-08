/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Shortcuts (also known as hotkeys) are containers of [InputEvent] resources. They are commonly used to interact with a [Control] element from an [InputEvent].
	One shortcut can contain multiple [InputEvent] resources, making it possible to trigger one action with multiple different inputs.
	[b]Example:[/b] Capture the [kbd]Ctrl + S[/kbd] shortcut using a [Shortcut] resource:
	[codeblocks]
	[gdscript]
	extends Node
	
	var save_shortcut = Shortcut.new()
	func _ready():
		var key_event = InputEventKey.new()
		key_event.keycode = KEY_S
		key_event.ctrl_pressed = true
		key_event.command_or_control_autoremap = true # Swaps Ctrl for Command on Mac.
		save_shortcut.events = [key_event]
	
	func _input(event):
		if save_shortcut.matches_event(event) and event.is_pressed() and not event.is_echo():
			print("Save shortcut pressed!")
			get_viewport().set_input_as_handled()
	[/gdscript]
	[csharp]
	using Godot;
	
	public partial class MyNode : Node
	{
		private readonly Shortcut _saveShortcut = new Shortcut();
	
		public override void _Ready()
		{
			InputEventKey keyEvent = new InputEventKey
			{
				Keycode = Key.S,
				CtrlPressed = true,
				CommandOrControlAutoremap = true, // Swaps Ctrl for Command on Mac.
			};
	
			_saveShortcut.Events = [keyEvent];
		}
	
		public override void _Input(InputEvent @event)
		{
			if (@event is InputEventKey keyEvent &&
				_saveShortcut.MatchesEvent(@event) &&
				keyEvent.Pressed && !keyEvent.Echo)
			{
				GD.Print("Save shortcut pressed!");
				GetViewport().SetInputAsHandled();
			}
		}
	}
	[/csharp]
	[/codeblocks]
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class Shortcut extends godot.Resource {
	public function new();
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(381264803)
	@:hash_compatibility(null)
	@:nativeName("set_events")
	public function set_events(events:GodotArray):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3995934104.)
	@:hash_compatibility(null)
	@:nativeName("get_events")
	public function get_events():GodotArray;
	/**
		Returns whether [member events] contains an [InputEvent] which is valid.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("has_valid_event")
	public function has_valid_event():Bool;
	/**
		Returns whether any [InputEvent] in [member events] equals [param event]. This uses [method InputEvent.is_match] to compare events.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3738334489.)
	@:hash_compatibility(null)
	@:nativeName("matches_event")
	public function matches_event(event:godot.InputEvent):Bool;
	/**
		Returns the shortcut's first valid [InputEvent] as a [String].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_as_text")
	public function get_as_text():String;
}