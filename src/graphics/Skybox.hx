package graphics;

import h3d.shader.CubeMap;
import h3d.Vector;
import hxd.Res;
import h3d.prim.Sphere;
import h3d.scene.Scene;
import hxd.res.Image;
import h3d.mat.Texture;
import h3d.scene.Mesh;

class Skybox extends Obj {
	var sky: Mesh;
	var tex: Texture;
	var scene: Scene;
	
	public function new(s3d: Scene) : Void {
		this.scene = s3d;

		var sphere = new Sphere(1, 32, 32);
		sphere.addNormals();
		sky = new Mesh(sphere, null, s3d);
		sky.scale(100);

		tex = new Texture(1024, 1024, [Cube]);

		inline function setFace(face: Int, res: Image) {
			var pix = res.getPixels();
			tex.uploadPixels(pix, 0, face);
		}
		
		setFace(0, Res.skybox.miramar_rt);
		setFace(1, Res.skybox.miramar_lf);
		setFace(2, Res.skybox.miramar_ft);
		setFace(3, Res.skybox.miramar_bk);
		setFace(4, Res.skybox.miramar_up);
		setFace(5, Res.skybox.miramar_dn);

		sky.rotate(Math.PI / 2.0, 0, 0);

		sky.material.mainPass.culling = Front;
		sky.material.mainPass.depthWrite = false;
		sky.material.shadows = false; // evil grey code of doom rrghh
		sky.material.mainPass.enableLights = false;

		sky.material.mainPass.addShader(new CubeMap(tex));
	}

	public override function update(delta:Float) {
		super.update(delta); // Just in case, just in case....

		var p: Vector = scene.camera.pos;
		sky.setPosition(p.x, p.y, p.z);
	}
}