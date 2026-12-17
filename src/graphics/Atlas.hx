package graphics;

import h2d.col.Point;

class Atlas {
	static inline var WIDTH: Int = 16;
	static inline var HEIGHT: Int = 16;

	public static inline function getTex(i: Int) : Point {
		return new Point(i % WIDTH, Std.int(i / WIDTH));
	}
}