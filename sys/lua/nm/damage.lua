local SOLDIER_ID = 5
local TURRET_ID = 8
local TRIPLE_TURRET_ID = 12

local KNIFE_ID = 50
local WRENCH_ID = 74

function damage_object(id, dmg, pid)
	-- Instakill soldiers with knife --
	if(object(id, "player") == SOLDIER_ID and player(pid, "weapontype") == KNIFE_ID and dmg == itemtype(KNIFE_ID, "dmg_z1")) then
		parse ("killobject " .. id)
		return 0
	end
	
	-- Instakill normal turrets with wrench --
	if(object(id, "type") == TURRET_ID and player(pid, "weapontype") == WRENCH_ID) then
		parse ("killobject " .. id)
		return 0
	end
	
	-- Cannot damage Triple Turrets --
	if(object(id, "type") == TRIPLE_TURRET_ID) then
		return 1
	end
end

addhook("objectdamage", "damage_object")
