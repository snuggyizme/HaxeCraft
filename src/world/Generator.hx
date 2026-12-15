package world;

import h3d.Vector;

abstract class Generator {
	public static function generateBlocks(chunkPos: Vector) : Array<Int> {
		throw "No can do (this is the base Generator class, use a subclass)";
	}
}