/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	Scripts extending this class and implementing its [method _run] method can be executed from the Script Editor's [b]File > Run[/b] menu option (or by pressing [kbd]Ctrl + Shift + X[/kbd]) while the editor is running. This is useful for adding custom in-editor functionality to Godot. For more complex additions, consider using [EditorPlugin]s instead.
	[b]Note:[/b] Extending scripts need to have [code]tool[/code] mode enabled.
	[b]Example:[/b] Running the following script prints "Hello from the Godot Editor!":
	[codeblocks]
	[gdscript]
	@tool
	extends EditorScript
	
	func _run():
	    print("Hello from the Godot Editor!")
	[/gdscript]
	[csharp]
	using Godot;
	
	[Tool]
	public partial class HelloEditor : EditorScript
	{
	    public override void _Run()
	    {
	        GD.Print("Hello from the Godot Editor!");
	    }
	}
	[/csharp]
	[/codeblocks]
	[b]Note:[/b] The script is run in the Editor context, which means the output is visible in the console window started with the Editor (stdout) instead of the usual Godot [b]Output[/b] dock.
	[b]Note:[/b] EditorScript is [RefCounted], meaning it is destroyed when nothing references it. This can cause errors during asynchronous operations if there are no references to the script.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("editor") @:is_resource(true) @:is_node(false) extern class EditorScript extends godot.RefCounted {
	public function new();
	/**
		This method is executed by the Editor when [b]File > Run[/b] is used.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(true)
	@:hash(3218959716.)
	@:hash_compatibility(null)
	@:nativeName("_run")
	public function _run():Void;
	/**
		Makes [param node] root of the currently opened scene. Only works if the scene is empty. If the [param node] is a scene instance, an inheriting scene will be created.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1078189570)
	@:hash_compatibility(null)
	@:nativeName("add_root_node")
	public function add_root_node(node:godot.Node):Void;
	/**
		Returns the edited (current) scene's root [Node]. Equivalent of [method EditorInterface.get_edited_scene_root].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3160264692.)
	@:hash_compatibility(null)
	@:nativeName("get_scene")
	public function get_scene():godot.Node;
	/**
		Returns the [EditorInterface] singleton instance.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1976662476)
	@:hash_compatibility(null)
	@:nativeName("get_editor_interface")
	public function get_editor_interface():godot.EditorInterface;
}