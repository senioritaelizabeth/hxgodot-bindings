/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
@:cppEnum @:generated_godot_api @:bindings_api_type("global_enum") #if gdscript @:native("ResourceFormatLoader.CacheMode") #end @:is_bitfield(false) extern enum ResourceFormatLoader_CacheMode {
	/**
		Neither the main resource (the one requested to be loaded) nor any of its subresources are retrieved from cache nor stored into it. Dependencies (external resources) are loaded with [constant CACHE_MODE_REUSE].
	**/
	CACHE_MODE_IGNORE();
	/**
		The main resource (the one requested to be loaded), its subresources, and its dependencies (external resources) are retrieved from cache if present, instead of loaded. Those not cached are loaded and then stored into the cache. The same rules are propagated recursively down the tree of dependencies (external resources).
	**/
	CACHE_MODE_REUSE();
	/**
		Like [constant CACHE_MODE_REUSE], but the cache is checked for the main resource (the one requested to be loaded) as well as for each of its subresources. Those already in the cache, as long as the loaded and cached types match, have their data refreshed from storage into the already existing instances. Otherwise, they are recreated as completely new objects.
	**/
	CACHE_MODE_REPLACE();
	/**
		Like [constant CACHE_MODE_IGNORE], but propagated recursively down the tree of dependencies (external resources).
	**/
	CACHE_MODE_IGNORE_DEEP();
	/**
		Like [constant CACHE_MODE_REPLACE], but propagated recursively down the tree of dependencies (external resources).
	**/
	CACHE_MODE_REPLACE_DEEP();
}