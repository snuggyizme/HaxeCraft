package world.generators;

import h3d.Vector;

class FlatworldGenerator extends Generator {
	public override function generateBlocks(chunkPos: Vector) : Array<Int> {
		var blocks: Array<Int> = [for (_i in 0...Chunk.DIMENSION_CUBED) BlockRegistry.getBlockID("_")];

		for (x in 0...Chunk.DIMENSION) {
			for (z in 0...Chunk.DIMENSION) {
				for (y in 0...4) {
					blocks[x + Chunk.DIMENSION * (y + Chunk.DIMENSION * z)] = BlockRegistry.getBlockID(
						( (y % 4) == 0 ) ? "bricks" : "bricksChiseled"
					);
				}
			}
		}

		return blocks;
	}
}