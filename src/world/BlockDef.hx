package world;

class BlockDef {
	public var name: String;
	public var solid: Bool;
	public var transparent: Bool;
	public var textures: Array<Int>;
	public var letPunch: Bool;

	public function new(
		name: String, textures: Array<Int>, solid: Bool = true, transparent: Bool = false, letPunch: Bool = true
	) : Void {
		this.name = name;
		this.textures = textures;
		this.solid = solid;
		this.transparent = transparent;
		this.letPunch = letPunch;
	}
}