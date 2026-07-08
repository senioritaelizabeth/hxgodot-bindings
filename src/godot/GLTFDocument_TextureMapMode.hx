/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("GLTFDocument.TextureMapMode") #end @:is_bitfield(false) extern enum GLTFDocument_TextureMapMode {
	/**
		Import the texture maps in the glTF file as they are, without trying to fit them into specific texture slots suitable for Godot's built-in materials. This may be desirable if using the glTF file with custom shaders, but may not display correctly with Godot's built-in materials. This is equivalent to the behavior in Godot 4.6 and earlier.
	**/
	TEXTURE_MAP_MODE_DO_NOT_REMAP();
	/**
		Import the texture maps in the glTF file remapped to the most suitable texture slots based on Godot's [StandardMaterial3D] class. This is the default behavior.
	**/
	TEXTURE_MAP_MODE_REMAP_TO_STANDARD_MATERIAL();
}