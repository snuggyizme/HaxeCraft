package world;

import hxd.fmt.blend.Data.Block;

class BlockRegistry {
	public static var definitions: Map<Int, BlockDef> = [
		0 => new BlockDef("Air", 0, false, true, false),
		1 => new BlockDef("Red Bricks", 1),
		2 => new BlockDef("Chiseled Red Bricks", 2),
	];
	
	public static var ids: Array<String> = [
		"_",
		"bricks",
		"bricksChiseled",
	];

	public static inline function getBlock(stringID: String) : BlockDef {
		return definitions[getBlockID(stringID)];
	}

	public static inline function getBlockID(stringID: String) : Int {
		return ids.indexOf(stringID);
	}
}