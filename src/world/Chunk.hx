package world;

import h3d.Vector;

class Chunk {
	public static inline var DIMENSION: Int = 16;
	public static final DIMENSION_VECTOR = new Vector(DIMENSION, DIMENSION, DIMENSION);
	
	public function new() : Void {
		blocks = [];
		blocks.resize(DIMENSION * DIMENSION * DIMENSION);
	}

	public inline function getBlock(x: Int, y: Int, z: Int) : Int {
		return blocks[x + DIMENSION * (y + DIMENSION * z)];
	}

	public inline function setBlock(x: Int, y: Int, z: Int, id: Int) : Void {
		blocks[x + DIMENSION * (y + DIMENSION * z)] = id;
	}

	var blocks: Array<Int>;
}