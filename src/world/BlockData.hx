package world;

import haxe.Int32;

class BlockData {
	public static inline var ID_MASK: Int = 0x3FFF;
	public static inline var META_MASK: Int = 0x3FFFF;

	public static inline function create(id: Int, meta: Int) : Int32 {
		return (meta << 14 ) | id;
	}

	public static inline function getID(data: Int32) : Int {
		return data & ID_MASK;
	}

	public static inline function getMeta(data: Int32) : Int {
		return (data >>> 14) & META_MASK;
	}
}
