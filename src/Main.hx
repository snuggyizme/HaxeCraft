import world.generators.FlatworldGenerator;
import h3d.Vector;
import world.Chunk;

// pub/priv static inline/override final function

class Main extends hxd.App {
	static function main() : Void {
		new Main();
	}

	override function init() : Void {
		// Setup assorted things
		hxd.Window.getInstance().displayMode = hxd.Window.DisplayMode.Fullscreen; // If you're gonna fuckin work
		
		var testChunk = new Chunk(new Vector(0, 0, 0));
		testChunk.setBlockArray(new FlatworldGenerator().generateBlocks(testChunk.pos));
	}

	override function update(delta: Float) : Void {

	}
}