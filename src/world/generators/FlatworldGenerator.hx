package world.generators;

import Std;
import Math;
import h3d.Vector;

class FlatworldGenerator extends Generator {
	public override function generateBlocks(chunkPos: Vector) : Array<Int> {
		var pos: Vector = chunkPos * Chunk.DIMENSION;

		var blocks: Array<Int> = [for (i in 0...Chunk.DIMENSION_CUBED) BlockRegistry.getBlockID("_")];

		for (x in 0...Chunk.DIMENSION) {
			for (z in 0...Chunk.DIMENSION) {
				for (y in 0...4) {
					blocks[x + Chunk.DIMENSION * (y + Chunk.DIMENSION * z)] = BlockRegistry.getBlockID(
						( (y % 4) == 0 ) ? "bricks" : "bricksChiseled"
					);
				}
			}
		}

		return [];
	}
}