-- Player Team | If player chooses T, can't spawn | Mustn't disable --
function chsTeam(id,cteam)
	if (cteam==1) then -- Here, not even bots can spawn as terrorists. Add "(player(id,"bot")==false)" if necessary.
		msg2(id,colorId.colYellow.."(!) "..colorId.colOrange.."Players cannot spawn as "..colorId.colRed.."Terrorists! "..colorId.colOrange.."Please, choose a "..colorId.colBlue.."Counter-Terrorist!")
		return 1
	end
end

-- Player Profile | Loadout | Mustn't disable --
function playerProfile(id)
	-- If player is CT, and is the first spawn then receives full loadout --
	if (player(id,"team")==2) and (player(id,"deaths")<=0) then
		parse ("setmaxhealth "..id.." 100")
		parse ("sethealth "..id.." 100")
		parse ("setarmor "..id.." 100")
		parse ("speedmod "..id.." 2")
		return "1,21,51,59"; -- 1 = USP | 21 = TMP | 51 = HE | 59 = NV --
	end
	-- If player is CT, and respawn after death, punishes by receiving partial loadout, enough to try and get their loot back --
	if (player(id,"team")==2) and (player(id,"deaths")>0) then
		parse ("setmaxhealth "..id.." 100")
		parse ("sethealth "..id.." 80")
		parse ("setarmor "..id.." 20")
		parse ("setammo "..id.." 1 ".." 12 ".."12") -- Full USP + 1 Mag --
		parse ("setammo "..id.." 21 ".." 30 ".."30") -- Full TMP + 1 Mag --
		parse ("speedmod "..id.." 2")
		return "1,21"; -- 1 = USP | 21 = TMP --
	end
end

-- Hit System | Damage Indicator --
function isHit(id,sid,weapon,hpdmg)
	if (player(id,"bot")==false) and (hpdmg>=0 and hpdmg<10) then
		parse ("Shake "..id.." 2") -- Minor damage --
	elseif (player(id,"bot")==false) and (hpdmg>=10) then
		parse ("Shake "..id.." 4") -- Major damage --
		parse ("sv_sound2 "..id..fleshId[math.random(1,3)])
	end
end

-- Don't drop if Friendly Fire or too many deaths | Prevent players killing each other (or themselves) for loot --
function playerDeath(id,iid,sid)
	-- If player dies three times or more, shows a message about their shenanigans, and can't drop anymore --
	if (player(id,"deaths")==3) then
		msg2(id,colorId.colYellow.."(!) "..colorId.colOrange.."You died a lot! You can no longer drop items!!!")
	end
		
	-- If (too many deaths) OR (friendly fire) AND [attacker](Is a player) OR (player suicided) THEN drops nothing --
	if (player(id,"deaths")>3) or (player(id,"team")==(player(iid,"team")) and (iid>=1) or (sid==0)) then
		return 1 -- Cannot drop
	else
		if (player(id,"deaths")<=3) then
			msg2(id,colorId.colYellow.."(!) "..colorId.colOrange.."You died and won't receive full loadout. Go get your trash back, fast!")
		end
		return 0 -- Otherwise, allows drop
	end
end

addhook ("team","chsTeam")
addhook ("spawn","playerProfile")
addhook ("hit","isHit")
addhook ("die","playerDeath")