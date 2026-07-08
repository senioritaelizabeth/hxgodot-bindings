/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("GLTFObjectModelProperty.GLTFObjectModelType") #end @:is_bitfield(false) extern enum GLTFObjectModelProperty_GLTFObjectModelType {
	/**
		Unknown or not set object model type. If the object model type is set to this value, the real type still needs to be determined.
	**/
	GLTF_OBJECT_MODEL_TYPE_UNKNOWN();
	/**
		Object model type "bool". Represented in the glTF JSON as a boolean, and encoded in a [GLTFAccessor] as "SCALAR". When encoded in an accessor, a value of [code]0[/code] is [code]false[/code], and any other value is [code]true[/code].
	**/
	GLTF_OBJECT_MODEL_TYPE_BOOL();
	/**
		Object model type "float". Represented in the glTF JSON as a number, and encoded in a [GLTFAccessor] as "SCALAR".
	**/
	GLTF_OBJECT_MODEL_TYPE_FLOAT();
	/**
		Object model type "float[lb][rb]". Represented in the glTF JSON as an array of numbers, and encoded in a [GLTFAccessor] as "SCALAR".
	**/
	GLTF_OBJECT_MODEL_TYPE_FLOAT_ARRAY();
	/**
		Object model type "float2". Represented in the glTF JSON as an array of two numbers, and encoded in a [GLTFAccessor] as "VEC2".
	**/
	GLTF_OBJECT_MODEL_TYPE_FLOAT2();
	/**
		Object model type "float3". Represented in the glTF JSON as an array of three numbers, and encoded in a [GLTFAccessor] as "VEC3".
	**/
	GLTF_OBJECT_MODEL_TYPE_FLOAT3();
	/**
		Object model type "float4". Represented in the glTF JSON as an array of four numbers, and encoded in a [GLTFAccessor] as "VEC4".
	**/
	GLTF_OBJECT_MODEL_TYPE_FLOAT4();
	/**
		Object model type "float2x2". Represented in the glTF JSON as an array of four numbers, and encoded in a [GLTFAccessor] as "MAT2".
	**/
	GLTF_OBJECT_MODEL_TYPE_FLOAT2X2();
	/**
		Object model type "float3x3". Represented in the glTF JSON as an array of nine numbers, and encoded in a [GLTFAccessor] as "MAT3".
	**/
	GLTF_OBJECT_MODEL_TYPE_FLOAT3X3();
	/**
		Object model type "float4x4". Represented in the glTF JSON as an array of sixteen numbers, and encoded in a [GLTFAccessor] as "MAT4".
	**/
	GLTF_OBJECT_MODEL_TYPE_FLOAT4X4();
	/**
		Object model type "int". Represented in the glTF JSON as a number, and encoded in a [GLTFAccessor] as "SCALAR". The range of values is limited to signed integers. For [code]KHR_interactivity[/code], only 32-bit integers are supported.
	**/
	GLTF_OBJECT_MODEL_TYPE_INT();
}