
event_inherited();

blurBackground = false;

defaultStyle = {
	draggable: false,
	border: false,
	backgroundColor: TRANSPARENT,
}

root = new v_Panel(WIDTH/2, HEIGHT/2, {
	direction: eNodeDirection.COLUMN,
	anchor: eNodeAnchor.TOPCENTER,
	draggable: false,
	
	backgroundColor: #181818,
});
root.isRoot = true;
root.SetDefaultChildrenStyle(defaultStyle);

inventory = new v_Inventory(Player.inventory, 96, 5, {
	spacing: 5,
	background: #101010,
});

root.Push(inventory);

index = root;
show = false;

Process.Push(function(){
	index.SetPosition(WIDTH / 2 - index.width/2, HEIGHT / 2 - index.height/2);
	show = true;
	return true;
});

