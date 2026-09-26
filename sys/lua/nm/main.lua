dofile("sys/lua/nm/setup.lua")
dofile("sys/lua/nm/players.lua")

-- Local Variables --
local colorId={colWhite="©255255255", colRed="©255000000", colGreen="©000255000", colBlue="©000000255", colYellow="©255255000", colOrange="©255100000"}
local fleshId={" weapons/machete_hit.wav"," materials/flesh2.wav"," weapons/ricmetal1.wav"}
local imageId

-- Global Variables --
gamePlus={bonusHardcore=false,bonusArmor=false,bonusChain=false,bonusFlame=false}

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
addhook("build","noBuild")
function noBuild(id)
	if (not(player(id,"weapontype")==74)) then
		return 0 -- Can place mines --
	else
		msg2(id,colorId.colYellow.."(!) "..colorId.colOrange.."Wrench is only for "..colorId.colRed.."combat!")
		return 1 -- Cannot build turrets, walls, etc. --
	end
end

-- Undestroyable Triple Turret | Instakill soldiers --
addhook("objectdamage", "dmgObject")
function dmgObject(id,dmg,pid)

	-- Instakill soldiers with knife --
	if(object(id, "player")==5 and player(pid, "weapontype")==50 and dmg==itemtype(50, "dmg_z1")) then
		parse ("killobject "..id)
		return 0
	end
	
	-- Instakill normal turrets with wrench --
	if(object(id, "type")==8 and player(pid, "weapontype")==74) then
		parse ("killobject "..id)
		return 0
	end
	
	-- Cannot damage Triple Turrets --
	if(object(id, "type")==12) then
		return 1
	end
end

-- Teleport Team "t" players "p" to "x,y" (in pixels) | Ex.: teleportTeam(2,96,96) --
function teleportTeam(t,x,y)
	local maxPlayers = tonumber(game("sv_maxplayers"))
	for p=1,maxPlayers,1 do
		if (player(p,"exists")==true) and (player(p,"team")==t) and (player(p,"health")>0) then
			parse ("setpos "..p.." "..x.." "..y)
		end
	end
end
