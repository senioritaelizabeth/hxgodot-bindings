package;

import haxe.Json;
import haxe.macro.Expr.TypeDefinition;
import sys.io.File;
import sys.FileSystem;

using StringTools;

typedef GodotRelease = {tag:String, assetId:String};

class BuildPublish {
	static final RELEASES_URL = "https://api.github.com/repos/godotengine/godot/releases";
	static final TEMP_DIR = "temp_godot";
	static final ZIP_PATH = "godot.zip";

	static var haxelib_json = {
		"name": "hxgodot-bindings",
		"url": "https://github.com/senioritaelizabeth/hxgodot-bindings",
		"license": "MIT",
		"tags": ["bindings"],
		"description": "Godot.",
		"version": "0.0.0",
		"classPath": "src/",
		"releasenote": "....",
		"contributors": ["SomeRanDev", "senioritaelizabeth"],
		"dependencies": {}
	}

	static var env:Map<String, String> = new Map();
	static var os:String = Sys.systemName().toLowerCase();
	static var cur_version:String = "0.0.0";

	static function main() {
		#if !noreturn
		return;
		#end

		loadEnv(".env");

		var releases = ensureGodot();
		if (releases.length == 0) {
			Sys.println("No encontré releases de Godot para tu OS. Revisa tu conexión o el token.");
			return;
		}

		var selected = selectVersion(releases);
		cur_version = selected.tag;
		start(selected);
	}

	static function loadEnv(path:String) {
		if (!FileSystem.exists(path))
			return;
		for (line in File.getContent(path).split("\n")) {
			var l = line.trim();
			if (l == "" || l.startsWith("#"))
				continue;
			var idx = l.indexOf("=");
			if (idx == -1)
				continue;
			env.set(l.substr(0, idx).trim(), l.substr(idx + 1).trim());
		}
	}

	static function ensureGodot():Array<GodotRelease> {
		trace('Buscando versiones de Godot...');
		var list:Array<GodotRelease> = [];

		var req = new haxe.Http(RELEASES_URL);
		req.addHeader("User-Agent", "hxgodot-bindings");
		req.addHeader("Accept", "application/vnd.github.v3+json");
		if (env.exists("GITHUB_TOKEN"))
			req.addHeader("Authorization", "token " + env.get("GITHUB_TOKEN"));

		req.onData = function(data) {
            var parser = new json2object.JsonParser<Array<GithubRelease>>(); // Creating a parser for Cls class
            parser.fromJson(data, "filename"); // Parsing a string. A filename is specified for errors
            var releases:Array<GithubRelease> = parser.value;
			for (release in releases) {
				for (asset in release.assets) {
					var name:String = asset.name;
					if (name.contains('mono'))
						continue;
					var matches = (os == "windows" && name.indexOf("win64") != -1)
						|| (os == "linux" && name.indexOf("linux.x86_64") != -1)
						|| (os == "mac" && name.indexOf("osx.universal") != -1);
					if (matches) {
						list.push({tag: release.tag_name, assetId: Std.string(asset.id)});
						break;
					}
				}
			}
          
			
		}
		req.onError = function(error) trace('Error obteniendo releases: ' + error);
		req.request(false);

		return list;
	}

	static function selectVersion(releases:Array<GodotRelease>):GodotRelease {
		for (arg in Sys.args()) {
			if (arg.startsWith("--version=")) {
				var wanted = arg.substr("--version=".length);
				for (r in releases)
					if (r.tag == wanted)
						return r;
				trace('No existe la versión "$wanted", te dejo escoger de la lista.');
			}
		}

		Sys.println("Selecciona una versión de Godot:");
		for (i in 0...releases.length)
			Sys.println('  [$i] ${releases[i].tag}');
		Sys.print("> ");

		var choice = Std.parseInt(Sys.stdin().readLine());
		if (choice == null || choice < 0 || choice >= releases.length) {
			trace('Selección inválida, uso la más reciente (${releases[0].tag}).');
			return releases[0];
		}
		return releases[choice];
	}

	static function start(selected:GodotRelease) {
		if (!FileSystem.exists(ZIP_PATH) && !FileSystem.exists(TEMP_DIR)) {
			download_godot(selected.assetId);
		}
		if (FileSystem.exists(ZIP_PATH) && !FileSystem.exists(TEMP_DIR)) {
			trace('Descomprimiendo Godot...');
			unzip(ZIP_PATH, TEMP_DIR);
		}

		var ex = FileSystem.absolutePath(find_exe(TEMP_DIR));
		if (ex == FileSystem.absolutePath(TEMP_DIR + "/unknown") || !FileSystem.exists(ex)) {
			trace('No encontré el ejecutable de Godot dentro de $TEMP_DIR.');
			return;
		}

		trace('Godot version: ' + cur_version);

		final versionArray = cur_version.replace("v", "").split(".");
		final majorVersion = Std.parseInt(versionArray[0]) ?? 4;
		final minorVersion = Std.parseInt(versionArray[1]) ?? 2;
		final is4_2orAbove = majorVersion > 4 || (majorVersion == 4 && minorVersion >= 2);
		final dumpType = is4_2orAbove ? "--dump-extension-api-with-docs" : "--dump-extension-api";

		Sys.command('"' + ex + '" ' + dumpType + ' --headless');

		final haxeTypes:Array<TypeDefinition> = godot.Bindings.generate('extension_api.json');

		deleteRecursive("project_template");
		FileSystem.createDirectory("project_template");
		FileSystem.createDirectory("project_template/src");

		godot.Bindings.output("project_template/src/", haxeTypes);

		haxelib_json.version = cur_version;
		find_dupe(["public", "static"], "project_template/src");

		File.saveContent("project_template/haxelib.json", haxe.Json.stringify(haxelib_json, null, "  "));

		// limpieza de temporales, solo queda project_template/
		trace('Limpiando temporales...');
		deleteRecursive(TEMP_DIR);
		if (FileSystem.exists(ZIP_PATH))
			FileSystem.deleteFile(ZIP_PATH);
		if (FileSystem.exists("extension_api.json"))
			FileSystem.deleteFile("extension_api.json");

		trace('Listo. Salió en project_template/.');
        trace('Publicando en git...');
        // cwd to project_templ ate
        Sys.setCwd("project_template");
        Sys.command('git init');
        Sys.command('git branch -M ' + cur_version);

        Sys.command('git add .');
        Sys.command('git commit -m "Release ' + cur_version + '"');
        Sys.command('git tag ' + cur_version);
        Sys.command('git remote add origin https://github.com/senioritaelizabeth/hxgodot-bindings');
        // set branch with the current version
        Sys.command('git push -u origin ' + cur_version + ' --force');
    }

