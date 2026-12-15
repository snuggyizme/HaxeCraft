package world;

class BlockDef {
	public var name: String;
	public var solid: Bool;
	public var transparent: Bool;
	public var texture: Int;
	public var letPunch: Bool;

	public function new(
		name: String, texture: Int = 0, solid: Bool = true, transparent: Bool = false, letPunch: Bool = true
	) : Void {
		this.name = name;
		this.texture = texture;
		this.solid = solid;
		this.transparent = transparent;
		this.letPunch = letPunch;
	}
}