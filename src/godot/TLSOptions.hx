/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	TLSOptions abstracts the configuration options for the [StreamPeerTLS] and [PacketPeerDTLS] classes.
	Objects of this class cannot be instantiated directly, and one of the static methods [method client], [method client_unsafe], or [method server] should be used instead.
	[codeblocks]
	[gdscript]
	# Create a TLS client configuration which uses our custom trusted CA chain.
	var client_trusted_cas = load("res://my_trusted_cas.crt")
	var client_tls_options = TLSOptions.client(client_trusted_cas)
	
	# Create a TLS server configuration.
	var server_certs = load("res://my_server_cas.crt")
	var server_key = load("res://my_server_key.key")
	var server_tls_options = TLSOptions.server(server_key, server_certs)
	[/gdscript]
	[/codeblocks]
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(false) @:api_type("core") @:is_resource(true) @:is_node(false) extern class TLSOptions extends godot.RefCounted {
	public function new();
	/**
		Creates a TLS client configuration which validates certificates and their common names (fully qualified domain names).
		You can specify a custom [param trusted_chain] of certification authorities (the default CA list will be used if [code]null[/code]), and optionally provide a [param common_name_override] if you expect the certificate to have a common name other than the server FQDN.
		[b]Note:[/b] On the Web platform, TLS verification is always enforced against the CA list of the web browser. This is considered a security feature.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3565000357.)
	@:hash_compatibility(null)
	@:nativeName("client")
	@:argMeta(0, ":default_value"("null"))
	#if gdscript @:argMeta(0, ":noNullPad"("null")) #end
	@:argMeta(1, ":default_value"("\"\""))
	#if gdscript @:argMeta(1, ":noNullPad"("\"\"")) #end
	public static function client(@:default_value("null") #if gdscript @:noNullPad("null") #end trusted_chain:godot.X509Certificate = null, @:default_value("\"\"") #if gdscript @:noNullPad("\"\"") #end common_name_override:String = "\"\""):godot.TLSOptions;
	/**
		Creates an [b]unsafe[/b] TLS client configuration where certificate validation is optional. You can optionally provide a valid [param trusted_chain], but the common name of the certificates will never be checked. Using this configuration for purposes other than testing [b]is not recommended[/b].
		[b]Note:[/b] On the Web platform, TLS verification is always enforced against the CA list of the web browser. This is considered a security feature.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2090251749)
	@:hash_compatibility(null)
	@:nativeName("client_unsafe")
	@:argMeta(0, ":default_value"("null"))
	#if gdscript @:argMeta(0, ":noNullPad"("null")) #end
	public static function client_unsafe(@:default_value("null") #if gdscript @:noNullPad("null") #end trusted_chain:godot.X509Certificate = null):godot.TLSOptions;
	/**
		Creates a TLS server configuration using the provided [param key] and [param certificate].
		[b]Note:[/b] The [param certificate] should include the full certificate chain up to the signing CA (certificates file can be concatenated using a general purpose text editor).
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(true)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36969539)
	@:hash_compatibility(null)
	@:nativeName("server")
	public static function server(key:godot.CryptoKey, certificate:godot.X509Certificate):godot.TLSOptions;
	/**
		Returns [code]true[/code] if created with [method TLSOptions.server], [code]false[/code] otherwise.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_server")
	public function is_server():Bool;
	/**
		Returns [code]true[/code] if created with [method TLSOptions.client_unsafe], [code]false[/code] otherwise.
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_unsafe_client")
	public function is_unsafe_client():Bool;
	/**
		Returns the common name (domain name) override specified when creating with [method TLSOptions.client].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(201670096)
	@:hash_compatibility(null)
	@:nativeName("get_common_name_override")
	public function get_common_name_override():String;
	/**
		Returns the CA [X509Certificate] chain specified when creating with [method TLSOptions.client] or [method TLSOptions.client_unsafe].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1120709175)
	@:hash_compatibility(null)
	@:nativeName("get_trusted_ca_chain")
	public function get_trusted_ca_chain():godot.X509Certificate;
	/**
		Returns the [CryptoKey] specified when creating with [method TLSOptions.server].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2119971811)
	@:hash_compatibility(null)
	@:nativeName("get_private_key")
	public function get_private_key():godot.CryptoKey;
	/**
		Returns the [X509Certificate] specified when creating with [method TLSOptions.server].
	**/
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1120709175)
	@:hash_compatibility(null)
	@:nativeName("get_own_certificate")
	public function get_own_certificate():godot.X509Certificate;
}