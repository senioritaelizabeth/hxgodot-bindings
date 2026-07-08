/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("EditorExportPlatform.DebugFlags") #end @:is_bitfield(true) extern enum EditorExportPlatform_DebugFlags {
	/**
		Flag is set if remotely debugged project is expected to use remote file system. If set, [method gen_export_flags] will add [code]--remote-fs[/code] and [code]--remote-fs-password[/code] (if password is set in the editor settings) command line arguments to the list.
	**/
	DEBUG_FLAG_DUMB_CLIENT();
	/**
		Flag is set if remote debug is enabled. If set, [method gen_export_flags] will add [code]--remote-debug[/code] and [code]--breakpoints[/code] (if breakpoints are selected in the script editor or added by the plugin) command line arguments to the list.
	**/
	DEBUG_FLAG_REMOTE_DEBUG();
	/**
		Flag is set if remotely debugged project is running on the localhost. If set, [method gen_export_flags] will use [code]localhost[/code] instead of [member EditorSettings.network/debug/remote_host] as remote debugger host.
	**/
	DEBUG_FLAG_REMOTE_DEBUG_LOCALHOST();
	/**
		Flag is set if "Visible Collision Shapes" remote debug option is enabled. If set, [method gen_export_flags] will add [code]--debug-collisions[/code] command line arguments to the list.
	**/
	DEBUG_FLAG_VIEW_COLLISIONS();
	/**
		Flag is set if Visible Navigation" remote debug option is enabled. If set, [method gen_export_flags] will add [code]--debug-navigation[/code] command line arguments to the list.
	**/
	DEBUG_FLAG_VIEW_NAVIGATION();
}