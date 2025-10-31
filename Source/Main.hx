package;

import lime.graphics.Image;
import lime.app.Application;
import lime.graphics.RenderContext;
import peote.view.PeoteView;
import peote.view.Display;
import peote.view.Buffer;
import peote.view.Program;
import peote.view.Texture;
import peote.view.TextureData;
import peote.view.TextureFormat;
import peote.view.Load;

class Main extends Application {
	public static var peote:PeoteView;
	public static var display:Display;

	public static var spriteBuffer:Buffer<Sprite>;
	public static var spriteProgram:Program;

	private static var player:Sprite;

	public function new() {
		super();
	}

	private function onInit():Void {
		peote = new PeoteView(window, window.context.attributes.background);

		display = new Display(0, 0, window.width, window.height, window.context.attributes.background);
		peote.addDisplay(display);

		spriteBuffer = new Buffer<Sprite>(100, 0);
		spriteProgram = new Program(spriteBuffer);
		display.addProgram(spriteProgram);

		player = new Sprite(40, 40, "assets/sPlayer.png");
		player.x = 0;
		player.y = 100;

		peote.start();
	}

	override function onWindowResize(width:Int, height:Int):Void {
		super.onWindowResize(width, height);
		if (display != null) {
			display.width = width;
			display.height = height;
		}
	}

	public override function render(context:RenderContext):Void {
		if (context.type != WEBGL && context.type != OPENGL && context.type != OPENGLES) {
			throw "Unsupported rendering target: " + context.type;
		}

		if (!preloader.complete)
			return;

		if (peote == null)
			onInit();

		var dt = 0.016; 
		player.update(dt);
		player.x += 100 * dt;
		spriteBuffer.update();
	}
}
