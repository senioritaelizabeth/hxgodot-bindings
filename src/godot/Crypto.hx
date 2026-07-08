/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The Crypto class provides access to advanced cryptographic functionalities.
	Currently, this includes asymmetric key encryption/decryption, signing/verification, and generating cryptographically secure random bytes, RSA keys, HMAC digests, and self-signed [X509Certificate]s.
	[codeblocks]
	[gdscript]
	var crypto = Crypto.new()
	
	# Generate new RSA key.
	var key = crypto.generate_rsa(4096)
	
	# Generate new self-signed certificate with the given key.
	var cert = crypto.generate_self_signed_certificate(key, "CN=mydomain.com,O=My Game Company,C=IT")
	
	# Save key and certificate in the user folder.
	key.save("user://generated.key")
	cert.save("user://generated.crt")
	
	# Encryption
	var data = "Some data"
	var encrypted = crypto.encrypt(key, data.to_utf8_buffer())
	
	# Decryption
	var decrypted = crypto.decrypt(key, encrypted)
	
	# Signing
	var signature = crypto.sign(HashingContext.HASH_SHA256, data.sha256_buffer(), key)
	
	# Verifying
	var verified = crypto.verify(HashingContext.HASH_SHA256, data.sha256_buffer(), signature, key)
	
	# Checks
	assert(verified)
	assert(data.to_utf8_buffer() == decrypted)
	[/gdscript]
	[csharp]
	using Godot;
	using System.Diagnostics;
	
	Crypto crypto = new Crypto();
	
	// Generate new RSA key.
	CryptoKey key = crypto.GenerateRsa(4096);
	
	// Generate new self-signed certificate with the given key.
	X509Certificate cert = crypto.GenerateSelfSignedCertificate(key, "CN=mydomain.com,O=My Game Company,C=IT");
	
	// Save key and certificate in the user folder.
	key.Save("user://generated.key");
	cert.Save("user://generated.crt");
	
	// Encryption
	string data = "Some data";
	byte[] encrypted = crypto.Encrypt(key, data.ToUtf8Buffer());
	
	// Decryption
	byte[] decrypted = crypto.Decrypt(key, encrypted);
	
	// Signing
	byte[] signature = crypto.Sign(HashingContext.HashType.Sha256, Data.Sha256Buffer(), key);
	
	// Verifying
	bool verified = crypto.Verify(HashingContext.HashType.Sha256, Data.Sha256Buffer(), signature, key);
	
	// Checks
	Debug.Assert(verified);
	Debug.Assert(data.ToUtf8Buffer() == decrypted);
	[/csharp]
	[/codeblocks]
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(true) @:is_instantiable(true) @:api_type("core") @:is_resource(true) @:is_node(false) extern class Crypto extends godot.RefCounted {
	public function new();
	/**
		Generates a [PackedByteArray] of cryptographically secure random bytes with given [param size].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(47165747)
	@:hash_compatibility(null)
	@:nativeName("generate_random_bytes")
	@:argMeta(0, ":meta"("int32"))
	public function generate_random_bytes(@:meta("int32") size:Int):godot.PackedByteArray;
	/**
		Generates an RSA [CryptoKey] that can be used for creating self-signed certificates and passed to [method StreamPeerTLS.accept_stream].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1237515462)
	@:hash_compatibility(null)
	@:nativeName("generate_rsa")
	@:argMeta(0, ":meta"("int32"))
	public function generate_rsa(@:meta("int32") size:Int):godot.CryptoKey;
	/**
		Generates a self-signed [X509Certificate] from the given [CryptoKey] and [param issuer_name]. The certificate validity will be defined by [param not_before] and [param not_after] (first valid date and last valid date). The [param issuer_name] must contain at least "CN=" (common name, i.e. the domain name), "O=" (organization, i.e. your company name), "C=" (country, i.e. 2 lettered ISO-3166 code of the country the organization is based in).
		A small example to generate an RSA key and an X509 self-signed certificate.
		[codeblocks]
		[gdscript]
		var crypto = Crypto.new()
		# Generate 4096 bits RSA key.
		var key = crypto.generate_rsa(4096)
		# Generate self-signed certificate using the given key.
		var cert = crypto.generate_self_signed_certificate(key, "CN=example.com,O=A Game Company,C=IT")
		[/gdscript]
		[csharp]
		var crypto = new Crypto();
		// Generate 4096 bits RSA key.
		CryptoKey key = crypto.GenerateRsa(4096);
		// Generate self-signed certificate using the given key.
		X509Certificate cert = crypto.GenerateSelfSignedCertificate(key, "CN=mydomain.com,O=My Game Company,C=IT");
		[/csharp]
		[/codeblocks]
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(492266173)
	@:hash_compatibility([947314696])
	@:nativeName("generate_self_signed_certificate")
	@:argMeta(1, ":default_value"("\"CN=myserver,O=myorganisation,C=IT\""))
	#if gdscript @:argMeta(1, ":noNullPad"("\"CN=myserver,O=myorganisation,C=IT\"")) #end
	@:argMeta(2, ":default_value"("\"20140101000000\""))
	#if gdscript @:argMeta(2, ":noNullPad"("\"20140101000000\"")) #end
	@:argMeta(3, ":default_value"("\"20340101000000\""))
	#if gdscript @:argMeta(3, ":noNullPad"("\"20340101000000\"")) #end
	public function generate_self_signed_certificate(key:godot.CryptoKey, @:default_value("\"CN=myserver,O=myorganisation,C=IT\"") #if gdscript @:noNullPad("\"CN=myserver,O=myorganisation,C=IT\"") #end issuer_name:String = "\"CN=myserver,O=myorganisation,C=IT\"", @:default_value("\"20140101000000\"") #if gdscript @:noNullPad("\"20140101000000\"") #end not_before:String = "\"20140101000000\"", @:default_value("\"20340101000000\"") #if gdscript @:noNullPad("\"20340101000000\"") #end not_after:String = "\"20340101000000\""):godot.X509Certificate;
	/**
		Sign a given [param hash] of type [param hash_type] with the provided private [param key].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1673662703)
	@:hash_compatibility(null)
	@:nativeName("sign")
	public function sign(hash_type:godot.HashingContext_HashType, hash:godot.PackedByteArray, key:godot.CryptoKey):godot.PackedByteArray;
	/**
		Verify that a given [param signature] for [param hash] of type [param hash_type] against the provided public [param key].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2805902225.)
	@:hash_compatibility(null)
	@:nativeName("verify")
	public function verify(hash_type:godot.HashingContext_HashType, hash:godot.PackedByteArray, signature:godot.PackedByteArray, key:godot.CryptoKey):Bool;
	/**
		Encrypt the given [param plaintext] with the provided public [param key].
		[b]Note:[/b] The maximum size of accepted plaintext is limited by the key size.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2361793670.)
	@:hash_compatibility(null)
	@:nativeName("encrypt")
	public function encrypt(key:godot.CryptoKey, plaintext:godot.PackedByteArray):godot.PackedByteArray;
	/**
		Decrypt the given [param ciphertext] with the provided private [param key].
		[b]Note:[/b] The maximum size of accepted ciphertext is limited by the key size.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2361793670.)
	@:hash_compatibility(null)
	@:nativeName("decrypt")
	public function decrypt(key:godot.CryptoKey, ciphertext:godot.PackedByteArray):godot.PackedByteArray;
	/**
		Generates an [url=https://en.wikipedia.org/wiki/HMAC]HMAC[/url] digest of [param msg] using [param key]. The [param hash_type] parameter is the hashing algorithm that is used for the inner and outer hashes.
		Currently, only [constant HashingContext.HASH_SHA256] and [constant HashingContext.HASH_SHA1] are supported.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2368951203.)
	@:hash_compatibility(null)
	@:nativeName("hmac_digest")
	public function hmac_digest(hash_type:godot.HashingContext_HashType, key:godot.PackedByteArray, msg:godot.PackedByteArray):godot.PackedByteArray;
	/**
		Compares two [PackedByteArray]s for equality without leaking timing information in order to prevent timing attacks.
		See [url=https://paragonie.com/blog/2015/11/preventing-timing-attacks-on-string-comparison-with-double-hmac-strategy]this blog post[/url] for more information.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(1024142237)
	@:hash_compatibility(null)
	@:nativeName("constant_time_compare")
	public function constant_time_compare(trusted:godot.PackedByteArray, received:godot.PackedByteArray):Bool;
}