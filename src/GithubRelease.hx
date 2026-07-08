
class GithubRelease {
    public var url:String;
    public var assets_url:String;
    public var upload_url:String;
    public var html_url:String;

    public var id:Int;
    public var node_id:String;

    public var author:GithubAuthor;

    public var tag_name:String;
    public var target_commitish:String;
    public var name:String;

    public var draft:Bool;
    public var immutable:Bool;
    public var prerelease:Bool;

    public var created_at:String;
    public var updated_at:String;
    public var published_at:String;

    public var assets:Array<GithubAsset>;

    public var tarball_url:String;
    public var zipball_url:String;

    public var body:String;
    public var mentions_count:Int;
}