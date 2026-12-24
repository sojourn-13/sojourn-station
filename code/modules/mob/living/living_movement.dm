/mob/living/movement_delay()

	var/tally = ..()

	if(entanglement)
		//We first shake off are entanglement
		entanglement -= entanglement * 0.45
		//If we are ever negitive or less then 1 then dont bother
		if(entanglement < 1)
			entanglement = 0
		entanglement = round(entanglement)
		tally += entanglement

	//As the fight goes on we get faster and faster
	if(stats.getPerk(PERK_IGA))
		var/datum/perk/cooldown/ignis_gladius_artium/IGA = stats.getPerk(PERK_IGA)
		tally -= IGA.sezionatura / 100
		if(IGA.ammo_shots > 0)
			tally -= IGA.ammo_shots
			IGA.ammo_shots -= 1

	if(stats.getPerk(PERK_NT_SPEARS))
		var/datum/perk/cooldown/nt_spears/spear_arts = stats.getPerk(PERK_NT_SPEARS)
		if(spear_arts.swings)
			tally -= 0.5
			spear_arts.swings -= 1
			if(stats.getPerk(PERK_NT_FURIOSO) && prob(25 * spear_arts.swings) && spear_arts.swings >= 1)
				tally -= 0.5

	if(stats.getPerk(PERK_VEO))
		var/datum/perk/vast_endless_ocean/VEO = stats.getPerk(PERK_VEO)
		if(VEO.footworks)
			tally -= min(VEO.footworks, 3)
			VEO.footworks -= 1


	return tally