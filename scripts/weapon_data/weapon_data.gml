function weapon_data(){
	
	enum WeaponID {
		PISTOL,
		PICKAXE,
	}
	
	G WEAPON;
	WEAPON = new Registry();
	
	WEAPON.SetDefaultComponents({
		sprite: sWeapon_Pistol,
		
		shoot: function(){
		},
	});
	
	WEAPON.Register(WeaponID.PISTOL, {
		sprite: sWeapon_Pistol,
	});
	
	WEAPON.Register(WeaponID.PICKAXE, {
		sprite: sWeapon_Pickaxe,
	});
	
}