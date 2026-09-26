local colors = require("nm.colors")
local MAX_DEATHS = 3

local function warnDropStatus(id)
  if (player(id, "deaths") <= MAX_DEATHS) then
    msg2(id, colors.yellow .. "(!) " .. colors.orange .. "You died and won't receive full loadout. Go get your trash back, fast!")
  else
		msg2(id, colors.yellow .. "(!) " .. colors.orange .. "You died a lot! You can no longer drop items!!!")
	end
end

function dropOnDeath(id, iid, sid)
  warnDropStatus(id)
	-- If (too many deaths) OR (friendly fire) AND [attacker](Is a player) OR (player suicided) THEN drops nothing --
	if (player(id, "deaths") > MAX_DEATHS) or (player(id, "team") == (player(iid, "team")) and (iid >= 1) or (sid == 0)) then
		return 1 -- Cannot drop
	else
		return 0 -- Otherwise, allows drop
	end
end

addhook ("die", "dropOnDeath")
