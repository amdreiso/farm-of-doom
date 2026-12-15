
index	= view_camera[0];

width	= 320; //640 960 1280 1600 | res*4
height	= 180;

setResolution = function(w, h) {
	width = w;
	height = h;
}

zoomPart	= 1;
zoom		= 2;
zoomTo		= zoom;
zoomMax		= 30;
zoomDown	= function() {
	zoom += (zoom < zoomMax) ? zoomPart : 0;
}
zoomUp = function(){
	zoom -= (zoom > zoomPart) ? zoomPart : 0;
}
setZoom = function(value){
	zoom = value;
}

previousTarget = noone;
target = noone;

returnCondition = function(){}
returnToPreviousTarget = function(fn) {
	returnCondition = fn;
}

setTarget = function(obj) {
	previousTarget = target;
	target = obj;
}

defaultFollowSpeed = 0.1;
followSpeed = 0.1;

left	= 0;
right	= 0;
top		= 0;
bottom	= 0;

shakeValue		= 0;
shakePower		= 2;
shakeFalloff	= 0.1;

offset = new Vec2();

inView = function(xx, yy, width, height) {
	var w = width / 2;
	var h = height / 2;
	
	return (
		right > xx - w && left < xx + w &&
		bottom > yy - h && top < yy + h
	);
}
