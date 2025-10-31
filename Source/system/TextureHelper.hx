package system;

import lime.app.Event;
import peote.view.Buffer;
import peote.view.TextureData;
import peote.view.Load;
import peote.view.Texture;
import peote.view.Program;

typedef TData = {
	program:Program,
	buffer:Buffer<Sprite>,
	texture:Texture
}

class TextureHelper {
	public static var texturePrograms:Map<String, TData>;

	// Tbh, idk if this will work, Load.image is asynchronously, so this can help
	public static var cacheElements:Map<String, Array<Sprite>>;

	public static function init() {
		texturePrograms = new Map();
		cacheElements = new Map();
	}

	public static function checkIfTextureIsLoaded(path:String):Bool {
		if (!texturePrograms.exists(path)) {
			// It prevents from creating the texture like 100 times
			texturePrograms.set(path, null);
			Load.image(path, true, null, img -> {
				var texture:Texture = Texture.fromData(TextureData.RGBAfrom(img));
				var buffer:Buffer<Sprite> = new Buffer<Sprite>(100, 0);
				var program:Program = new Program(buffer);

				program.setTexture(texture);

				var data:TData = {
					program: program,
					texture: texture,
					buffer: buffer
				};

				texturePrograms.set(path, data);

				Main.display.addProgram(program);

				if (cacheElements.exists(path)) {
					var nextArr:Array<Sprite> = cacheElements.get(path);

					for (elm in nextArr) {
						elm.width = texture.width;
						elm.height = texture.height;
						buffer.addElement(elm);
					}

					cacheElements.set(path, []);
				}
			});

			return false;
		}

		if (texturePrograms.get(path) == null)
			return false;

		return true;
	}

	public static function cacheElm(path:String, elm:Sprite) {
		if (!cacheElements.exists(path))
			cacheElements.set(path, []);

		cacheElements.get(path).push(elm);
	}

	public static function appendToBuffer(path:String, elm:Sprite) {
		if (!texturePrograms.exists(path))
			throw "Trying to append to a buffer that is'nt created yet";

		var p = texturePrograms.get(path);
		p.buffer.addElement(elm);
		elm.width = p.texture.width;
		elm.height = p.texture.height;
	}

	public static function update() {
		for (d in texturePrograms) {
			if (d != null) {
				d.buffer.update(); 
				d.program.update();
			}
		}
	}

	public static function clear() {
		for (d in texturePrograms) {
			Main.display.removeProgram(d.program);
			d.texture.dispose();
			d.buffer.clear();
		}

		texturePrograms.clear();
	}
}
