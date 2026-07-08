/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("GLTFAccessor.GLTFAccessorType") #end @:is_bitfield(false) extern enum GLTFAccessor_GLTFAccessorType {
	/**
		Accessor type "SCALAR". For the glTF object model, this can be used to map to a single float, int, or bool value, or a float array.
	**/
	TYPE_SCALAR();
	/**
		Accessor type "VEC2". For the glTF object model, this maps to "float2", represented in the glTF JSON as an array of two floats.
	**/
	TYPE_VEC2();
	/**
		Accessor type "VEC3". For the glTF object model, this maps to "float3", represented in the glTF JSON as an array of three floats.
	**/
	TYPE_VEC3();
	/**
		Accessor type "VEC4". For the glTF object model, this maps to "float4", represented in the glTF JSON as an array of four floats.
	**/
	TYPE_VEC4();
	/**
		Accessor type "MAT2". For the glTF object model, this maps to "float2x2", represented in the glTF JSON as an array of four floats.
	**/
	TYPE_MAT2();
	/**
		Accessor type "MAT3". For the glTF object model, this maps to "float3x3", represented in the glTF JSON as an array of nine floats.
	**/
	TYPE_MAT3();
	/**
		Accessor type "MAT4". For the glTF object model, this maps to "float4x4", represented in the glTF JSON as an array of sixteen floats.
	**/
	TYPE_MAT4();
}