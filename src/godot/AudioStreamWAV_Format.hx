/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("AudioStreamWAV.Format") #end @:is_bitfield(false) extern enum AudioStreamWAV_Format {
	/**
		8-bit PCM audio codec.
	**/
	FORMAT_8_BITS();
	/**
		16-bit PCM audio codec.
	**/
	FORMAT_16_BITS();
	/**
		Audio is lossily compressed as IMA ADPCM.
	**/
	FORMAT_IMA_ADPCM();
	/**
		Audio is lossily compressed as [url=https://qoaformat.org/]Quite OK Audio[/url].
	**/
	FORMAT_QOA();
}