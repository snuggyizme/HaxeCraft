import h3d.Vector;

class Obj3D extends Obj {
	public var pos(default, set) = new Vector(0.0, 0.0, 0.0);
	public var x(default, set): Float;
	public var y(default, set): Float;
	public var z(default, set): Float;

	private inline function set_pos(value: Vector) : Vector {
		x = value.x;
		y = value.y;
		z = value.z;
		return value;
	}

	private inline function set_x(value: Float) : Float {
		pos.x = value;
		return value;
	}

	private inline function set_y(value: Float) : Float {
		pos.y = value;
		return value;
	}

	private inline function set_z(value: Float) : Float {
		pos.z = value;
		return value;
	}
}