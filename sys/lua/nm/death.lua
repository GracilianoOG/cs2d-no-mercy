local colors = require("nm.colors")
local MAX_DEATHS = 3

local function warn_drop_status(id)
  if(player(id, "deaths") <= MAX_DEATHS) then
    local player_deaths = player(id, "deaths")
    local remaining_lives = MAX_DEATHS - player_deaths
    msg2(id, colors.yellow .. "(!) " .. colors.orange .. "You died and won't receive full loadout. Remaining tries: " .. remaining_lives)
  else
		msg2(id, colors.yellow .. "(!) " .. colors.orange .. "You died a lot! You can no longer drop items!!!")
	end
end

function drop_on_death(id, iid, sid)
	local EXCEEDED_DEATHS = player(id, "deaths") > MAX_DEATHS
	local IS_FRIENDLY_FIRE = player(id, "team") == player(iid, "team")
	local IS_PLAYER = iid >= 1
	local ENVIRONMENT_DEATH = sid == 0

  warn_drop_status(id)

	if EXCEEDED_DEATHS or IS_PLAYER and IS_FRIENDLY_FIRE or ENVIRONMENT_DEATH then
		return 1
	else
		return 0
	end
end

addhook("die", "drop_on_death")
