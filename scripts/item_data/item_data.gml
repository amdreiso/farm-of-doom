function weapon_data(){
	enum ItemType {
		BLANK,
		WEAPON,
		MATERIAL,
	}
	
	enum ItemID {
		SHOTGUN,
		AXE,
		WOOD,
	}
	
	G ITEM;
	ITEM = new Registry();
	
	ITEM.SetDefaultComponents({
		sprite: -1,
		icon: -1,
		translation_key: "",
		type: ItemType.BLANK,
		show_in_hand: true,
		
		shoot: function(){
		},
	});
	
	ITEM.Register(ItemID.SHOTGUN, {
		sprite: sWeapon_Pistol,
		icon: sItem_Shotgun,
		type: ItemType.WEAPON,
		
		translation_key: "shotgun",
		
		bullet_count: 1,
		damage: 1,
		damage_falloff: 0,
		cooldown: 30,
		precision: 0,
		recoil: 1,
		automatic: false,
	});
	
	ITEM.Register(ItemID.AXE, {
		sprite: sWeapon_Pickaxe,
		icon: sItem_Axe,
		translation_key: "axe",
	});
	
	ITEM.Register(ItemID.WOOD, {
		sprite: sTex_Wood,
		icon: sItem_Wood,
		type: ItemType.MATERIAL,
		show_in_hand: false,
		
		translation_key: "wood",
	});
	
}

