/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("AnimationMixer.AnimationCallbackModeDiscrete") #end @:is_bitfield(false) extern enum AnimationMixer_AnimationCallbackModeDiscrete {
	/**
		An [constant Animation.UPDATE_DISCRETE] track value takes precedence when blending [constant Animation.UPDATE_CONTINUOUS] or [constant Animation.UPDATE_CAPTURE] track values and [constant Animation.UPDATE_DISCRETE] track values.
	**/
	ANIMATION_CALLBACK_MODE_DISCRETE_DOMINANT();
	/**
		An [constant Animation.UPDATE_CONTINUOUS] or [constant Animation.UPDATE_CAPTURE] track value takes precedence when blending the [constant Animation.UPDATE_CONTINUOUS] or [constant Animation.UPDATE_CAPTURE] track values and the [constant Animation.UPDATE_DISCRETE] track values. This is the default behavior for [AnimationPlayer].
	**/
	ANIMATION_CALLBACK_MODE_DISCRETE_RECESSIVE();
	/**
		Always treat the [constant Animation.UPDATE_DISCRETE] track value as [constant Animation.UPDATE_CONTINUOUS] with [constant Animation.INTERPOLATION_NEAREST]. This is the default behavior for [AnimationTree].
		If a value track has un-interpolatable type key values, it is internally converted to use [constant ANIMATION_CALLBACK_MODE_DISCRETE_RECESSIVE] with [constant Animation.UPDATE_DISCRETE].
		Un-interpolatable type list:
		- [constant @GlobalScope.TYPE_NIL]
		- [constant @GlobalScope.TYPE_NODE_PATH]
		- [constant @GlobalScope.TYPE_RID]
		- [constant @GlobalScope.TYPE_OBJECT]
		- [constant @GlobalScope.TYPE_CALLABLE]
		- [constant @GlobalScope.TYPE_SIGNAL]
		- [constant @GlobalScope.TYPE_DICTIONARY]
		- [constant @GlobalScope.TYPE_PACKED_BYTE_ARRAY]
		[constant @GlobalScope.TYPE_BOOL] and [constant @GlobalScope.TYPE_INT] are treated as [constant @GlobalScope.TYPE_FLOAT] during blending and rounded when the result is retrieved.
		It is same for arrays and vectors with them such as [constant @GlobalScope.TYPE_PACKED_INT32_ARRAY] or [constant @GlobalScope.TYPE_VECTOR2I], they are treated as [constant @GlobalScope.TYPE_PACKED_FLOAT32_ARRAY] or [constant @GlobalScope.TYPE_VECTOR2]. Also note that for arrays, the size is also interpolated.
		[constant @GlobalScope.TYPE_STRING] and [constant @GlobalScope.TYPE_STRING_NAME] are interpolated between character codes and lengths, but note that there is a difference in algorithm between interpolation between keys and interpolation by blending.
	**/
	ANIMATION_CALLBACK_MODE_DISCRETE_FORCE_CONTINUOUS();
}