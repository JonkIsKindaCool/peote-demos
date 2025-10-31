package;

import system.TextureHelper;
import peote.view.Element;

class Sprite implements Element {
	//Rectangle basics
	@posX public var x:Float = 0.0;
	@posY public var y:Float = 0.0;
	@sizeX public var width:Float = 0.0;
	@sizeY public var height:Float = 0.0;
	
	public function new(x:Float, y:Float, path:String) {
		this.x = x;
		this.y = y;

		if (!TextureHelper.checkIfTextureIsLoaded(path)){
			TextureHelper.cacheElm(path, this);
		} else {
			TextureHelper.appendToBuffer(path, this);
		}
	}
}
