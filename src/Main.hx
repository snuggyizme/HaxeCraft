import graphics.Skybox;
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
	var updateTargets: Array<Obj> = [];

	override function init() : Void {
		trace("Main init");

		// Setup assorted things
		hxd.Res.initEmbed();
		// hxd.Window.getInstance().displayMode = hxd.Window.DisplayMode.Fullscreen; // If you're gonna fuckin work
		
		var testChunk = new Chunk(new Vector(0, 0, 0));
		testChunk.setBlockArray(FlatworldGenerator.generateBlocks(testChunk.pos));
		testChunk.buildMesh();
		s3d.addChild(testChunk.mesh);

		s3d.camera.pos.set(10, 10, 8);
		s3d.camera.target.set();
		s3d.camera.fovY = 50.0;
		new h3d.scene.CameraController(s3d).loadFromCamera();

		updateTargets.push(new Skybox(s3d));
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