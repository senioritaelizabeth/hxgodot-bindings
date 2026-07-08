/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("SpriteFrames.LoopMode") #end @:is_bitfield(false) extern enum SpriteFrames_LoopMode {
	/**
		The animation plays once and stops when it reaches the end, or the start if played in reverse.
	**/
	LOOP_NONE();
	/**
		The animation restarts from the beginning when it reaches the end, or from the end if played in reverse, repeating continuously.
	**/
	LOOP_LINEAR();
	/**
		The animation alternates direction each time it reaches the end or start, playing forward and then in reverse repeatedly.
		[b]Note:[/b] Both [AnimatedSprite2D] and [AnimatedSprite3D] play the first/last frame for its duration only once at each end of the animation loop (instead of twice, once per forward/backward animation direction).
	**/
	LOOP_PINGPONG();
}