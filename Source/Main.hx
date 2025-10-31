package;

import system.TextureHelper;
import lime.system.System;
import lime.app.Application;
import lime.graphics.RenderContext;
import peote.view.PeoteView;
import peote.view.Display;
import peote.view.Buffer;
import peote.view.Program;

class Main extends Application {
	public static var peote:PeoteView;
	public static var display:Display;

	static var rals:Array<Sprite> = [];
	static var floatSine:Float = 0;

	public function new() {
		super();
	}

	private function onInit():Void {
		peote = new PeoteView(window, window.context.attributes.background);

		display = new Display(0, 0, window.width, window.height, window.context.attributes.background);
		peote.addDisplay(display);

		TextureHelper.init();

		for (i in 0...100){
			rals.push(new Sprite(0 + 50 * i, 0 + 25 * i, "assets/ral.png"));
		}

		peote.start();
	}

	override function onWindowResize(width:Int, height:Int):Void {
		super.onWindowResize(width, height);
		if (display != null) {
			display.width = width;
			display.height = height;
		}
	}

	var previousTime:Float = 0;
	var currentTime:Float = 0;
	var deltaTime:Float = 0;

	public override function render(context:RenderContext):Void {
		if (context.type != WEBGL && context.type != OPENGL && context.type != OPENGLES) {
			throw "Unsupported rendering target: " + context.type;
		}

		if (!preloader.complete)
			return;

		currentTime = System.getTimer();

		deltaTime = (currentTime - previousTime) / 1000.0;
		floatSine += deltaTime;

		if (peote == null)
			onInit();

		for (r in rals){
			r.x += Math.sin(floatSine);
			r.y += Math.cos(floatSine);

			//Sorry semmi
			r.width = 160;
			r.height = 160;
		}

		TextureHelper.update();

		previousTime = System.getTimer();
	}
}
