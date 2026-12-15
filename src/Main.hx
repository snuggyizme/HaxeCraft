// pub/priv static inline/override final function

class Main extends hxd.App {
	static function main() : Void {
		new Main();
	}

	override function init() : Void {
		// Setup assorted things
		hxd.Window.getInstance().displayMode = hxd.Window.DisplayMode.Fullscreen; // If you're gonna fuckin work
		
	}

	override function update(delta: Float) : Void {

	}
}