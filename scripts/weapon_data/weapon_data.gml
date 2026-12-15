function weapon_data(){
	
	enum WeaponID {
		PISTOL
	}
	
	G WEAPON;
	WEAPON = new Registry();
	
	WEAPON.SetDefaultComponents({
		sprite: sWeapon_Pistol,
		
		shoot: function(){
		},
	});
	
	WEAPON.Register(WeaponID.PISTOL, {
		
	});
	
}