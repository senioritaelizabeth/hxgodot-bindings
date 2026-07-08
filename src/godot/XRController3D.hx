/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	This is a helper 3D node that is linked to the tracking of controllers. It also offers several handy passthroughs to the state of buttons and such on the controllers.
	Controllers are linked by their ID. You can create controller nodes before the controllers are available. If your game always uses two controllers (one for each hand), you can predefine the controllers with ID 1 and 2; they will become active as soon as the controllers are identified. If you expect additional controllers to be used, you should react to the signals and add XRController3D nodes to your scene.
	The position of the controller node is automatically updated by the [XRServer]. This makes this node ideal to add child nodes to visualize the controller.
	The current [XRInterface] defines the names of inputs. In the case of OpenXR, these are the names of actions in the current action set from the OpenXR action map.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(true) extern class XRController3D extends godot.XRNode3D {
	public function new();
	/**
		Returns [code]true[/code] if the button with the given [param name] is pressed.
		[b]Note:[/b] The current [XRInterface] defines the [param name] for each input. In the case of OpenXR, these are the names of actions in the current action set.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2619796661.)
	@:hash_compatibility(null)
	@:nativeName("is_button_pressed")
	public function is_button_pressed(name:godot.StringName):Bool;
	/**
		Returns a [Variant] for the input with the given [param name]. This works for any input type, the variant will be typed according to the actions configuration.
		[b]Note:[/b] The current [XRInterface] defines the [param name] for each input. In the case of OpenXR, these are the names of actions in the current action set.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2760726917.)
	@:hash_compatibility(null)
	@:nativeName("get_input")
	public function get_input(name:godot.StringName):Dynamic;
	/**
		Returns a numeric value for the input with the given [param name]. This is used for triggers and grip sensors.
		[b]Note:[/b] The current [XRInterface] defines the [param name] for each input. In the case of OpenXR, these are the names of actions in the current action set.
	**/
	@:return_value_meta("float")
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2349060816.)
	@:hash_compatibility(null)
	@:nativeName("get_float")
	public function get_float(name:godot.StringName):Float;
	/**
		Returns a [Vector2] for the input with the given [param name]. This is used for thumbsticks and thumbpads found on many controllers.
		[b]Note:[/b] The current [XRInterface] defines the [param name] for each input. In the case of OpenXR, these are the names of actions in the current action set.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3100822709.)
	@:hash_compatibility(null)
	@:nativeName("get_vector2")
	public function get_vector2(name:godot.StringName):godot.Vector2;
	/**
		Returns the hand holding this controller, if known.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(4181770860.)
	@:hash_compatibility(null)
	@:nativeName("get_tracker_hand")
	public function get_tracker_hand():godot.XRPositionalTracker_TrackerHand;
	/**
		Signal arguments: (action_name: String)
		
		Emitted when a button on this controller is pressed.
	**/
	@:signal
	@:nativeName("button_pressed")
	@:signal_arg(0, "action_name", "String")
	public var button_pressed : godot.Signal;
	/**
		Signal arguments: (action_name: String)
		
		Emitted when a button on this controller is released.
	**/
	@:signal
	@:nativeName("button_released")
	@:signal_arg(0, "action_name", "String")
	public var button_released : godot.Signal;
	/**
		Signal arguments: (action_name: String, value: float)
		
		Emitted when a trigger or similar input on this controller changes value.
	**/
	@:signal
	@:nativeName("input_float_changed")
	@:signal_arg(0, "action_name", "String")
	@:signal_arg(1, "value", "float")
	public var input_float_changed : godot.Signal;
	/**
		Signal arguments: (action_name: String, value: Vector2)
		
		Emitted when a thumbstick or thumbpad on this controller is moved.
	**/
	@:signal
	@:nativeName("input_vector2_changed")
	@:signal_arg(0, "action_name", "String")
	@:signal_arg(1, "value", "Vector2")
	public var input_vector2_changed : godot.Signal;
	/**
		Signal arguments: (role: String)
		
		Emitted when the interaction profile on this controller is changed.
	**/
	@:signal
	@:nativeName("profile_changed")
	@:signal_arg(0, "role", "String")
	public var profile_changed : godot.Signal;
}