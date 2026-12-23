package classes.Scenes.Places {
import classes.*;
import classes.GlobalFlags.kACHIEVEMENTS;
import classes.GlobalFlags.kFLAGS;
import classes.Scenes.API.MerchantMenu;
import classes.Scenes.Camp.CampStatsAndResources;
import classes.Scenes.NPCs.JojoScene;
import classes.Scenes.Places.TelAdre.*;
import classes.Scenes.SceneLib;
import classes.display.SpriteDb;

/**
 * The lovely town of Tel Adre
 * @author:
 */
	public class TelAdre extends BaseContent
	{
		public var auntNancy:AuntNancy = new AuntNancy();
		public var bakeryScene:BakeryScene = new BakeryScene();
		public var brooke:Brooke = new Brooke();
		public var cotton:Cotton = new Cotton();
		public var dominika:Dominika = new Dominika();
		public var edryn:Edryn = new Edryn();
		public var frosty:Frosty = new Frosty();
		public var heckel:Heckel = new Heckel();
		public var ifris:Ifris = new Ifris();
		public var jasun:Jasun = new Jasun();
		public var katherine:Katherine = new Katherine();
		public var katherineEmployment:KatherineEmployment = new KatherineEmployment();
		public var katherineThreesome:KatherineThreesome = new KatherineThreesome();
		public var library:Library = new Library();
		public var lottie:Lottie = new Lottie();
		public var maddie:Maddie = new Maddie();
		public var niamh:Niamh = new Niamh();
		public var pablo:PabloScene = new PabloScene();
		public var rubi:Rubi = new Rubi();
		public var scylla:Scylla = new Scylla();
		public var sexMachine:SexMachine = new SexMachine();
		public var umasShop:UmasShop = new UmasShop();

		public var nails:Number = 0;
		public var wood:Number = 0;
		public var stone:Number = 0;

		public function TelAdre()
		{

		}

//const YVONNE_FUCK_COUNTER:int = 437;



public function discoverTelAdre():void {
	clearOutput();
	if(!player.hasStatusEffect(StatusEffects.TelAdre)) {
		outputText("The merciless desert sands grind uncomfortably under your [feet] as you walk the dunes, searching the trackless sands to uncover their mysteries.  All of a sudden, you can see the outline of a small city in the distance, ringed in sandstone walls.  Strangely it wasn't there a few moments before.  It's probably just a mirage brought on by the heat.  Then again, you don't have any specific direction you're heading, what could it hurt to go that way?");
		outputText("\n\nDo you investigate the city in the distance?");
	}
	else {
		outputText("While out prowling the desert dunes you manage to spy the desert city of Tel'Adre again.  You could hike over to it again, but some part of you fears being rejected for being 'impure' once again.  Do you try?");
	}
	doYesNo(encounterTelAdre,endEncounter);
}

//player chose to approach the city in the distance
private function encounterTelAdre():void {
	clearOutput();
	if(!player.hasStatusEffect(StatusEffects.TelAdre)) {
		outputText("You slog through the shifting sands for a long time, not really seeming to get that close.  Just when you're about to give up, you crest a large dune and come upon the walls of the city you saw before.  It's definitely NOT a mirage.  There are sandstone walls at least fifty feet tall ringing the entire settlement, and the only entrance you can see is a huge gate with thick wooden doors.  The entrance appears to be guarded by a female gray fox who's more busy sipping on something from a bottle than watching the desert.\n\n");
		outputText("As if detecting your thoughts, she drops the bottle and pulls out a halberd much longer than she is tall.\n\n");
		outputText("\"<i>Hold it!</i>\" barks the fox, her dark gray fur bristling in suspicion at your sudden appearance, \"<i>What's your business in the city of Tel'Adre?</i>\"\n\n");
		outputText("You shrug and explain that you know nothing about this town, and just found it while exploring the desert.  The girl stares at you skeptically for a moment and then blows a shrill whistle.  She orders, \"<i>No sudden moves.</i>\"\n\n");
		outputText("Deciding you've nothing to lose by complying, you stand there, awaiting whatever reinforcements this cute vulpine-girl has summoned.  Within the minute, a relatively large-chested centauress emerges from a smaller door cut into the gate, holding a massive bow with an arrow already nocked.\n\n");
		outputText("\"<i>What's the problem, Urta?  A demon make it through the barrier?</i>\" asks the imposing horse-woman.\n\nUrta the fox shakes her head, replying, \"<i>I don't think so, Edryn.  " + player.mf("He's","She's") + " something else.  We should use the crystal and see if " + player.mf("he","she") + "'s fit to be allowed entry to Tel'Adre.</i>\"\n\n");
		outputText("You watch the big centaur cautiously as she pulls out a pendant, and approaches you.  \"<i>Hold still,</i>\" she says, \"<i>this will do you no harm.</i>\"\n\n");
		outputText("She places one hand on your shoulder and holds the crystal in the other.  Her eyes close, but her brow knits as she focuses on something.  ");
		telAdreCrystal();
	}
	else {
		outputText("Once again you find the gray fox, Urta, guarding the gates.  She nods at you and whistles for her companion, Edryn once again.  The centauress advances cautiously, and you submit herself to her inspection as she once again produces her magical amulet.  ");
		telAdreCrystal();
	}
}

//Alignment crystal goooooo
private function telAdreCrystal():void {
	if(!player.hasStatusEffect(StatusEffects.TelAdre)) player.createStatusEffect(StatusEffects.TelAdre,0,0,0,0);
	//-70+ corruption, or possessed by exgartuan
	if ((SceneLib.exgartuan.anyPresent() || player.cor >= 70 + player.corruptionTolerance) && !player.hasPerk(PerkLib.FalseLight)) {
		outputText("The crystal pendant begins to vibrate in the air, swirling around and glowing dangerously black.  Edryn snatches her hand back and says, \"<i>I'm sorry, but you're too far gone to step foot into our city.  If by some miracle you can shake the corruption within you, return to us.</i>\"\n\n");
		outputText("You shrug and step back.  You could probably defeat these two, but you know you'd have no hope against however many friends they had beyond the walls.  You turn around and leave, a bit disgruntled at their hospitality.  After walking partway down the dune you spare a glance over your shoulder and discover the city has vanished!  Surprised, you dash back up the dune, flinging sand everywhere, but when you crest the apex, the city is gone.");
		doNext(endEncounter);
		return;
	}
	//-66+ corruption or corrupted Jojo as marae
	else if(player.cor >= 66 || JojoScene.monk >= 5) {
		outputText("The crystal pendant shimmers, vibrating in place and glowing a purple hue.  Edryn steps back, watching you warily, \"<i>You've been deeply touched by corruption.  You balance on a razor's edge between falling completely and returning to sanity.  You may enter, but we will watch you closely.</i>\"\n\n");
	}
	//-25+ corruption or corrupted Marae
	else if(player.cor >= 25 || flags[kFLAGS.FACTORY_SHUTDOWN] == 2) {
		outputText("The crystal pendant twirls in place, glowing a dull red.  Edryn takes a small step back and murmers, \"<i>You've seen the darkness of this land first hand, but its hold on you is not deep.  You'll find sanctuary here.  The demons cannot find this place yet, and we promise you safe passage within the walls.</i>\"\n\n");
	}
	//-Low corruption/pure characters
	else {
		outputText("The crystal shines a pale white light.  Edryn steps back and smiles broadly at you and says, \"<i>You've yet to be ruined by the demonic taint that suffuses the land of Mareth.  Come, you may enter our city walls and find safety here, though only so long as the covenant's white magic protects us from the demons' lapdogs.</i>\"\n\n");
	}
	outputText("The vixen Urta gestures towards the smaller door and asks, \"<i>Would you like a tour of Tel'Adre, newcomer?</i>\"\n\n");
	outputText("You remember your etiquette and nod, thankful to have a quick introduction to such a new place.  Urta leaves Edryn to watch the gate and leads you inside.  You do notice her gait is a bit odd, and her fluffy fox-tail seems to be permanently wrapped around her right leg.  The door closes behind you easily as you step into the city of Tel'Adre...");
	explorer.stopExploring();
	doNext(telAdreTour);
}

private function telAdreTour():void {
	player.changeStatusValue(StatusEffects.TelAdre,1,1);
	clearOutput();
	SceneLib.urta.urtaSprite();
	outputText("Urta leads you into the streets of Tel'Adre, giving you a brief run-down of her and her city, \"<i>You see, about two decades back, the demons were chewing their way through every settlement and civilization in Mareth.  The covenant, a group of powerful magic-users, realized direct confrontation was doomed to fail.  They hid us in the desert with their magic, and the demons can't corrupt what they can't find.  So we're safe, for now.</i>\"\n\n");
	outputText("The two of you find yourselves in the center of a busy intersection.  Urta explains that this is the main square of the city, and that, although the city is large, a goodly portion of it remains empty.  Much of the population left to assist other settlements in resisting the demons and was lost.  She brushes a lock of stray hair from her eye and guides you down the road, making sure to point out her favorite pub - \"The Wet Bitch\".  You ");
	if(player.cor < 25) outputText("blush");
	else outputText("chuckle");
	outputText(" at the rather suggestive name as Urta turns around and says, \"<i>With how things are, we've all gotten a lot more comfortable with our sexuality.  I hope it doesn't bother you.</i>\"\n\n");
	outputText("A bit further on, you're shown a piercing parlor, apparently another favorite of Urta's.  A cute human girl with cat-like ears peeks out the front and gives you both a friendly wave.  It's so strange to see so many people together in one place, doing things OTHER than fucking.  The whole thing makes you miss your hometown more than ever.  Tears come to your eyes unbidden, and you wipe them away, glad to at least have this one reminder of normalcy.  Urta politely pretends not to notice, though the tail she keeps wrapped around her leg twitches as she wraps up the tour.\n\n");
	outputText("She gives you a friendly punch on the shoulder and says, \"<i>Okay, gotta go!  Be good and stay out of trouble, alright?</i>\"\n\n");
	outputText("Before you can answer, she's taken off back down the street, probably stopping off at 'The Wet Bitch' for a drink.  Strange, her departure was rather sudden...");
	doNext(telAdreMenu);
}

public function visitTelAdre():void {
	justRejectedLuna = false; //resetting Luna thingy so she is encounterable again
	telAdreMenu();
}

public function telAdreMenu():void {
	if(flags[kFLAGS.VALENTINES_EVENT_YEAR] < date.fullYear && player.hasBalls() && player.hasCock() && flags[kFLAGS.NUMBER_OF_TIMES_MET_SCYLLA] >= 4 && flags[kFLAGS.TIMES_MET_SCYLLA_IN_ADDICTION_GROUP] > 0 && isValentine()) {
		SceneLib.holidays.crazyVDayShenanigansByVenithil();
		return;
	}
	if(!SceneLib.urtaQuest.urtaBusy() && flags[kFLAGS.PC_SEEN_URTA_BADASS_FIGHT] == 0 && rand(15) == 0 && model.time.hours > 15) {
		urtaIsABadass();
		return;
	}
	if (!SceneLib.urtaQuest.urtaBusy() && SceneLib.urta.pregnancy.event > 5 && rand(30) == 0) {
		SceneLib.urtaPregs.urtaIsAPregnantCopScene();
	   return;
	}
	switch (flags[kFLAGS.KATHERINE_UNLOCKED]) {
		case -1:
		case  0: //Still potentially recruitable
			if (flags[kFLAGS.KATHERINE_RANDOM_RECRUITMENT_DISABLED] == 0 && player.gems > 34 && rand(25) == 0) {
				if (flags[kFLAGS.KATHERINE_UNLOCKED] == 0)
					katherine.ambushByVagrantKittyKats();
				else katherine.repeatAmbushKatherineRecruitMent();
				return;
			} break;
		case  1: //In alley behind Oswald's
		case  2: //You are training her
		case  3: //You and Urta are training her
			break;
		case  4: //Employed
			if (!katherine.isAt(Katherine.KLOC_KATHS_APT) && flags[kFLAGS.KATHERINE_TRAINING] >= 100) {
				katherineEmployment.katherineGetsEmployed();
				return;
			} break;
		default: //Has given you a spare key to her apartment
			if (model.time.hours < 10 && rand(12) == 0) { //If employed or housed she can sometimes be encountered while on duty
				katherine.katherineOnDuty();
				return;
			}
	}
	if(flags[kFLAGS.ARIAN_PARK] == 0 && rand(10) == 0 && flags[kFLAGS.NOT_HELPED_ARIAN_TODAY] == 0) {
		SceneLib.arianScene.meetArian();
		return;
	}
	//Display Tel'adre menu options//
	//Special Delivery☼☼☼
	//Has a small-ish chance of playing when the PC enters Tel'Adre.
	//Must have Urta's Key.
	//Urta must be pregnant to trigger this scene.
	//Play this scene upon entering Tel'Adre.
	if (SceneLib.urta.pregnancy.event > 2 && rand(4) == 0 && flags[kFLAGS.URTA_PREGNANT_DELIVERY_SCENE] == 0 && player.hasKeyItem("Spare Key to Urta's House") >= 0) {
		SceneLib.urtaPregs.urtaSpecialDeliveries();
		return;
	}
	if(flags[kFLAGS.MADDIE_QUEST_STATE] == -1) {
		maddie.runAwayMaddieFollowup();
		return;
	}
	if (flags[kFLAGS.LUNA_FOLLOWER] < 2 && !player.hasStatusEffect(StatusEffects.LunaOff) && !justRejectedLuna && rand(10) == 0) {
		if (flags[kFLAGS.LUNA_FOLLOWER] == 1) meetingLunaRepated();
		else meetingLunaFirstTime();
		return;
	}
	spriteSelect(null);
	outputText(images.showImage("location-teladre"));
	clearOutput();
	outputText("Tel'Adre is a massive city, though most of its inhabitants tend to hang around the front few city blocks.  It seems the fall of Mareth did not leave the city of Tel'Adre totally unscathed.  A massive tower rises up in the center of the city, shimmering oddly.  From what you overhear in the streets, the covenant's magic-users slave away in that tower, working to keep the city veiled from outside dangers.  There does not seem to be a way to get into the unused portions of the city, but you'll keep your eyes open.\n\n");
	outputText("A sign depicting a hermaphroditic centaur covered in piercings hangs in front of one of the sandstone buildings, and bright pink lettering declares it to be the 'Piercing Studio'.  You glance over and see the wooden facade of Urta's favorite bar, 'The Wet Bitch'.  How strange that those would be what she talks about during a tour.  In any event you can also spot some kind of wolf-man banging away on an anvil in a blacksmith's stand, and a foppishly-dressed dog-man with large floppy ears seems to be running some kind of pawnshop in his stand.  ");
	outputText("Steam boils from the top of a dome-shaped structure near the far end of the street, and simple lettering painted on the dome proclaims it to be a bakery.  Perhaps those shops will be interesting as well.  One shop named Kaiba cosmetic emporium specializes in magical trinkets and other oddities.");
	if (flags[kFLAGS.RAPHEAL_COUNTDOWN_TIMER] == -2 && !SceneLib.raphael.RaphaelLikes()) {
		outputText("\n\nYou remember Raphael's offer about the Orphanage, but you might want to see about shaping yourself more to his tastes first.  He is a picky fox, after all, and you doubt he would take well to seeing you in your current state.");
	}/*
	if (AbandonedTownRebuilt.TelAdreScouts = 1) {
		var choice0:Number = rand(4);
			switch (choice0) {
				case 0:
				outputText("As you enter the city, you notice a small group of mice inside the city. They travel in a group, but their awed expressions and general naivety make them stick out. One of them recognizes you, splitting off from the group. \n\n");
				outputText("<i>“Hi, "+ player.mf("dad", "mom") +", we’re just buying some supplies. This city is amazing, though!”</i> You tell them to watch themselves, and he nods. <i>“Oh, I know "+ player.mf("dad", "mom") +". That’s why we’re sticking together.”</i> He eyes the armory enviously. <i>“I just wish we had half of the gear in this place.”</i> He blinks, realizing his group’s moved on. <i>“Oh crap, I’ve got the gems! Gotta go! Love ya, "+ player.mf("dad", "mom") +"!”</i> The mouselet scampers off, leaving you alone. What were you doing here, again? \n\n");
				AbandonedTownRebuilt.TelAdreSuppliesBought = true;
				
					break;
				case 1:
					
					break;
				case 2:
					
					break;
				case 3:
					
					break;
				default:
				
			}
	}*/
	telAdreMenuShow();
}

public function telAdreMenuShow():void { //Just displays the normal Tel'Adre menu options, no special events, no description. Useful if a special event has already played
	var homes:Boolean = false;
	if (flags[kFLAGS.RAPHEAL_COUNTDOWN_TIMER] == -2 && SceneLib.raphael.RaphaelLikes())
		homes = true;
	else if (player.hasKeyItem("Spare Key to Urta's House") >= 0)
		homes = true;
	else if (flags[kFLAGS.KATHERINE_UNLOCKED] >= 5)
		homes = true;
	else if (flags[kFLAGS.ARIAN_PARK] >= 4 && !SceneLib.arianScene.arianFollower())
		homes = true;
	menu();
	addButton(0, "Shops", armorShops);
	addButton(1, "Pawn", oswaldPawn);
	addButton(2, "Bakery", bakeryScene.bakeryuuuuuu);
	addButton(3, "Bar", enterBarTelAdre);
	addButton(4, "Gym", gymDesc);
	if (homes) addButton(5, "Homes", houses);
	if (flags[kFLAGS.ARIAN_PARK] > 0 && flags[kFLAGS.ARIAN_PARK] < 4) addButton(6, "Park", SceneLib.arianScene.visitThePark);
	addButton(7, "Tower", library.visitZeMagesTower);
	addButton(14, "Leave", camp.returnToCampUseOneHour);
}

private function armorShops():void {
	clearOutput();
	outputText("The shopping district of Tel’adre happens to be contained in a large dead end street, with a large set of doors at the entrance to protect it from thieves at night, you’d assume from a higher elevation it would look like a giant square courtyard. Due to the cities shopping area being condensed into one spot, most if not every visible wall has been converted into a store front, in the center of the area are some small stands, guess not everyone can afford a real store.");
	outputText("\n\nRight off the bat you see the ‘Piercing Studio’, its piercing covered centaur sign is a real eye catcher. You can also spot some kind of wolf-man banging away on an anvil in a blacksmith's stand. As well as other shops lining the walls, perhaps those shops will be interesting as well. One shop named Kaiba cosmetic emporium specialises in magical trinkets and other oddities while another named Tripxi Artillery seems to sell firearms.");
	menu();
	addButton(0, "Blacksmith", new YvonneArmorShop().enter);
	addButton(1, "Piercing", new YaraPiercingStudio().piercingStudio);
	addButton(2, "Tailor", new VictoriaTailorShop().enter);
	addButton(3, "Weapons", new WeaponShop().enter);
	addButton(4, "Jewelry", new JewelryShop().enter);
	addButton(5, "Carpenter", carpentryShopEntry);
	addButton(6, "Oddities", kaibaShopMainMenu);
	if (player.statusEffectv3(StatusEffects.TelAdreTripxi) > 0) addButtonDisabled(7, "Gunshop", "Tripixi is busy. Come back later.");
	else addButton(7, "Gunshop", tripxiShopMainMenu);
	if (flags[kFLAGS.LOPPE_PC_MET_UMA] == 1) addButton(10, "Clinic", umasShop.enterClinic);
	else addButtonDisabled(10, "???", "???");
	addButton(14,"Back",telAdreMenu);
}

public function houses():void {
	clearOutput();
	outputText("Whose home will you visit?");
	var orphanage:Function = null;
	if(flags[kFLAGS.RAPHEAL_COUNTDOWN_TIMER] == -2) {
		if(SceneLib.raphael.RaphaelLikes())
		{
			orphanage = SceneLib.raphael.orphanageIntro;
		}
		else {
			outputText("\n\nYou remember Raphael's offer about the Orphanage, but you might want to see about shaping yourself more to his tastes first.  He is a picky fox, after all, and you doubt he would take well to seeing you in your current state.");
		}
	}
	menu();
	if (flags[kFLAGS.KATHERINE_UNLOCKED] >= 5) addButton(0, "Kath's Apt", katherine.visitAtHome);
	if (SceneLib.urtaPregs.urtaKids() > 0 && player.hasKeyItem("Spare Key to Urta's House") >= 0)
		addButton(1, "Urta's House", (katherine.isAt(Katherine.KLOC_URTAS_HOME) ? katherine.katherineAtUrtas : SceneLib.urtaPregs.visitTheHouse));
	if(flags[kFLAGS.ARIAN_PARK] >= 4 && !SceneLib.arianScene.arianFollower()) addButton(2,"Arian's",SceneLib.arianScene.visitAriansHouse);
	addButton(3,"Orphanage",orphanage);
	addButton(14,"Back",telAdreMenu);
}



public function oswaldPawn():void {
	spriteSelect(SpriteDb.s_oswald);
	clearOutput();
	if (!player.hasStatusEffect(StatusEffects.Oswald)) {
		outputText("Upon closer inspection, you realize the pawnbroker appears to be some kind of golden retriever.  He doesn't look entirely comfortable and he slouches, but he manages to smile the entire time.  His appearance is otherwise immaculate, including his classy suit-jacket and tie, though he doesn't appear to be wearing any pants.  Surprisingly, his man-bits are retracted.  ");
		if(player.cor < 75) outputText("Who would've thought that seeing someone NOT aroused would ever shock you?");
		else outputText("What a shame, but maybe you can give him a reason to stand up straight?");
		outputText("  His stand is a disheveled mess, in stark contrast to its well-groomed owner.  He doesn't appear to be selling anything at all right now.\n\n");
		outputText("The dog introduces himself as Oswald and gives his pitch, \"<i>Do you have anything you'd be interested in selling?  The name's Oswald, and I'm the best trader in Tel'Adre.</i>\"\n\n");
		outputText("(You can sell an item here, but Oswald will not let you buy them back, so be sure of your sales.)");
		player.createStatusEffect(StatusEffects.Oswald,0,0,0,0);
	}
	else {
		outputText("You see Oswald fiddling with a top hat as you approach his stand again.  He looks up and smiles, padding up to you and rubbing his furry hands together.  He asks, \"<i>Have any merchandise for me " + player.mf("sir","dear") + "?</i>\"\n\n");
		outputText("(You can sell an item here, but Oswald will not let you buy them back, so be sure of your sales.  You can shift-click to sell all items in a selected stack.)");
	}
	if (player.hasKeyItem("Carrot") < 0 && flags[kFLAGS.NIEVE_STAGE] == 3)
	{
		outputText("\n\nIn passing, you mention that you're looking for a carrot.\n\nOswald's tophat tips precariously as his ears perk up, and he gladly announces, \"<i>I happen to have come across one recently - something of a rarity in these dark times, you see.  I could let it go for 500 gems, if you're interested.</i>\"");
		if (player.gems < 500) {
			outputText("\n\n<b>You can't afford that!</b>");
			oswaldPawnMenuNew(); //eventParser(1065);
		}
		else {
			menu();
			addButton(0, "Sell", oswaldPawnMenuNew);
			addButton(1, "BuyCarrot", buyCarrotFromOswald);
		}
	}
	else oswaldPawnMenuNew(); //eventParser(1065);
}

private function buyCarrotFromOswald():void {
	player.gems -= 500;
	statScreenRefresh();
	player.createKeyItem("Carrot",0,0,0,0);
	clearOutput();
	outputText("Gems change hands in a flash, and you're now the proud owner of a bright orange carrot!\n\n(<b>Acquired Key Item: Carrot</b>)");
	menu();
	addButton(0,"Next",oswaldPawn);
}

private function oswaldPawnMenuNew():void {
	clearOutput();
	outputText("You see Oswald fiddling with a top hat as you approach his stand again.  He looks up and smiles, padding up to you and rubbing his furry hands together.  He asks, \"<i>Have any merchandise for me " + player.mf("sir","dear") + "?</i>\"\n\n");
	var merchantMenu:MerchantMenu = new MerchantMenu();
	merchantMenu.playerCanSell = true;
	merchantMenu.playerSellFactor = 0.5;
	if (merchantMenu.greedCheck()) {
		outputText("Thanks to a little magic and a lot of hard bargaining you managed to sell your items for more than normal. ");
		merchantMenu.playerSellFactor = 1.0;
	}
	merchantMenu.onShow = function():void {
		button(10).show("Misc", oswaldPawnMenu2);
	}
	merchantMenu.show(telAdreMenu);
}
private function oswaldPawnMenu(page:int = 1, refresh:Boolean = true):void { //Moved here from Inventory.as
	var slot:int;
	spriteSelect(SpriteDb.s_oswald);
	if (refresh) {
		clearOutput();
		outputText("You see Oswald fiddling with a top hat as you approach his stand again.  He looks up and smiles, padding up to you and rubbing his furry hands together.  He asks, \"<i>Have any merchandise for me " + player.mf("sir","dear") + "?</i>\"\n\n");
		outputText("(You can sell an item here, but Oswald will not let you buy them back, so be sure of your sales.  You can shift-click to sell all items in a selected stack.)");
	}
	outputText("\n\n<b><u>Oswald's Estimates</u></b>");
	menu();
	var totalItems:int = 0;
	if (page == 1) {
		for (slot = 0; slot < 10; slot++) {
			if (player.itemSlots[slot].quantity > 0 && player.itemSlots[slot].itype.value >= 1) {
				outputText("\n" + int(player.itemSlots[slot].itype.value / 2) + " gems for " + player.itemSlots[slot].itype.longName + ".");
				addButton(slot, (player.itemSlots[slot].itype.shortName + " x" + player.itemSlots[slot].quantity), oswaldPawnSell, slot).itemIcon(player.itemSlots[slot].itype);
				totalItems += player.itemSlots[slot].quantity;
			}
		}
		if (inventory.getMaxSlots() > 10) addButton(13, "Next", oswaldPawnMenu, page + 1, refresh = true);
	}
	if (page == 2) {
		for (slot = 10; slot < 20; slot++) {
			if (player.itemSlots[slot].quantity > 0 && player.itemSlots[slot].itype.value >= 1) {
				outputText("\n" + int(player.itemSlots[slot].itype.value / 2) + " gems for " + player.itemSlots[slot].itype.longName + ".");
				addButton(slot-10, (player.itemSlots[slot].itype.shortName + " x" + player.itemSlots[slot].quantity), oswaldPawnSell, slot);
				totalItems += player.itemSlots[slot].quantity;
			}
		}
		addButton(12, "Prev", oswaldPawnMenu, page - 1, refresh = true);
		if (inventory.getMaxSlots() > 20) addButton(13, "Next", oswaldPawnMenu, page + 1, true);
	}
	if (page == 3) {
		for (slot = 20; slot < 30; slot++) {
			if (player.itemSlots[slot].quantity > 0 && player.itemSlots[slot].itype.value >= 1) {
				outputText("\n" + int(player.itemSlots[slot].itype.value / 2) + " gems for " + player.itemSlots[slot].itype.longName + ".");
				addButton(slot-20, (player.itemSlots[slot].itype.shortName + " x" + player.itemSlots[slot].quantity), oswaldPawnSell, slot);
				totalItems += player.itemSlots[slot].quantity;
			}
		}
		addButton(12, "Prev", oswaldPawnMenu, page - 1, refresh = true);
		if (inventory.getMaxSlots() > 30) addButton(13, "Next", oswaldPawnMenu, page + 1, refresh = true);
	}
	if (page == 4) {
		for (slot = 30; slot < 40; slot++) {
			if (player.itemSlots[slot].quantity > 0 && player.itemSlots[slot].itype.value >= 1) {
				outputText("\n" + int(player.itemSlots[slot].itype.value / 2) + " gems for " + player.itemSlots[slot].itype.longName + ".");
				addButton(slot-30, (player.itemSlots[slot].itype.shortName + " x" + player.itemSlots[slot].quantity), oswaldPawnSell, slot);
				totalItems += player.itemSlots[slot].quantity;
			}
		}
		addButton(12, "Prev", oswaldPawnMenu, page - 1, refresh = true);
		if (inventory.getMaxSlots() > 40) addButton(13, "Next", oswaldPawnMenu, page + 1, refresh = true);
	}
	if (page == 5) {
		for (slot = 40; slot < 50; slot++) {
			if (player.itemSlots[slot].quantity > 0 && player.itemSlots[slot].itype.value >= 1) {
				outputText("\n" + int(player.itemSlots[slot].itype.value / 2) + " gems for " + player.itemSlots[slot].itype.longName + ".");
				addButton(slot-40, (player.itemSlots[slot].itype.shortName + " x" + player.itemSlots[slot].quantity), oswaldPawnSell, slot);
				totalItems += player.itemSlots[slot].quantity;
			}
		}
		addButton(12, "Prev", oswaldPawnMenu, page - 1, refresh = true);
	}
	addButton(10, "Misc", oswaldPawnMenu2);
	if (totalItems > 1) addButton(11, "Sell All", oswaldPawnSellAll);
	addButton(14, "Back", telAdreMenu);
}
private function oswaldPawnMenu2():void {
	spriteSelect(SpriteDb.s_oswald);
	menu();
	if (player.keyItemvX("Backpack", 1) < 4) addButton(5, "Backpack", buyBackpack).hint("This backpack will allow you to carry more items.");
	switch (flags[kFLAGS.KATHERINE_UNLOCKED]) {
		case 1:
		case 2: addButton(10, "Kath's Alley", katherine.visitKatherine); break;
		case 3: addButton(10, "Safehouse", katherineEmployment.katherineTrainingWithUrta); break;
		case 4: addButton(10, "Kath's Alley", katherineEmployment.postTrainingAlleyDescription); //Appears until Kath gives you her housekeys
	}
	addButton(14, "Back", oswaldPawn);
}

private function oswaldPawnSell(slot:int):void { //Moved here from Inventory.as
	spriteSelect(SpriteDb.s_oswald);
	var itemValueOrgin:Number = player.itemSlots[slot].itype.value;
	var itemValue:int = int(player.itemSlots[slot].itype.value / 2);
	clearOutput();
	if (player.hasPerk(PerkLib.Greedy)) itemValue *= 2;
	if (player.hasPerk(PerkLib.TravelingMerchantOutfit)) itemValue *= 2;
	if (itemValue > itemValueOrgin) itemValue = itemValueOrgin;
	if (itemValue != 0 && player.hasPerk(PerkLib.Greedy) || player.hasPerk(PerkLib.TravelingMerchantOutfit)) outputText("Thanks to a little magic and a lot of hard bargaining you managed to sell your items for more than normal. ");
	if (shiftKeyDown == 1) {
		if (itemValue == 0)
			outputText("You hand over " + num2Text(player.itemSlots[slot].quantity) + " " +  player.itemSlots[slot].itype.shortName + " to Oswald.  He shrugs and says, \"<i>Well ok, it isn't worth anything, but I'll take it.</i>\"");
		else outputText("You hand over " + num2Text(player.itemSlots[slot].quantity) + " " +  player.itemSlots[slot].itype.shortName + " to Oswald.  He nervously pulls out " + num2Text(itemValue * player.itemSlots[slot].quantity)  + " gems and drops them into your waiting hand.");
		while (player.itemSlots[slot].quantity > 0){
			player.itemSlots[slot].removeOneItem();
			player.gems += itemValue;
		}
	}
	else {
		if (itemValue == 0)
			outputText("You hand over " + player.itemSlots[slot].itype.longName + " to Oswald.  He shrugs and says, \"<i>Well ok, it isn't worth anything, but I'll take it.</i>\"");
		else outputText("You hand over " + player.itemSlots[slot].itype.longName + " to Oswald.  He nervously pulls out " + num2Text(itemValue) + " gems and drops them into your waiting hand.");
		player.itemSlots[slot].removeOneItem();
		player.gems += itemValue;
	}
	statScreenRefresh();
	doNext(oswaldPawn);
}

private function oswaldPawnSellAll():void {
	spriteSelect(SpriteDb.s_oswald);
	var itemValue:int = 0;
	clearOutput();
	for (var slot:int = 0; slot < 50; slot++) {
		if (player.itemSlots[slot].quantity > 0 && player.itemSlots[slot].itype.value >= 1) {
			itemValue += player.itemSlots[slot].quantity * int(player.itemSlots[slot].itype.value / 2);
			player.itemSlots[slot].quantity = 0;
		}
	}
	if (player.hasPerk(PerkLib.Greedy) || player.hasPerk(PerkLib.TravelingMerchantOutfit)) itemValue *= 2;
	outputText("You lay out all the items you're carrying on the counter in front of Oswald.  He examines them all and nods.  Nervously, he pulls out " + num2Text(itemValue) + " gems and drops them into your waiting hand.");
	if (player.hasPerk(PerkLib.Greedy) || player.hasPerk(PerkLib.TravelingMerchantOutfit)) outputText(" Thanks to a little magic and a lot of hard bargaining you managed to sell your item for more than normal.");
	player.gems += itemValue;
	statScreenRefresh();
	doNext(oswaldPawn);
}

private function buyBackpack():void {
	spriteSelect(SpriteDb.s_oswald);
	clearOutput();
	outputText("You ask Oswald if he has a backpack to spare.");
	outputText("\n\n\"<i>Yes. They come in two sizes. What will you pick?</i>\" he asks.");
	outputText("\n\n<b><u>Backpack Size and Pricings</u></b>");
	outputText("\nSmall: 100 gems, +2 inventory slot");
	outputText("\nMedium: 200 gems, +4 inventory slots");
	menu();
	if (player.keyItemvX("Backpack", 1) < 2) addButton(0, "Small", buyBackpackConfirmation, 2, "Small", 100, "Grants additional two slot. \n\nCost: 100 gems");
	if (player.keyItemvX("Backpack", 1) < 4) addButton(1, "Medium", buyBackpackConfirmation, 4, "Medium", 200, "Grants additional four slots. \n\nCost: 200 gems");
	addButton(14, "Never mind", oswaldPawnMenu2);
}
private function buyBackpackConfirmation(size:int = 2, sizeDesc:String = "Small", price:int = 100):void {
	spriteSelect(SpriteDb.s_oswald);
	clearOutput();
	if (player.gems < price) {
		outputText("You count out your gems and realize it's beyond your price range.");
		doNext(buyBackpack);
		return;
	}
	outputText("\"<i>Here you go.</i>\"");
	if (player.hasKeyItem("Backpack") >= 0) {
		price = 100;
		outputText("\n\n<b>(Key Item Upgraded: " + sizeDesc + " Backpack! You now have " + num2Text(size - player.keyItemvX("Backpack", 1)) + " extra inventory slots");
		player.addKeyValue("Backpack", 1, size - player.keyItemvX("Backpack", 1));
		outputText(" for a total of " + num2Text(inventory.getMaxSlots()) + " slots.)</b>");
	}
	else {
		outputText("\n\n<b>(Key Item Gained: " + sizeDesc + " Backpack! You now have " + num2Text(size) + " extra inventory slots");
		player.createKeyItem("Backpack", size, 0, 0, 0);
		outputText(" for a total of " + num2Text(inventory.getMaxSlots()) + " slots.)</b>");
	}
	player.gems -= price;
	statScreenRefresh();
	doNext(buyBackpack);
}

private function anotherButton(button:int, nam:String, func:Function, arg:* = -9000):int {
	if (button > 8) return 9;
	addButton(button, nam, func, arg);
	button++;
	return button;
}
private function enterBarTelAdre():void {
	if(isThanksgiving() && flags[kFLAGS.PIG_SLUT_DISABLED] == 0) SceneLib.holidays.pigSlutRoastingGreet();
	else barTelAdre();
}

public function barTelAdre():void {
	// Dominka & Edryn both persist their sprites if you back out of doing anything with them -- I
	// I guess this is good a place as any to catch-all the sprite, because I don't think theres ever a case you get a sprite from just entering the bar?
	spriteSelect(null);

	hideUpDown();
	var button:int = 0;
	clearOutput();
	if(flags[kFLAGS.LOPPE_DISABLED] == 0 && flags[kFLAGS.LOPPE_MET] == 0 && rand(10) == 0) {
		SceneLib.loppe.loppeFirstMeeting();
		return;
	}
	outputText(images.showImage("location-teladre-thewetbitch"));
	outputText("The interior of The Wet Bitch is far different than the mental picture its name implied.  It looks like a normal tavern, complete with a large central hearth, numerous tables and chairs, and a polished dark wood bar.  The patrons all seem to be dressed and interacting like normal people, that is if normal people were mostly centaurs and dog-morphs of various sub-species.  The atmosphere is warm and friendly, and ");
	if (!player.isRace(Races.HUMAN, 1, false)) outputText("despite your altered appearance, ");
	outputText("you hardly get any odd stares.  There are a number of rooms towards the back, as well as a stairway leading up to an upper level.");

	scylla.scyllaBarSelectAction(); //Done before anything else so that other NPCs can check scylla.action to see what she's doing
		//Thanks to this function and edryn.edrynHeliaThreesomePossible() the bar menu will always display the same possible options until the game time advances.
		//So it's safe to return to this menu, Helia or Urta can't suddenly disappear or appear just from leaving and re-entering the bar.

	menu();
	//ALVINA
	if (model.time.hours >= 7 && model.time.hours <= 17 && SceneLib.alvinaFollower.alvinaCanMeetAtBar()) {
		SceneLib.alvinaFollower.alvinaBarDescription();
		if(!SceneLib.alvinaFollower.MetAlvinaAtBar)
			button = anotherButton(button, "???", SceneLib.alvinaFollower.alvinaMeetAtBar);
		else button = anotherButton(button, "Alvina", SceneLib.alvinaFollower.alvinaMeetAtBar);
	} else if (SceneLib.alvinaFollower.alvinaOnGiftCooldown()) {
		SceneLib.alvinaFollower.alvinaGiftCooldownDescription();
	} else if (SceneLib.alvinaFollower.alvinaWaitingAtRavine()) {
		SceneLib.alvinaFollower.alvinaWaitingAtRavineDescription();
	}
	//AMILY!
	if(flags[kFLAGS.AMILY_VISITING_URTA] == 1) {
		button = anotherButton(button,"Ask4Amily",SceneLib.followerInteractions.askAboutAmily);
	}
	if (RuinedTownRebuilt.AmilyAtWetBitch && RuinedTownRebuilt.AmilyAngerCooldown >= 0) {
		if (RuinedTownRebuilt.AmilyAngerCooldown == 0) button = anotherButton(button, "AmilyTalk", SceneLib.ruinedTown.amilyBarTalk);
		else button = anotherButton(button, "AmilyTalk", SceneLib.ruinedTown.amilyMadBar);
	}

	//DOMINIKA
	if(model.time.hours > 17 && model.time.hours < 20 && flags[kFLAGS.DOMINIKA_MET] != -1 && flags[kFLAGS.DOMINIKA_COVENANT] < 3) {
		button = anotherButton(button,"Dominika",dominika.fellatrixBarApproach);
	}
	//EDRYN!
	if (edryn.pregnancy.type != PregnancyStore.PREGNANCY_TAOTH) { //Edryn is unavailable while pregnant with Taoth
		if (edryn.edrynBar()) {
			if (edryn.pregnancy.isPregnant) {
				if (flags[kFLAGS.EDRYN_PREGNANT_AND_NOT_TOLD_PC_YET] == 0) {
					flags[kFLAGS.EDRYN_PREGNANT_AND_NOT_TOLD_PC_YET] = 1;
					if (flags[kFLAGS.EDRYN_NUMBER_OF_KIDS] == 0) { //Edryn panic appearance! (First time mom)
						outputText("\n\nEdryn smiles when she sees you and beckons you towards her.  Fear and some kind of frantic need are painted across her face, imploring you to come immediately.  Whatever the problem is, it doesn't look like it can wait.");
						doNext(edryn.findOutEdrynIsPregnant);
						return;
					}
					else { //Edryn re-preggers appearance!
						outputText("\n\nEdryn smiles at you and yells, \"<i>Guess what [name]?  I'm pregnant again!</i>\"  There are some hoots and catcalls but things quickly die down.  You wonder if her scent will be as potent as before?");
					}
				}
				else { //Mid-pregnancy appearance
					outputText("\n\nEdryn is seated at her usual table, and chowing down with wild abandon.  A stack of plates is piled up next to her.  Clearly she has been doing her best to feed her unborn child.  She notices you and waves, blushing heavily.");
				}
			}
			//Edryn just had a kid and hasn't talked about it!
			else if (flags[kFLAGS.EDRYN_NEEDS_TO_TALK_ABOUT_KID] == 1) {
				outputText("\n\nEdryn the centaur isn't pregnant anymore!  She waves excitedly at you, beckoning you over to see her.  It looks like she's already given birth to your child!");
			}
			//Appearance changes if has had kids
			else if(flags[kFLAGS.EDRYN_NUMBER_OF_KIDS] > 0) {
				outputText("\n\nEdryn is seated at her usual place, picking at a plate of greens and sipping a mug of the local mead.  She looks bored until she sees you.  Her expression brightens immediately, and Edryn fiddles with her hair and changes her posture slightly.  You aren't sure if she means to, but her cleavage is prominently displayed in an enticing manner.");
			}
			else if(player.statusEffectv1(StatusEffects.Edryn) < 3) {
				outputText("\n\nEdryn, the centauress you met at the gate, is here, sitting down at her table alone and sipping on a glass of wine.  You suppose you could go talk to her a bit.");
			}
			else outputText("\n\nEdryn the centauress is here, sipping wine at a table by herself.  She looks up and spots you, her eyes lighting up with happiness.  She gives you a wink and asks if you'll join her.");
			button = anotherButton(button,"Edryn",edryn.edrynBarTalk);
		}
	}
	if (flags[kFLAGS.KATHERINE_LOCATION] == Katherine.KLOC_BAR) {
		if (flags[kFLAGS.KATHERINE_UNLOCKED] == 4) {
			katherine.barFirstEncounter();
			return;
		}
		if (flags[kFLAGS.KATHERINE_URTA_AFFECTION] == 31 && SceneLib.urta.urtaAtBar() && !SceneLib.urta.urtaDrunk() && flags[kFLAGS.URTA_ANGRY_AT_PC_COUNTDOWN] == 0) {
			katherine.barKathUrtaLoveAnnounce();
			return;
		}
		katherine.barDescription();
		button = anotherButton(button, "Katherine", katherine.barApproach);
    }
	//trace("HEL FOLLOWER LEVEL: " + flags[kFLAGS.HEL_FOLLOWER_LEVEL] + " HEL FUCKBUDDY: " + flags[kFLAGS.HEL_FUCKBUDDY] + " HARPY QUEEN DEFEATED: " + flags[kFLAGS.HEL_HARPY_QUEEN_DEFEATED]);
	//trace("REDUCED ENCOUNTER RATE (DISPLINED): " + flags[kFLAGS.HEL_REDUCED_ENCOUNTER_RATE]);
	//HELIA
//	if(player.gender > 0 && model.time.hours >= 14 && rand(2) == 0 && model.time.hours < 20 && (flags[kFLAGS.HEL_FUCKBUDDY] != 0 || (CoC.instance.helFollower.followerHel() && !player.hasStatusEffect(StatusEffects.HeliaOff))) && !(flags[kFLAGS.HEL_FOLLOWER_LEVEL] == 1 && flags[kFLAGS.HEL_HARPY_QUEEN_DEFEATED]== 0)) {
	if (edryn.edrynHeliaThreesomePossible()) {
		edryn.helAppearance();
		button = anotherButton(button,"Helia",edryn.approachHelAtZeBitch);
	}
	//NANCY
	if (auntNancy.auntNancy(false)) {
		auntNancy.auntNancy(true);
		if (flags[kFLAGS.NANCY_MET] > 0) button = anotherButton(button,"Nancy",auntNancy.interactWithAuntNancy);
		else button = anotherButton(button,"Barkeep",auntNancy.interactWithAuntNancy);
	}
	else outputText("\n\nIt doesn't look like there's a bartender working at the moment.");

	//NIAMH
	if (model.time.hours >= 8 && model.time.hours <= 16 && flags[kFLAGS.NIAMH_STATUS] == 0) {
		niamh.telAdreNiamh();
		if (flags[kFLAGS.MET_NIAMH] == 0) button = anotherButton(button,"Beer Cat",niamh.approachNiamh);
		else button = anotherButton(button,"Niamh",niamh.approachNiamh);
	}
	//ROGAR #1
	if(flags[kFLAGS.ROGAR_PHASE] == 3 && flags[kFLAGS.ROGAR_DISABLED] == 0 && flags[kFLAGS.ROGAR_FUCKED_TODAY] == 0) {
		button = anotherButton(button,"HoodedFig",SceneLib.swamp.rogar.rogarThirdPhase);
		//Wet Bitch screen text when Ro'gar phase = 3:
		outputText("\n\nYou notice a cloaked figure at the bar, though you're quite unable to discern anything else as its back is turned to you.");
	}
	//ROGAR #2
	else if(flags[kFLAGS.ROGAR_PHASE] >= 4 && flags[kFLAGS.ROGAR_DISABLED] == 0 && flags[kFLAGS.ROGAR_FUCKED_TODAY] == 0) {
		button = anotherButton(button,"Rogar",SceneLib.swamp.rogar.rogarPhaseFour);
		//Wet Bitch bar text when Ro'gar phase = 4:
		outputText("\n\nRo'gar is here with his back turned to the door, wearing his usual obscuring cloak.");
	}

	switch (scylla.action) { //Scylla - requires dungeon shut down
		case Scylla.SCYLLA_ACTION_FIRST_TALK:
			outputText("\n\nThere is one nun sitting in a corner booth who catches your eye.  She sits straight-backed against the dark, wood chair, her thin waist accentuating the supple curve of her breasts. She's dressed in a black robe that looks a few sizes too small for her hips and wears a black and white cloth over her head.");
			button = anotherButton(button, "Nun", scylla.talkToScylla);
			break;
		case Scylla.SCYLLA_ACTION_ROUND_TWO:
			scylla.scyllaRoundII();
			return;
		case Scylla.SCYLLA_ACTION_ROUND_THREE:
			scylla.scyllaRoundThreeCUM();
			return;
		case Scylla.SCYLLA_ACTION_ROUND_FOUR:
			scylla.scyllaRoundIVGo();
			return;
		case Scylla.SCYLLA_ACTION_MEET_CATS:
			outputText("\n\nIt looks like Scylla is here but getting ready to leave.  You could check and see what the misguided nun is up to.");
			button = anotherButton(button, "Scylla", scylla.Scylla6);
			break;
		case Scylla.SCYLLA_ACTION_ADICTS_ANON:
			outputText("\n\nYou see Scylla's white and black nun's habit poking above the heads of the other patrons.  The tall woman seems unaware of her effect on those around her, but it's clear by the way people are crowding she's acquired a reputation by now.  You're not sure what she's doing, but you could push your way through to find out.");
			button = anotherButton(button, "Scylla", scylla.scyllaAdictsAnonV);
			break;
		case Scylla.SCYLLA_ACTION_FLYING_SOLO:
			outputText("\n\nIt looks like Scylla is milling around here this morning, praying as she keeps an eye out for someone to 'help'.");
			button = anotherButton(button, "Scylla", scylla.scyllasFlyingSolo);
			break;
		default:
	}
	//Nun cat stuff!
	if (katherine.needIntroductionFromScylla()) {
		katherine.catMorphIntr();
		button = anotherButton(button,"ScyllaCats",katherine.katherineGreeting);
	}
	//URTA
	if (SceneLib.urta.urtaAtBar()) {
		//Scylla & The Furries Foursome
		if (scylla.action == Scylla.SCYLLA_ACTION_FURRY_FOURSOME)
		{
			trace("SCYLLA ACTION: " + scylla.action);
			outputText("\n\nScylla’s spot in the bar is noticeably empty. She’s usually around at this time of day, isn’t she? Urta grabs your attention with a whistle and points to a back room with an accompanying wink. Oh... that makes sense. Surely the nun won’t mind a little help with her feeding...");
			button = anotherButton(button,"Back Room",scylla.openTheDoorToFoursomeWivScyllaAndFurries);
		}
		//Urta X Scylla threesome
		if (scylla.action == Scylla.SCYLLA_ACTION_FUCKING_URTA) {
			if (flags[kFLAGS.URTA_SCYLLA_TIMES_CAUGHT] == 0)
				outputText("\n\n<b>Though Urta would normally be here getting sloshed, her usual spot is completely vacant.  You ask around but all you get are shrugs and giggles.  Something isn't quite right here.  You see an empty bottle of one of her favorite brands of whiskey still rolling on her table, so she can't have been gone long.  Maybe she had guard business, or had to head to the back rooms for something?</b>");
			else
				outputText("\n\nUrta's usual place is vacant, though her table still holds a half-drank mug of something potent and alcoholic.  If it's anything like the last time this happened, she's snuck into a back room with Scylla to relieve some pressure.  It might not hurt to join in...");
			SceneLib.urta.hoursUntilHorny(4);
			button = anotherButton(button, "Back Room", SceneLib.urta.scyllaAndUrtaSittingInATree);
		}
		else if (SceneLib.urta.urtaBarDescript()) {
			if (auntNancy.auntNancy(false) && flags[kFLAGS.URTA_INCUBATION_CELEBRATION] == 0 && SceneLib.urta.pregnancy.type == PregnancyStore.PREGNANCY_PLAYER) {
				SceneLib.urtaPregs.urtaIsHappyAboutPregnancyAtTheBar();
				return;
			}
			button = anotherButton(button,"Urta",SceneLib.urta.urtaBarApproach);
		}
	}
	//VALA
	if(SceneLib.vala.purifiedFaerieBitchBar()) button = anotherButton(button,"Vala",SceneLib.vala.chooseValaInBar);

	addButton(14,"Leave",telAdreMenu);
}


//-----------------
//-- CARPENTRY SHOP
//-----------------
public function carpentryShopEntry():void {
	clearOutput();
    spriteSelect(SpriteDb.s_carpenter);
	outputText("You enter the shop marked by a sign with hammer and saw symbol painted on it. There are array of tools all hung neatly. A six feet tall zebra-morph stallion stands behind the counter. He appears to be wearing typical lumberjack outfit.\n\n");
	outputText("\"<i>Welcome to my hardware shop dear customer. Feel free to look around,</i>\" he says. \n\n");
	camp.codex.unlockEntry(kFLAGS.CODEX_ENTRY_ZEBRAS);
	doNext(carpentryShopInside);
}

public function carpentryShopInside():void {
	clearOutput();
	outputText("<i>So what will it be?</i>");
	menu();
	addButton(0, "Buy Nails", carpentryShopBuyNails);
	addButton(1, "Buy Wood", carpentryShopBuyWood);
	addButton(2, "Buy Stones", carpentryShopBuyStone);
	addButton(5, "Sell Nails", carpentryShopSellNails);
	addButton(6, "Sell Wood", carpentryShopSellWood);
	addButton(7, "Sell Stones", carpentryShopSellStone);
	addButton(10, "Toolbox", carpentryShopBuySet);
	if (flags[kFLAGS.MATERIALS_STORAGE_UPGRADES] >= 1) addButton(11, "Nail Box", carpentryShopBuySet2);
	if (flags[kFLAGS.MATERIALS_STORAGE_UPGRADES] >= 5) addButton(12, "Stone Building", carpentryShopBuySet3);
	addButton(14, "Leave", telAdreMenu);
}
//Buy nails
public function carpentryShopBuyNails():void {
	clearOutput();
	if (player.hasKeyItem("Carpenter's Toolbox") >= 0) {
		outputText("You ask him if he has nails for sale. He replies \"<i>Certainly! I've got nails. I'll be selling nails at a price of two gems per nail.</i>\" \n\n");
		outputText("Nails: " + CampStatsAndResources.NailsResc + "/" + SceneLib.campUpgrades.checkMaterialsCapNails() + "");
		menu();
		addButton(0, "Buy 10", carpentryShopBuyNailsAmount, 10);
		addButton(1, "Buy 25", carpentryShopBuyNailsAmount, 25);
		addButton(2, "Buy 50", carpentryShopBuyNailsAmount, 50);
		addButton(3, "Buy 75", carpentryShopBuyNailsAmount, 75);
		addButton(4, "Buy 100", carpentryShopBuyNailsAmount, 100);
		addButton(5, "Buy 150", carpentryShopBuyNailsAmount, 150);
		addButton(6, "Buy 200", carpentryShopBuyNailsAmount, 200);
		addButton(7, "Buy 300", carpentryShopBuyNailsAmount, 300);
		addButton(14, "Back", carpentryShopInside);
	}
	else {
		outputText("You ask him if he has nails for sale. He replies \"<i>I do. But I'm sorry, my friend. You don't have a toolbox. How are you going to carry nails safely?</i>\" ");
		doNext(carpentryShopInside);
	}
}

private function carpentryShopBuyNailsAmount(amount:int):void {
	nails = amount;
	clearOutput();
	outputText("You ask him for " + amount + " nails. He replies \"<i>That'll be " + (amount * 2) + " gems, please.</i>\" \n\nDo you buy the nails?");
	doYesNo(carpentryShopBuyNailsYes, carpentryShopBuyNails);
}

private function carpentryShopBuyNailsYes():void {
	clearOutput();
	if (player.gems >= (nails * 2))
	{
		player.gems -= (nails * 2);
		flags[kFLAGS.ACHIEVEMENT_PROGRESS_HAMMER_TIME] += nails;
		if (flags[kFLAGS.ACHIEVEMENT_PROGRESS_HAMMER_TIME] >= 300) awardAchievement("Hammer Time", kACHIEVEMENTS.GENERAL_HAMMER_TIME);
		CampStatsAndResources.NailsResc += nails;
		outputText("You hand over " + (nails * 2) + " gems. \"<i>Done,</i>\" he says as he hands over bundle of " + nails +" nails to you.\n\n");
		if (CampStatsAndResources.NailsResc > SceneLib.campUpgrades.checkMaterialsCapNails()) {
			outputText("Unfortunately, your toolbox can't hold anymore nails. You notify him and he refunds you the gems.\n\n");
			player.gems += ((CampStatsAndResources.NailsResc - SceneLib.campUpgrades.checkMaterialsCapNails()) * 2);
			CampStatsAndResources.NailsResc = SceneLib.campUpgrades.checkMaterialsCapNails();
			outputText("Nails: " + CampStatsAndResources.NailsResc + "/" + SceneLib.campUpgrades.checkMaterialsCapNails() + "");
		}
	}
	else outputText("\"<i>I'm sorry, my friend. You do not have enough gems.</i>\"");
	statScreenRefresh();
	doNext(carpentryShopBuyNails);
}

//Buy wood
public function carpentryShopBuyWood():void {
	clearOutput();
	outputText("You ask him if he has wood for sale. He replies \"<i>Certainly! I've got extra supply of wood. I'll be selling wood at a price of 5 gems per wood plank.</i>\" \n\n");
	outputText("Wood: " + CampStatsAndResources.WoodResc + "/" + SceneLib.campUpgrades.checkMaterialsCapWood() + "");
	menu();
	addButton(0, "Buy 10", carpentryShopBuyWoodAmount, 10);
	addButton(1, "Buy 25", carpentryShopBuyWoodAmount, 25);
	addButton(2, "Buy 50", carpentryShopBuyWoodAmount, 50);
	addButton(3, "Buy 75", carpentryShopBuyWoodAmount, 75);
	addButton(4, "Buy 100", carpentryShopBuyWoodAmount, 100);
	addButton(5, "Buy 150", carpentryShopBuyWoodAmount, 150);
	addButton(6, "Buy 200", carpentryShopBuyWoodAmount, 200);
	addButton(7, "Buy 300", carpentryShopBuyWoodAmount, 300);
	addButton(14, "Back", carpentryShopInside);
}

private function carpentryShopBuyWoodAmount(amount:int):void {
	wood = amount;
	clearOutput();
	outputText("You ask him for " + amount + " wood planks. He replies \"<i>That'll be " + (amount * 5) + " gems, please.</i>\" \n\nDo you buy the wood?");
	doYesNo(carpentryShopBuyWoodYes, carpentryShopBuyWood);
}

private function carpentryShopBuyWoodYes():void {
	clearOutput();
	if (player.gems >= (wood * 5))
	{
		player.gems -= (wood * 5);
		flags[kFLAGS.ACHIEVEMENT_PROGRESS_IM_NO_LUMBERJACK] += wood;
		if (flags[kFLAGS.ACHIEVEMENT_PROGRESS_IM_NO_LUMBERJACK] >= 100) awardAchievement("I'm No Lumberjack", kACHIEVEMENTS.GENERAL_IM_NO_LUMBERJACK);
		CampStatsAndResources.WoodResc += wood;
		outputText("You hand over " + (wood * 5) + " gems. \"<i>I'll have the caravan deliver the wood to your camp as soon as you leave my shop,</i>\" he says.\n\n");
		if (CampStatsAndResources.WoodResc > SceneLib.campUpgrades.checkMaterialsCapWood()) {
			outputText("Unfortunately, your wood supply seem to be full. You inform him. He refunds you the gems.\n\n");
			player.gems += ((CampStatsAndResources.WoodResc - SceneLib.campUpgrades.checkMaterialsCapWood()) * 5);
			CampStatsAndResources.WoodResc -= (CampStatsAndResources.WoodResc - SceneLib.campUpgrades.checkMaterialsCapWood());
			outputText("Wood: " + CampStatsAndResources.WoodResc + "/" + SceneLib.campUpgrades.checkMaterialsCapWood() + "");
		}
	}
	else outputText("\"<i>I'm sorry, my friend. You do not have enough gems.</i>\"");
	statScreenRefresh();
	doNext(carpentryShopBuyWood);
}

//Buy Stones
public function carpentryShopBuyStone():void {
	clearOutput();
	outputText("You ask him if he has stones for sale. He replies \"<i>Certainly! I've got extra supply of stones. I'll be selling stones at a price of 10 gems per stone.</i>\" \n\n");
	outputText("Stone: " + CampStatsAndResources.StonesResc + "/" + SceneLib.campUpgrades.checkMaterialsCapStones() + "");
	menu();
	addButton(0, "Buy 10", carpentryShopBuyStoneAmount, 10);
	addButton(1, "Buy 25", carpentryShopBuyStoneAmount, 25);
	addButton(2, "Buy 50", carpentryShopBuyStoneAmount, 50);
	addButton(3, "Buy 75", carpentryShopBuyStoneAmount, 75);
	addButton(4, "Buy 100", carpentryShopBuyStoneAmount, 100);
	addButton(5, "Buy 150", carpentryShopBuyStoneAmount, 150);
	addButton(6, "Buy 200", carpentryShopBuyStoneAmount, 200);
	addButton(7, "Buy 300", carpentryShopBuyStoneAmount, 300);
	addButton(14, "Back", carpentryShopInside);
}

private function carpentryShopBuyStoneAmount(amount:int):void {
	stone = amount;
	clearOutput();
	outputText("You ask him for " + amount + " stones. He replies \"<i>That'll be " + (amount * 10) + " gems, please.</i>\" \n\nDo you buy the stones?");
	doYesNo(carpentryShopBuyStoneYes, carpentryShopBuyStone);
}

private function carpentryShopBuyStoneYes():void {
	clearOutput();
	if (player.gems >= (stone * 10))
	{
		player.gems -= (stone * 10);
		flags[kFLAGS.ACHIEVEMENT_PROGRESS_YABBA_DABBA_DOO] += stone;
		if (flags[kFLAGS.ACHIEVEMENT_PROGRESS_YABBA_DABBA_DOO] >= 100) awardAchievement("Yabba Dabba Doo", kACHIEVEMENTS.GENERAL_YABBA_DABBA_DOO);
		CampStatsAndResources.StonesResc += stone;
		outputText("You hand over " + (stone * 10) + " gems. \"<i>I'll have the caravan deliver the stones to your camp as soon as you leave my shop,</i>\" he says.\n\n");
		if (CampStatsAndResources.StonesResc > SceneLib.campUpgrades.checkMaterialsCapStones()) {
			outputText("Unfortunately, your stone supply seem to be full. You inform him. He refunds you the gems.\n\n");
			player.gems += ((CampStatsAndResources.StonesResc - SceneLib.campUpgrades.checkMaterialsCapStones()) * 10);
			CampStatsAndResources.StonesResc -= (CampStatsAndResources.StonesResc - SceneLib.campUpgrades.checkMaterialsCapStones());
			outputText("Stone: " + CampStatsAndResources.StonesResc + "/" + SceneLib.campUpgrades.checkMaterialsCapStones() + "");
		}
	}
	else outputText("\"<i>I'm sorry, my friend. You do not have enough gems.</i>\"");
	statScreenRefresh();
	doNext(carpentryShopBuyStone);
}

//Sell Nails
public function carpentryShopSellNails():void {
	clearOutput();
	outputText("You ask him if he's willing to buy nails from you. He says, \"<i>Certainly! I'll be buying nails at a rate of one gem per nail.</i>\" \n\n");
	outputText("Nails: " + CampStatsAndResources.NailsResc + "/" + SceneLib.campUpgrades.checkMaterialsCapNails() + "");
	menu();
	if (CampStatsAndResources.NailsResc >= 1) addButton(0, "Sell 1", carpentryShopSellNailsAmount, 1);
	if (CampStatsAndResources.NailsResc >= 5) addButton(1, "Sell 5", carpentryShopSellNailsAmount, 5);
	if (CampStatsAndResources.NailsResc >= 10) addButton(2, "Sell 10", carpentryShopSellNailsAmount, 10);
	if (CampStatsAndResources.NailsResc >= 25) addButton(3, "Sell 25", carpentryShopSellNailsAmount, 25);
	if (CampStatsAndResources.NailsResc >= 50) addButton(4, "Sell 50", carpentryShopSellNailsAmount, 50);
	if (CampStatsAndResources.NailsResc >= 100) addButton(5, "Sell 100", carpentryShopSellNailsAmount, 100);
	if (CampStatsAndResources.NailsResc >= 200) addButton(6, "Sell 200", carpentryShopSellNailsAmount, 200);
	if (CampStatsAndResources.NailsResc >= 300) addButton(7, "Sell 300", carpentryShopSellNailsAmount, 300);
	if (CampStatsAndResources.NailsResc > 0) addButton(8, "Sell All", carpentryShopSellNailsAmount, CampStatsAndResources.NailsResc);
	addButton(14, "Back", carpentryShopInside);
}

private function carpentryShopSellNailsAmount(amount:int):void {
	nails = amount;
	clearOutput();
	outputText("You're willing to offer " + num2Text(amount) + " " + (CampStatsAndResources.NailsResc == 1 ? "piece" : "pieces") + " of nails. He replies \"<i>I'll buy that for " + amount + " gems.</i>\" \n\nDo you sell the nails?");
	doYesNo(carpentryShopSellNailsYes, carpentryShopSellNails);
}

private function carpentryShopSellNailsYes():void {
	clearOutput();
	if (CampStatsAndResources.NailsResc >= nails)
	{
		var nailses:Number = nails;
		if (player.hasPerk(PerkLib.Greedy) || player.hasPerk(PerkLib.TravelingMerchantOutfit)) nailses *= 2;
		player.gems += nailses;
		CampStatsAndResources.NailsResc -= nails;
		outputText("You sign the permission form for " + num2Text(nails) + " " + (CampStatsAndResources.NailsResc ? "piece" : "pieces") + " of nails to be taken from your camp. \"<i>Deal. Here are " + nails + " gems,</i>\" he says.\n\n");
		if (player.hasPerk(PerkLib.Greedy) || player.hasPerk(PerkLib.TravelingMerchantOutfit)) outputText("Thanks to a little magic and a lot of hard bargaining you managed to sell your nail"+(nails>1?"s":"")+" for more than normal.\n\n");
		outputText("Nails: " + CampStatsAndResources.NailsResc + "/" + SceneLib.campUpgrades.checkMaterialsCapNails() + "");
	}
	else outputText("\"<i>I'm sorry, my friend. You do not have enough nails.</i>\"");
	statScreenRefresh();
	doNext(carpentryShopSellNails);
}

//Sell wood
public function carpentryShopSellWood():void {
	clearOutput();
	outputText("You ask him if he's willing to buy wood from you. He says, \"<i>Certainly! I'll be buying wood at a rate of two gems per piece.</i>\" \n\n");
	outputText("Wood: " + CampStatsAndResources.WoodResc + "/" + SceneLib.campUpgrades.checkMaterialsCapWood() + "");
	menu();
	if (CampStatsAndResources.WoodResc >= 1) addButton(0, "Sell 1", carpentryShopSellWoodAmount, 1);
	if (CampStatsAndResources.WoodResc >= 5) addButton(1, "Sell 5", carpentryShopSellWoodAmount, 5);
	if (CampStatsAndResources.WoodResc >= 10) addButton(2, "Sell 10", carpentryShopSellWoodAmount, 10);
	if (CampStatsAndResources.WoodResc >= 25) addButton(3, "Sell 25", carpentryShopSellWoodAmount, 25);
	if (CampStatsAndResources.WoodResc >= 50) addButton(4, "Sell 50", carpentryShopSellWoodAmount, 50);
	if (CampStatsAndResources.WoodResc >= 100) addButton(5, "Sell 100", carpentryShopSellWoodAmount, 100);
	if (CampStatsAndResources.WoodResc >= 200) addButton(6, "Sell 200", carpentryShopSellWoodAmount, 200);
	if (CampStatsAndResources.WoodResc >= 300) addButton(7, "Sell 300", carpentryShopSellWoodAmount, 300);
	if (CampStatsAndResources.WoodResc > 0) addButton(8, "Sell All", carpentryShopSellWoodAmount, CampStatsAndResources.WoodResc);
	addButton(14, "Back", carpentryShopInside);
}

private function carpentryShopSellWoodAmount(amount:int):void {
	wood = amount;
	clearOutput();
	outputText("You're willing to offer " + num2Text(amount) + " " + (CampStatsAndResources.WoodResc == 1 ? "piece" : "pieces") + " of wood. He replies \"<i>I'll buy that for " + (amount * 2) + " gems.</i>\" \n\nDo you sell the wood?");
	doYesNo(carpentryShopSellWoodYes, carpentryShopSellWood);
}

private function carpentryShopSellWoodYes():void {
	clearOutput();
	if (CampStatsAndResources.WoodResc >= wood)
	{
		var woodes:Number = wood;
		var woodes2:Number = 2;
		if (player.hasPerk(PerkLib.Greedy)) woodes2 *= 2;
		if (player.hasPerk(PerkLib.TravelingMerchantOutfit)) woodes2 *= 2;
		if (woodes2 > 5) woodes2 = 5;
		player.gems += (woodes * woodes2);
		CampStatsAndResources.WoodResc -= wood;
		outputText("You sign the permission form for " + num2Text(wood) + " " + (CampStatsAndResources.WoodResc == 1 ? "piece" : "pieces") + " of wood to be unloaded from your camp. \"<i>Deal. Here are " + (wood * 2) + " gems,</i>\" he says.\n\n");
		if (player.hasPerk(PerkLib.Greedy) || player.hasPerk(PerkLib.TravelingMerchantOutfit)) outputText("Thanks to a little magic and a lot of hard bargaining you managed to sell your wood for more than normal.\n\n");
		outputText("Wood: " + CampStatsAndResources.WoodResc + "/" + SceneLib.campUpgrades.checkMaterialsCapWood() + "");
	}
	else outputText("\"<i>I'm sorry, my friend. You do not have enough wood.</i>\"");
	statScreenRefresh();
	doNext(carpentryShopSellWood);
}

//Sell Stones
public function carpentryShopSellStone():void {
	clearOutput();
	outputText("You ask him if he's willing to buy stones from you. He says, \"<i>Certainly! I'll be buying stones at a rate of four gems per piece.</i>\" \n\n");
	outputText("Stone: " + CampStatsAndResources.StonesResc + "/" + SceneLib.campUpgrades.checkMaterialsCapStones() + "");
	menu();
	if (CampStatsAndResources.StonesResc >= 1) addButton(0, "Sell 1", carpentryShopSellStoneAmount, 1);
	if (CampStatsAndResources.StonesResc >= 5) addButton(1, "Sell 5", carpentryShopSellStoneAmount, 5);
	if (CampStatsAndResources.StonesResc >= 10) addButton(2, "Sell 10", carpentryShopSellStoneAmount, 10);
	if (CampStatsAndResources.StonesResc >= 25) addButton(3, "Sell 25", carpentryShopSellStoneAmount, 25);
	if (CampStatsAndResources.StonesResc >= 50) addButton(4, "Sell 50", carpentryShopSellStoneAmount, 50);
	if (CampStatsAndResources.StonesResc >= 100) addButton(5, "Sell 100", carpentryShopSellStoneAmount, 100);
	if (CampStatsAndResources.StonesResc >= 200) addButton(6, "Sell 200", carpentryShopSellStoneAmount, 200);
	if (CampStatsAndResources.StonesResc >= 300) addButton(7, "Sell 300", carpentryShopSellStoneAmount, 300);
	if (CampStatsAndResources.StonesResc > 0) addButton(8, "Sell All", carpentryShopSellStoneAmount, CampStatsAndResources.StonesResc);
	addButton(14, "Back", carpentryShopInside);
}

private function carpentryShopSellStoneAmount(amount:int):void {
	stone = amount;
	clearOutput();
	outputText("You're willing to offer " + num2Text(amount) + " " + (CampStatsAndResources.StonesResc == 1 ? "piece" : "pieces") + " of stone. He replies \"<i>I'll buy that for " + (amount * 4) + " gems.</i>\" \n\nDo you sell the stones?");
	doYesNo(carpentryShopSellStoneYes, carpentryShopSellStone);
}

private function carpentryShopSellStoneYes():void {
	clearOutput();
	if (CampStatsAndResources.StonesResc >= stone)
	{
		var stones:Number = stone;
		var stones2:Number = 4;
		if (player.hasPerk(PerkLib.Greedy)) stones2 *= 2;
		if (player.hasPerk(PerkLib.TravelingMerchantOutfit)) stones2 *= 2;
		if (stones2 > 10) stones2 = 10;
		player.gems += (stones * stones2);
		CampStatsAndResources.StonesResc -= stone;
		outputText("You sign the permission form for " + num2Text(stone) + " " + (CampStatsAndResources.StonesResc == 1 ? "piece" : "pieces") + " of stones to be unloaded from your camp. \"<i>Deal. Here are " + (stone * 4) + " gems,</i>\" he says.\n\n");
		if (player.hasPerk(PerkLib.Greedy) || player.hasPerk(PerkLib.TravelingMerchantOutfit)) outputText("Thanks to a little magic and a lot of hard bargaining you managed to sell your stone"+(stone>1?"s":"")+" for more than normal.\n\n");
		outputText("Stone: " + CampStatsAndResources.StonesResc + "/" + SceneLib.campUpgrades.checkMaterialsCapStones() + "");
	}
	else outputText("\"<i>I'm sorry, my friend. You do not have enough stones.</i>\"");
	statScreenRefresh();
	doNext(carpentryShopSellStone);
}

//Buy toolbox
public function carpentryShopBuySet():void {
	clearOutput();
	if (player.hasKeyItem("Carpenter's Toolbox") >= 0)
	{
		if (flags[kFLAGS.MATERIALS_STORAGE_UPGRADES] < 1) flags[kFLAGS.MATERIALS_STORAGE_UPGRADES] = 1;
		outputText("<b>You already own a set of carpentry tools!</b>");
		doNext(carpentryShopInside);
		return;
	}
	outputText("You walk around for a while until you see a wooden toolbox. It's filled with assorted tools. One of them is a hammer. Another one is a saw. Even another is an axe. There is a measuring tape. There's even a book with hundreds of pages, all about how to use tools and it even has project instructions! There's also a compartment in the toolbox for nails. Just what you need to build your cabin. \n\n");
	outputText("\"<i>Two hundred gems and it's all yours,</i>\" the shopkeeper says.\n\n");
	outputText("Do you buy it?");
	if (player.gems >= 200)
	{
		doYesNo(carpentryShopBuySetYes, carpentryShopBuySetNo);
	}
	else
	{
		outputText("\n\nYou count out your gems and realize it's beyond your price range.");
		doNext(carpentryShopInside);
	}
}

public function carpentryShopBuySetYes():void {
	player.gems -= 200;
	clearOutput();
	outputText("You hand over two hundred gems to the shopkeeper. ");
	outputText("\"<i>Here you go,</i>\" he says. You feel so proud to have your own tools for building stuff! \n\n");
	outputText("<b>Gained Key Item: Carpenter's Toolbox!</b>");
	player.createKeyItem("Carpenter's Toolbox", 0, 0, 0, 0);
	flags[kFLAGS.MATERIALS_STORAGE_UPGRADES] = 1;
	statScreenRefresh();
	doNext(carpentryShopInside);
}

public function carpentryShopBuySetNo():void {
	clearOutput();
	outputText("\"<i>No thanks,</i>\" you tell him. \n\n");
	outputText("\"<i>Suit yourself,</i>\" he says as you put the box of tools back where it was.");
	doNext(carpentryShopInside);
}

//Nails Box
public function carpentryShopBuySet2():void {
	clearOutput();
	if (flags[kFLAGS.MATERIALS_STORAGE_UPGRADES] >= 2)
	{
		outputText("<b>You already own box for nails!</b>");
		doNext(carpentryShopInside);
		return;
	}
	outputText("You walk around for a while until you see a wooden box. It's similar to the one you owns already. Asking zebra owner about it purpose he saying it's to keep nails that couldn't be keep inside toolbox. Exactly what you need in case building something will need more nails than your toolbox can hold. \n\n");
	outputText("\"<i>Fifty gems and it's all yours,</i>\" the shopkeeper says.\n\n");
	outputText("Do you buy it?");
	if (player.gems >= 50)
	{
		doYesNo(carpentryShopBuySet2Yes, carpentryShopBuySet2No);
	}
	else
	{
		outputText("\n\nYou count out your gems and realize it's beyond your price range.");
		doNext(carpentryShopInside);
	}
}

public function carpentryShopBuySet2Yes():void {
	player.gems -= 50;
	clearOutput();
	outputText("You hand over fifty gems to the shopkeeper. ");
	outputText("\"<i>Here you go,</i>\" he says. You feel so proud to been able store much more than two hundred of nails that you can use for building stuff without need of traveling to Tel'Adre in case of nails shortage! \n\n");
	outputText("<b>Gained Key Item: Nail's Box!</b>");
	player.createKeyItem("Nail's Box", 0, 0, 0, 0);
	flags[kFLAGS.MATERIALS_STORAGE_UPGRADES] += 1;
	statScreenRefresh();
	doNext(carpentryShopInside);
}

public function carpentryShopBuySet2No():void {
	clearOutput();
	outputText("\"<i>No thanks,</i>\" you tell him. \n\n");
	outputText("\"<i>Suit yourself,</i>\" he says as you put the nails box back where it was.");
	doNext(carpentryShopInside);
}

//Stone Buildings
public function carpentryShopBuySet3():void {
	clearOutput();
	if (flags[kFLAGS.MATERIALS_STORAGE_UPGRADES] >= 6)
	{
		outputText("<b>You already own this guide!</b>");
		doNext(carpentryShopInside);
		return;
	}
	outputText("You walk around for a while until you see leather-bound book. It's titled 'Stone Building Guide' and briefly looking over contest you notice is about how to use stone along few other materials to make stronger than wooden structures. What is more interesting it even has project instructions for at lest few things that you think will be good to have constructed in camp! Just what you need to upgrade your steady growing settlement to next 'civilization' level. \n\n");
	outputText("\"<i>One hundred gems and it's all yours,</i>\" as usual the shopkeeper says.\n\n");
	outputText("Do you buy it?");
	if (player.gems >= 100)
	{
		doYesNo(carpentryShopBuySet3Yes, carpentryShopBuySet3No);
	}
	else
	{
		outputText("\n\nYou count out your gems and realize it's beyond your price range.");
		doNext(carpentryShopInside);
	}
}

public function carpentryShopBuySet3Yes():void {
	clearOutput();
	player.gems -= 100;
	outputText("You hand over a hundred gems to the shopkeeper. ");
	outputText("\"<i>Here you go,</i>\" he says. You feel so proud to have guide to building stone structures! \n\n");
	outputText("<b>Gained Key Item: Stone Building Guide!</b>");
	player.createKeyItem("Stone Building Guide", 0, 0, 0, 0);
	flags[kFLAGS.MATERIALS_STORAGE_UPGRADES] += 1;
	statScreenRefresh();
	doNext(carpentryShopInside);
}

public function carpentryShopBuySet3No():void {
	clearOutput();
	outputText("\"<i>No thanks,</i>\" you tell him. \n\n");
	outputText("\"<i>Suit yourself,</i>\" he says as you put the book back where it was.");
	doNext(carpentryShopInside);
}

private function urtaIsABadass():void {
	flags[kFLAGS.PC_SEEN_URTA_BADASS_FIGHT] = 1;
	clearOutput();
	outputText("There's a commotion in the streets of Tel'Adre.  A dense crowd of onlookers has formed around the center of the street, massed together so tightly that you're unable to see much, aside from the backs the other onlookers' heads.  The sound of blows impacting on flesh can be heard over the crowd's murmuring, alerting you of the fight at the gathering's core.");
	simpleChoices("Investigate", watchUrtaBeABadass, "Who cares?", telAdreMenu, "", null, "", null, "", null);
}

//-----------------
//-- KAIBA SHOP
//-----------------
public function kaibaShopMainMenu():void {
	clearOutput();
	outputText("You enter the  shop. Its sign hanging overhead proudly displaying:  <i>'Kaiba odds and ends, the accessory for YOU!’</i> Inside there are many stalls lining the walls in multiple directions. Each stall hosts various strange items put on display. Most of them you can identify as accessory and wondrous items, but others are perplexing.\n\n");
	outputText("While browsing the stalls, the owner almost silently creeps up on you. You turn in time to meet with his greedy gaze. A Tanuki that could only be Kaiba himself, smiles at you like a cat at the mouse. He breaks the awkward silence first.\n\n");
	outputText("\"<i>Welcome to my humble shop, dear and precious customer. What need brings you here today? Are you a connoisseur looking for strange artefacts from world across, or an adventurer in need of… special equipment? I’m sure I can provide you just anything you need, for a reasonable sum of course.</i>\"\n\n");
	outputText("Each word sounds almost like it was repeated endless times as he rubs his hands together" + (silly() ? ", he even has the obvious signs of $ in his scammy shopkeeper eyes": "") + ".\n\n");
	doNext(kaibaShopMainMenu2);
}

public function kaibaShopMainMenu2():void {
	menu();
	if (flags[kFLAGS.KAIBA_SHELFS] == 0) {
		if (player.hasStatusEffect(StatusEffects.KaibaDailyLimit)) {
			addButtonDisabled(2, "G.H.Ornament", "You already bought item from Kaiba today.");
			addButtonDisabled(3, "R.DeadeyeAim", "You already bought item from Kaiba today.");
			addButtonDisabled(4, "R.Ambidexty", "You already bought item from Kaiba today.");
			addButtonDisabled(5, "E.R.Armor", "You already bought item from Kaiba today.");
			addButtonDisabled(6, "I.Q.Gown", "You already bought item from Kaiba today.");
			addButtonDisabled(7, "VladimirReg", "You already bought item from Kaiba today.");
			addButtonDisabled(8, "Asterius", "You already bought item from Kaiba today.");
			addButtonDisabled(9, "C.G Hat", "You already bought item from Kaiba today.");
		}
		else {
			addButton(2, "G.H.Ornament", buyItem, headjewelries.GHORNAM).hint("Golden horn ornament - +25% to tease / black magic damage while worn on demon horns.");
			addButton(3, "R.DeadeyeAim", buyItem, jewelries.RINGDEA).hint("Ring of deadeye aim - Removes ranged accuracy penalty when flying, and increases range accuracy by 20%.");
			addButton(4, "R.Ambidexty", buyItem, jewelries.RNGAMBI).hint("Ring of Ambidexterity - Removes melee accuracy penalty when flying, and increases melee accuracy by 15%.");
			addButton(5, "E.R.Armor", buyItem, armors.ERA).hint("Elven Ranger Armor - +50% to Bow and spear damage, Agile, Revealing, Slutty seduction +10.");
			addButton(6, "I.Q.Gown", buyItem, armors.IQG).hint("Ice Queen Gown - A rare dress which may only be in Kaiba's inventory for a moment. Buy it while you can!");
			addButton(7, "VladimirReg", buyItem, armors.VLAR).hint("Vladimir Regalia - These burgundy clothes fit for a noble seems to naturally befit the style of what could be a vampire.");
			addButton(8, "Asterius", buyItem, weapons.ASTERIUS).hint("Asterius Rage - A pair of mighty but clearly evil magical axes rumored to be the artefact of the fallen war deity Asterius.");
			addButton(9, "C.G Hat", buyItem, headjewelries.COWHAT).hint("Cow Girl Hat - This hat was retrieved from an offworld gunslinger who became a cow. As such aside from its powerful enchantment that increase firearms potency it also raise milk production by 25%.");

		}
		//addButton(0, "Necklace", buyItem, necklaces.CSNECK);
		addButton(11, "-2-", kaibaShopMainMenuPage2);
		addButton(12, "-3-", kaibaShopMainMenuPage3);
		addButton(13, "-4-", kaibaShopMainMenuPage4);
	}
	if (flags[kFLAGS.KAIBA_SHELFS] == 1) {
		if (player.hasStatusEffect(StatusEffects.KaibaDailyLimit)) {
			addButtonDisabled(0, "Teddy Bear", "You already bought item from Kaiba today.");
			addButtonDisabled(1, "Old Wand", "You already bought item from Kaiba today.");
			addButtonDisabled(2, "C.S.Necklace", "You already bought item from Kaiba today.");
			addButtonDisabled(3, "B.Armor", "You already bought item from Kaiba today.");
			addButtonDisabled(4, "Soul Drill", "You already bought item from Kaiba today.");
			addButtonDisabled(5, "Hodr's bow", "You already bought item from Kaiba today.");
			addButtonDisabled(6, "Avelynn", "You already bought item from Kaiba today.");
			addButtonDisabled(7, "Oni enchanted drinking jug", "You already bought item from Kaiba today.");
			addButtonDisabled(8, "Storm Ruler", "You already bought item from Kaiba today.");
			addButtonDisabled(9, "A-Necro cloak", "You already bought item from Kaiba today.");
		}
		else {
			addButton(0, "Teddy Bear", buyItem, useables.TEDDY).hint("An old Teddy bear with a small paper with the name Mister Paw tied to it.");
			addButton(1, "Old Wand", buyItem, weapons.O_WAND).hint("An old wand. It seems to be broken or worn out, perhaps it can be repaired by a skilled wizard? It is not very useful in its current state but may be able to boost your spellpower if repaired.");
			addButton(2, "C.S.Necklace", buyItem, necklaces.CSNECK).hint("Crinos Shape necklace - Allow PC to use Crinos Shape even without perk Job: Beast Warrior with wrath costs and boost as the one gained from picking Job: Beast Warrior.");
			addButton(3, "B.Armor", buyItem, armors.BERA).hint("Berzerker Armor - Augments the potency of all rage effects as well as Crinos shape. Wrath Gained from taking damage and dealing damage increased. Does not hinder movement or beast warrior powers.");
			addButton(4, "Soul Drill", buyItem, weapons.SDRILL).hint("Soul Drill - 1H large weapon that can deal more damage the more soulforce is feed to it each turn.");
			addButton(5, "Hodr's bow", buyItem, weaponsrange.BOWHODR).hint("Hodr's bow - Bow that would apply blindess status or deal increased damage to blinded targets.");
			addButton(6, "Avelynn", buyItem, weaponsrange.AVELYNN).hint("Avelynn - Crossbow that will shoot two additional bolts each time.");
			addButton(7, "Oni enchanted drinking gourd", buyItem, miscjewelries.ONI_GOURD).hint("Oni enchanted drinking gourd - A magical drinking gourd beloved by onis. Supposedly it greatly increases its users attack power but also grants an endless supply of fresh drinks!");
			addButton(8, "Storm Ruler", buyItem, weapons.S_RULER).hint("Storm Ruler - A large sword that is wielded like a hammer. Naturally deals lightning-type damage, and inflicts 50% more damage to huge or larger enemies. Also increases physical soulskill damage by 20%.");
			addButton(9, "A-Necro cloak", buyItem, armors.ARCHNECC).hint("Arch-Necromancer cloak - An outfit once worn by a powerful necromancer. It is old and tattered yet still charged with magic. This cloak and set of jewelry doubles cold and dark damage at the expense of fire and lightning. While worn, increase spell power by 1% for every minion under your command and increase minion damage by 25%.");
		}
		//addButton(0, "Necklace", buyItem, necklaces.CSNECK);
		addButton(11, "-1-", kaibaShopMainMenuPage1);
		addButton(12, "-3-", kaibaShopMainMenuPage3);
		addButton(13, "-4-", kaibaShopMainMenuPage4);
	}
	if (flags[kFLAGS.KAIBA_SHELFS] == 2) {
		if (player.hasStatusEffect(StatusEffects.KaibaDailyLimit)) {
			addButtonDisabled(0, "S.Ornament", "You already bought item from Kaiba today.");
			addButtonDisabled(1, "Demon tail ring", "You already bought item from Kaiba today.");
			addButtonDisabled(2, "MoonGSword", "You already bought item from Kaiba today.");
			addButtonDisabled(3, "Wrathless", "You already bought item from Kaiba today.");
			addButtonDisabled(4, "T.M.Outfit", "You already bought item from Kaiba today.");
			addButtonDisabled(5, "W.I.Cloak", "You already bought item from Kaiba today.");
			addButtonDisabled(6, "S.S.Clothing", "You already bought item from Kaiba today.");
			addButtonDisabled(7, "MoonClaws", "You already bought item from Kaiba today.");
			addButtonDisabled(8, "Leaf Amulet", "You already bought item from Kaiba today.");
			addButtonDisabled(9, "Kratia's Seal", "You already bought item from Kaiba today.");
		}
		else {
			addButton(0, "S.Ornament", buyItem, headjewelries.DMONSKUL).hint("Skull hair ornament - An unique hair accessory for evil wizards greatly empower ones magic power scaling with corruption, An unique find buy it while you can because this won't last forever!");
			addButton(1, "Demon tail ornament", buyItem, miscjewelries.DMAGETO).hint("Demon tail ornament - This golden band covered with black magic incantation is big enough for an arm bracelet but was designed so it could serve as a ornament for a demon tail. This is a temporary sale.");
			addButton(2, "MoonGSword", buyItem, weapons.MGSWORD).hint("Moonlight Greatsword - dealing magical dmg instead of physical, using charge weapon will give 2x larger bonus and can use range attack in case there is no range weapon equipped.");
			addButton(3, "Wrathless", buyItem, necklaces.WRATHLE).hint("Wrathless - +10% to spellpower and removes all penalty to spellcasting or using m. specials if wrath is not at max value.");
			addButton(4, "T.M.Outfit", buyItem, armors.TRMOUTF).hint("Traveling Merchant Outfit - Increase all gems gained by 100% and increase the potency of gem based ability by 150%, reduce spellcasting cost by 60%.");
			addButton(5, "W.I.Cloak", buyItem, armors.WALIC).hint("Walpurgis Izalia Cloak - Increase fire and darkness damage by 100%, weaken all other elemental damage by 99%, increase fire resistance by 25%, reduce spellcasting cost by 60%.");
			addButton(6, "S.S.Clothing", buyItem, armors.SCANSC).hint("Scandalous Succubus Clothing - Slutty seduction 15, Count as naked, +25% to Lust strike tease damage, Double tease experience gained, Raise corruption over time, Incompatible with bra or panty, double the effect of Masochist and Sadist.");
			addButton(7, "MoonClaws", buyItem, weapons.MCLAWS).hint("Moonlight Claws - dealing magical dmg instead of physical, using charge weapon will give 2x larger bonus and can use range attack in case there is no range weapon equipped.");
			addButton(8, "Leaf Amulet", buyItem, necklaces.LEAFAMU).hint("Leaf Amulet - Increase white magic damage and evasion by 10%. (Effect doubled for elves) Decrease spells cooldown by 1 turn if used by elf. This is a temporary sale.");
			addButton(9, "Kratia's Seal", buyItem, miscjewelries.KRATIASL).hint("Kratia's Seal - Increase by 100 (150 if it's training dummy) enemy effective level in regard to enemy DR. This is a temporary sale.");
		}
		//addButton(0, "Necklace", buyItem, necklaces.CSNECK);
		//addButton(0, "Necklace", buyItem, necklaces.CSNECK);
		addButton(11, "-1-", kaibaShopMainMenuPage1);
		addButton(12, "-2-", kaibaShopMainMenuPage2);
		addButton(13, "-4-", kaibaShopMainMenuPage4);
	}
	if (flags[kFLAGS.KAIBA_SHELFS] == 3) {
		if (player.hasStatusEffect(StatusEffects.KaibaDailyLimit)) {
			addButtonDisabled(0, "Cat Gloves", "You already bought item from Kaiba today.");
			addButtonDisabled(1, "Cat Collar", "You already bought item from Kaiba today.");
			addButtonDisabled(2, "Neko Top", "You already bought item from Kaiba today.");
			addButtonDisabled(3, "NekoBottom", "You already bought item from Kaiba today.");
			addButtonDisabled(4, "F.Cloak", "You already bought item from Kaiba today.");
			addButtonDisabled(5, "F.M.Dress", "You already bought item from Kaiba today.");
			addButtonDisabled(6, "Pan Flute", "You already bought item from Kaiba today.");
			addButtonDisabled(7, "D.B.Helmet", "You already bought item from Kaiba today.");
			addButtonDisabled(8, "A-Necro bra", "You already bought item from Kaiba today.");
			addButtonDisabled(9, "A-Necro panty", "You already bought item from Kaiba today.");
		}
		else {
			addButton(0, "Cat Gloves", buyItem, weapons.CATGLOV).hint("Black Cat Gloves - Not quite a weapon as much as they are black gloves with open fingers to let the tips out. These were made and custom enchanted for a cat girl adventurer. This is a temporary sale.");
			addButton(1, "Cat Collar", buyItem, necklaces.CATBELL).hint("Leather collar with cat bell - Aside from being extra cute on you this necklace not only raises natural evasion but also allows a cat type wearer to deliver tease damage when dodging attacks. A must have when in heat. This is a temporary sale.");
			addButton(2, "Neko Top", buyItem, undergarments.BN_TOP).hint("Black Neko Leather Top - A bra made of leather black as night. Makes one slimmer than it appears, increasing evasion. Stronger at night. This is a temporary sale.");
			addButton(3, "NekoBottom", buyItem, undergarments.BN_SKIRT).hint("Black Neko Leather Bottom - A skirt made of leather black as night. Makes one slimmer than it appears, increasing evasion. Stronger at night. This is a temporary sale.");
			addButton(4, "F.Cloak", buyItem, armors.FCLOAK).hint("Francesca's Black Cloak - A cloak rumored to have been worn by the black cat adventurer Francesca the heavenly black tiger. Not exactly a strong armor per se, its true ability is to conceal its owner body's true location through a mix of glamor and illusion spell, improving the users evasiveness by leaps and bound. Francesca was a famous sword mage and as thus the cloak greatly reinforces spells casted through the medium of a weapon. This is a temporary sale.");
			addButton(5, "F.M.Dress", buyItem, armors.FMDRESS).hint("Forest Mage Dress - The wearer of this dress desire and pleasure is no longer vexed by the limitations of mortal flesh allowing one to keep control over their lust long enough to claim victory by diluting their own lust within the ambient natural world for a time. So long as a Green Magic spell was cast within the 5 previous rounds the user of this dress effectively is able to maintain their focus and mind entirely to the task at hand at the cost of potentially turning into a lecherous sex maniac due to all the dilluted lust merging back with the user at the end of combat. There is a small chance for this to backfire instead causing the ambient flora to turn on and rape the wearer of the dress. This is a temporary sale.");
			addButton(6, "Pan Flute", buyItem, weapons.PFLUTTE).hint("Pan Flute - Small mace/hammer type weapon granting bonuses: +50% spellpower, +100% performance power.");
			addButton(7, "D.B.Helmet", buyItem, headjewelries.DRABLOH).hint("Dragon Blood Helmet - Reinforce all breath weapon Effect by 50%. Deals 20% more damage against dragons.");
			addButton(8, "A-Necro bra", buyItem, undergarments.ARCHNECB).hint("Arch-Necromancer bra - A bra made of silk and ornamental bones plated in silver. Increase minion damage by 20%.");
			addButton(9, "A-Necro panty", buyItem, undergarments.ARCHNECP).hint("Arch-Necromancer panty - A panty made of silk and ornamental bones plated in silver. Increase minion damage by 20%.");
		}
		//addButton(0, "Necklace", buyItem, necklaces.CSNECK);
		addButton(11, "-1-", kaibaShopMainMenuPage1);
		addButton(12, "-2-", kaibaShopMainMenuPage2);
		addButton(13, "-3-", kaibaShopMainMenuPage3);
	}
	addButton(14, "Leave", telAdreMenu);
}
private function kaibaShopMainMenuPage1():void {
	flags[kFLAGS.KAIBA_SHELFS] = 0;
	kaibaShopMainMenu2();
}
private function kaibaShopMainMenuPage2():void {
	flags[kFLAGS.KAIBA_SHELFS] = 1;
	kaibaShopMainMenu2();
}
private function kaibaShopMainMenuPage3():void {
	flags[kFLAGS.KAIBA_SHELFS] = 2;
	kaibaShopMainMenu2();
}
private function kaibaShopMainMenuPage4():void {
	flags[kFLAGS.KAIBA_SHELFS] = 3;
	kaibaShopMainMenu2();
}

public function kaibaShopInside():void {
	clearOutput();
	outputText("Kaiba play his finger across the counter.\n\n");
	outputText("\"<i>Now now is there anything else this good merchant could sell to you? I still have plenty of trinkets you have yet to look at.</i>\"\n\n");
	kaibaShopMainMenu2();
}

private function buyItem(odd:ItemType):void{
	clearOutput();
	var cost:int = odd.value;// * 3
	if (odd.shortName == "O.Wand") {
		outputText("Kaiba acknowledges your interest in the old wand in the corner of the shop.\n\n");
		outputText("\"<i>Oh that it's just an old relic from ages past. An adventurer pawned this to me one day and it's been here ever since. The item is clearly no longer functioning correctly but who am I to dissuade you? A strong enough wizard could probably fix the thing for you. I will part with it for only " + odd.value + " gems… what do you say?</i>\"\n\n");
	} else {
		outputText("While you point toward one of the items on the display Kaiba says, \"<i>Oh, this one is quite the find. If you are Interested it is merely " + odd.value + " gems.</i>\"\n\n");
	}
	if (player.gems < cost){
		outputText("You realise you don’t have enough gems for this item. When you tell the shopkeeper so it causes Kaiba to sigh in disappointment.\n\n");
		outputText("\"<i>Fair enough keep looking around I’m sure we have a cheaper product you may need.</i>\"\n\n");
		doNext(kaibaShopInside);
	}
	else doYesNo(curry(buyItemYes,odd), buyItemNo);
}

private function buyItemYes(odd:ItemType):void {
	player.gems -= odd.value;// * 3
	statScreenRefresh();
	player.createStatusEffect(StatusEffects.KaibaDailyLimit,0,0,0,0);
	outputText("Kaiba smile wide as you hand the gems to him.\n\n");
	outputText("\"<i>Thanks for your patronage.</i>\"\n\n");
	inventory.takeItem(odd, kaibaShopInside);
}

private function buyItemNo():void {
	outputText("Kaiba sighs in disappointment.\n\n");
	outputText("\"<i>Fair enough keep looking around. I’m sure we have what you need and if you can’t see it just ask. I might have it stored away.</i>\"\n\n");
	doNext(kaibaShopInside);
}

//-----------------
//-- TRIPXI SHOP
//-----------------
public function tripxiShopMainMenu():void {
	clearOutput();
	if (player.statusEffectv2(StatusEffects.TelAdreTripxi) > 0) {
		outputText("You enter the shop and deliver the gun parts to Tripxi who overjoyed begins to rebuild the gun immediately drawing schematics in the process.\n\n");
		outputText("\"<i>Great job! We are one step closer to restoring what was lost in the demon war... Come back tomorrow and I will have a brand-new gun ready for you.</i>\"\n\n");
		if (model.time.hours >= 15) player.addStatusValue(StatusEffects.TelAdreTripxi, 3, 16);
		else player.addStatusValue(StatusEffects.TelAdreTripxi, 3, 8);
		player.changeStatusValue(StatusEffects.TelAdreTripxi, 2, 0);
		var guns:Array = [
			["Desert Eagle", StatusEffects.TelAdreTripxiGuns1, 1],
			["M1 Cerberus", StatusEffects.TelAdreTripxiGuns2, 1],
			["Tripxi Fatbilly", StatusEffects.TelAdreTripxiGuns3, 1],
			["Snippler", StatusEffects.TelAdreTripxiGuns4, 1],
			["Touhouna M3", StatusEffects.TelAdreTripxiGuns5, 1],
			["Twin Grakaturd", StatusEffects.TelAdreTripxiGuns6, 1],
			["Dart pistol", StatusEffects.TelAdreTripxiGuns1, 2],
			["Twin Dart pistol", StatusEffects.TelAdreTripxiGuns2, 2],
			["Harpoon gun", StatusEffects.TelAdreTripxiGuns3, 2],
			["Derpnade Launcher", StatusEffects.TelAdreTripxiGuns5, 2],
			["Double barreled dragon gun", StatusEffects.TelAdreTripxiGuns1, 3],
			["Lactoblasters", StatusEffects.TelAdreTripxiGuns2, 3],
			["Alakablam", StatusEffects.TelAdreTripxiGuns4, 3],
		];
		for each (var gun:Array in guns) {
			if (player.hasKeyItem(gun[0]) >= 0) {
				player.removeKeyItem(gun[0]);
				player.addStatusValue(gun[1], gun[2], 1);
			}
		}
		doNext(telAdreMenu);
	}
	else {
		if (player.hasStatusEffect(StatusEffects.TelAdreTripxi)) {
			outputText("As you enter ringing the shop bell Tripxi move on from whatever weird experiment she was on to greet you at the counter.\n\n");
			outputText("\"<i>Day [name] did you waltz over to buy firearms?</i>\"\n\n");
		}
		else {
			outputText("You approach a weird shop sign that says 'Tripxi's bombs and guns emporium' as you enter you hear something not unlike a kaboom inside.\n\n");
			outputText("\"<i>NO NO NO NO and NO that's not it! Why mom didn't had the brain cells to just keep a sample of this tech when she was still sane!</i>\"\n\n");
			outputText("A goblin is sitting by a workbench her face is darkened somewhat by what appears to be the aftermath of a recent explosion, firearms parts all around the table. She sigh in exasperation and turn toward the counter to handle her customer, namely you.\n\n");
			outputText("\"<i>Welcome to Tripxi's bombs and guns emporium my name is Tripxi, how may I help you?</i>\"\n\n");
			player.createStatusEffect(StatusEffects.TelAdreTripxi, 0, 0, 0, 0);
		}
		camp.codex.unlockEntry(kFLAGS.CODEX_ENTRY_GOBLINS);
		tripxiShopMainMenu1a();
	}
}

public function tripxiShopMainMenu1a():void {
	menu();
	spriteSelect(SpriteDb.s_tripxi);
	addButton(0, "Talk", tripxiShopTalk);
	addButton(1, "Gunshop", tripxiShopMainMenu2a);
	addButton(2, "Rent Workshop", tripxiRentWorkshop);
	if (player.hasKeyItem("Flasherbang II") < 0 && player.hasKeyItem("Blueprint - Flasherbang") < 0 && player.hasKeyItem("Blueprint - Flasherbang II") < 0) addButton(5, "Flasherbang II", curry(tripxiEngineeringBuyBlueprint, 1000, "Flasherbang II")).hint("Flasherbang II BP - 1000 gems");
	if (player.hasKeyItem("Flasherbang") < 0 && player.hasKeyItem("Flasherbang II") < 0 && player.hasKeyItem("Blueprint - Flasherbang") < 0) addButton(5, "Flasherbang", curry(tripxiEngineeringBuyBlueprint, 500, "Flasherbang")).hint("Flasherbang BP - 500 gems");
	if (player.hasKeyItem("Caustic Goonade") < 0 && player.hasKeyItem("Blueprint - Goonade") < 0 && player.hasKeyItem("Blueprint - Caustic Goonade") < 0) addButton(6, "Caustic Goonade", curry(tripxiEngineeringBuyBlueprint, 1000, "Caustic Goonade")).hint("Caustic Goonade BP - 1000 gems");
	if (player.hasKeyItem("Goonade") < 0 && player.hasKeyItem("Caustic Goonade") < 0 && player.hasKeyItem("Blueprint - Goonade") < 0) addButton(6, "Goonade", curry(tripxiEngineeringBuyBlueprint, 500, "Goonade")).hint("Goonade BP - 500 gems");
	if (player.hasKeyItem("Fire Grenade II") < 0 && player.hasKeyItem("Blueprint - Fire Grenade") < 0 && player.hasKeyItem("Blueprint - Fire Grenade II") < 0) addButton(7, "Fire Grenade II", curry(tripxiEngineeringBuyBlueprint, 1000, "Fire Grenade II")).hint("Fire Grenade II BP - 1000 gems");
	if (player.hasKeyItem("Fire Grenade") < 0 && player.hasKeyItem("Fire Grenade II") < 0 && player.hasKeyItem("Blueprint - Fire Grenade") < 0) addButton(7, "Fire Grenade", curry(tripxiEngineeringBuyBlueprint, 500, "Fire Grenade")).hint("Fire Grenade BP - 500 gems");
	if (player.hasKeyItem("Stun Grenade II") < 0 && player.hasKeyItem("Blueprint - Stun Grenade") < 0 && player.hasKeyItem("Blueprint - Stun Grenade II") < 0) addButton(8, "Stun Grenade II", curry(tripxiEngineeringBuyBlueprint, 1000, "Stun Grenade II")).hint("Stun Grenade II BP - 1000 gems");
	if (player.hasKeyItem("Stun Grenade") < 0 && player.hasKeyItem("Stun Grenade II") < 0 && player.hasKeyItem("Blueprint - Stun Grenade") < 0) addButton(8, "Stun Grenade", curry(tripxiEngineeringBuyBlueprint, 500, "Stun Grenade")).hint("Stun Grenade BP - 500 gems");
	addButton(14, "Leave", telAdreMenu);
}

private function tripxiShopTalk(talkOver:int = 1):void {
	clearOutput();
	menu();
	if (talkOver == 1){
		outputText("You tell the goblin shopkeeper you would like to have a talk with her.\n\n")
		outputText("\"<i>Just wanted a chat? Well okay, fine but make it quick, my time is mostly for either researching or gems and I would rather not waste either.</i>\"\n\n");
	}
	else{
		outputText("Tripxi looks semi bored but tries to keep the professional attitude.\n\n")
		outputText("\"<i>Well now that's sorted, is there anything else you wanted to talk about?</i>\"\n\n");
	}
	addButton(3, "Goblins", tripxiShopTalkGoblins);
	addButton(4, "Tel Adre", tripxiShopTalkTelAdre);
	if (player.statusEffectv1(StatusEffects.TelAdreTripxi) > 0) addButtonDisabled(5, "Small Selection", "You have already talked about this subject.");
	else addButton(5, "SmallSelection", tripxiShopTalkSmallSelection);
	addButton(14, "Leave", tripxiShopInside);
}

private function tripxiShopTalkGoblins():void {
	clearOutput();
	outputText("Just what was the goblin civilisation like? You haven't found ");/*(if found a goblin city in some expac) much save for (end of cut)*/outputText("a single hint of their city this far while traveling Mareth.\n\n");
	outputText("\"<i>By all means, goblin civilisation was THE thing. You guys marvel at magic swords and spells, but we had the true power of technology on our side. I wouldn't want to mean offense, but a lot of you people might as well be savages and barbarians. When the demons knocked to our doors, we laughed them off or blasted them with artillery. However, the demons aren't stupid. They knew that if they couldn't get in, they could destroy us through our surrounding. Inevitably, it was not the demons themselves who toppled down the goblin civilisation, but contaminated waters. Our geniuses fell into madness or breeding frenzy, and not long after everything our society meant fell into a race  to see who could breed faster. There may be only a few goblins left on Mareth who are not obsessed with getting impregnated by everything. You're looking at one of them.</i>\"");
	doNext(tripxiShopTalk, 2);
}
private function tripxiShopTalkTelAdre():void {
	clearOutput();
	outputText("Last you checked, the majority of the goblin population has gone prego freak mode. How has she been accepted in Tel Adre?\n\n\"<i>It's simple, I've simply always been there! ");
	outputText("While my peers were busy drinking drugged water back at our capital, I was managing my shop here. I haven't been making weapon until now though, only explosives. I began working as a standard issue firearm vendor when Tel'adre guards requested I procure them pistols. Ain't like those idiots can use anything more advanced than that anyway.</i>\"\n\n");
	doNext(tripxiShopTalk, 2);
}
private function tripxiShopTalkSmallSelection():void {
	clearOutput();
	outputText("You look up her inventory and note that she only sell basic firearms.\n\n");
	outputText("\"<i>Well, yes, I do? That's because the tech has been lost when our civilisation fell. No one makes guns anymore, and I barely got the base knowledge to assemble these pieces of junk. Primitive, isn't it? We had stuff ranging from bomb launchers to gatling guns, and all of it is now lost god knows were in the waste of Mareth. This said, you're an adventurer, aren't you?</i>\"\n\n");
	outputText("You nod to that, you are indeed an adventuring hero, the champion of Ingnam to be exact.\n\n");
	outputText("\"<i>Yea sure whatever this just means, you could help me with something. Fact is, goblin technology is lost, but not gone. There are good odds that while traveling around Mareth, you may run into old gun parts. Gather them and bring them back here. I will study them and create brand-new firearms for you.</i>\"\n\n");
	player.createStatusEffect(StatusEffects.TelAdreTripxiGuns1, 0, 0, 0, 0);
	player.createStatusEffect(StatusEffects.TelAdreTripxiGuns2, 0, 0, 0, 0);
	player.createStatusEffect(StatusEffects.TelAdreTripxiGuns3, 0, 0, 0, 0);
	player.createStatusEffect(StatusEffects.TelAdreTripxiGuns4, 0, 0, 0, 0);
	player.createStatusEffect(StatusEffects.TelAdreTripxiGuns5, 0, 0, 0, 0);
	player.createStatusEffect(StatusEffects.TelAdreTripxiGuns6, 0, 0, 0, 0);
	player.addStatusValue(StatusEffects.TelAdreTripxi, 1, 1);
	doNext(tripxiShopTalk, 2);
}

public function tripxiShopMainMenu2a():void {
	menu();
	addButton(0, weaponsrange.FLINTLK.shortName, buyItemT1, weaponsrange.FLINTLK);
	addButton(1, weaponsrange.BLUNDER.shortName, buyItemT1, weaponsrange.BLUNDER);
	addButton(2, weaponsrange.DUEL_P_.shortName, buyItemT1, weaponsrange.DUEL_P_);
	//3
	if (player.statusEffectv1(StatusEffects.TelAdreTripxiGuns1) > 0) addButton(4, weaponsrange.DESEAGL.shortName, buyItemT1, weaponsrange.DESEAGL);
	else if (player.hasStatusEffect(StatusEffects.TelAdreTripxiGuns1)) addButtonDisabled(4, "???", "Search the Desert(O). (lvl 6+)");
	if (player.statusEffectv1(StatusEffects.TelAdreTripxiGuns2) > 0) addButton(5, weaponsrange.M1CERBE.shortName, buyItemT1, weaponsrange.M1CERBE);
	else if (player.hasStatusEffect(StatusEffects.TelAdreTripxiGuns2)) addButtonDisabled(5, "???", "Search the Swamp.");
	if (player.statusEffectv1(StatusEffects.TelAdreTripxiGuns3) > 0) addButton(6, weaponsrange.TRFATBI.shortName, buyItemT1, weaponsrange.TRFATBI);
	else if (player.hasStatusEffect(StatusEffects.TelAdreTripxiGuns3)) addButtonDisabled(6, "???", "Search the Volcanic Crag.");
	if (player.statusEffectv1(StatusEffects.TelAdreTripxiGuns4) > 0) addButton(7, weaponsrange.SNIPPLE.shortName, buyItemT1, weaponsrange.SNIPPLE);
	else if (player.hasStatusEffect(StatusEffects.TelAdreTripxiGuns4)) addButtonDisabled(7, "???", "Search the Plains.");
	if (player.statusEffectv1(StatusEffects.TelAdreTripxiGuns5) > 0) addButton(8, weaponsrange.TOUHOM3.shortName, buyItemT1, weaponsrange.TOUHOM3);
	else if (player.hasStatusEffect(StatusEffects.TelAdreTripxiGuns5)) addButtonDisabled(8, "???", "Search the Caves.");
	if (player.statusEffectv1(StatusEffects.TelAdreTripxiGuns6) > 0) addButton(9, weaponsrange.TWINGRA.shortName, buyItemT1, weaponsrange.TWINGRA);
	else if (player.hasStatusEffect(StatusEffects.TelAdreTripxiGuns6)) addButtonDisabled(9, "???", "Search the Battlefield(B).");
	
	addButtonDisabled(11, "-1-", "Shelf 1");
	addButton(12, "-2-", tripxiShopMainMenu2b);
	addButton(13, "-3-", tripxiShopMainMenu2c);
	addButton(14, "Back", tripxiShopInside);
}
public function tripxiShopMainMenu2b():void {
	menu();
	addButton(0, weaponsrange.ADBSHOT.shortName, buyItemT2, weaponsrange.ADBSHOT, false);
	addButton(1, weaponsrange.ADBSCAT.shortName, buyItemT2, weaponsrange.ADBSCAT, false);
	addButton(2, weaponsrange.SIXSHOT.shortName, buyItemT2, weaponsrange.SIXSHOT, false);
	//3
	if (player.statusEffectv2(StatusEffects.TelAdreTripxiGuns1) > 0) addButton(4, weaponsrange.DPISTOL.shortName, buyItemT2, weaponsrange.DPISTOL, false);
	else if (player.hasStatusEffect(StatusEffects.TelAdreTripxiGuns1)) addButtonDisabled(4, "???", "Search the Blight Ridge.");
	if (player.statusEffectv2(StatusEffects.TelAdreTripxiGuns2) > 0) addButton(5, weaponsrange.TDPISTO.shortName, buyItemT2, weaponsrange.TDPISTO, false);
	else if (player.hasStatusEffect(StatusEffects.TelAdreTripxiGuns2)) addButtonDisabled(5, "???", "Search the Defiled Ravine.");
	if (player.statusEffectv2(StatusEffects.TelAdreTripxiGuns3) > 0) addButton(6, weaponsrange.HARPGUN.shortName, buyItemT2, weaponsrange.HARPGUN, false);
	else if (player.hasStatusEffect(StatusEffects.TelAdreTripxiGuns3)) addButtonDisabled(6, "???", "Search the Beach.");
	//7 - Sakuno M2
	if (player.statusEffectv2(StatusEffects.TelAdreTripxiGuns5) > 0) addButton(8, weaponsrange.DERPLAU.shortName, buyItemT2, weaponsrange.DERPLAU, false);
	else if (player.hasStatusEffect(StatusEffects.TelAdreTripxiGuns5)) addButtonDisabled(8, "???", "Search the Low Mountains.");
	//9 - Tediore pistol
	addButton(10, miscjewelries.BAMOBAG.shortName, buyItemT2, miscjewelries.BAMOBAG, true);
	addButton(11, "-1-", tripxiShopMainMenu2a);
	addButtonDisabled(12, "-2-", "Shelf 2");
	addButton(13, "-3-", tripxiShopMainMenu2c);
	addButton(14, "Back", tripxiShopInside);
}

public function tripxiShopMainMenu2c():void {
	menu();
	addButton(0, weaponsrange.IVIARG_.shortName, buyItemT3, weaponsrange.IVIARG_);
	addButton(1, weaponsrange.HARKON1.shortName, buyItemT3, weaponsrange.HARKON1);
	//2
	//3
	if (player.statusEffectv3(StatusEffects.TelAdreTripxiGuns1) > 0) addButton(4, weaponsrange.DBDRAGG.shortName, buyItemT3, weaponsrange.DBDRAGG);
	else if (player.hasStatusEffect(StatusEffects.TelAdreTripxiGuns1)) addButtonDisabled(4, "???", "Search the Volcanic Crag.");
	if (player.statusEffectv3(StatusEffects.TelAdreTripxiGuns2) > 0) addButton(5, weaponsrange.LBLASTR.shortName, buyItemT3, weaponsrange.LBLASTR);
	else if (player.hasStatusEffect(StatusEffects.TelAdreTripxiGuns2)) addButtonDisabled(5, "???", "Search the Hills.");
	//6 - Harkonnen II - BP req. from some dark place/area?
	if (player.statusEffectv3(StatusEffects.TelAdreTripxiGuns4) > 0) addButton(7, weaponsrange.ALAKABL.shortName, buyItemT3, weaponsrange.ALAKABL);
	else if (player.hasStatusEffect(StatusEffects.TelAdreTripxiGuns3)) addButtonDisabled(7, "???", "Search the Forest(I).");
	//addButton(8, weaponsrange.FLINTLK.shortName, buyItemT3, weaponsrange.);
	//addButton(9, weaponsrange.FLINTLK.shortName, buyItemT3, weaponsrange.);

	addButton(11, "-1-", tripxiShopMainMenu2a);
	addButton(12, "-2-", tripxiShopMainMenu2b);
	addButtonDisabled(13, "-3-", "Shelf 3");
	addButton(14, "Back", tripxiShopInside);
}

public function tripxiShopInside():void {
	clearOutput();
	outputText("Tripxi awaits at the counter giving a glance every now and then at her project at the back of the store, she's likely in a rush to resume working. Despite all this she try and keep the shopkeeper act... at least until you're gone.\n\n");
	outputText("\"<i>So [name] can I interest you into any of my wares?</i>\"\n\n");
	tripxiShopMainMenu1a();
}

private function buyItemT1(odd:ItemType, page:int = 1):void{
	clearOutput();
	var cost:int = odd.value;
	outputText("You point at the " + odd.longName + " and Tripxi put it on the counter.\n\n\"<i>Yea sure this thing will only be " + odd.value + " gems. Hope you got the money on you.</i>\"\n\n");
	if (player.gems < cost){
		outputText("Sadly no you don't and Tripxi put back the thing in its display case.\n\n");
		outputText("\"<i>Anything else I can do for you then?</i>\"\n\n");
		doNext(tripxiShopMainMenu2a);
	}
	else doYesNo(curry(buyItemT1Yes,odd), buyItemT1No);
}
private function buyItemT1Yes(odd:ItemType):void {
	player.gems -= odd.value;
	statScreenRefresh();
	outputText("You pass on the gems to Tripxi who hands you the weapon over.\n\n");
	outputText("\"<i>Kill some demons with this baby will you. I'd like to think that my tools help clean the place some of my peers are busy dirtying with stupid sex toys.</i>\"\n\n");
	inventory.takeItem(odd, tripxiShopMainMenu2a);
}
private function buyItemT1No():void {
	outputText("After thinking no you will think it through first.\n\n");
	outputText("\"<i>Fine no skin of my back it's not like the city has me paying a rent for this shop anyway since I provide them with weapons.</i>\"\n\n");
	doNext(tripxiShopMainMenu2a);
}
private function buyItemT2(odd:ItemType, nonweapon:Boolean):void{
	clearOutput();
	var cost:int = odd.value;
	outputText("You point at the " + odd.longName + " and Tripxi put it on the counter.\n\n\"<i>Yea sure this thing will only be " + odd.value + " gems. Hope you got the money on you.</i>\"\n\n");
	if (player.gems < cost){
		outputText("Sadly no you don't and Tripxi put back the thing in its display case.\n\n");
		outputText("\"<i>Anything else I can do for you then?</i>\"\n\n");
		doNext(tripxiShopMainMenu2b);
	}
	else doYesNo(curry(buyItemT2Yes,odd,nonweapon), buyItemT2No);
}
private function buyItemT2Yes(odd:ItemType, nonweapon:Boolean):void {
	player.gems -= odd.value;
	statScreenRefresh();
	outputText("You pass on the gems to Tripxi who hands you the "+(nonweapon?"item":"weapon")+" over.\n\n");
	outputText("\"<i>Kill some demons with this"+(nonweapon?"":" baby will you")+". I'd like to think that my tools help clean the place some of my peers are busy dirtying with stupid sex toys.</i>\"\n\n");
	inventory.takeItem(odd, tripxiShopMainMenu2b);
}
private function buyItemT2No():void {
	outputText("After thinking no you will think it through first.\n\n");
	outputText("\"<i>Fine no skin of my back it's not like the city has me paying a rent for this shop anyway since I provide them with weapons.</i>\"\n\n");
	doNext(tripxiShopMainMenu2b);
}
private function buyItemT3(odd:ItemType):void{
	clearOutput();
	var cost:int = odd.value;
	outputText("You point at the " + odd.longName + " and Tripxi put it on the counter.\n\n\"<i>Yea sure this thing will only be " + odd.value + " gems. Hope you got the money on you.</i>\"\n\n");
	if (player.gems < cost){
		outputText("Sadly no you don't and Tripxi put back the thing in its display case.\n\n");
		outputText("\"<i>Anything else I can do for you then?</i>\"\n\n");
		doNext(tripxiShopMainMenu2c);
	}
	else doYesNo(curry(buyItemT3Yes,odd), buyItemT3No);
}
private function buyItemT3Yes(odd:ItemType):void {
	player.gems -= odd.value;
	statScreenRefresh();
	outputText("You pass on the gems to Tripxi who hands you the weapon over.\n\n");
	outputText("\"<i>Kill some demons with this baby will you. I'd like to think that my tools help clean the place some of my peers are busy dirtying with stupid sex toys.</i>\"\n\n");
	inventory.takeItem(odd, tripxiShopMainMenu2c);
}
private function buyItemT3No():void {
	outputText("After thinking no you will think it through first.\n\n");
	outputText("\"<i>Fine no skin of my back it's not like the city has me paying a rent for this shop anyway since I provide them with weapons.</i>\"\n\n");
	doNext(tripxiShopMainMenu2c);
}

private function tripxiRentWorkshop():void {
	clearOutput();
	outputText("You let Tripxi know that you would like to borrow her workshop.\n\n");
	outputText("What you need a workshop to craft your toys? Yea whatever"+(player.isGoblinoid()?"":" normally we have a policy not to lend over these kinda room to non goblins but I don't care about college politics anymore. If the engineer college does protest and they won't because they have been thoroughly annihilated by the demon just say that I wasn't home when you used it")+". Beside I gota make do if you wanna use my workshop it will be a hundred gem and this is non negotiable.\n\n");
	menu();
	addButtonIfTrue(1, "Yes", tripxiRentWorkshopYes, "Need 100 gems to use her workshop", player.gems >= 100);
	addButton(3, "No", tripxiShopInside);
}
private function tripxiRentWorkshopYes():void {
	clearOutput();
	outputText("Metal Pieces: " + CampStatsAndResources.MetalPieces + "/200" + "\n");
	outputText("Energy Cores: " + CampStatsAndResources.EnergyCoreResc + "/200" + "\n");
	outputText("\nWhich blueprints will you work on today?\n\n");
	if (player.hasKeyItem("Blueprint - Flasherbang II") >= 0) outputText("Flasherbang II - Req. 200+ int, Flasherbang, 10 metal pieces, 5 energy cores.\n");
	if (player.hasKeyItem("Blueprint - Flasherbang") >= 0) outputText("Flasherbang - Req. 100+ int, 2 metal pieces, 1 energy core.\n");
	if (player.hasKeyItem("Blueprint - Caustic Goonade") >= 0) outputText("Caustic Goonade - Req. 200+ int, Goonade, 10 metal pieces, 5 wet cloth, 1 methir crystal.\n");
	if (player.hasKeyItem("Blueprint - Goonade") >= 0) outputText("Goonade - Req. 100+ int, 2 metal pieces, 1 wet cloth.\n");
	if (player.hasKeyItem("Blueprint - Fire Grenade II") >= 0) outputText("Fire Grenade II - Req. 200+ int, Fire Grenade, 10 metal pieces, 5 salamander firewaters.\n");
	if (player.hasKeyItem("Blueprint - Fire Grenade") >= 0) outputText("Fire Grenade - Req. 100+ int, 2 metal pieces, 1 salamander firewater.\n");
	if (player.hasKeyItem("Blueprint - Stun Grenade II") >= 0) outputText("Stun Grenade II - Req. 200+ int, Stun Grenade, 10 metal pieces, 5 voltage topazes, 1 raiju plasma.\n");
	if (player.hasKeyItem("Blueprint - Stun Grenade") >= 0) outputText("Stun Grenade - Req. 100+ int, 2 metal pieces, 1 voltage topaz.\n");
	menu();
	if (player.hasKeyItem("Blueprint - Flasherbang II") >= 0 && player.hasKeyItem("Flasherbang") >= 0 && player.inte >= 200 && CampStatsAndResources.MetalPieces >= 10 && CampStatsAndResources.EnergyCoreResc >= 5) addButton(0, "Flasherbang II", tripxiWorkshopFlasherbangII).hint("Flasherbang II - The images flow doesn’t stop after the initial flash periodically arousing the opponent further and weakening its lust resistance for 6 more rounds - 200+ int, Flasherbang, 10 metal pieces, 5 energy cores, 8 hours of work");
	if (player.hasKeyItem("Blueprint - Flasherbang") >= 0 && player.inte >= 100 && CampStatsAndResources.MetalPieces >= 2 && CampStatsAndResources.EnergyCoreResc >= 1) addButton(0, "Flasherbang", tripxiWorkshopFlasherbang).hint("Flasherbang - Toss a grenade that overloads the brain with lewd images and light rendering one blind, aroused and increasingly susceptible to lust chemicals - 100+ int, 2 metal pieces, 1 energy core, 4 hours of work");
	if (player.hasKeyItem("Blueprint - Caustic Goonade") >= 0 && player.hasKeyItem("Goonade") >= 0 && player.inte >= 200 && CampStatsAndResources.MetalPieces >= 10 && player.hasItem(consumables.WETCLTH, 5) && player.hasItem(consumables.METHIRC, 1)) addButton(4, "Caustic Goonade", tripxiWorkshopCausticGoonade).hint("Caustic Goonade - Toss a grenade that splatter acidic sticky goo everywhere hindering movement and flight. Enemies hit by this lose the flight status effect and can be targeted as if on the ground. Drop opponent armor class by 100% - 200+ int, Goonade, 10 metal pieces, 5 wet cloths, 1 methir crystal, 8 hours of work");
	if (player.hasKeyItem("Blueprint - Goonade") >= 0 && player.inte >= 100 && CampStatsAndResources.MetalPieces >= 2 && player.hasItem(consumables.WETCLTH, 1)) addButton(1, "Goonade", tripxiWorkshopGoonade).hint("Goonade - Toss a grenade that splatter sticky goo everywhere hindering movement and flight for 10 turns. Enemies hit by this lose the flight status effect and can be targeted as if on the ground - 100+ int, 2 metal pieces, 1 wet cloth, 4 hours of work");
	if (player.hasKeyItem("Blueprint - Fire Grenade II") >= 0 && player.hasKeyItem("Fire Grenade") >= 0 && player.inte >= 200 && CampStatsAndResources.MetalPieces >= 10 && player.hasItem(consumables.SALAMFW, 5)) addButton(2, "Fire Grenade II", tripxiWorkshopFireGrenadeII).hint("Fire Grenade II - Upgrade the fire grenade explosion to also deal fire damage - 200+ int, Fire Grenade, 10 metal pieces, 5 salamander firewaters, 8 hours of work");
	if (player.hasKeyItem("Blueprint - Fire Grenade") >= 0 && player.inte >= 100 && CampStatsAndResources.MetalPieces >= 2 && player.hasItem(consumables.SALAMFW, 1)) addButton(2, "Fire Grenade", tripxiWorkshopFireGrenade).hint("Fire Grenade - Toss a grenade that sets foes on fire inflicting the burn status effect - 100+ int, 2 metal pieces, 1 salamander firewater, 4 hours of work");
	if (player.hasKeyItem("Blueprint - Stun Grenade II") >= 0 && player.hasKeyItem("Stun Grenade") >= 0 && player.inte >= 200 && CampStatsAndResources.MetalPieces >= 10 && player.hasItem(consumables.VOLTTOP, 5) && player.hasItem(useables.RPLASMA, 1)) addButton(7, "Stun Grenade II", tripxiWorkshopStunGrenadeII).hint("Stun Grenade II - Upgrade the stun grenade explosion to also deal lightning damage - 200+ int, Stun Grenade, 10 metal pieces, 5 voltage topazes, 1 raiju plasma, 8 hours of work");
	if (player.hasKeyItem("Blueprint - Stun Grenade") >= 0 && player.inte >= 100 && CampStatsAndResources.MetalPieces >= 2 && player.hasItem(consumables.VOLTTOP, 1)) addButton(3, "Stun Grenade", tripxiWorkshopStunGrenade).hint("Stun Grenade - Toss a grenade that sets stun foe for 1 round. (4 round cd) - 100+ int, 2 metal pieces, 1 voltage topaz, 4 hours of work");
	addButton(14, "Back", tripxiShopInside);
}
public function tripxiWorkshopFlasherbangII():void {
	clearOutput();
	player.gems -= 100;
	CampStatsAndResources.MetalPieces -= 10;
	CampStatsAndResources.EnergyCoreResc -= 5;
	outputText("You get to work spending the necessary time to craft your newest toy. After eight hours your brand new Flasherbang II is ready.\n\n");
	player.createKeyItem("Flasherbang II", 0, 0, 0, 0);
	player.removeKeyItem("Blueprint - Flasherbang II");
	player.removeKeyItem("Flasherbang");
	statScreenRefresh();
	doNext(camp.returnToCampUseEightHours);
}
public function tripxiWorkshopFlasherbang():void {
	clearOutput();
	player.gems -= 100;
	CampStatsAndResources.MetalPieces -= 2;
	CampStatsAndResources.EnergyCoreResc -= 1;
	outputText("You get to work spending the necessary time to craft your newest toy. After four hours your brand new Flasherbang is ready.\n\n");
	player.createKeyItem("Flasherbang", 0, 0, 0, 0);
	player.removeKeyItem("Blueprint - Flasherbang");
	statScreenRefresh();
	doNext(camp.returnToCampUseFourHours);
}
public function tripxiWorkshopCausticGoonade():void {
	clearOutput();
	player.gems -= 100;
	CampStatsAndResources.MetalPieces -= 10;
	player.destroyItems(consumables.WETCLTH, 5);
	player.destroyItems(consumables.METHIRC, 1);
	outputText("You get to work spending the necessary time to craft your newest toy. After eight hours your brand new Caustic Goonade is ready.\n\n");
	player.createKeyItem("Caustic Goonade", 0, 0, 0, 0);
	player.removeKeyItem("Blueprint - Caustic Goonade");
	player.removeKeyItem("Goonade");
	statScreenRefresh();
	doNext(camp.returnToCampUseEightHours);
}
public function tripxiWorkshopGoonade():void {
	clearOutput();
	player.gems -= 100;
	CampStatsAndResources.MetalPieces -= 2;
	player.destroyItems(consumables.WETCLTH, 1);
	outputText("You get to work spending the necessary time to craft your newest toy. After four hours your brand new Goonade is ready.\n\n");
	player.createKeyItem("Goonade", 0, 0, 0, 0);
	player.removeKeyItem("Blueprint - Goonade");
	statScreenRefresh();
	doNext(camp.returnToCampUseFourHours);
}
public function tripxiWorkshopFireGrenadeII():void {
	clearOutput();
	player.gems -= 100;
	CampStatsAndResources.MetalPieces -= 10;
	player.destroyItems(consumables.SALAMFW, 5);
	outputText("You get to work spending the necessary time to craft your newest toy. After eight hours your brand new Fire Grenade II is ready.\n\n");
	player.createKeyItem("Fire Grenade II", 0, 0, 0, 0);
	player.removeKeyItem("Blueprint - Fire Grenade II");
	player.removeKeyItem("Fire Grenade");
	statScreenRefresh();
	doNext(camp.returnToCampUseEightHours);
}
public function tripxiWorkshopFireGrenade():void {
	clearOutput();
	player.gems -= 100;
	CampStatsAndResources.MetalPieces -= 2;
	player.destroyItems(consumables.SALAMFW, 1);
	outputText("You get to work spending the necessary time to craft your newest toy. After four hours your brand new Fire Grenade is ready.\n\n");
	player.createKeyItem("Fire Grenade", 0, 0, 0, 0);
	player.removeKeyItem("Blueprint - Fire Grenade");
	statScreenRefresh();
	doNext(camp.returnToCampUseFourHours);
}
public function tripxiWorkshopStunGrenadeII():void {
	clearOutput();
	player.gems -= 100;
	CampStatsAndResources.MetalPieces -= 10;
	player.destroyItems(consumables.VOLTTOP, 5);
	player.destroyItems(useables.RPLASMA, 1);
	outputText("You get to work spending the necessary time to craft your newest toy. After eight hours your brand new Stun Grenade II is ready.\n\n");
	player.createKeyItem("Stun Grenade II", 0, 0, 0, 0);
	player.removeKeyItem("Blueprint - Stun Grenade II");
	player.removeKeyItem("Stun Grenade");
	statScreenRefresh();
	doNext(camp.returnToCampUseEightHours);
}
public function tripxiWorkshopStunGrenade():void {
	clearOutput();
	player.gems -= 100;
	CampStatsAndResources.MetalPieces -= 2;
	player.destroyItems(consumables.VOLTTOP, 1);
	outputText("You get to work spending the necessary time to craft your newest toy. After four hours your brand new Stun Grenade is ready.\n\n");
	player.createKeyItem("Stun Grenade", 0, 0, 0, 0);
	player.removeKeyItem("Blueprint - Stun Grenade");
	statScreenRefresh();
	doNext(camp.returnToCampUseFourHours);
}

private function tripxiEngineeringBuyBlueprint(cost:Number, itemName:String):void {
	clearOutput();
	if (player.gems >= cost) {
		player.gems -= cost;
		outputText("Ah? These? Yea in between my work on researching firearms I've been working on explosives. Those can be yours for a few five hundreds how about it? Sure enough even a dumb non goblin like you could craft these.\n\n");
		outputText("<b>Gained Key Item: Blueprint - "+itemName+"!</b>");
		player.createKeyItem("Blueprint - "+itemName+"", 0, 0, 0, 0);
		statScreenRefresh();
		doNext(tripxiShopInside);
	}
	else tripxiEngineeringBuyBlueprintNotEnoughGems();
	
}
private function tripxiEngineeringBuyBlueprintNotEnoughGems():void {
	outputText("You would like to buy this item but you're short on gems...\n\n");
	doNext(tripxiShopInside);
}

//[Invetigate]
private function watchUrtaBeABadass():void {
	clearOutput();
	SceneLib.urta.urtaSprite();
	outputText("You shoulder past the bulky centaurs, ignore the rough fur of the nearby wolves and hounds as it brushes against you, and press your way through to the center of the crowd.  Eventually the throng parts, revealing the embattled combatants.  A snarling wolf, nearly eight feet tall, towers over Urta.  The comparatively diminutive fox-woman is girded in light leather armor and dripping with sweat.  The larger wolf-man is staggering about, and his dark brown fur is matted with blood.\n\n");

	outputText("The bigger canid charges, snarling, with his claws extended.  Urta sidesteps and pivots, her momentum carrying her foot around in a vicious kick.  Her foot hits the side of the beast's knee hard enough to buckle it, and the wolf goes down on his knees with an anguished cry.  Urta slips under his arm and twists, turning his slump into a fall.  A cloud of dust rises from the heavy thud of the beast's body as it slams into the cobblestone street.\n\n");

	outputText("Now that it's immobile, you get can get a better look at the defeated combatant, and you're ");
	if(player.hasStatusEffect(StatusEffects.Infested)) outputText("aroused");
	else if(player.cor < 50) outputText("horrified");
	else outputText("confused");
	outputText(" by what you see.  A pair of thick, demonic horns curve back over the beast's head, piercing through the bottoms of its wolf-like ears.  Its entire body is covered in rippling muscle, leaving you in no doubt of its strength.  Even with a broken knee, the wolf-man is clearly aroused: protruding from a bloated sheath, his massive dog-dick is fully erect, solid black in color, with an engorged knot.  Small white worms crawl over the surface of his penis, wriggling out of the tip and crawling down the length, leaving trails of slime behind them.\n\n");

	outputText("Urta kneels down onto the corrupted wolf's throat, cutting off its air as it foams and struggles under her.  With grim determination, she holds the weakening, demonically-tainted wolf underneath her, leaning all of her body-weight into her knee to keep it down.  It struggles for what seems like ages, but eventually the tainted wolf's eyes roll closed.  Urta nods and rises, watching closely as the beast's breathing resumes.\n\n");

	outputText("She barks, \"<i>Get this one outside the walls before he wakes.  I won't have this corrupted filth in our city, and make sure you get the wards updated.  If he manages to find his way back, you sorry excuses for guards will be going out with him.</i>\"\n\n");
	outputText("A few dog-morphs in similar armor to Urta approach and lash ropes around the wolf's legs.  They hand a line to a centaur, and together the party begins dragging the unconscious body away.  With the action over, the crowd begins dispersing.  More than a few males nod to Urta respectfully.  She keeps her expression neutral and excuses herself to resume her rounds, wiping her hands off on her armor-studded skirt as she leaves.");
	doNext(telAdreMenu);
}

public function gymDesc():void {
	//PREGGO ALERT!
	if (flags[kFLAGS.PC_IS_A_GOOD_COTTON_DAD] + flags[kFLAGS.PC_IS_A_DEADBEAT_COTTON_DAD] == 0 && cotton.pregnancy.isPregnant) {
		cotton.cottonPregnantAlert();
		return;
	}

	clearOutput();
	outputText("Even though Ingnam, your hometown, was a large, prosperous village, you never saw a gym before coming to Tel'Adre.  The structure itself has numerous architectural differences from the surrounding buildings: short, waist-high walls, an arched ceiling supported by simple columns, and a sand-covered floor.  Perhaps the only 'normal' rooms inside are the changing stands and bathrooms, which ");
	if(player.cor < 35) outputText("thankfully ");
	else if(flags[kFLAGS.PC_FETISH] > 0 || player.cor > 80) outputText("unfortunately ");
	outputText("have full sized walls to protect their users' privacy.  A breeze blows by, revealing that the open-air design provides great ventilation.  You note a wall of weights of different sizes and shapes, perfect for building muscle and bulking up.  There are also jogging tracks and even a full-sized, grass-covered track out back for centaurs to run on.  Though some of the equipment seems a bit esoteric in nature, you're sure you can make use of most of this stuff.\n\n");

	outputText("Though the gym sees heavy use by the city guard and various citizens, it's not too busy at present.");
	//(Add possible character descripts here)
	//(An extraordinarily well-muscled centaur male is by the weights, lifting some huge dumbbells and sweating like crazy.  In true centaur fashion, he's not wearing any clothes, but then again, male centaurs don't have much that regular clothes would hide.)
	//(There's a lizan girl jogging laps on one of the tracks.  She's quite thin, but her muscles have a lean definition to them.  She's wearing a one-piece, spandex leotard that hugs her tight ass and pert, b-cup breasts nicely.)
	outputText("  There's a centauress in a tank-top just inside the doorway with huge, rounded melons and perky nipples, but she merely coughs to get you to look up and says, \"<i>");
	if(flags[kFLAGS.LIFETIME_GYM_MEMBER] == 0) outputText("10 gems an hour to use the facilities here, or 500 for a life-time membership.</i>\"  She has her hands on her hips, and it looks you'll have to pay ten gems to actually get to use any of this stuff.");
	else outputText("Oh, welcome back [name].  Have a nice workout!</i>\"");

	if(player.gems < 10 && flags[kFLAGS.LIFETIME_GYM_MEMBER] == 0) {
		outputText("\n\n<b>You reach into your pockets for the fee and come up empty.  It looks like you don't have enough money to use the equipment or meet anyone.  Damn!</b>");
		//(back to tel'adre streets)
		doNext(telAdreMenu);
		return;
	}
	lottie.lottieAppearance();
	if(flags[kFLAGS.LOPPE_MET] > 0 && flags[kFLAGS.LOPPE_DISABLED] == 0) {
		if (SceneLib.loppe.pregnancy.isPregnant) SceneLib.loppe.loppePregAppearance();
		else outputText("\n\nYou spot Loppe the laquine wandering around, towel slung over her shoulder.  When she sees you, she smiles and waves to you and you wave back.");
	}
	if(model.time.hours > 9 && model.time.hours < 14) heckel.heckelAppearance();

	gymMenu();
}

private function gymMenu():void {
	menu();
	//Core gym interactions
	addButton(0, "ChangeRoom", jasun.changingRoom).hint("Investigate the change room. Maybe you'll find somebody interesting?");
	addButton(1, "Jog", goJogging).hint("Jog on the track and improve your speed.");
	addButton(2, "LiftWeights", weightLifting).hint("Build up your strength with the weights.", "Lift Weight");
	if (flags[kFLAGS.LIFETIME_GYM_MEMBER] == 0)
		addButtonIfTrue(4, "Life Member", buyGymLifeTimeMembership,
			"You cannot afford to purchase the lifetime membership for the gym. You need 500 gems.", player.gems >= 500,
			"Buy lifetime membership for 500 gems? It could save you gems in the long run.", "Lifetime Membership");
	//NPCs
	if (flags[kFLAGS.PC_IS_A_DEADBEAT_COTTON_DAD] == 0 && cotton.cottonsIntro()) addButton(5, flags[kFLAGS.COTTON_MET_FUCKED] > 0 ? "Cotton" : "Horsegirl", cotton.cottonGreeting);
	if (model.time.hours > 9 && model.time.hours <= 15) addButton(6, flags[kFLAGS.MET_HECKEL] > 0 ? "Heckel" : "Hyena", heckel.greetHeckel);
	if (ifris.ifrisIntro()) addButton(7, flags[kFLAGS.MET_IFRIS] > 0 ? "Ifris" : "Demon-Girl", ifris.approachIfris);
	addButton(8, flags[kFLAGS.LOTTIE_TIMES_ENCOUNTERED] > 0 ? "Lottie" : "Pig-Girl", lottie.lottieAppearance(false));
	if (flags[kFLAGS.LOPPE_MET] > 0 && flags[kFLAGS.LOPPE_DISABLED] == 0 && SceneLib.loppe.pregnancy.isPregnant) addButton(9, "Loppe", SceneLib.loppe.loppePreggoApproached);
	else if (flags[kFLAGS.LOPPE_MET] > 0 && flags[kFLAGS.LOPPE_DISABLED] == 0) addButton(9, "Loppe", SceneLib.loppe.loppeGenericMeetings);
	if (pablo.pabloIntro() && flags[kFLAGS.PABLO_FREAKED_OUT_OVER_WORMS] != 1) addButton(10, flags[kFLAGS.PABLO_MET] > 0 ? "Pablo" : "Imp?", pablo.approachPablo);
	addButton(14, "Leave", telAdreMenu);
}

private function buyGymLifeTimeMembership():void {
	clearOutput();
	//[Buy LifeTime Membership]
	if (silly()) outputText("\"<i>Shut up and take my gems!</i>\" you shout as you pull out your gem-pouch. \n\n"); //Shut up and take my gems!
	outputText("You fish into your pouches and pull out 500 gems, dumping them into the centaur's hands.  Her eyes widen as she turns and trots towards a counter in the back.  She leans over as she counts, giving you a generous view down her low-cut top at the cleavage she barely bothers to conceal.");
	if(player.hasCock()) {
		outputText("  It brings a flush to your face that has nothing to do with exercise."); // no you won't...
		dynStats("lus", (10+player.lib/10), "scale", false);
	}
	flags[kFLAGS.LIFETIME_GYM_MEMBER] = 1;
	player.gems -= 500;
	statScreenRefresh();
	//[Bring up gym menu]
	gymMenu();
}

private function weightLifting():void {
	clearOutput();
	//Too tired?  Fuck off.
	if(player.fatigue > player.maxOverFatigue() - 25) {
		outputText("<b>There's no way you could exercise right now - you're exhausted!</b>  ");
		if(flags[kFLAGS.LIFETIME_GYM_MEMBER] == 0) outputText("It'd be better to save your money and come back after you've rested.");
		doNext(telAdreMenu);
		return;
	}
	//Deduct gems if not a full member.
	if(flags[kFLAGS.LIFETIME_GYM_MEMBER] == 0) {
		player.gems -= 10;
		statScreenRefresh();
	}
	//[Lift Weights] +25 fatigue!
	fatigue(25);
	//TEXTS!
	outputText("You walk up to the weights and begin your workout.  ");
	//(< 25 str)
	if(player.str < 25) outputText("You have to start out on the smaller weights to the left side of the rack due to your strength, but even so, you manage to work up a good burn and a modest sweat.");
	//(< 40 str)
	else if(player.str < 40) outputText("You heft a few of the weights and select some of the ones just to the left of the middle.  It doesn't take you long to work up a sweat, but you push on through a variety of exercises that leave your body feeling sore and exhausted.");
	//(< 60 str)
	else if(player.str < 60) outputText("You smile when you grip a few of the heavier weights on the rack and start to do some lifts.  With a start, you realize you're probably stronger now than Ingnam's master blacksmith, Ben.  Wow!  This realization fuels you to push yourself even harder, and you spend nearly an hour doing various strength-building exercises with the weights.");
	//(<80 str)
	else if(player.str < 80) outputText("You confidently grab the heaviest dumbbells in the place and heft them.  It doesn't take long for you to work up a lather of sweat and feel the burn thrumming through your slowly tiring form.  The workout takes about an hour, but you feel you made some good progress today.");
	//(<90)
	else if(player.str < 90) outputText("You grab the heaviest weights they have and launch into an exercise routine that leaves you panting from exertion.  Setting the weights aside, you flex and marvel at yourself – you could probably arm wrestle a minotaur or two and come out victorious!");
	//(else)
	else outputText("This place barely has anything left to challenge you, but you take the heaviest weights you can get your mitts on and get to it.  By the time an hour has passed, you've worked up a good sweat, but without heavier weights you probably won't get any stronger.");
	//Stat changes HERE!
	dynStats("str", 5);
	player.trainStat("str",1,player.trainStatCap("str",75));
	dynStats("tou", 5);
	player.trainStat("tou",1,player.trainStatCap("tou",75));
	//Body changes here
	//Muscleness boost!
	outputText(player.modTone(player.maxToneCap(),5+rand(5)));
	outputText("\n\nDo you want to hit the showers before you leave the gym??");
	if(flags[kFLAGS.BROOKE_MET] == 1) {
		menu();
		if (flags[kFLAGS.SEX_MACHINE_STATUS] >= 0) {
			addButton(0,"«Machine»",sexMachine.exploreShowers);
			addButton(1,"Showers",brooke.repeatChooseShower);
			addButton(2,"Again", stopGoingBackEveryHourGymCheck).hint("Train again without leaving gym.");
		} else doYesNo(brooke.repeatChooseShower,stopGoingBackEveryHourGymCheck);
	}
	else doYesNo(sexMachine.exploreShowers,stopGoingBackEveryHourGymCheck);
}

private function goJogging():void {
	clearOutput();
	//Too tired?  Fuck off.
	if(player.fatigue > player.maxOverFatigue() - 30) {
		outputText("<b>There's no way you could exercise right now - you're exhausted!</b>  ");
		if(flags[kFLAGS.LIFETIME_GYM_MEMBER] == 0) outputText("It'd be better to save your money and come back after you've rested.");
		doNext(telAdreMenu);
		return;
	}
	//Deduct gems if not a full member.
	if(flags[kFLAGS.LIFETIME_GYM_MEMBER] == 0) {
		player.gems -= 10;
		statScreenRefresh();
	}
	//[Jogging] +30 fatigue!
	fatigue(30);
	//Text!
	outputText("You hit the jogging track, ");
	//(<25 tou)
	if(player.tou < 25) outputText("but you get so winded you have to stop after a few minutes.  Determined to improve, you force yourself to stay at a fast walk until you can run again.");
	//(<40 tou)
	else if(player.tou < 40) outputText("but your performance isn't that great.  You nearly stop jogging a few times but manage to push through until you're completely exhausted.");
	//(<60 tou)
	else if(player.tou < 60) outputText("and you do quite well.  You jog around for nearly an hour, working up a healthy lather of sweat.  Even your [legs] tingle and burn with exhaustion.");
	//(<80 tou)
	else if(player.tou < 80) outputText("and it doesn't faze you in the slightest.  You run lap after lap at a decent clip, working yourself until you're soaked with sweat and fairly tired.");
	//(<90 tou)
	else if(player.tou < 90) outputText("and you have a terrific time.  You can keep yourself just below your sprinting speed for the entire time, though you work up a huge amount of sweat in the process.");
	//else)
	else outputText("and it barely challenges you.  You run at a sprint half the time and still don't feel like you're improving in the slightest.  Still, you do manage to burn a lot of calories.");
	//Stat changes HERE!
	dynStats("spe", 5);
	player.trainStat("spe",1,player.trainStatCap("spe",75));
	dynStats("tou", 5);
	player.trainStat("tou",1,player.trainStatCap("tou",75));

	//If butt is over 15 guaranteed reduction
	if(player.butt.type >= 15) {
		outputText("\n\nAll that running must have done some good, because your [butt] feels a little less bouncy.");
		player.butt.type--;
	}
	else {
		if(player.butt.type >= 10 && rand(3) == 0) {
			outputText("\n\nThe jogging really helped trim up your [butt].");
			player.butt.type--;
		}
		else if(player.butt.type >= 5 && rand(3) == 0) {
			outputText("\n\nYour [butt] seems to have gotten a little bit more compact from the work out.");
			player.butt.type--;
		}
		else if(player.butt.type > 1 && rand(4) == 0) {
			outputText("\n\nYour [butt] seems to have gotten a little bit more compact from the work out.");
			player.butt.type--;
		}
	}//If hips is over 15 guaranteed reduction
	if(player.hips.type >= 15) {
		outputText("\n\nIt feels like your " + hipDescript() + " have shed some pounds and narrowed.");
		player.hips.type--;
	}
	else {
		if(player.hips.type >= 10 && rand(3) == 0) {
			outputText("\n\nIt feels like your " + hipDescript() + " have shed some pounds and narrowed.");
			player.hips.type--;
		}
		else if(player.hips.type >= 5 && rand(3) == 0) {
			outputText("\n\nIt feels like your " + hipDescript() + " have shed some pounds and narrowed.");
			player.hips.type--;
		}
		else if(player.hips.type > 1 && rand(4) == 0) {
			outputText("\n\nIt feels like your " + hipDescript() + " have shed some pounds and narrowed.");
			player.hips.type--;
		}
	}

	//Thickness decrease!
	outputText(player.modThickness(1,5+rand(2)));
	//Muscleness boost!
	outputText(player.modTone(player.maxToneCap(),2+rand(4)));
	outputText("\n\nDo you want to hit the showers before you leave the gym??");
	if(flags[kFLAGS.BROOKE_MET] == 1) {
		menu();
		if (flags[kFLAGS.SEX_MACHINE_STATUS] >= 0) {
			addButton(0,"''Showers''",sexMachine.exploreShowers);
			addButton(1,"Showers",brooke.repeatChooseShower);
			addButton(2,"Again", stopGoingBackEveryHourGymCheck).hint("Train again without leaving gym.");
		} else doYesNo(brooke.repeatChooseShower,stopGoingBackEveryHourGymCheck);
	}
	else doYesNo(sexMachine.exploreShowers,stopGoingBackEveryHourGymCheck);
}

public function stopGoingBackEveryHourGymCheck():void{
	cheatTime(1);
	gymDesc();
}

private var justRejectedLuna:Boolean = false;

public function meetingLunaFirstTime():void {
	clearOutput();
	spriteSelect(SpriteDb.s_luna_maid);
	outputText("As you pass by some of the larger homes in Tel'Andre's residential district on your way to the market, you witness an unusual scene. The door of a large home in front of you flies open and, of all people, what appears to be a normal human stumbles out, her modest black dress in a terrible state of disarray, and her stockings torn into ribbons. She turns around to face back into the house and is immediately hit in the face by a bundle of white cloth - her apron, it would appear. A harsh female voice shouts from inside. " +
			"\"<i>And don't you dare show your face in this neighborhood again, or I'll set the Town Watch on you, mark my words, you beast! You-! You unruly dog!</i>\"" +
			" Then the door slams shut. The young woman looks like she's about to scream something back at the door, but her resolve crumbles, and as you watch she stands there, crumpled apron in her hands, her bare feet peeking through her stockings, and begins to cry.\n\n");
	outputText("\"<i>This... this can't be happening again... why... </i>\"\n\n");
	outputText("Unable to ignore the poor girl's distress, and against your better judgment, you decide to intervene and speak to her. Poking your nose in other people's business rarely seems to end well in Mareth, but a crying girl is a crying girl no matter what world you're in, you reflect; surely one of the great truths of the cosmos, you think profoundly.\n\n");
	outputText("The girl starts as she hears your approach and turns to face you with her tear-stained face. You ask her what's going on.");
	outputText("\"<i>Awawawawa-!</i>\" she cries, stumbling back from you a few steps. You put your palms up to indicate you mean no harm, and after she fixes you with an oddly intense stare for a moment she relaxes her guard and speaks to you in an even, professional tone; or tries, at least, as she seems still to be working through her tears.\"\n\n");
	outputText("\"<i>M-my apologies, " + player.mf("Sir","Miss") + ", for my shameful outburst. You startled me. A-as you can see, I've just been f-f-f-f... h-had my employment terminated from the William estate.</i>\"" +
			" She grits her teeth for a moment in a frightful grimace, and fresh tears fall from her eyes. After a few seconds she relaxes a bit and continues. " +
			"\"<i>Mistre-I mean, Mrs. William caught her husband attempting to... to se-seduce me.</i>\"" +
			" Her lips twitch and she sends a sidelong glance toward the door with a complicated expression. " +
			"\"<i>B-but, of course, that wasn't my fault! I am... was, merely their lowly maid! I can only resist my Master so much... Anyway! She threw me out in a fit of jealous rage... I'm sure she must be screaming at him now. Serves him right! You heard the terrible things she called me, as if it were my fault!</i>\"" +
			" As she finishes her story her tone changes from despair to anger, and her eyes glint a bit dangerously as she mentions her former Mistress.");
	outputText("You tell her that sounds like an awful ordeal, and ask her if she has anywhere to go now.\n\n");
	outputText("\"<i>I... I don't kn-know...</i>\"" +
			" She looks around for a few seconds, as if expecting to see a door opening or help arriving, then her shoulders slump and she drops to her knees. " +
			"\"<i>No, I have nothing. Nothing! You heard her, she's going to have me blackballed! I'll never work as a maid again in Tel'Andre, and I don't know anywhere else but the stupid desert and terrible forest full of monsters and... aaAAAAAAAAHHHH!</i>\"" +
			" She screams into her apron, pushing the cloth into her face to muffle her cry of anguish.\n\n");
	outputText("After a few seconds of breathing heavily into her apron she exposes her face again and looks up at you once more. " +
			"\"<i>I'm so sorry, kind " + player.mf("Sir","Miss") + ", you've been so good as to ask after my wellbeing and listen to my story, and I'm behaving so shamefully. I... I should go... somewhere. Perhaps the brothels will take me... if not, then maybe one of the street gangs... </i>\"");
	outputText("You could help her or leave her be. What will you do?\n\n");
	menu();
	if (player.gems >= 100) addButton(0, "Work4Me", meetingLunaFirstTimeHelp);
	else addButtonDisabled(0, "Work4Me", "You're not quite slimy enough to try to take advantage of a desperate girl when you're too broke to pay her. Try later with at least 100 gems.");
	addButton(1, "Can'tHelp", meetingLunaFirstTimeLeave).hint("As nice as it sounds to have a maid, you still think it's a bad idea to get too involved.");
}
public function meetingLunaFirstTimeLeave():void {
	justRejectedLuna = true;
	outputText("Sadly you see no way you could help her out; but, unwilling to leave the poor girl to offer herself to the brothels or join a gang, you point her in the direction of The Wet Bitch. They always seem busy, so perhaps they might hire her as a waitress? Waitresses and maids are similar, aren't they?\n\n");
	outputText("The young woman looks up at you in surprise, her eyes widening and her mouth forming a cute little \"o\". You realize she's actually rather cute, with features that lean more toward soft and sweet than sultry and soft-looking, light brown hair and big golden-colored eyes. She doesn't quite smile at you, but her expression does ease a bit and she replies, saying" +
			" \"<i>Thank you, kind stranger. I'll do that, I guess; it's not like I have any better options. If... if I do get hired there, will you come see me? My name is Luna. I'd... I'd like it if you came to see me again.</i>\"");
	outputText("Telling her that sounds nice, you say your goodbyes and continue your business, hoping that you've at least spared the poor girl the worst of her situation. If only you could do more...");
	flags[kFLAGS.LUNA_FOLLOWER] = 1;
	flags[kFLAGS.LUNA_TRIED_WORKING_AS_BARMAID] = 1;
	doNext(telAdreMenu);
}
public function meetingLunaFirstTimeHelp():void {
	clearOutput();
	outputText("It feels a bit strange offering work to a domestic servant when all you have is a campground, but you ask the young woman if she might not mind coming to work for you? You're hardly wealthy but you bring in enough from adventuring to support another person, and it would be useful to have someone there to help with chores, since you spend so much time exploring.\n\n");
	outputText("\"<i>You.. you would hire me? Even after I li-after what you've seen? This isn't a joke, is it?</i>\"\n\n");
	outputText("You inform her you're quite serious, and ask her what her rate is.\n\n");
	outputText("\"<i>I, uh, m-my normal rate is 150- no! 100 gems a month, with an advance of- no!! I still have my advance from my job at Master William, I mean, the William estate!! Oh, please, this is like a dream come true!</i>\"" +
			" She looks at you with shining golden eyes, and you offer her a hand to help her stand up, which she takes tremblingly. The two of you begin walking together, discussing the details of her employment as you head back to camp.");
	player.gems -= 100;
	doNext(meetingLunaCamp);
}
public function meetingLunaRepated():void {
	clearOutput();
	outputText("As you walk the streets of Tel’Adre, you spot the human maid from before. She's holding an empty can and using it to beg for money as she sits on the side of the street. You decide not to ask about your suggestion of working at The Wet Bitch; that wouldn't be very sensitive. Instead you say hellow and walk over to her. She smiles when she sees you. If she's in this dire a situation the opportunity to hire her is likely still available. Will you reconsider?\n\n");
	menu();
	if (player.gems >= 100) addButton(0, "Yes", meetingLunaRepeatedYes).hint("Having a maid sounds like a great addition to your camp.");
	else addButtonDisabled(0, "Yes", "You still don't have enough money to feel comfortable offering her work. Try again with at least 100 gems.");
	addButton(1, "No", meetingLunaRepatedNo);
}
public function meetingLunaRepatedNo():void {
	justRejectedLuna = true;
	outputText("There is nothing you can do for her. You leave her be, for now");
	if (player.gems >= 200) {
		outputText(", after dropping a handful of gems in her cup out of sympathy");
		player.gems -= 5;
		}
	outputText(".");
	doNext(telAdreMenu);
}
public function meetingLunaRepeatedYes():void {
	clearOutput();
	outputText("It feels a bit strange offering work to a domestic servant when all you have is a campground, but you ask the young woman if she might not mind coming to work for you? You're hardly wealthy but you bring in enough from adventuring to support another person, and it would be useful to have someone there to help with chores, since you spend so much time exploring.\n\n");
	outputText("The maid, now a beggar, looks at you with tears in her eyes and an unbelieving stare, then stands up as she replies.\n\n");
	outputText("\"<i>You.. you would hire me? Even... even in this state? Are you sure??</i>\"\n\n");
	outputText("Quite sure, you tell her. You felt sorry for her at the start, and you're sure you'd have no trouble keeping her paid; and her skills are sure to be useful even if your humble camp isn't as nice as what she's used to. And, speaking of keeping her paid, you ask her what her rate is.");
	outputText("\"<i>I, uh, m-my normal rate is 150- no! 100 gems a month, with an advance of- no!! I still have my advance from my job at Master William, I mean, the William estate!! Oh, please, this is like a dream come true!</i>\"" +
			" You're a bit curous why she's begging in the streets if she has money left over from her previous employment, but as she looks at you with shining golden eyes you lose the will to ask. You offer her a hand to help her stand up, which she takes tremblingly. The two of you begin walking together, discussing the details of her employment as you head back to camp.");
	player.gems -= 100;
	doNext(meetingLunaCamp);
}
public function meetingLunaCamp():void {
	clearOutput();
	outputText("The two of you head back to camp. The maid doesn’t comment on the fact you only have a");
	if (flags[kFLAGS.CAMP_BUILT_CABIN] == 1) outputText(" cabin ");
	else outputText(" tent ");
	outputText("for a house");
	if (camp.companionsCount() > 2) outputText(", or on your other companions milling about");
	outputText(". On the contrary, she's hardly taken her big, golden eyes off you for the entire trip over, and if she had a tail you're sure it would be wagging delightfully as she looks around.\n\n");
	outputText("Realizing that you still haven't told her name, you introduce yourself formally, a bit embarrassed at the oversight. She gives you a graceful curtsey.\n\n");
	outputText("\"<i>As I told you before, my name is Luna, [Master] [name]. From now on, I will serve you to the best of my abilities. Please do not hesitate to call on me for anything... anything at all</i>\"\n\n");
	outputText("She gives you one last gaze with damp eyes, then bows and immediately begins rushing about the camp, neatening things, removing debris and rocks from the main concourse, and gathering laundry for washing. It would seem that life in the camp is going to be significantly easier, and you smile, sure that you've made the correct choice and will suffer no unforeseen consequences whatsoever from this.\n\n");
	outputText("(<b>Luna has been added to the Followers menu!</b>)\n\n");
	if (player.hasKeyItem("Radiant shard") >= 0) player.addKeyValue("Radiant shard",1,+1);
	else player.createKeyItem("Radiant shard", 1,0,0,0);
	outputText("\n\n<b>Before fully settling in your camp, as if remembering something, Luna pulls a shining shard from her inventory and hands it over to you as a gift. You acquired a Radiant shard!</b>");
	flags[kFLAGS.LUNA_FOLLOWER] = 4;
	flags[kFLAGS.LUNA_LVL_UP] = 0;
	flags[kFLAGS.LUNA_DEFEATS_COUNTER] = 0;
	doNext(camp.returnToCampUseOneHour);
}
}
}
