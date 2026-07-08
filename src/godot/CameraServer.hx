/**
	Generated using Godot Bindings Generator for Haxe.
	https://github.com/SomeRanDev/Haxe-GodotBindingsGenerator
**/
package godot;
/**
	The [CameraServer] keeps track of different cameras accessible in Godot. These are external cameras such as webcams or the cameras on your phone.
	It is notably used to provide AR modules with a video feed from the camera.
	[b]Note:[/b] This class is currently only implemented on Linux, Android, macOS, and iOS. On other platforms no [CameraFeed]s will be available. To get a [CameraFeed] on iOS, the camera plugin from [url=https://github.com/godotengine/godot-ios-plugins]godot-ios-plugins[/url] is required.
**/
@:generated_godot_api @:bindings_api_type("class") @:is_refcounted(false) @:is_instantiable(true) @:api_type("core") @:is_resource(false) @:is_node(false) extern class CameraServer extends godot.Object {
#if use_properties
	/**
		If [code]true[/code], the server is actively monitoring available camera feeds.
		This has a performance cost, so only set it to [code]true[/code] when you're actively accessing the camera.
		[b]Note:[/b] After setting it to [code]true[/code], you can receive updated camera feeds through the [signal camera_feeds_updated] signal.
		[codeblocks]
		[gdscript]
		func _ready():
			CameraServer.camera_feeds_updated.connect(_on_camera_feeds_updated)
			CameraServer.monitoring_feeds = true
		
		func _on_camera_feeds_updated():
			var feeds = CameraServer.feeds()
		[/gdscript]
		[csharp]
		public override void _Ready()
		{
			CameraServer.CameraFeedsUpdated += OnCameraFeedsUpdated;
			CameraServer.MonitoringFeeds = true;
		}
		
		void OnCameraFeedsUpdated()
		{
			var feeds = CameraServer.Feeds();
		}
		[/csharp]
		[/codeblocks]
	**/
	@:index(null)
	@:getter("is_monitoring_feeds")
	@:setter("set_monitoring_feeds")
	public static var monitoring_feeds(get, set) : Bool;
#else

	/**
		If [code]true[/code], the server is actively monitoring available camera feeds.
		This has a performance cost, so only set it to [code]true[/code] when you're actively accessing the camera.
		[b]Note:[/b] After setting it to [code]true[/code], you can receive updated camera feeds through the [signal camera_feeds_updated] signal.
		[codeblocks]
		[gdscript]
		func _ready():
			CameraServer.camera_feeds_updated.connect(_on_camera_feeds_updated)
			CameraServer.monitoring_feeds = true
		
		func _on_camera_feeds_updated():
			var feeds = CameraServer.feeds()
		[/gdscript]
		[csharp]
		public override void _Ready()
		{
			CameraServer.CameraFeedsUpdated += OnCameraFeedsUpdated;
			CameraServer.MonitoringFeeds = true;
		}
		
		void OnCameraFeedsUpdated()
		{
			var feeds = CameraServer.Feeds();
		}
		[/csharp]
		[/codeblocks]
	**/
	@:index(null)
	@:getter("is_monitoring_feeds")
	@:setter("set_monitoring_feeds")
	public static var monitoring_feeds : Bool;
#end
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2586408642.)
	@:hash_compatibility(null)
	@:nativeName("set_monitoring_feeds")
	public static function set_monitoring_feeds(is_monitoring_feeds:Bool):Void;
	@:return_value_meta(null)
	@:is_const(true)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(36873697)
	@:hash_compatibility(null)
	@:nativeName("is_monitoring_feeds")
	public static function get_monitoring_feeds():Bool;
	/**
		Returns the [CameraFeed] corresponding to the camera with the given [param index].
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(361927068)
	@:hash_compatibility(null)
	@:nativeName("get_feed")
	@:argMeta(0, ":meta"("int32"))
	public static function get_feed(@:meta("int32") index:Int):godot.CameraFeed;
	/**
		Returns the number of [CameraFeed]s registered.
	**/
	@:return_value_meta("int32")
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2455072627.)
	@:hash_compatibility(null)
	@:nativeName("get_feed_count")
	public static function get_feed_count():Int;
	/**
		Returns an array of [CameraFeed]s.
	**/
	@:return_value_meta(null)
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(2915620761.)
	@:hash_compatibility(null)
	@:nativeName("feeds")
	public static function feeds():Array<godot.CameraFeed>;
	/**
		Adds the camera [param feed] to the camera server.
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3204782488.)
	@:hash_compatibility(null)
	@:nativeName("add_feed")
	public static function add_feed(feed:godot.CameraFeed):Void;
	/**
		Removes the specified camera [param feed].
	**/
	@:is_const(false)
	@:is_static(false)
	@:is_vararg(false)
	@:is_virtual(false)
	@:hash(3204782488.)
	@:hash_compatibility(null)
	@:nativeName("remove_feed")
	public static function remove_feed(feed:godot.CameraFeed):Void;
	/**
		Signal arguments: (id: int)
		
		Emitted when a [CameraFeed] is added (e.g. a webcam is plugged in).
	**/
	@:signal
	@:nativeName("camera_feed_added")
	@:signal_arg(0, "id", "int")
	public static var camera_feed_added : godot.Signal;
	/**
		Signal arguments: (id: int)
		
		Emitted when a [CameraFeed] is removed (e.g. a webcam is unplugged).
	**/
	@:signal
	@:nativeName("camera_feed_removed")
	@:signal_arg(0, "id", "int")
	public static var camera_feed_removed : godot.Signal;
	/**
		Emitted when camera feeds are updated.
	**/
	@:signal
	@:nativeName("camera_feeds_updated")
	public static var camera_feeds_updated : godot.Signal;
}