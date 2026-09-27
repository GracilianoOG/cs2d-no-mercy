dofile("sys/lua/nm/setup.lua")
dofile("sys/lua/nm/loadout.lua")
dofile("sys/lua/nm/players.lua")
dofile("sys/lua/nm/death.lua")
dofile("sys/lua/nm/damage.lua")

local colors = require("nm.colors")

-- Local Variables --
local imageId

-- Global Variables --
gamePlus = {
	bonusHardcore = false,
	bonusArmor = false,
	bonusChain = false,
	bonusFlame = false,
}

-- Fadeout --
function createImage()
	imageId = image("gfx/block.bmp", 128, 2208, 3)
	imagescale(imageId, 33, 20)
	imagepos(imageId, 128+528, 2208+320, 0)
	imagecolor(imageId, 0, 0, 0)
	timer(12000, "imageFadeout")
end

function imageFadeout()
	tween_alpha(imageId, 800, 0)
end

-- Cannot build with wrench --
addhook("build", "noBuild")
function noBuild(id)
	if(not(player(id, "weapontype") == 74)) then
		return 0 -- Can place mines --
	else
		msg2(id, colors.yellow .. "(!) " .. colors.orange .. "Wrench is only for " .. colors.red .. "combat!")
		return 1 -- Cannot build turrets, walls, etc. --
	end
end

-- Teleport Team "t" players "p" to "x,y" (in pixels) | Ex.: teleportTeam(2,96,96) --
function teleportTeam(team, x, y)
	local maxPlayers = tonumber(game("sv_maxplayers"))
	for player_id = 1, maxPlayers, 1 do
		if(player(player_id, "exists") == true) and (player(player_id, "team") == team) and (player(player_id, "health") > 0) then
			parse ("setpos " .. player_id .. " " .. x .. " " .. y)
		end
	end
end
