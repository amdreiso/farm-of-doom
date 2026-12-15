function camera_shake(value, pwr=1, falloff=0.1){
	if (!instance_exists(Camera)) return;
	Camera.shakePower = pwr;
	Camera.shakeValue = value;
	Camera.shakeFalloff = falloff;
}