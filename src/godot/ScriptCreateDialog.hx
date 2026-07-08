/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The [ScriptCreateDialog] creates script files according to a given template for a given scripting language. The standard use is to configure its fields prior to calling one of the [method Window.popup] methods.
	[codeblocks]
	[gdscript]
	func _ready():
	    var dialog = ScriptCreateDialog.new();
	    dialog.config("Node", "res://new_node.gd") # For in-engine types.
	    dialog.config("\"res://base_node.gd\"", "res://derived_node.gd") # For script types.
	    dialog.popup_centered()
	[/gdscript]
	[csharp]
	public override void _Ready()
	{
	    var dialog = new ScriptCreateDialog();
	    dialog.Config("Node", "res://NewNode.cs"); // For in-engine types.
	    dialog.Config("\"res://BaseNode.cs\"", "res://DerivedNode.cs"); // For script types.
	    dialog.PopupCentered();
	}
	[/csharp]
	[/codeblocks]
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("editor") @:is_resource(false) @:is_node(true) extern class ScriptCreateDialog extends godot.ConfirmationDialog {
	public function new();
	/**
		Prefills required fields to configure the ScriptCreateDialog for use.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(869314288)
	@:hash_compatibility([4210001628.])
	@:nativeName("config")
	@:argMeta(2, ":default_value"("true"))
	#if gdscript @:argMeta(2, ":noNullPad"("true")) #end
	@:argMeta(3, ":default_value"("true"))
	#if gdscript @:argMeta(3, ":noNullPad"("true")) #end
	public function config(inherits:String, path:String, @:default_value("true") #if gdscript @:noNullPad("true") #end built_in_enabled:Bool = true, @:default_value("true") #if gdscript @:noNullPad("true") #end load_enabled:Bool = true):Void;
	/**
		Signal arguments: (script: Script)
		
		Emitted when the user clicks the OK button.
	**/
	@:signal
	@:nativeName("script_created")
	@:signal_arg(0, "script", "Script")
	public var script_created : godot.Signal;
}