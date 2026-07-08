/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	[Signal] is a built-in [Variant] type that represents a signal of an [Object] instance. Like all [Variant] types, it can be stored in variables and passed to functions. Signals allow all connected [Callable]s (and by extension their respective objects) to listen and react to events, without directly referencing one another. This keeps the code flexible and easier to manage. You can check whether an [Object] has a given signal name using [method Object.has_signal].
	In GDScript, signals can be declared with the [code]signal[/code] keyword. In C#, you may use the [code][Signal][/code] attribute on a delegate.
	[codeblocks]
	[gdscript]
	signal attacked
	
	# Additional arguments may be declared.
	# These arguments must be passed when the signal is emitted.
	signal item_dropped(item_name, amount)
	[/gdscript]
	[csharp]
	[Signal]
	delegate void AttackedEventHandler();
	
	// Additional arguments may be declared.
	// These arguments must be passed when the signal is emitted.
	[Signal]
	delegate void ItemDroppedEventHandler(string itemName, int amount);
	[/csharp]
	[/codeblocks]
	Connecting signals is one of the most common operations in Godot and the API gives many options to do so, which are described further down. The code block below shows the recommended approach.
	[codeblocks]
	[gdscript]
	func _ready():
		var button = Button.new()
		# `button_down` here is a Signal Variant type. We therefore call the Signal.connect() method, not Object.connect().
		# See discussion below for a more in-depth overview of the API.
		button.button_down.connect(_on_button_down)
	
		# This assumes that a `Player` class exists, which defines a `hit` signal.
		var player = Player.new()
		# We use Signal.connect() again, and we also use the Callable.bind() method,
		# which returns a new Callable with the parameter binds.
		player.hit.connect(_on_player_hit.bind("sword", 100))
	
	func _on_button_down():
		print("Button down!")
	
	func _on_player_hit(weapon_type, damage):
		print("Hit with weapon %s for %d damage." % [weapon_type, damage])
	[/gdscript]
	[csharp]
	public override void _Ready()
	{
		var button = new Button();
		// C# supports passing signals as events, so we can use this idiomatic construct:
		button.ButtonDown += OnButtonDown;
	
		// This assumes that a `Player` class exists, which defines a `Hit` signal.
		var player = new Player();
		// We can use lambdas when we need to bind additional parameters.
		player.Hit += () => OnPlayerHit("sword", 100);
	}
	
	private void OnButtonDown()
	{
		GD.Print("Button down!");
	}
	
	private void OnPlayerHit(string weaponType, int damage)
	{
		GD.Print($"Hit with weapon {weaponType} for {damage} damage.");
	}
	[/csharp]
	[/codeblocks]
	[code skip-lint]Object.connect()[/code] [b]or[/b] [code skip-lint]Signal.connect()[/code][b]?[/b]
	As seen above, the recommended method to connect signals is not [method Object.connect]. The code block below shows the four options for connecting signals, using either this legacy method or the recommended [method Signal.connect], and using either an implicit [Callable] or a manually defined one.
	[codeblocks]
	[gdscript]
	func _ready():
		var button = Button.new()
		# Option 1: Object.connect() with an implicit Callable for the defined function.
		button.connect("button_down", _on_button_down)
		# Option 2: Object.connect() with a constructed Callable using a target object and method name.
		button.connect("button_down", Callable(self, "_on_button_down"))
		# Option 3: Signal.connect() with an implicit Callable for the defined function.
		button.button_down.connect(_on_button_down)
		# Option 4: Signal.connect() with a constructed Callable using a target object and method name.
		button.button_down.connect(Callable(self, "_on_button_down"))
	
	func _on_button_down():
		print("Button down!")
	[/gdscript]
	[csharp]
	public override void _Ready()
	{
		var button = new Button();
		// Option 1: In C#, we can use signals as events and connect with this idiomatic syntax:
		button.ButtonDown += OnButtonDown;
		// Option 2: GodotObject.Connect() with a constructed Callable from a method group.
		button.Connect(Button.SignalName.ButtonDown, Callable.From(OnButtonDown));
		// Option 3: GodotObject.Connect() with a constructed Callable using a target object and method name.
		button.Connect(Button.SignalName.ButtonDown, new Callable(this, MethodName.OnButtonDown));
	}
	
	private void OnButtonDown()
	{
		GD.Print("Button down!");
	}
	[/csharp]
	[/codeblocks]
	While all options have the same outcome ([code]button[/code]'s [signal BaseButton.button_down] signal will be connected to [code]_on_button_down[/code]), [b]option 3[/b] offers the best validation: it will print a compile-time error if either the [code]button_down[/code] [Signal] or the [code]_on_button_down[/code] [Callable] are not defined. On the other hand, [b]option 2[/b] only relies on string names and will only be able to validate either names at runtime: it will generate an error at runtime if [code]"button_down"[/code] is not a signal, or if [code]"_on_button_down"[/code] is not a method in the object [code]self[/code]. The main reason for using options 1, 2, or 4 would be if you actually need to use strings (e.g. to connect signals programmatically based on strings read from a configuration file). Otherwise, option 3 is the recommended (and fastest) method.
	[b]Binding and passing parameters:[/b]
	The syntax to bind parameters is through [method Callable.bind], which returns a copy of the [Callable] with its parameters bound.
	When calling [method emit] or [method Object.emit_signal], the signal parameters can be also passed. The examples below show the relationship between these signal parameters and bound parameters.
	[codeblocks]
	[gdscript]
	func _ready():
		# This assumes that a `Player` class exists, which defines a `hit` signal.
		var player = Player.new()
		# Using Callable.bind().
		player.hit.connect(_on_player_hit.bind("sword", 100))
	
		# Parameters added when emitting the signal are passed first.
		player.hit.emit("Dark lord", 5)
	
	# We pass two arguments when emitting (`hit_by`, `level`),
	# and bind two more arguments when connecting (`weapon_type`, `damage`).
	func _on_player_hit(hit_by, level, weapon_type, damage):
		print("Hit by %s (level %d) with weapon %s for %d damage." % [hit_by, level, weapon_type, damage])
	[/gdscript]
	[csharp]
	public override void _Ready()
	{
		// This assumes that a `Player` class exists, which defines a `Hit` signal.
		var player = new Player();
		// Using lambda expressions that create a closure that captures the additional parameters.
		// The lambda only receives the parameters defined by the signal's delegate.
		player.Hit += (hitBy, level) => OnPlayerHit(hitBy, level, "sword", 100);
	
		// Parameters added when emitting the signal are passed first.
		player.EmitSignal(SignalName.Hit, "Dark lord", 5);
	}
	
	// We pass two arguments when emitting (`hit_by`, `level`),
	// and bind two more arguments when connecting (`weapon_type`, `damage`).
	private void OnPlayerHit(string hitBy, int level, string weaponType, int damage)
	{
		GD.Print($"Hit by {hitBy} (level {level}) with weapon {weaponType} for {damage} damage.");
	}
	[/csharp]
	[/codeblocks]
	[b]Note:[/b] In a boolean context, a signal will evaluate to [code]false[/code] if it's null (see [method is_null]). Otherwise, a signal will always evaluate to [code]true[/code].
**/
@:forward @:forward.new @:forwardStatics @:copyType extern abstract Signal(godot.Signal_Fields) {
	@:op(A == B)
	public static inline function eq(self:godot.Signal, other:Dynamic):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) == ({1}))", self, other);
	}
	@:op(A != B)
	public static inline function notEq(self:godot.Signal, other:Dynamic):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) != ({1}))", self, other);
	}
	@:op(!A)
	public static inline function not(self:godot.Signal):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(!{0})", self);
	}
	/**
		Returns [code]true[/code] if both signals share the same object and name.
	**/
	@:op(A == B)
	public static inline function eq2(self:godot.Signal, other:godot.Signal):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) == ({1}))", self, other);
	}
	/**
		Returns [code]true[/code] if the signals do not share the same object and name.
	**/
	@:op(A != B)
	public static inline function notEq2(self:godot.Signal, other:godot.Signal):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) != ({1}))", self, other);
	}
	@:op(A in B)
	public static inline function inOp(self:godot.Signal, other:godot.Dictionary):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) in ({1}))", self, other);
	}
	@:op(A in B)
	public static inline function inOp2(self:godot.Signal, other:GodotArray):Bool {
		return untyped #if gdscript __gdscript__ #else __cpp__ #end("(({0}) in ({1}))", self, other);
	}
}