	static function find_dupe(key:Array<String>, path:String) {
		for (file in FileSystem.readDirectory(path)) {
			var full_path = path + "/" + file;
			if (FileSystem.isDirectory(full_path)) {
				find_dupe(key, full_path);
			} else {
				var content = File.getContent(full_path);
				for (k in key) {
					if (content.indexOf(k + " " + k) != -1) {
						trace('Duplicado "$k" en $full_path');
					}
				}
			}
		}
	}

	static function find_exe(_path:String):String {
		var _extension = os == "windows" ? ".exe" : "";
		for (file in FileSystem.readDirectory(_path)) {
			var full_path = _path + "/" + file;
			if (file == 'Api' || file == 'Tools')
				continue;
			if (FileSystem.isDirectory(full_path)) {
				var exe_path = find_exe(full_path);
				if (exe_path != "unknown")
					return exe_path;
			} else {
				var lower = file.toLowerCase();
				var matchesExt = _extension != "" ? lower.endsWith(_extension) : true;
				if (matchesExt && lower.indexOf("godot") != -1)
					return full_path;
			}
		}
		return "unknown";
	}

	public static function unzip(_path:String, _dest:String, ignoreRootFolder:String = "") {
		var _in_file = File.read(_path);
		var _entries = haxe.zip.Reader.readZip(_in_file);
		_in_file.close();
        FileSystem.createDirectory(_dest);
		for (_entry in _entries) {
			var fileName = _entry.fileName;
			if (fileName.charAt(0) != "/" && fileName.charAt(0) != "\\" && fileName.split("..").length <= 1) {
				var dirs = ~/[\/\\]/g.split(fileName);
				if ((ignoreRootFolder != "" && dirs.length > 1) || ignoreRootFolder == "") {
					if (ignoreRootFolder != "")
						dirs.shift();
					var path = "";
					var file = dirs.pop();
					for (d in dirs) {
						path += d;
						FileSystem.createDirectory(_dest + "/" + path);
						path += "/";
					}
					if (file == "") {
						if (path != "")
							continue;
					}
					path += file;
					var data = haxe.zip.Reader.unzip(_entry);
					var f = File.write(_dest + "/" + path, true);
					f.write(data);
					f.close();
				}
			}
		}
		trace('Descomprimido en $_dest');
	}

	static function download_godot(assetId:String) {
		trace('Obteniendo URL de descarga...');
		var metaReq = new haxe.Http("https://api.github.com/repos/godotengine/godot/releases/assets/" + assetId);
		metaReq.addHeader("User-Agent", "hxgodot-bindings");
		metaReq.addHeader("Accept", "application/vnd.github.v3+json");
		if (env.exists("GITHUB_TOKEN"))
			metaReq.addHeader("Authorization", "token " + env.get("GITHUB_TOKEN"));

		var downloadUrl:String = null;
		metaReq.onData = function(data)  {
            var parser = new json2object.JsonParser<GithubAsset>(); // Creating a parser for Cls class
            parser.fromJson(data, "filename"); // Parsing a string. A filename is specified for errors management
            downloadUrl = parser.value.browser_download_url;
        }
		metaReq.onError = function(e) trace('Error: ' + e);
		metaReq.request(false);

		if (downloadUrl == null) {
			trace('No se pudo obtener la URL de descarga.');
			return;
		}
        trace('URL de descarga: $downloadUrl');
		trace('Descargando Godot...');
		// var fileReq = new haxe.Http(downloadUrl);
		// fileReq.addHeader("User-Agent", "hxgodot-bindings");

		// fileReq.onBytes = function(bytes) {
		// 	File.saveBytes(ZIP_PATH, bytes);
		// 	trace('Descarga completa.');
		// }
		// fileReq.onError = function(e) {
		// 	trace('Error descargando: ' + e);
        //     Sys.exit(1);
		// }
		// fileReq.request(false);
        Sys.command('curl -L -o ' + ZIP_PATH + ' ' + downloadUrl);
	}

	static function deleteRecursive(path:String) {
		if (!FileSystem.exists(path))
			return;
		if (FileSystem.isDirectory(path)) {
			for (entry in FileSystem.readDirectory(path)) {
				deleteRecursive(path + "/" + entry);
			}
			FileSystem.deleteDirectory(path);
		} else {
			FileSystem.deleteFile(path);
		}
	}
}
