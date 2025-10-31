package;

import peote.view.Program;
import peote.view.Buffer;
import peote.view.TextureData;
import peote.view.Texture;
import peote.view.Load;
import peote.view.Color;
import peote.view.Element;

class Sprite implements Element {
	@posX public var x:Float = 0.0;
	@posY public var y:Float = 0.0;
	@sizeX public var w:Int = 100;
	@sizeY public var h:Int = 100;
	@rotation public var r:Float = 0.0;
	@pivotX public var px:Int = 0;
	@pivotY public var py:Int = 0;
	@color public var c:Color = 0xFFFFFFFF;
	@zIndex public var z:Int = 0;

	@texX public var texX:Int = 0;
	@texY public var texY:Int = 0;
	@texW public var texW:Int = 0;
	@texH public var texH:Int = 0;

	private var texture:Texture;
	private var frameW:Int;
	private var frameH:Int;
	private var frameCount:Int = 1;
	private var frameSpeed:Float = 14.0;
	private var currentFrame:Float = 0.0;

	public var onLoaded:Void->Void;
	public var onFrameChange:Int->Void;

	public function new(frameW:Int, frameH:Int, path:String) {
		this.frameW = frameW;
		this.frameH = frameH;
		this.z = 0;

		Main.spriteBuffer.addElement(this);

		Load.image(path, true, null, img -> {
			texture = Texture.fromData(TextureData.RGBAfrom(img));
			var program:Program = Main.spriteProgram; 

			if (program != null) {
				program.setTexture(texture);
				program.discardAtAlpha(0.1);
			}

			w = frameW;
			h = frameH;
			texW = frameW;
			texH = frameH;

			frameCount = Math.floor(img.width / frameW);
			if (onLoaded != null)
				onLoaded();
		});
	}

	public function update(dt:Float) {
		if (frameCount <= 1)
			return;

		currentFrame += frameSpeed * dt;
		if (Math.floor(currentFrame) >= frameCount)
			currentFrame = 0;

		var newFrame = Math.floor(currentFrame);
		texX = frameW * newFrame;
		texY = 0;

		if (onFrameChange != null)
			onFrameChange(newFrame);
	}

	public function setSpeed(fps:Float) {
		frameSpeed = fps;
	}

	public function setColor(col:Color) {
		c = col;
	}

	public function setScale(scale:Float) {
		w = Std.int(frameW * scale);
		h = Std.int(frameH * scale);
	}

	public function setTexture(tex:Texture, frameCount:Int, ?offsetX:Int = 0, ?offsetY:Int = 0) {
		texture = tex;
		texX = offsetX;
		texY = offsetY;
		this.frameCount = frameCount;
	}
}
