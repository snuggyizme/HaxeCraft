import h3d.Vector;

class Obj3D {
	public var pos(default, set): Vector;
	public var vPos(default, set): Vector;
	public var x(default, set): Float;
	public var y(default, set): Float;
	public var z(default, set): Float;
	public var vx(default, set): Float;
	public var vy(default, set): Float;
	public var vz(default, set): Float;
	public var coupleVisual: Bool = true;

	private inline function set_pos(value: Vector) : Vector {
		x = value.x;
		y = value.y;
		z = value.z;
		return value;
	}

	private inline function set_vPos(value: Vector) : Vector {
		vx = value.x;
		vy = value.y;
		vz = value.z;
		return value;
	}

	private inline function set_x(value: Float) : Float {
		pos.x = value;
		if ( coupleVisual ) vx = value;
		return value;
	}

	private inline function set_y(value: Float) : Float {
		pos.y = value;
		if ( coupleVisual ) vy = value;
		return value;
	}

	private inline function set_z(value: Float) : Float {
		pos.z = value;
		if ( coupleVisual ) vz = value;
		return value;
	}

	private inline function set_vx(value: Float) : Float {
		vPos.x = value;
		return value;
	}

	private inline function set_vy(value: Float) : Float {
		vPos.y = value;
		return value;
	}

	private inline function set_vz(value: Float) : Float {
		vPos.z = value;
		return value;
	}
	
	public function init() : Void {}
	public function update(_delta: Float) : Void {}
	public function fixedUpdate(_delta: Float) : Void {}
}