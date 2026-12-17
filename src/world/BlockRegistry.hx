package world;

class BlockRegistry {
	// REMEMBER: Textures = -X, +X, -Y, +Y, -Z, +Z
	// REMEMBER: 

	public static var definitions: Map<Int, BlockDef> = [
		0 => new BlockDef("Air", [for (i in 0...6) 2], false, true, false),
		1 => new BlockDef("Red Bricks", [for (i in 0...6) 0]),
		2 => new BlockDef("Chiseled Red Bricks", [1, 1, 1, 1, 0, 1]),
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