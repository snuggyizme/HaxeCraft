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

	private function set_pos(value: Vector) : Vector {
		x = value.x;
		y = value.y;
		z = value.z;
		return value;
	}

	private function set_vPos(value: Vector) : Vector {
		vx = value.x;
		vy = value.y;
		vz = value.z;
		return value;
	}

	private function set_x(value: Float) : Float {
		pos.x = value;
		return value;
	}

	private function set_y(value: Float) : Float {
		pos.y = value;
		return value;
	}

	private function set_z(value: Float) : Float {
		pos.z = value;
		return value;
	}

	private function set_vx(value: Float) : Float {
		vPos.x = value;
		return value;
	}

	private function set_vy(value: Float) : Float {
		vPos.y = value;
		return value;
	}

	private function set_vz(value: Float) : Float {
		vPos.z = value;
		return value;
	}
}