function dmgObject(id, dmg, pid)
	-- Instakill soldiers with knife --
	if(object(id, "player") == 5 and player(pid, "weapontype") == 50 and dmg == itemtype(50, "dmg_z1")) then
		parse ("killobject " .. id)
		return 0
	end
	
	-- Instakill normal turrets with wrench --
	if(object(id, "type") == 8 and player(pid, "weapontype") == 74) then
		parse ("killobject " .. id)
		return 0
	end
	
	-- Cannot damage Triple Turrets --
	if(object(id, "type") == 12) then
		return 1
	end
end

addhook("objectdamage", "dmgObject")
