package world;

import haxe.Int32;
import h3d.Vector;

class Chunk {
	public static inline var DIMENSION: Int = 16;
	public static inline var DIMENSION_CUBED: Int = DIMENSION * DIMENSION * DIMENSION;
	
	public var pos: Vector;
	private var blocks: Array<Int32>; // Use getBlock/setBlock //

	public function new(pos: Vector) : Void {
		this.pos = pos;

		blocks = [];
		blocks.resize(DIMENSION * DIMENSION * DIMENSION);
	}

	public inline function getBlock(x: Int, y: Int, z: Int) : Int32 {
		return blocks[x + DIMENSION * (y + DIMENSION * z)];
	}

	public inline function setBlock(x: Int, y: Int, z: Int, id: Int) : Void {
		blocks[x + DIMENSION * (y + DIMENSION * z)] = BlockData.create(id, 0);
	}

	public inline function setBlockArray(newBlocks: Array<Int>) : Void {
		blocks = [for (i in 0...newBlocks.length) BlockData.create(newBlocks[i], 0)];
	}

}