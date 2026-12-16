import world.generators.FlatworldGenerator;
import h3d.Vector;
import world.Chunk;

// pub/priv static inline/override final function :3

class Main extends hxd.App {
	static inline var FIXED_UPDATE_TIME: Float = 1.0 / 60.0;

	static function main() : Void {
		new Main();
	}

	var fixedUpdateDelta: Float = 0.0;
	var updateTargets: Array<Obj3D> = [];

	override function init() : Void {
		trace("Main init");

		// Setup assorted things
		// hxd.Window.getInstance().displayMode = hxd.Window.DisplayMode.Fullscreen; // If you're gonna fuckin work
		
		var testChunk = new Chunk(new Vector(0, 0, 0));
		testChunk.setBlockArray(FlatworldGenerator.generateBlocks(testChunk.pos));
	}

	override function update(delta: Float) : Void {
		fixedUpdateDelta += delta;

		if ( fixedUpdateDelta > FIXED_UPDATE_TIME ) {
			fixedUpdate(fixedUpdateDelta);
			fixedUpdateDelta = 0.0;
		}

		for (obj in updateTargets) { obj.update(delta); }
	}

	function fixedUpdate(delta: Float) : Void {
		for (obj in updateTargets) { obj.fixedUpdate(delta); }
	}
}