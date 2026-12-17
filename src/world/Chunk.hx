package world;

import hxd.Res;
import h3d.prim.UV;
import graphics.Atlas;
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
		var uvs: Array<UV> = [];

		for (x in 0...DIMENSION) {
			for (y in 0...DIMENSION) {
				for (z in 0...DIMENSION) {
					var blockID: Int = BlockData.getID(getBlock(x, y, z));
					var block: BlockDef = BlockRegistry.definitions[blockID];

					function add(a: Point, b: Point, c: Point, d: Point, i: Int) : Void {
						points = points.concat([a, b, c, a, c, d]);
						
						var basePos = Atlas.getTex(block.textures[i]);

						var u0: Float = (basePos.x) / Atlas.WIDTH;
						var u1: Float = (basePos.x + 1) / Atlas.WIDTH;
						var v0: Float = (basePos.y) / Atlas.HEIGHT;
						var v1: Float = (basePos.y + 1) / Atlas.HEIGHT;

						uvs = uvs.concat([
							new UV(u0, v0),
							new UV(u1, v0),
							new UV(u1, v1),
							new UV(u0, v0),
							new UV(u1, v1),
							new UV(u0, v1),
						]);
					}

					// Skip air
					if ( ! isSolid(x, y, z) ) { continue; }
					
					// -X
					if ( ! isSolid(x - 1, y, z) ) {
						add(
							new Point(x, y, z),
							new Point(x, y, z + 1),
							new Point(x, y + 1, z + 1),
							new Point(x, y + 1, z),
							0
						);
					}

					// +X
					if ( ! isSolid(x + 1, y, z) ) {
						add(
							new Point(x + 1, y, z),
							new Point(x + 1, y + 1, z),
							new Point(x + 1, y + 1, z + 1),
							new Point(x + 1, y, z + 1),
							1
						);
					}

					// -Y
					if ( ! isSolid(x, y - 1, z) ) {
						add(
							new h3d.col.Point(x, y, z),
							new h3d.col.Point(x + 1, y, z),
							new h3d.col.Point(x + 1, y, z + 1),
							new h3d.col.Point(x, y, z + 1),
							2
						);
					}

					// +Y
					if ( ! isSolid(x, y + 1, z) ) {
						add(
							new h3d.col.Point(x, y + 1, z),
							new h3d.col.Point(x, y + 1, z + 1),
							new h3d.col.Point(x + 1, y + 1, z + 1),
							new h3d.col.Point(x + 1, y + 1, z),
							3
						);
					}

					// -Z
					if ( ! isSolid(x, y, z - 1) ) {
						add(
							new h3d.col.Point(x, y, z),
							new h3d.col.Point(x, y + 1, z),
							new h3d.col.Point(x + 1, y + 1, z),
							new h3d.col.Point(x + 1, y, z),
							4
						);
					}

					// +Z
					if ( ! isSolid(x, y, z + 1) ) {
						add(
							new h3d.col.Point(x, y, z + 1),
							new h3d.col.Point(x + 1, y, z + 1),
							new h3d.col.Point(x + 1, y + 1, z + 1),
							new h3d.col.Point(x, y + 1, z + 1),
							5
						);
					}
				}
			}
		}

		var primative = new Polygon(points);
		primative.uvs = uvs;
		primative.addNormals();

		mesh = new Mesh(primative);
		mesh.material.texture = Res.atlas_png.toTexture();

		mesh.setPosition(pos.x * DIMENSION, pos.y * DIMENSION, pos.z * DIMENSION);
	}
}