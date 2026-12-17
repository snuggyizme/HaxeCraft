package world;

import h3d.scene.Mesh;
import h3d.prim.Polygon;
import h3d.col.Point;
import haxe.Int32;
import h3d.Vector;

class Chunk extends Obj3D {
	public static inline var DIMENSION: Int = 16;
	public static inline var DIMENSION_CUBED: Int = DIMENSION * DIMENSION * DIMENSION;
	
	private var blocks: Array<Int32>; // Use getBlock/setBlock //
	public var mesh: Mesh;
	
	public function new(initPos: Vector) : Void {
		this.pos = initPos; // Greyness of doom

		blocks = [];
		blocks.resize(DIMENSION * DIMENSION * DIMENSION);
	}

	// Get block + metadata
	public inline function getBlockData(x: Int, y: Int, z: Int) : Int32 {
		return blocks[x + DIMENSION * (y + DIMENSION * z)];
	}

	// Get block
	public inline function getBlock(x: Int, y: Int, z: Int) : Int {
		return BlockData.getID(getBlockData(x, y, z));
	}

	// Set block + metadata
	public inline function setBlockData(x: Int, y: Int, z: Int, value: Int32) : Void {
		blocks[x + DIMENSION * (y + DIMENSION * z)] = value;
		buildMesh();
	}

	// Set block
	public inline function setBlock(x: Int, y: Int, z: Int, id: Int) {
		blocks[x + DIMENSION * (y + DIMENSION * z)] = BlockData.create(id, 0);
		buildMesh();
	}

	// Set whole array. Block + metadata
	public inline function setBlockDataArray(newBlocks: Array<Int32>) : Void {
		blocks = newBlocks;
		buildMesh();
	}

	// Set whole array
	public inline function setBlockArray(newBlocks: Array<Int>) : Void {
		blocks = [for (i in 0...newBlocks.length) BlockData.create(newBlocks[i], 0)];
		buildMesh();
	}

	public inline function isInBounds(x: Int, y: Int, z: Int) : Bool {
		return (
			x >= 0 && x < DIMENSION &&
			y >= 0 && y < DIMENSION &&
			z >= 0 && z < DIMENSION
		);
	}

	public inline function isSolid(x: Int, y: Int, z: Int) : Bool {
		if ( ! isInBounds(x, y, z) ) { return false; } // All chunk borders will be meshed, sorry lads but I'm too dumb

		return BlockRegistry.definitions[getBlock(x, y, z)].solid;
	}

	public function buildMesh() : Void {
		var points: Array<Point> = [];
		
		function add(a: Point, b: Point, c: Point, d: Point) : Void {
			points.concat([a, b, c, a, c, d]);
		}

		for (x in 0...DIMENSION) {
			for (y in 0...DIMENSION) {
				for (z in 0...DIMENSION) {
					// Skip air
					if ( ! isSolid(x, y, z) ) { continue; }

					if ( ! isSolid(x - 1, y, z) ) {
						add(
							new Point(x, y, z),
							new Point(x, y, z + 1),
							new Point(x, y + 1, z + 1),
							new Point(x, y + 1, z),
						);
					}

					if ( ! isSolid(x + 1, y, z) ) {
						add(
							new Point(x + 1, y, z),
							new Point(x + 1, y + 1, z),
							new Point(x + 1, y + 1, z + 1),
							new Point(x + 1, y, z + 1),
						);
					}

					if ( ! isSolid(x, y - 1, z) ) {
						add(
							new h3d.col.Point(x, y, z),
							new h3d.col.Point(x + 1, y, z),
							new h3d.col.Point(x + 1, y, z + 1),
							new h3d.col.Point(x, y, z + 1),
						);
					}

					if ( ! isSolid(x, y + 1, z) ) {
						add(
							new h3d.col.Point(x, y + 1, z),
							new h3d.col.Point(x, y + 1, z + 1),
							new h3d.col.Point(x + 1, y + 1, z + 1),
							new h3d.col.Point(x + 1, y + 1, z),
						);
					}

					if ( ! isSolid(x, y, z - 1) ) {
						add(
							new h3d.col.Point(x, y, z),
							new h3d.col.Point(x, y + 1, z),
							new h3d.col.Point(x + 1, y + 1, z),
							new h3d.col.Point(x + 1, y, z),
						);
					}

					if ( ! isSolid(x, y, z + 1) ) {
						add(
							new h3d.col.Point(x, y, z + 1),
							new h3d.col.Point(x + 1, y, z + 1),
							new h3d.col.Point(x + 1, y + 1, z + 1),
							new h3d.col.Point(x, y + 1, z + 1),
						);
					}
				}
			}
		}

		var primative = new Polygon(points);
		primative.addNormals();

		if ( mesh == null ) {
			mesh = new Mesh(primative);
		}
		else {
			mesh = new Mesh(primative);
		}

		mesh.setPosition(pos.x * DIMENSION, pos.y * DIMENSION, pos.z * DIMENSION);
	}
}