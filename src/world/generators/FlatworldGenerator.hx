package world.generators;

import h3d.Vector;

class FlatworldGenerator extends Generator {
	public override function generateBlocks(chunkPos: Vector) : Array<Int> {
		var pos: Vector = chunkPos * Chunk.DIMENSION;

		var blocks: Array<Int> = [];

		for (x in 0...Chunk.DIMENSION) {
			for (z in 0...Chunk.DIMENSION) {
				for (y in 0...4) {
					blocks[x + DIMENSION * (y + DIMENSION * z)] = 
				}
			}
		}

		return [];
	}
}