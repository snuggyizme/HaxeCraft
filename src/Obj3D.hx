import h3d.Vector;

class Obj3D {
	public var pos(default, set) = new Vector(0.0, 0.0, 0.0);
	public var vPos(default, set) = new Vector(0.0, 0.0, 0.0);
	public var x(default, set): Float;
	public var y(default, set): Float;
	public var z(default, set): Float;
	public var vx(default, set): Float;
	public var vy(default, set): Float;
	public var vz(default, set): Float;

	public var coupleVisual: Bool = true;

	/* // Don't need (?)
	private inline function get_pos() : Vector { return pos; }
	private inline function get_vPos() : Vector { return vPos; }
	private inline function get_x() : Float { return x; }
	private inline function get_y() : Float { return y; }
	private inline function get_z() : Float { return z; }
	private inline function get_vx() : Float { return vx; }
	private inline function get_vy() : Float { return vy; }
	private inline function get_vz() : Float { return vz; }
	*/

	private inline function set_pos(value: Vector) : Vector {
		x = value.x;
		y = value.y;
		z = value.z;
		// pos = value;
		return value;
	}

	private inline function set_vPos(value: Vector) : Vector {
		vx = value.x;
		vy = value.y;
		vz = value.z;
		// vPos = value;
		return value;
	}

	private inline function set_x(value: Float) : Float {
		// x = value;
		pos.x = value;
		if ( coupleVisual ) vx = value;
		return value;
	}

	private inline function set_y(value: Float) : Float {
		// y = value;
		pos.y = value;
		if ( coupleVisual ) vy = value;
		return value;
	}

	private inline function set_z(value: Float) : Float {
		// z = value;
		pos.z = value;
		if ( coupleVisual ) vz = value;
		return value;
	}

	private inline function set_vx(value: Float) : Float {
		// vx = value;
		vPos.x = value;
		return value;
	}

	private inline function set_vy(value: Float) : Float {
		// vy = value;
		vPos.y = value;
		return value;
	}

	private inline function set_vz(value: Float) : Float {
		// vz = value;
		vPos.z = value;
		return value;
	}
	
	public function init() : Void {}
	public function update(_delta: Float) : Void {}
	public function fixedUpdate(_delta: Float) : Void {}
}