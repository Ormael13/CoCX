/**
 * Side Dungeon: River Dungeon (Dungeon with multiple floors below He'Xin'Dao)
 * @author Ormael, Liadri
 */
package classes.Scenes.Dungeons
{
import classes.CoC;
import classes.EventParser;
import classes.GlobalFlags.kFLAGS;
import classes.ItemType;
import classes.Items.Shield;
import classes.Items.Weapon;
import classes.PerkLib;
import classes.Scenes.Areas.Ashlands.Cinderbloom;
import classes.Scenes.Areas.BlightRidge.Omnibus;
import classes.Scenes.Areas.Bog.Phouka;
import classes.Scenes.Areas.Forest.AlrauneMaiden;
import classes.Scenes.Areas.Forest.BeeGirlHuntress;
import classes.Scenes.Areas.Forest.HornetHuntress;
import classes.Scenes.Areas.Forest.WaspHuntress;
import classes.Scenes.Areas.GlacialRift.Yeti;
import classes.Scenes.Areas.HighMountains.Izumi;
import classes.Scenes.Areas.Mountain.HellHound;
import classes.Scenes.Areas.Tundra.SnowLily;
import classes.Scenes.Dungeons.RiverDungeon.*;
import classes.Scenes.Monsters.AngelLR;
import classes.Scenes.Monsters.FeralImps;
import classes.Scenes.Monsters.GolemDummy;
import classes.Scenes.NPCs.Electra;
import classes.Scenes.NPCs.Hel;
import classes.Scenes.SceneLib;
import classes.StatusEffects;
import classes.display.SpriteDb;

public class RiverDungeon extends DungeonAbstractContent
	{
		public function RiverDungeon() {}
		//flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS]
		//1 - pok 1 golema, 2 pokonanie obu golemów
		//3-6 pokonanie 4 żywiołaków sub bossów, 7 pokonanie chimerycznego żywiołaka
		//8 otwarcie drzwi do bossa 3 poziomu, 9 pokonanie bossa 3 poziomu
		//10 oczyszczenie przejścia do bossów 4 poziomu, 11 pokonanie bossów 4 poziomu, 12 oczyszczenie przejścia do schodów do poziomu 5
		//13 pokonanie bossa 5 poziomu
		
		public function enterDungeon():void {
			inDungeon = true;
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_01;
			player.createStatusEffect(StatusEffects.RiverDungeonA, 10, 0, 0, 0);
			if (!player.hasStatusEffect(StatusEffects.RivereDungeonIB)) player.createStatusEffect(StatusEffects.RivereDungeonIB, 0, 0, 0, 0);
			playerMenu();
		}
		public function exitDungeon():void {
			inDungeon = false;
			clearOutput();
			if (flags[kFLAGS.NEISA_FOLLOWER] == 3) {
				outputText("As the two of you leave the dungeon, Neisa waves you off, heading back to town.\n\n");
				outputText("\"<i>Nice going along with you, [name]. I’m going to go and spend this bling. If you ever need of my services again, I'll be at the bar.</i>\"\n\n");
				player.removeStatusEffect(StatusEffects.CombatFollowerNeisa);
				flags[kFLAGS.PLAYER_COMPANION_1] = "";
				flags[kFLAGS.NEISA_FOLLOWER] = 4;
				outputText("Working together with another person has taught you how to fight in a group. <b>Gained Perk: Basic Leadership</b>");
				player.createPerk(PerkLib.BasicLeadership,0,0,0,0);
			}
			else outputText("You leave the river dungeon behind and take off, heading through He'Xin'Dao and back to camp.");
			if (player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) player.removeStatusEffect(StatusEffects.ThereCouldBeOnlyOne);
			player.removeStatusEffect(StatusEffects.RiverDungeonA);
			doNext(camp.returnToCampUseOneHour);
		}
		private function encountersRulette():Boolean {
			return (rand(100) < player.statusEffectv1(StatusEffects.RiverDungeonA)) && !player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne);
		}
		
		private function encountersRuletteA():void {
			if (encountersRulette()) {
				var reset:Number = 10;
				reset -= player.statusEffectv1(StatusEffects.RiverDungeonA);
				player.addStatusValue(StatusEffects.RiverDungeonA, 1, reset);
				player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				var choice:Number = rand(3);
				if (choice == 0) {
					spriteSelect(SpriteDb.s_imp);
					outputText("A feral imp suddenly appears from a nearby passage and attacks!");
					camp.codex.unlockEntry(kFLAGS.CODEX_ENTRY_IMPS);
					flags[kFLAGS.FERAL_EXTRAS] = 5;
					startCombat(new FeralImps(), true);
				}
				if (choice == 1) {
					//spriteSelect(SpriteDb.);
					outputText("A soft, shuffling splat catches your attention, and you turn around to see an amorphous red mass sliding toward you!  Realizing it’s been spotted, the ooze’s form surges upward, taking on a humanoid shape with thick arms and broad shoulders.  The creature lunges forward to attack!");
					flags[kFLAGS.RED_OOZE_SUBTYPE] = 2;
					startCombat(new RedOoze(), true);
				}
				if (choice == 2) {
					spriteSelect(SpriteDb.s_hellhound);
					outputText("You hear a fiery howl as a demonic, two-headed beast-man leaps out from a nearby passage!");
					camp.codex.unlockEntry(kFLAGS.CODEX_ENTRY_HELLHOUNDS);
					startCombat(new HellHound(), true);
				}
				//doNext(playerMenu);
			}
			else player.addStatusValue(StatusEffects.RiverDungeonA, 1, 10);
		}
		public function defeatedByFeralImp():void {
			clearOutput();
			outputText("Your opponent, done toying with your body, carries you back to the dungeon entrance and tosses you onto the ground outside. Guess it's back to square one.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_01;
			cleanupAfterCombat();
		}
		public function defeatedByRedOoze():void {
			clearOutput();
			outputText("Your opponent, done toying with your body, carries you back to the dungeon entrance and tosses you onto the ground outside. Guess it's back to square one.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_01;
			cleanupAfterCombat();
		}
		public function defeatedByHellHound():void {
			clearOutput();
			outputText("Your opponent, done toying with your body, carries you back to the dungeon entrance and tosses you onto the ground outside. Guess it's back to square one.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_01;
			cleanupAfterCombat();
		}
		public function defeatedByAetherGolem():void {
			clearOutput();
			outputText("Beaten, you lack the strength to stop the golem from knocking you out. When you wake, you discover a pair of gauntlets on your hands, connected to a network of thin, goo-like strands that cover your entire body.\n\n");
			outputText("Suddenly, you hear a feminine voice in your head. <i>This one is much better than those mindless golems we used before,</i> it says. A second, nearly identical voice responds, <i>Of course, living flesh is far superior to simple animated stones. Goodnight, meatsack.</i> With that, you lose consciousness once more, this time for the last time.\n\n");
			outputText("After taking control of the champion’s body, the new owners command it to leave the dungeon and depart from He'Xin'Dao. Both gauntlets let out girlish laughter as they steer their new host toward a destination known only to them...\n\n");
			//[GAME OVER]
			EventParser.gameOver();
		}
		public function takeAetherSister1():void {
			clearOutput();
			outputText("Succumbing to your skill in battle, the aether golem slumps backwards against the wall, unable to stand.  You loom over it, grinning as you loom over your helpless opponent.\n\n");
			outputText("\"<i>Wait!</i>\" the voice resounds in your head. \"<i>You're much better than this souless golem. This place...is boring and dark. Let me join you.");
			if (flags[kFLAGS.AETHER_SINISTER_TWIN_AT_CAMP] == 2) outputText(" You even have my twin sister.");
			outputText(" So shall I come with you? </i> An image of your camp flashes through your mind, and you blink, startled. <i> or shall I wait for you there?</i>\"");
			flags[kFLAGS.AETHER_DEXTER_EVO] = 1;
			menu();
			addButton(0, "Wait", takeAetherSister1a);
			addButton(1, "Come", takeAetherSister1b);
		}
		public function takeAetherSister1a():void {
			outputText("\n\nYou tell the voice to wait at the camp. The moment you say it, a thin tendril extends from the golem, wrapping around you for a moment. You see a flash of your camp, a spot not far from the edge of camp, and the gauntlet sitting there. The tendril receeds, and the ones covering the golem's body writhe, detaching and returning to the gauntlet. Once all the tendrils have vanished, the gauntlet vanishes in a flash of light, leaving only a damaged golem behind.");
			flags[kFLAGS.AETHER_DEXTER_TWIN_AT_CAMP] = 1;
			cleanupAfterCombat();
			doNext(playerMenu);
		}
		public function takeAetherSister1b():void {
			var item:Weapon = player.setWeapon(weapons.AETHERD);
			cleanupAfterCombat();
			outputText("You tell the voice to come to you. With a giggle, the gauntlet that was covering the golem's arm moves, tendrils detaching from its previous host. The tendrils entwine, pulling it from the arm, crawling across the floor until it reaches you. The gauntlet's tendrils wrap around your arm, pulling it up and over your arm. \"<i>Let's bust some heads!");
			if (flags[kFLAGS.AETHER_SINISTER_TWIN_AT_CAMP] == 2) outputText("</i>\" After this you hear other voice in your head. \"<i>The Aether twins united. Go, go, go twins!!!");
			outputText("</i>\"\n\n");
			if (item == null) inventory.takeItem(weapons.AETHERD, playerMenu); // failed to equip
			else if (item.isNothing) doNext(playerMenu); // equip to empty slot
			else inventory.takeItem(item, playerMenu);
		}
		public function takeAetherSister2():void {
			clearOutput();
			outputText("Succumbing to your skill in battle, the aether golem slumps backwards against the wall, unable to stand.  You loom over it, grinning as you contemplate what to do with your helpless opponent.\n\n");
			outputText("\"<i>Wait!</i>\" the voice resounds in your head. \"<i>You're much better than this souless golem. This place...is boring and dark. Let me join you.");
			if (flags[kFLAGS.AETHER_DEXTER_TWIN_AT_CAMP] == 2) outputText(" You even have my twin sister.");
			outputText(" So shall I come with you? </i> An image of your camp flashes through your mind, and you blink, startled. <i> or shall I wait for you there?</i>\"");
			flags[kFLAGS.AETHER_SINISTER_EVO] = 1;
			menu();
			addButton(0, "Wait", takeAetherSister2a);
			addButton(1, "Come", takeAetherSister2b);
		}
		public function takeAetherSister2a():void {
			outputText("\n\nYou tell the voice to wait at the camp. The moment you say it, a thin tendril extends from the golem, wrapping around you for a moment. You see a flash of your camp, a spot not far from the edge of camp, and the gauntlet sitting there. The tendril receeds, and the ones covering the golem's body writhe, detaching and returning to the gauntlet. Once all the tendrils have vanished, the gauntlet vanishes in a flash of light, leaving only a damaged golem behind.");
			flags[kFLAGS.AETHER_SINISTER_TWIN_AT_CAMP] = 1;
			cleanupAfterCombat();
			doNext(playerMenu);
		}
		public function takeAetherSister2b():void {
			var item:Shield = player.setShield(shields.AETHERS); //Item is now the player's old shield
			cleanupAfterCombat();
			outputText("You tell the voice to come to you. With a giggle, the gauntlet that was covering the golem's arm moves, tendrils detaching from its previous host. The tendrils entwine, pulling it from the arm, crawling across the floor until it reaches you. The gauntlet's tendrils wrap around your arm, pulling it up and over your right arm. \"<i>Let's bust some heads!");
			if (flags[kFLAGS.AETHER_DEXTER_TWIN_AT_CAMP] == 2) outputText("</i>\" After this you hear other voice in your head. \"<i>The Aether twins are united!");
			outputText("</i>\"\n\n");
			if (item == null) inventory.takeItem(shields.AETHERS, playerMenu); // failed to equip
			else if (item.isNothing) doNext(playerMenu); // equip to empty slot
			else inventory.takeItem(item, playerMenu);
		}
		
		private function encountersRuletteB():void {
			if (encountersRulette()) {
				var reset:Number = 10;
				reset -= player.statusEffectv1(StatusEffects.RiverDungeonA);
				player.addStatusValue(StatusEffects.RiverDungeonA, 1, reset);
				player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				var choice:Number = rand(4);
				if (choice == 0) {
					//spriteSelect(SpriteDb.s_green_slime);
					outputText("A soft shuffling sound catches your attention and you turn around, spotting a small ball of flame hurtling towards you!  Realizing it's been spotted, the elemental's body blazes, orange flames shooting outward in the crude shape of arms and legs. It advances, the air hissing and popping around it.");
					flags[kFLAGS.RIVER_DUNGEON_ELEMENTAL_MIXER] = rand(3);
					startCombat(new FireElemental(), true);
				}
				if (choice == 1) {
					//spriteSelect(SpriteDb.s_green_slime);
					outputText("A soft shuffling sound catches your attention and you turn around, spotting a blob of water flowing towards you!  Realizing it's been spotted, the elemental's body splashes into the ground, flowing upwards into a humanoid form. The creature leans forward, sloshing in to attack");
					flags[kFLAGS.RIVER_DUNGEON_ELEMENTAL_MIXER] = rand(3);
					startCombat(new WaterElemental(), true);
				}
				if (choice == 2) {
					//spriteSelect(SpriteDb.s_green_slime);
					outputText("A soft shuffling sound catches your attention and you turn around, spotting a small ball of wind rushing towards you!  Realizing it's been spotted, the elemental's body whirls, whipping winds visibly wrapping around, making crude arms and legs. It motions, sending debris your way.");
					flags[kFLAGS.RIVER_DUNGEON_ELEMENTAL_MIXER] = rand(3);
					startCombat(new AirElemental(), true);
				}
				if (choice == 3) {
					//spriteSelect(SpriteDb.s_green_slime);
					outputText("A soft shuffling sound catches your attention and you turn around, spotting small mass of earth rumbling towards you!  Realizing it's been spotted, the elemental's body shoots from the ground, pillars of stone forming legs. Dirt arms sprout from the creature's core, and it lunges at you!");
					flags[kFLAGS.RIVER_DUNGEON_ELEMENTAL_MIXER] = rand(3);
					startCombat(new EarthElemental(), true);
				}
				//doNext(playerMenu);
			}
			else player.addStatusValue(StatusEffects.RiverDungeonA, 1, 10);
		}
		private function encountersRuletteBFire():void {
			if (encountersRulette()) {
				var reset:Number = 10;
				reset -= player.statusEffectv1(StatusEffects.RiverDungeonA);
				player.addStatusValue(StatusEffects.RiverDungeonA, 1, reset);
				player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				//spriteSelect(SpriteDb.s_green_slime);
				outputText("A soft shuffling sound catches your attention and you turn around, spotting a large ball of flame rushing towards you!  Realizing it's been spotted, the elemental's body blazes, sprouting crude arms and legs. It shoots a burst of flame in your direction, crackling angrily.");
				flags[kFLAGS.RIVER_DUNGEON_ELEMENTAL_MIXER] = 3;
				startCombat(new FireElemental(), true);
				//doNext(playerMenu);
			}
			else player.addStatusValue(StatusEffects.RiverDungeonA, 1, 20);
		}
		private function encountersRuletteBWater():void {
			if (encountersRulette()) {
				var reset:Number = 10;
				reset -= player.statusEffectv1(StatusEffects.RiverDungeonA);
				player.addStatusValue(StatusEffects.RiverDungeonA, 1, reset);
				player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				outputText("A soft shuffling sound catches your attention and you turn around, spotting a large blob of water rushing towards you!  Realizing it's been spotted, the elemental's body flows, growing pseudopods of water. It takes a humanoid shape, advancing to attack.");
				flags[kFLAGS.RIVER_DUNGEON_ELEMENTAL_MIXER] = 3;
				startCombat(new WaterElemental(), true);
				//doNext(playerMenu);
			}
			else player.addStatusValue(StatusEffects.RiverDungeonA, 1, 20);
		}
		private function encountersRuletteBAir():void {
			if (encountersRulette()) {
				var reset:Number = 10;
				reset -= player.statusEffectv1(StatusEffects.RiverDungeonA);
				player.addStatusValue(StatusEffects.RiverDungeonA, 1, reset);
				player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				//spriteSelect(SpriteDb.s_green_slime);
				outputText("A soft shuffling sound catches your attention and you turn around, spotting a large gust of wind rushing towards you!  Realizing it's been spotted, the elemental's body changes into a humanoid form and attacks!");
				flags[kFLAGS.RIVER_DUNGEON_ELEMENTAL_MIXER] = 3;
				startCombat(new AirElemental(), true);
				//doNext(playerMenu);
			}
			else player.addStatusValue(StatusEffects.RiverDungeonA, 1, 20);
		}
		private function encountersRuletteBEarth():void {
			if (encountersRulette()) {
				var reset:Number = 10;
				reset -= player.statusEffectv1(StatusEffects.RiverDungeonA);
				player.addStatusValue(StatusEffects.RiverDungeonA, 1, reset);
				player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				//spriteSelect(SpriteDb.s_green_slime);
				outputText("A soft shuffling sound catches your attention and you turn around, spotting large mass of earth rushing towards you!  Realizing it's been spotted, the elemental's body reforms into a humanoid form and attacks!");
				flags[kFLAGS.RIVER_DUNGEON_ELEMENTAL_MIXER] = 3;
				startCombat(new EarthElemental(), true);
				//doNext(playerMenu);
			}
			else player.addStatusValue(StatusEffects.RiverDungeonA, 1, 20);
		}
		
		public function defeatedByFireElemental():void {
			clearOutput();
			outputText("Your opponent punches you a few more times, then carries you all the way back to the floor entrance. Your flesh sizzles in its grasp, and you groan in pain. It drops your body there, turning back into the dungeon. \n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_01;
			cleanupAfterCombat();
		}
		public function defeatedByWaterElemental():void {
			clearOutput();
			outputText("Your opponent punches you few more times, then carries you all the way back to the floor entrance. It drops you there, soaking wet. Guess it's back to square one on this floor.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_01;
			cleanupAfterCombat();
		}
		public function defeatedByAirElemental():void {
			clearOutput();
			outputText("Your opponent knocks you to the ground in a stunned heap. It then carries you all the way back to the floor entrance, your [skin] tender from windburns. It tosses you, then returns to the dungeon. \n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_01;
			cleanupAfterCombat();
		}
		public function defeatedByEarthElemental():void {
			clearOutput();
			outputText("Your opponent knocks you to the ground in a stunned heap. It carries you all the way back to the floor entrance and drops you there, covered in mud. Guess it's back to square one on this floor.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_01;
			cleanupAfterCombat();
		}
		public function defeatedByFireElementalSubBoss():void {
			clearOutput();
			outputText("As You collapse, unable to fight any longer, the Ifrit summons several additional blazing spheres. Her hands heat with blazing fire as she continues the somatics, condensing her hands together as the spheres shoot toward you.\n\n");
			outputText("Your world is set aflame as the fire burns you to ashes. There is nothing left of you but a few burnt remains, and your [weapon], left there, as a grim reminder.\n\n");
			//[GAME OVER]
			EventParser.gameOver();
		}
		public function defeatedByWaterElementalSubBoss():void {
			clearOutput();
			outputText("You collapse from your wounds, unable to fight any longer as the Undine presses the attack, freely flicking sharp, crescent-shaped shards of water at you.\n\n");
			outputText("As your [skin] is carved away from the jets of water, your mind swirls. Mercifully, you black out, not feeling any more of your own death.\n\n");
			//[GAME OVER]
			EventParser.gameOver();
		}
		public function defeatedByAirElementalSubBoss():void {
			clearOutput();
			outputText("As you fall, unable to fight any longer, the Sylph advances upon you. The wind around you swirls as the Sylph prepares another strike. Air currents condense into new crescent-shaped wind blades, covering your paths of retreat. You pause, watching in horror as a wall of wind blades surround you. The sylph waves its hand, sending every last blade in your direction.\n\n");
			outputText("You brace yourself for the lacerations, each blade cuts through you, sending your blood spattering across the floor and walls. Your journey comes to an end, gone with the wind.\n\n");
			//[GAME OVER]
			EventParser.gameOver();
		}
		public function defeatedByEarthElementalSubBoss():void {
			clearOutput();
			outputText("As you collapse, unable to fight any longer, you notice numerous pointed stones circle around the air. The golem swings her hand in a single fluid motion before the razor-like stones dig into you.\n\n");
			outputText("You don't have enough time to scream as the rocks separate your [skin] from the rest of your body. Buried and crushed beneath the stone, your journey comes to an end.\n\n");
			//[GAME OVER]
			EventParser.gameOver();
		}
		public function defeatedByQuatroElementalBoss():void {
			clearOutput();
			outputText("You collapse, too wounded to continue fighting. The elemental stops, considering your fallen form for a moment. Out of the corner of your eye, you can see the creature approaching, the heat building. Limply, you try to move, but you're barely able to roll over before it reaches you. Wordlessly, it reaches down, grabbing you by the neck and lifting you into the air. It takes four limbs, clamping down on one of yours. Your flesh burns, charring black where it touches you. After a few seconds, your limbs fall limp, unresponsive to your commands. Once your limbs stop moving, it makes a smoky growl, two smaller limbs grabbing your chest as it pins you to the floor. ");
			if (player.statusEffectv1(StatusEffects.RivereDungeonIB) == 3) outputText("Flames");
			if (player.statusEffectv4(StatusEffects.RivereDungeonIB) == 3) outputText("Magma");
			if (player.statusEffectv2(StatusEffects.RivereDungeonIB) == 3) outputText("Magma and steam");
			if (player.statusEffectv3(StatusEffects.RivereDungeonIB) == 3) outputText("Magma, steam and razor sharp air currents");
			outputText(" that are covering them, starts to slowly whirl around you, closing in. It starts as little jabs of contact, bursts of heat and pain, but steadily builds, each strike lasting longer, doing more damage than the one before. Each piece drags slowly across you, and with each groan, each twitch of pain, the elemental seems to enjoy it more. Your groans grow, becoming small cries of pain, then yelps as the heat builds, charring your [skin]. You struggle, but each time you try to get away, your [legs] are hit with a black flame, throwing you down once more. Your agonized cries fading to whimpers, black creeps up your vision as you struggle to stay awake. The pain seems to dull, but you can smell your flesh burning... You know it's over. Exhaling a ragged breath, you close your eyes for the very last time.\n\n");
			//[GAME OVER]
			EventParser.gameOver();
		}
		public function defeatFireElementalSubBoss():void {
			clearOutput();
			outputText("The Ifrit gives you a blank stare, as if deciding her next action. As she stands silently, the flames around her body crackle with embers, her entire form shining brightly like a dying star. You're forced to avert your eyes from the searing white light, eyes burning from even a brief look.\n\n");
			outputText("The light quickly fades as you turn back to where the Ifrit once stood. The only thing that remains is a reddish core, lying dormant on the ground.\n\n<b>You have gained Key Item: Fire Ifrit Core</b>\n\n");
			player.createKeyItem("Fire Ifrit Core", 0, 0, 0, 0);
			player.addStatusValue(StatusEffects.RivereDungeonIB, 1, 1);
			flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS]++;
			cleanupAfterCombat();
			doNext(playerMenu);
		}
		public function defeatWaterElementalSubBoss():void {
			clearOutput();
			outputText("The Undine stops moving, holding its place like a body of undisturbed water. Suddenly, without any signs it the body loses shape, the fluid spills onto the ground in a small puddle.\n\n");
			outputText("You notice something lying dormantly within the small pool of water. You cautiously approach to retrieve the blue sphere.\n\n<b>You have gained Key Item: Water Undine Core</b>\n\n");
			player.createKeyItem("Water Undine Core", 0, 0, 0, 0);
			player.addStatusValue(StatusEffects.RivereDungeonIB, 2, 1);
			flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS]++;
			cleanupAfterCombat();
			doNext(playerMenu);
		}
		public function defeatAirElementalSubBoss():void {
			clearOutput();
			outputText("The Sylph pauses in its tracks. Without warning, it suddenly shoots a strong gust of wind toward you. You reflexively brace yourself for the attack but the wind dissipates before reaching you.\n\n");
			outputText("You look toward where the air elemental used to be, now nothing but a small, dormant sphere suspended in the air. It slowly descends to the ground as a feather would before you decide to inspect it.\n\n<b>You have gained Key Item: Air Sylph Core</b>\n\n");
			player.createKeyItem("Air Sylph Core", 0, 0, 0, 0);
			player.addStatusValue(StatusEffects.RivereDungeonIB, 3, 1);
			flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS]++;
			cleanupAfterCombat();
			doNext(playerMenu);
		}
		public function defeatEarthElementalSubBoss():void {
			clearOutput();
			outputText("The Golem stands for a moment as a low rumbling sound enemates from it. Quickly, stones begin sloughing off its body, one by one. As quickly as it started, the humanoid form is lost to a small mound of rubble.\n\n");
			outputText("A single sphere sticks out from the top of the pile of rocks. It lies dormantly before you before you as you inspect it.\n\n<b>You have gained Key Item: Earth Golem Core</b>\n\n");
			player.createKeyItem("Earth Golem Core", 0, 0, 0, 0);
			player.addStatusValue(StatusEffects.RivereDungeonIB, 4, 1);
			flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS]++;
			cleanupAfterCombat();
			doNext(playerMenu);
		}
		public function defeatQuatroElementalBoss():void {
			clearOutput();
			outputText("The revenant collapses as all the elements it's gained die out. The rubble begins slowly sinking into the ground. The voices ring as sparks of multicolored embers, each resembling one of the four elements it aligned with fly out, <i>\"The elements will rise again.\"</i>\n\n");
			outputText("As the sparks fade, all that remains is an empty shell, cold and lifeless. You inspect the elemental carefully, but somehow you know nothing will come from it this time. It's apparently bare now. Though, you can't say for sure if you won't be meeting something like it again later.\n\n");
			outputText("As you begin to take your leave, a sudden glow illuminates within the rubble, pulsating gently. Carefully, you draw closer, moving aside the debris to reveal a small, glowing heart. It pulses gently within your grasp, warm, almost alive.\n\n<b>You have gained Key Item: Flame Heart</b>\n\n");
			player.addStatusValue(StatusEffects.RivereDungeonIB, 3, 1);
			player.createKeyItem("Flame Heart", 0, 0, 0, 0);
			flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS]++;
			cleanupAfterCombat();
			doNext(playerMenu);
		}
		
		private function encountersRuletteC():void {
			if (encountersRulette()) {
				var reset:Number = 10;
				reset -= player.statusEffectv1(StatusEffects.RiverDungeonA);
				player.addStatusValue(StatusEffects.RiverDungeonA, 1, reset);
				player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				var choice:Number = rand(5);
				if (choice == 0) {
					//spriteSelect(SpriteDb.s_green_slime);
					outputText("A soft shuffling sound catches your attention and you turn around, spotting a small cluster of ice sliding towards you!  Realizing it's been spotted, the elemental's body crystallises into a humanoid form, raising crude arms ending with sharp icicle blades, stabbing towards you.");
					flags[kFLAGS.RIVER_DUNGEON_ELEMENTAL_MIXER] = rand(4);
					startCombat(new IceElemental(), true);
				}
				if (choice == 1) {
					//spriteSelect(SpriteDb.s_green_slime);
					outputText("A soft shuffling sound catches your attention You turn around, spotting a small ball of darkness rushing towards you!  Realizing it's been spotted, the elemental's body changes, growing arms and legs. The now humanoid shadow attacks!");
					flags[kFLAGS.RIVER_DUNGEON_ELEMENTAL_MIXER] = rand(4);
					startCombat(new DarknessElemental(), true);
				}
				if (choice == 2) {
					//spriteSelect(SpriteDb.s_green_slime);
					outputText("A soft shuffling sound catches your attention and you turn around, spotting a small ball of lighting rushing towards you!  Realizing it's been spotted, the elemental's body sparks, glowing tendrils of lightning forming arms and legs. It advances on its new limbs, ready to attack!");
					flags[kFLAGS.RIVER_DUNGEON_ELEMENTAL_MIXER] = rand(4);
					startCombat(new LightningElemental(), true);
				}
				if (choice == 3) {
					//spriteSelect(SpriteDb.s_green_slime);
					outputText("Hearing a thunderous roar, you ready yourself for a fight. A massive hulking creature barrels around the corner and sets its gaze on you, its clawed hands and feet launching its body over the narrow corridors with ease as you stare the beast down. The white blur of an ice yeti attacks you!");
					startCombat(new Yeti(), true);
				}
				if (choice == 4) {
					spriteSelect(SpriteDb.s_electra);
					outputText("As you wander the dungeon you hear the sound of echoing thunder. Turning around you see a single girl with animalistic features running towards you. Sparks fly from her eyes, and she grins, baring sharp white teeth.\n\n");
					outputText("\"<i>You will be my lightning rod!!!!</i>\"");
					outputText("\n\nYou are under attack by a Raiju!");
					camp.codex.unlockEntry(kFLAGS.CODEX_ENTRY_RAIJU);
					startCombat(new Electra(), true);
				}
				//doNext(playerMenu);
			}
			else player.addStatusValue(StatusEffects.RiverDungeonA, 1, 10);
		}
		private function encountersRuletteCDarkness():void {
			if (encountersRulette()) {
				var reset:Number = 10;
				reset -= player.statusEffectv1(StatusEffects.RiverDungeonA);
				player.addStatusValue(StatusEffects.RiverDungeonA, 1, reset);
				player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				//spriteSelect(SpriteDb.s_green_slime);
				if (player.hasKeyItem("Key Of Darkness") >= 0 || flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 7) flags[kFLAGS.RIVER_DUNGEON_ELEMENTAL_MIXER] = rand(4);
				else {
					var rdem:Number = rand(5);
					if (rand(3) > 0) rdem = 4;
					flags[kFLAGS.RIVER_DUNGEON_ELEMENTAL_MIXER] = rdem;
				}
				if (flags[kFLAGS.RIVER_DUNGEON_ELEMENTAL_MIXER] == 4) {
					outputText("A soft shuffling sound catches your attention and you turn around, spotting a large, shadowy mass rushing towards you!  When it is almost next to you, it starts to morph into a copy of you, made up of an inky, black darkness. Nearly nine feet tall, the creature seems to draw in light, casting a dark shadow through the hallway.");
					outputText("As you strain to see this blackened doppelganger, it lurches toward you!");
				}
				else outputText("A soft shuffling sound catches your attention and you turn around, spotting a small ball of darkness rushing towards you!  Realizing it's been spotted, the elemental's body shoots up from the ground, shadowy tendrils expanding from its inky mass. Arms and legs grown, it attacks!");
				startCombat(new DarknessElemental(), true);
				//doNext(playerMenu);
			}
			else {
				player.addStatusValue(StatusEffects.RiverDungeonA, 1, 10);
				if (player.hasKeyItem("Key Of Darkness") < 0 || flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] <= 7) outputText("\n\n<b>High chance to find Unique Darkness Elemental</b>\n\n");
			}
		}
		
		public function defeatVegot():void {
			clearOutput();
			outputText("The shield of arrogance he's barricaded himself with crumbles before you, as the so-called 'king' falls to his knees. Even injured, he tries to fight his way to his feet, refusing to back down.\n\n");
			outputText("\"<i>This proves <b>NOTHING!</b> I... am still the kin-</i>\" His tirade is cut short as a sharp ethereal spike pierces his torso from behind. Bits of metal drop to the floor as the spike slices through the chain holding his amulet tightly to his neck.\n\n");
			outputText("\"<i>You dare to claim yourself a king? Foolish creature. Everything you have is by an extension of what I've given to you.</i>\" A warped voice resonates from a portal that parts, still shimmering behind him. Several more spikes lash out, impaling the Raiju, tips twisting, extending and trapping the violet metal in the 'king''s flesh.\n\n");
			outputText("Vegot coughs, sputtering between his words, \"<i>No... my... my...</i>\" He reaches his hand toward his amulet but is unable to move with the spikes pinning his limbs down. As the spikes rise from his body, he is dragged with them before slowly sliding off, collapsing to the ground, and rolling toward you.\n\n");
			outputText("\"<i>Now, be an obedient puppet. You're coming with me.</i>\" The voice quickly grows impatient as the spikes morph into chains, tying around his body before dragging him into the ominous portal.\n\n");
			outputText("The portal begins to seal, not without a final word, \"<i>We will meet again, stranger...</i>\"\n\n");
			outputText("Now alone, you notice the amulet he wore is sitting on the ground. It pulsates with a gentle hum of electricity, almost mimicking the drum of a heartbeat.\n\n<b>You have gained Key Item: Frost Heart</b>\n\n");
			player.createKeyItem("Frost Heart", 0, 0, 0, 0);
			flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS]++;
			cleanupAfterCombat();
			doNext(playerMenu);
		}
		public function defeatedByIceElemental():void {
			clearOutput();
			outputText("Your opponent punches you a few more times, then carries you all the way back to the floor entrance. It drops you by the entrance, leaving you shivering from its icy touch.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_01;
			cleanupAfterCombat();
		}
		public function defeatedByLightningElemental():void {
			clearOutput();
			outputText("Your opponent punches you a few more times, then carries you all the way back to the floor entrance. It drops you by the entrance, sparks playing across your [skin], your fingers numb from the creature's touch. \n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_01;
			cleanupAfterCombat();
		}
		public function defeatedByDarknessElemental():void {
			clearOutput();
			outputText("Your opponent punches you a few more times, then carries you all the way back to the floor entrance. It drops you by the entrance. You can barely see, your eyes struggling after being handled by that blob of black darkness. You shudder, barely able to see. \n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_01;
			cleanupAfterCombat();
		}
		public function defeatedByYeti():void {
			clearOutput();
			outputText("As you fall on the ground you barely get a glimpse of the Yeti grabbing a rock and dropping it on your head. When you wake up you are back at the entrance of the dungeon. Guess this could've gone worse, but now you have to do the whole thing all over again.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_01;
			cleanupAfterCombat();
		}
		public function defeatedByRaiju():void {
			clearOutput();
			outputText("As you fall to the ground, you barely get a glimpse of the Yeti charging lightning around her hand and bringing it down on your head. When you wake up, you are back at the entrance of the dungeon. Guess this could've gone worse, but now you have to do the whole thing all over again.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_01;
			cleanupAfterCombat();
		}
		public function defeatedByDarknessElementalSubBoss():void {
			clearOutput();
			outputText("You feel a cold, creeping dread as the elemental's darkness begins to coil around your frame, tightening with an almost sentient malice. The elemental looms closer, an unholy glint in its eyes as it revels in your weakened state.\n\n");
			outputText("Without warning, tendrils of shadow snake around your limbs, pulling them apart, leaving you exposed. The creature's form shifts and contorts, pressing against every part of you, invading each vulnerable place. You struggle, but it’s no use—the darkness surges into you, filling every inch until your body feels as though it’s about to burst from the cold.\n\n");
			outputText("Pain wracks you as the creature begins tearing you apart from the inside, tendrils clawing their way through flesh and bone. With one final, stomach-churning </i>rip</i>, your body succumbs, a broken shell left in the creature's wake.\n\n");
			outputText("In your last moments, you feel a cruel, twisted satisfaction radiating from the elemental, knowing it has consumed every part of you.\n\n");
			//^embrace the darkness(silly - dorkness) > boss invade all pc orfices and then rips them apart from the inside out, or just devour them from within.
			//[GAME OVER]
			EventParser.gameOver();
		}
		public function defeatedByVegot():void {
			clearOutput();
			outputText("You collapse, your wounds burdening your body as your will to fight falters. Knowing his victory, Vegot slowly strides toward you, \"<i>I made a promise, one that I intend to keep... Now, it's time to uphold that.</i>\" After he speaks, he bends down, touching your forehead.\n\n");
			outputText("You shout in pain as a cold current of electricity invades your body, circulating through you. A trio of icy horns marks your forehead.\n\n");
			outputText("\"<i>And now, you're mine.</i>\"\n\n");
			outputText("As if on cue, a portal opens behind him. Vegot reflexively kneels, facing the opening before speaking respectfully, \"<i>My liege, you're here. What are your orders?</i>\"\n\n");
			outputText("A warped voice resonates out of the shimmering barrier, \"<i>It seems you've obtained a new puppet. Bring it to me.</i>\"\n\n");
			outputText("The portal expands slowly as Vegot hoists you in his arms effortlessly. You watch, unable to move as the portal expands large enough for you to pass through, with you in your new master's arms.\n\n");
			outputText("On the other side is a throne room, albeit with significantly more grandeur than the one Vegot had in his icy palace. At the center, many skeletons, bloodsuckers and spectral beings guard it. A tall skeleton adorned in long, extravagant robes stares into you, his empty eye sockets glowing with a purple hue.\n\n");
			outputText("The skeleton speaks with a warped voice, \"<i>An interesting find, this one may prove useful. I shall compensate you later.</i>\"\n\n");
			outputText("Vegot kneels, laying you on the ground.\n\n");
			outputText("\"<i>You may return to your domain. Notify me at once the moment you find another specimen for me.</i>\"\n\n");
			outputText("\"<i>As you command, my Liege,</i>\" Vegot responds obediently. He stands up, returning through the portal you entered.\n\n");
			outputText("The skeleton shifts its attention toward you again, \"<i>Oh, you're still conscious? Sentience intact? Hmmm, no, no, no. That won't do. That won't do at all.</i>\"\n\n");
			outputText("Everything goes black, like a candle snuffed by an overpowering blizzard.\n\n");
			//[GAME OVER]
			EventParser.gameOver();
		}
		public function defeatDarknessElementalSubBoss():void {
			clearOutput();
			outputText("Beaten, the Darkness Elemental slowly begins to disperse. The only thing that remains is a piece of a black object lying on the ground.\n\n");
			if (player.hasKeyItem("Key Of Darkness (2/3)") >= 0) {
				player.removeKeyItem("Key Of Darkness (2/3)");
				player.createKeyItem("Key Of Darkness", 0, 0, 0, 0);
				outputText("Once again kneeling, you take out the incomplete key, which as you expected, merge with the piece on the ground. It now looks like a proper key. It's cracked, but made of an ebony-black metal. \n\n<b>You have gained Key Item: Key Of Darkness</b>");
			}
			else if (player.hasKeyItem("Key Of Darkness (1/3)") >= 0) {
				player.removeKeyItem("Key Of Darkness (1/3)");
				player.createKeyItem("Key Of Darkness (2/3)", 0, 0, 0, 0);
				outputText("As you kneel to pick it up, it flashes with black and purple light, vanishing. Your pocket feels a bit heavier, and you take out your key of darkness. It's bigger than before, and you nod, putting it back away.\n\n<b>You have gained Key Item: Key Of Darkness (2/3)</b>");
			}
			else {
				player.createKeyItem("Key Of Darkness (1/3)", 0, 0, 0, 0);
				outputText("<b>You have gained Key Item: Key Of Darkness (1/3)</b>");
			}
			outputText("\n\n");
			cleanupAfterCombat();
			doNext(playerMenu);
		}
		
		private function encountersRuletteD():void {
			if (encountersRulette()) {
				var reset:Number = 10;
				var reset00:Number = 6;
				reset -= player.statusEffectv1(StatusEffects.RiverDungeonA);
				player.addStatusValue(StatusEffects.RiverDungeonA, 1, reset);
				player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				if (flags[kFLAGS.ANGELIC_FRACTION_TOGGLE] == 1) reset00 -= 1;
				var choice:Number = rand(reset00);
				if (choice == 0) {
					//spriteSelect(SpriteDb.s_green_slime);
					outputText("A soft shuffling splat catches your attention and, you turn around to see an amorphous red mass sliding towards you!  Realizing it's been spotted, the ooze's mass surges upwards into a humanoid form with thick arms and wide shoulders.  You notice that it’s covered in faintly glowing purple veins that nearly blend in with the rest of its skin.  The beast surges forward to attack!");
					flags[kFLAGS.RED_OOZE_SUBTYPE] = 1;
					startCombat(new RedOoze(), true);
				}
				if (choice == 1) {
					//spriteSelect(SpriteDb.s_green_slime);
					outputText("As you’re wandering through the passage, a flickering light off in the distance catches your eye.  Realizing it's been spotted, the light starts to dash toward you.\n\nYour attacker seems to melt, then reform, becoming a five inch tall mist phouka.  His skin and wings are coal black, covered by many glowing vein-like things, and his eyes are purple and shiny like those of a cat.  He isn't wearing any clothes, and a fully erect cock almost an inch long juts out of his groin.  Apart from that, and a lack of breasts, his body looks feminine, much like the faeries of the woods.\n\nThe mist phouka leers at you, clearly deciding what he wants to do next.  Not longh after, it decides, as he surges forward to attack!");
					startCombat(new Phouka("mist phouka"), true);
				}
				if (choice == 2) {
					//spriteSelect(SpriteDb.s_green_slime);
					outputText("As you’re wandering through the passage, a purple skinned person comes out from the room ahead.  It's whole body is covered with some sort of neaon markings that glow with a similar purple hue.  At first glance, it seems to be a female.  When she approaches closer, despite rags covering some of her body, you notice a demonic cock hanging free.  \"<i>I can feel a lack of mist in you.  Let me help you!</i>\" she directly commands, yet still using a gentle feminine voice.  Looks like there is no way around it, you ready your [weapon] for the fight.");
					startCombat(new Omnibus(), true);
				}
				if (choice == 3) {
					spriteSelect(SpriteDb.s_hel_sprite);
					outputText("As you wander the dungeon, you are suddenly surprised as a shimmering purple light rushes at you at an increasing speed. Before you can figure out what is going on, a bloodcrazed lizard girl with a curved sword charges at you, her eyes glimmering with uncontained rage.");
					startCombat(new Hel(), true);
				}
				if (choice == 4) {
					//spriteSelect(SpriteDb.s_electra);
					outputText("A loud sound catches your attention, and you turn around to see a large oni covered in glowing purple lines, slowly walking toward you. The sound you heard moments before echoes again, caused simply by her heavy steps. With no way around it, you ready your [weapon] for the fight.");
					startCombat(new Izumi(), true);
				}
				if (choice == 5) {
					//spriteSelect(SpriteDb.s_electra);
					outputText("As you wander through the passage, you suddenly hear the sound of wings flapping. Turning around, you spot an angel accompanied by two angeloids flying toward you. They close in with supernatural speed, and before you can take more than a few steps, they’re surrounding you. \"<i>Don’t be afraid of the Mist!</i>\" With no way around it, you ready your [weapon] for the fight.");
					startCombat(new AngelLR(), true);
				}
				//doNext(playerMenu);
			}
			else player.addStatusValue(StatusEffects.RiverDungeonA, 1, 10);
		}
		public function defeatTwinBosses():void {
			clearOutput();
			outputText("Both of the odd Kitsune-Onis collapse, unable to continue the fight. As they fall, you hear an unusual sound, like the grinding of gears. Looking up at you, the two defeated figures shudder, their whole bodies vibrating.\n\n");
			outputText("<i>TICK.</i>\n\n");
			outputText("In the next moment, wounds appear on their bodies, as if cut by a sword. The injuries you KNOW you inflicted are gone. Suddenly, they shake again, unnaturally fast.\n\n");
			outputText("<i>TOCK.</i>\n\n");
			outputText("An instant later, they are completely uninjured, now trying to hide themselves with their many tails as they shamelessly pleasure themselves.\n\n");
			outputText("<i>TICK.</i>\n\n");
			outputText("Now they're bruised, as if pummeled by tiny fists. One keels over and retches.\n\n");
			outputText("<i>TOCK.</i>\n\n");
			outputText("And now they’re surrounded by golems… No, skeletons… No… Your head begins to ache as you <i>feel</i> countless injuries press in on you. Your body seems fluid, with limbs, horns, and features shifting in an agonizing, dizzying blur. You close your eyes, silently screaming as your mouth changes thousands of times…\n\n");
			outputText("<i>DING.</i> A reverberating chime sounds, like a clock striking the hour. The pain vanishes, and the two defeated Kitsune-Onis lie at your feet as before. In the brief moment you have to collect your thoughts, two identical doors open in the middle of the empty room. The Kitsune-Onis walk… backward? …through the portal.\n\n");
			outputText("\"<i>Always too early,</i>\" one of the Onis jokes, despite his battered state. As the newcomers approach, your body suddenly feels sluggish, your [legs] barely responding. You try to lunge at the beaten Onis, but it’s too late; you’re almost frozen in place.\n\n");
			outputText("<i>TICK.</i>\n\n");
			outputText("The newcomers walk backward past the Onis you just defeated. One even passes <i>through</i> you, leaving a chilling sensation where your bodies intersected.\n\n");
			outputText("\"<i>?od su evah uoy dluow tahW</i>\" one says, facing the Onis. Suddenly, the Oni simply… vanishes, reappearing in a slightly different spot, uninjured, as if they’d never even encountered you… Wait… They almost look… <i>younger.</i>\n\n");
			outputText("<i>TOCK.</i>\n\n");
			outputText("\"<i>.stops lausu eht ni snoissessop rieht evaeL .sdnecsA ohw eno eht rof ecalp siht eraperP .htiw tlaed neeb ydaerla evah srerutnevda ehT</i>\"\n\n");
			outputText("The other newcomer speaks. \"<i>?erefretni yehT fi tahw dnA</i>\"\n\n");
			outputText("<i>TICK.</i>\n\n");
			outputText("The second Oni smirks at you before vanishing, only to reappear in this… extremely odd conversation.\n\n");
			outputText("\"<i>.deraperp eb tsum sdnecsA ohW enO ehT .nac ew lla enod evah ll'eW</i>\"\n\n");
			outputText("<i>TOCK.</i>\n\n");
			outputText("Suddenly, you lunge forward as if your body has finally caught up with all the commands you’d been giving it in the past few seconds. Despite your clumsy rush, you grab nothing but air. The Onis, the newcomers, the portals, and even the mess from your fight just… begin to vanish.\n\n");
			outputText("The Onis give you a look of mild contempt as they fade away, leaving you alone in the restored room. The ticking fades away with them.\n\n");
			outputText("You feel slightly dizzy, disoriented from the sudden, rapid changes. You flex a muscle that you remember having, but nothing happens. You shake yourself off, collecting your thoughts as the nausea and feeling of <i>otherness</i> fade, leaving you… uncertain.\n\n");
			outputText("You’ve… won, you suppose. The dungeon’s depths are open to you now.\n\n");
			flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS]++;
			cleanupAfterCombat();
			doNext(playerMenu);
		}
		public function defeatedByRedMistOoze():void {
			clearOutput();
			outputText("Your opponent, done toying with your body, carries you back to the dungeon entrance and tosses you onto the ground outside. Guess it's back to square one.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_07;
			cleanupAfterCombat();
		}
		public function defeatedByMistPhouka():void {
			clearOutput();
			outputText("Your opponent, done toying with your body, carries you back to the dungeon entrance and tosses you onto the ground outside. Guess it's back to square one.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_07;
			cleanupAfterCombat();
		}
		public function defeatedByMistOmnibus():void {
			clearOutput();
			outputText("Your opponent, done toying with your body, carries you back to the dungeon entrance and tosses you onto the ground outside. Guess it's back to square one.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_07;
			cleanupAfterCombat();
		}
		public function defeatedByMistSalamander():void {
			clearOutput();
			outputText("Your opponent punches you a few more times, then carries you all the way back to the floor entrance. Your flesh sizzles in its grasp, and you groan in pain. It drops your body there, turning back into the dungeon.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_07;
			cleanupAfterCombat();
		}
		public function defeatedByMistOni():void {
			clearOutput();
			outputText("Your opponent punches you a few more times, then carries you all the way back to the floor entrance. It drops your body there, turning back into the dungeon.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_07;
			cleanupAfterCombat();
		}
		public function defeatedByLowRankMistAngel():void {
			clearOutput();
			outputText("Your opponent shoot you a few more times, then carries you all the way back to the floor entrance. It drops your body there, turning back into the dungeon.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_07;
			cleanupAfterCombat();
		}
		public function almostdefeatedByTwinBosses():void {
			clearOutput();
			outputText("You turn, attempting to flee from this odd chamber, and these equally enigmatic foes!\n\n");
			outputText("You realise a few steps in that they aren’t even attempting to stop you. One simply turns, slamming his spiked club into one of the room’s supporting pillars. Immediately the room rumbles, and you flee outside.\n\n");
			outputText("\"<i>Leaving already?</i>\" He calls, moving to the next pillar. The air seems to shudder and shake around you, as the rock begins to fall, seemingly starting to bury them both. As the entrance to the passageway is filling with rocks, you hear the other Oni’s voice calling out to you.\n\n");
			outputText("\"<i>Bring another of the crystals!</i>\"\n\n");
			outputText("The sound of the falling rocks suddenly stops, as if the stones had never moved in the first place.\n\n");
			flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS]--;
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_05;
			cleanupAfterCombat();
		}
		public function defeatedByTwinBosses():void {
			clearOutput();
			outputText("You collapse, your "+(Math.round(player.HP) <= Math.round(player.minHP())?"wounds":"lust")+" burdening your body too much to continue.\n\n");
			outputText("You hear an echoing ringing through your ears, like the bell of a massive alarm clock. The two odd creatures start to walk towards you, but you notice that they walk unevenly, their footsteps echoing out of sync with their movements. Your head begins to pound, and they stand over you. One of them looks down with…a wistful expression? Like they know you from somewhere. The other seems indifferent, scowling slightly.\n\n");
			outputText("\"<i>Every battle you’ve fought, loss or victory, was to bring you here.</i>\" The indifferent one says simply. Behind them, a violet portal opens, swirling violently…or is that your head? That ticking noise is starting up again, and to your shock, two new forms walk backwards, out of the portal.\n\n");
			outputText("The wistful one speaks, placing a cool hand on your forehead. \"<i>Try not to resent us, champion. From the beginning, you were fated to come here.</i>\" You blink, trying to shake the disorientation. These beings…Their outlines are blurring, and you can see…Is that them? Back behind the ones speaking to you, outlines starting from where they were, and rapidly flitting to their current places. The two other beings from the portal slowly walk backwards, vanishing into another pair of portals.\n\n");
			outputText("\"<i>You’ll be the one to make this right.</i>\" The scowling one says, fox-tails lashing behind him. \"<i>In the…Future?</i>\" He looks at the other, who shakes his head. \"<i>The past, then.</i>\" You begin to see an outline…of You. Fighting the two beings…But it plays out differently. This you looks different, and you…never dodged that way before! You close your eyes, and the world feels like you’re on a boat in a violently thrashing ocean.\n\n");
			outputText("The wistful one winces. \"<i>I hate this part</i>\", he says simply, as the scowling one steps towards you, raising his Tetsubo.\n\n");
			outputText("\"<i>We’ll meet again</i>\", the scowling one says, swinging his club down. You see stars…and your consciousness fades.\n\n");
			//[GAME OVER]
			EventParser.gameOver();
		}
		
		private function encountersRuletteE1():void {
			if (encountersRulette()) {
				var reset:Number = 10;
				var reset00:Number = 3;
				reset -= player.statusEffectv1(StatusEffects.RiverDungeonA);
				player.addStatusValue(StatusEffects.RiverDungeonA, 1, reset);
				player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				if (flags[kFLAGS.ANGELIC_FRACTION_TOGGLE] == 1) reset00 -= 1;
				var choice:Number = rand(reset00);
				if (choice == 0) {
					spriteSelect(SpriteDb.s_bee_girl);
					outputText("As you approach the nearby glade, a sweet scent wafts into your nose. Tantalizing, teasing, alluring. As you sniff the air, you find yourself following it, as if an invisible hand is pulling you toward its origin.  Little do you know, that is exactly what's happening. The further and further you go, the more heavy the scent grows, as well as a sound. The sound of a buzz, but not in a maddening tone, it's as if someone is humming. It's a lovely tune, one that would stick in the back of the mind, but not in a bad way.\n\n");
					outputText("That's when she comes into view.  A great woman, yellow and black, a Wasp-like handmaiden would be the best comparison.  She sits atop a great flower while humming her tune, happily picking the petals off of another flower.  Her body is thin and lithe.  Her head is more humanoid than wasp, with black eyes, floppy antennae, and luscious black lips that glimmer wetly in the light. Her body is covered in a nearly invisible network of faint, purple vein-like lines.\n\n");
					outputText("That's when she comes into view.  A great woman, yellow and black, a Bee-like handmaiden would be the best comparison.  She sits atop a great flower while humming her tune, happily picking the petals off of another flower.  Her body is thin, save her abdomen.  Her head is more humanoid than bee, with black eyes, floppy antennae, and luscious black lips that glimmer wetly in the light. Her body is covered in a nearly invisible network of faint, purple vein-like lines.\n\n");
					camp.codex.unlockEntry(kFLAGS.CODEX_ENTRY_GIANTBEES);
					startCombat(new BeeGirlHuntress(), true);
				}
				if (choice == 1) {
					spriteSelect(SpriteDb.s_alraune);
					outputText("As you wander the cavern, you come across a rather large flower, easily twice your size. Even on Mareth, you ponder how plants even manage to grow this big. The flower has pink petals and a pitcher-like center. While you are busy examining it, several large vines surge out at you, binding your arms and legs and reeling you toward the flower as it opens up, revealing a beautiful woman with deep green eyes and light green skin, marked with thin purple lines across it.\n\n");
					outputText("\"<i>Mmmmmm such a nice catch... Come closer into my pitcher.</i>\"\n\n");
					outputText("There's no way you will let this thing pull you in!\n\n");
					camp.codex.unlockEntry(kFLAGS.CODEX_ENTRY_ALRAUNE);
					startCombat(new AlrauneMaiden(), true);
				}
				if (choice == 2) {
					//spriteSelect(SpriteDb.s_electra);
					startCombat(new MistAngelMR(), true);
				}
				//doNext(playerMenu);
			}
			else player.addStatusValue(StatusEffects.RiverDungeonA, 1, 10);
		}
		private function ConstantHeatConditions():void {
			if (!player.hasPerk(PerkLib.FireAffinity) && !player.hasPerk(PerkLib.FireShadowAffinity) && !player.hasPerk(PerkLib.AffinityIgnis)) player.createStatusEffect(StatusEffects.ConstantHeatConditions,1,0,0,0);
		}
		private function encountersRuletteE2():void {
			if (encountersRulette()) {
				var reset:Number = 10;
				var reset00:Number = 3;
				reset -= player.statusEffectv1(StatusEffects.RiverDungeonA);
				player.addStatusValue(StatusEffects.RiverDungeonA, 1, reset);
				player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				if (flags[kFLAGS.ANGELIC_FRACTION_TOGGLE] == 1) reset00 -= 1;
				var choice:Number = rand(reset00);
				if (choice == 0) {
					//spriteSelect(SpriteDb.s_bee_girl);
					outputText("As you approach the nearby glade, a sweet scent wafts into your nose. Tantalizing, teasing, alluring. As you sniff the air, you find yourself following it, as if an invisible hand is pulling you toward its origin.  Little do you know, that is exactly what's happening. The further and further you go, the more heavy the scent grows, as well as a sound. The sound of a buzz, but not in a maddening tone, it's as if someone is humming. It's a lovely tune, one that would stick in the back of the mind, but not in a bad way.\n\n");
					outputText("That's when she comes into view.  A great woman, yellow and black, a Wasp-like handmaiden would be the best comparison.  She sits atop a great flower while humming her tune, happily picking the petals off of another flower.  Her body is thin and lithe.  Her head is more humanoid than wasp, with black eyes, floppy antennae, and luscious black lips that glimmer wetly in the light. Her body is covered in a nearly invisible network of faint, purple vein-like lines.\n\n");
					//camp.codex.unlockEntry(kFLAGS.CODEX_ENTRY_GIANTBEES);
					ConstantHeatConditions();
					startCombat(new WaspHuntress(), true);
				}
				if (choice == 1) {
					spriteSelect(SpriteDb.s_cinderbloom);
					outputText("As you wander the cavern, you come across a rather large flower growing in the ashes. You ponder how plants even manage to grow in this inhospitable landscape. The flower has petals the same color as lava, and a pitcher like center. While you are busy examining it, large vines surge out at you, binding your arms and legs and reeling you toward the flower as it opens up, revealing a beautiful woman with and deep red eyes and chocolate skin, marked with many faint purple lines going across it.\n\n");
					outputText("\"<i>Mmmmmm such a nice catch... Come closer into my pitcher.</i>\"\n\n");
					outputText("There's no way you will let this thing pull you in!\n\n");
					camp.codex.unlockEntry(kFLAGS.CODEX_ENTRY_ALRAUNE);
					ConstantHeatConditions();
					startCombat(new Cinderbloom(), true);
				}
				if (choice == 2) {
					//spriteSelect(SpriteDb.s_electra);
					outputText("As you’re wandering through the cavern you suddenly hear the sound of wings flapping.  Turning around you notice an angel accompanied by four angeloids flying toward you. They're closing in with supernatural speed, and before you can take more than a few steps, they're surrounding you. \"<i>Don't be afraid of the Mist!!!</i>\"  No way around it, you ready your [weapon] for a fight.");
					ConstantHeatConditions();
					startCombat(new MistAngelMR(), true);
				}
				//doNext(playerMenu);
			}
			else player.addStatusValue(StatusEffects.RiverDungeonA, 1, 10);
		}
		private function SubZeroConditions():void {
			if (!player.hasPerk(PerkLib.ColdAffinity)) player.createStatusEffect(StatusEffects.SubZeroConditions,1,0,0,0);
		}
		private function encountersRuletteE3():void {
			if (encountersRulette()) {
				var reset:Number = 10;
				var reset00:Number = 3;
				reset -= player.statusEffectv1(StatusEffects.RiverDungeonA);
				player.addStatusValue(StatusEffects.RiverDungeonA, 1, reset);
				player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				if (flags[kFLAGS.ANGELIC_FRACTION_TOGGLE] == 1) reset00 -= 1;
				var choice:Number = rand(reset00);
				if (choice == 0) {
					//spriteSelect(SpriteDb.s_green_slime);//hornet
					outputText("As you approach the nearby glade, a sweet scent wafts into your nose—tantalizing, teasing, alluring. As you sniff the air, you find yourself following it, as if an invisible hand is pulling you toward its origin. Little do you know, that is exactly what's happening. The farther and farther you go, the heavier the scent grows, as well as a sound—the sound of a buzz, but not in a maddening tone. It’s as if someone is humming. It's a lovely tune, one that would stick in the back of the mind, but not in a bad way.\n\n");
					outputText("That's when she comes into view—a great woman, yellow and black, a wasp-like handmaiden would be the best comparison. She sits atop a great flower while humming her tune, happily picking the petals off another flower. Her body is thin and lithe. Her head is more humanoid than wasp, with black eyes, floppy antennae, and luscious black lips that glimmer wetly in the light. Her body is covered in a nearly invisible network of faint, purple vein-like lines.\n\n");
					outputText("That's when she comes into view—a great woman, white and black, a bee-like handmaiden would be the best comparison. She sits atop a great flower while humming her tune, happily picking the petals off another flower. Her body is "+(silly()?"EXTRA THICC":"robust")+". Her head is more humanoid than hornet, with black eyes, floppy antennae, and luscious black lips that glimmer wetly in the light. Her body is covered in a nearly invisible network of faint, purple vein-like lines.\n\n");
					//camp.codex.unlockEntry(kFLAGS.CODEX_ENTRY_GIANTBEES);
					SubZeroConditions();
					startCombat(new HornetHuntress(), true);
				}
				if (choice == 1) {
					spriteSelect(SpriteDb.s_snow_lily);
					outputText("As you wander the cavern, you come across a rather large flower growing in the snow. You ponder how plants even manage to grow in this cold landscape.  The flower has petals the same color as the snow and a pitcher-like center. While you are busy examining it, large vines surge out at you, binding your arms and legs and reeling you toward the flower as it opens up, revealing a beautiful woman with sky blue skin marked by many purple lines and light blue eyes.\n\n");
					outputText("\"<i>Mmmmmm, such a nice catch... Come closer into my pitcher.</i>\"\n\n");
					outputText("There's no way you will let this thing pull you in!\n\n");
					camp.codex.unlockEntry(kFLAGS.CODEX_ENTRY_ALRAUNE);
					SubZeroConditions();
					startCombat(new SnowLily(), true);
				}
				if (choice == 2) {
					//spriteSelect(SpriteDb.s_electra);
					outputText("As you’re wandering through the cavern you suddenly hear the sound of wings flapping.  Turning around you notice an angel accompanied by four angeloids flying toward you. They're closing in with supernatural speed, and before you can take more than a few steps, they're surrounding you. \"<i>Don't be afraid of the Mist!!!</i>\"  No way around it, you ready your [weapon] for a fight.");
					SubZeroConditions();
					startCombat(new MistAngelMR(), true);
				}
				//doNext(playerMenu);
			}
			else player.addStatusValue(StatusEffects.RiverDungeonA, 1, 10);
		}
		private function ConstantHeatAndSubZeroConditions():void {
			if (!player.hasPerk(PerkLib.FireAffinity) && !player.hasPerk(PerkLib.FireShadowAffinity) && !player.hasPerk(PerkLib.AffinityIgnis)) player.createStatusEffect(StatusEffects.ConstantHeatConditions,2,0,0,0);
			if (!player.hasPerk(PerkLib.ColdAffinity)) player.createStatusEffect(StatusEffects.SubZeroConditions,2,0,0,0);
		}
		private function encountersRuletteE2and3():void {
			if (encountersRulette()) {
				var reset:Number = 10;
				var reset00:Number = 5;
				reset -= player.statusEffectv1(StatusEffects.RiverDungeonA);
				player.addStatusValue(StatusEffects.RiverDungeonA, 1, reset);
				player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				if (flags[kFLAGS.ANGELIC_FRACTION_TOGGLE] == 1) reset00 -= 1;
				var choice:Number = rand(reset00);
				if (choice == 0) {
					//spriteSelect(SpriteDb.s_bee_girl);
					outputText("As you approach the nearby glade, a sweet scent wafts into your nose. Tantalizing, teasing, alluring. As you sniff the air, you find yourself following it, as if an invisible hand is pulling you toward its origin.  Little do you know, that is exactly what's happening. The further and further you go, the more heavy the scent grows, as well as a sound. The sound of a buzz, but not in a maddening tone, it's as if someone is humming. It's a lovely tune, one that would stick in the back of the mind, but not in a bad way.\n\n");
					outputText("That's when she comes into view.  A great woman, yellow and black, a Wasp-like handmaiden would be the best comparison.  She sits atop a great flower while humming her tune, happily picking the petals off of another flower.  Her body is thin and lithe.  Her head is more humanoid than wasp, with black eyes, floppy antennae, and luscious black lips that glimmer wetly in the light. Her body is covered in a nearly invisible network of faint, purple vein-like lines.\n\n");
					outputText("That's when she comes into view.  A great woman, yellow and black, a Wasp-like handmaiden would be the best comparison.  She sits atop a great flower while humming her tune, happily picking the petals off of another flower.  Her body is thin and lithe.  Her head is more humanoid than wasp, with black eyes, floppy antennae, and luscious black lips that glimmer wetly in the light. Her body covers nearly not visible network of faint purple vein-like lines.\n\n");
					//camp.codex.unlockEntry(kFLAGS.CODEX_ENTRY_GIANTBEES);
					ConstantHeatAndSubZeroConditions();
					startCombat(new WaspHuntress(), true);
				}
				if (choice == 1) {
					spriteSelect(SpriteDb.s_cinderbloom);
					outputText("As you wander the cavern, you come across a rather large flower growing in the ashes. You ponder how plants even manage to grow in this inhospitable landscape. The flower has petals the same color as lava and a pitcher-like center. While you are busy examining it, large vines surge out at you, binding your arms and legs and reeling you toward the flower as it opens up, revealing a beautiful woman with chocolate skin marked by many purple lines and deep red eyes.\n\n");
					outputText("\"<i>Mmmmmm such a nice catch... Come closer into my pitcher.</i>\"\n\n");
					outputText("There's no way you will let this thing pull you in!\n\n");
					camp.codex.unlockEntry(kFLAGS.CODEX_ENTRY_ALRAUNE);
					ConstantHeatAndSubZeroConditions();
					startCombat(new Cinderbloom(), true);
				}
				if (choice == 2) {
					//spriteSelect(SpriteDb.s_green_slime);//hornet
					outputText("As you approach the nearby glade, a sweet scent wafts into your nose. Tantalizing, teasing, alluring. As you sniff the air, you find yourself following it, as if an invisible hand is pulling you toward its origin.  Little do you know, that is exactly what's happening. The farther and farther you go, the heavier the scent grows, as well as a sound—the sound of a buzz, but not in a maddening tone.  It’s as if someone is humming.  It's a lovely tune, one that would stick in the back of the mind, but not in a bad way.\n\n");
					outputText("That's when she comes into view.  A great woman, yellow and black, a wasp-like handmaiden would be the best comparison.  She sits atop a great flower while humming her tune, happily picking the petals off another flower.  Her body is thin and lithe.  Her head is more humanoid than wasp, with black eyes, floppy antennae, and luscious black lips that glimmer wetly in the light.  Her body is covered in a nearly invisible network of faint, purple vein-like lines.\n\n");
					outputText("That's when she comes into view.  A great woman, white and black, a bee-like handmaiden would be the best comparison.  She sits atop a great flower while humming her tune, happily picking the petals off another flower.  Her body is "+(silly()?"EXTRA THICC":"robust")+".  Her head is more humanoid than hornet, with black eyes, floppy antennae, and luscious black lips that glimmer wetly in the light.  Her body is covered in a nearly invisible network of faint purple vein-like lines.\n\n");
					//camp.codex.unlockEntry(kFLAGS.CODEX_ENTRY_GIANTBEES);
					ConstantHeatAndSubZeroConditions();
					startCombat(new HornetHuntress(), true);
				}
				if (choice == 3) {
					spriteSelect(SpriteDb.s_snow_lily);
					outputText("As you wander the cavern, you come across a rather large flower growing in the snow. You ponder how plants even manage to grow in this cold landscape. The flower has petals the same color as the snow and a pitcher like center. While you are busy examining it, large vines surge out at you, binding your arms and legs and reeling you toward the flower as it opens up, revealing a beautiful woman with sky blue skin marked by many of purple lines and light blue eyes.\n\n");
					outputText("\"<i>Mmmmmm such a nice catch... Come closer into my pitcher.</i>\"\n\n");
					outputText("There's no way you will let this thing pull you in!\n\n");
					camp.codex.unlockEntry(kFLAGS.CODEX_ENTRY_ALRAUNE);
					ConstantHeatAndSubZeroConditions();
					startCombat(new SnowLily(), true);
				}
				if (choice == 4) {
					//spriteSelect(SpriteDb.s_electra);
					outputText("As you’re wandering through the cavern you suddenly hear the sound of wings flapping.  Turning around you notice an angel accompanied by four angeloids flying toward you. They're closing in with supernatural speed, and before you can take more than a few steps, they're surrounding you. \"<i>Don't be afraid of the Mist!!!</i>\"  No way around it, you ready your [weapon] for the fight.");
					ConstantHeatAndSubZeroConditions();
					startCombat(new MistAngelMR(), true);
				}
				//doNext(playerMenu);
			}
			else player.addStatusValue(StatusEffects.RiverDungeonA, 1, 10);
		}
		public function defeatPlantAngel():void {
			clearOutput();
			outputText("The rings finally stop spinning, and the locusts’ humming dims. The angel crashes to the ground, roots no longer moving. The farmer raises his rake, ready to bring it down on the angel’s eye, but you put a hand in front of him.\n\n");
			outputText("\"<i>Very good, very good.</i>\" The angel is unmoving, but you can hear its voice in your head. \"<i>Your purpose has been fulfilled, ascendant. You may return.</i>\" You nod, and the farmer blinks, looking at you. \"<i>What? What is the meaning of this?!</i>\"\n\n");
			outputText("\"<i>All will be revealed in time, friend.</i>\" The angel’s rings begin to move again, and he brandishes his rake.\n\n");
			outputText("\"<i>No. You will tell me now, beast. Why have you come here? And who is this warrior?!</i>\"\n\n");
			outputText("\"<i>They are here to learn.</i>\" You swear the angel’s voice is… amused. \"<i>Learn of their… roots.</i>\"\n\n");
			outputText("\"<i>And my home?! What business do you have, harming the livelihoods of my people? Give me a good reason not to rip your eye out!</i>\"\n\n");
			outputText("\"<i>Because you want to know what you’ve become. You feel stronger, faster. Your heart beats faster, your eyes see better. You want to know what power you’ve stumbled onto.</i>\" This stays his hand, and he steps back.\n\n");
			outputText("\"<i>...You… can teach me?</i>\"\n\n");
			outputText("\"<i>I can, and will. And in time, your power will be learned, improved upon… but only by the few. The soul is powerful, but to even begin to use it, as you have… your Dao Heart must be Firm.</i>\"\n\n");
			outputText("The world begins to blur around you, and you cry out. You want to stay and see what becomes of this! As darkness envelops your vision, you hear the last of the locusts' wings grow still.\n\n");
			outputText("You’re back in the ruins, the golden statue of the angel no longer a menacing, imposing figure in your mind. The locusts are gone, the stairs ancient but pristine. The roots you fled from… it’s like they were never there. The angel statue glows, and the purple mist recedes.\n\n");
			flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS]++;
			cleanupAfterCombat();
			doNext(playerMenu);
		}
		public function defeatedByPlantWomen():void {
			clearOutput();
			outputText("Your opponent strangles you a few more times until you pass out. You regain consciousness a few minutes later at the floor entrance. Also, has your body just been smeared here and there, with... honey?\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_13;
			cleanupAfterCombat();
		}
		public function defeatedByStingerWomen():void {
			clearOutput();
			outputText("Your opponent stabs you with her stinger a few more times until you pass out. You regain consciousness a few minutes later at the floor entrance, all smeared with honey.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_13;
			cleanupAfterCombat();
		}
		public function defeatedByMidRankMistAngel():void {
			clearOutput();
			outputText("Your opponent shoot you a few more times, then carries you all the way back to the floor entrance. It drops your body there, before turning back into the dungeon.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_13;
			cleanupAfterCombat();
		}
		public function defeatedByPlantAngel():void {
			clearOutput();
			outputText("The angel’s too powerful for you, and as you fall, you feel the insects crawling over your [skin], biting, stinging… For a few moments, you can’t feel anything, your mind… <i>floating</i>. The insects’ whirring and clicking fades, your vision fading to nothing. You begin to panic, but a dismissive, almost disgusted emotion hits you. A single eye fills your mind, and as you reel, a voice, deep and thrumming, speaks to you.\n\n");
			outputText("\"<i>.seitiliba ruoy detamitserevo I ylraelC .neppah ot desoppus ton was sihT</i>\"\n\n");
			outputText("Before you can respond, you feel the dismissive emotion, like a slap in the face. You feel a burning need to meditate, work out, train… To get <i>stronger</i>.\n\n");
			outputText("\"<i>.mrof tnerruc ruoy ni doog yna ydobon od lliw uoY .tnadnecsa ,kaew er’uoY .deraperp retteb er’uoy nehw em ot kcab emoC</i>\"\n\n");
			outputText("You feel… Pain. A dizzying slap to your mind that crushes any attempt at thought… And you groan, pulling your head off the rough stone of the dungeon. Your body is covered in small bites and scratches, and the angel statue now glows with a red energy. Touching it again for right now seems to be a bad idea. Maybe you should come back later.\n\n");
			flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] += 0.8;
			cleanupAfterCombat();
			doNext(playerMenu);
		}

		//Rooms
		public function roomA01():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_01;
			clearOutput();
			encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u>Entrance</u></b>\n");
			outputText("You run into an old campsite. By the looks of it, an adventurer must have rested there, though the fire's long dead. It died a month ago, from what you can tell. What a peculiar fire, too—just who the hell would grab bones, set them in a stone circle, and then impale a skull on a rusty longsword before setting fire to it?");
			dungeons.setDungeonButtonsRD(null, null, null, roomA02);
			addButton(0, "Teleport C.", teleportCircleFloor1);
			if (flags[kFLAGS.NEISA_AFFECTION] < 10 && flags[kFLAGS.NEISA_FOLLOWER] < 4) addButtonDisabled(10, "Up", "You would leave now but you have yet to find enough to pay Neisa.");
			else addButton(10, "Up", exitDungeon);
		}
		public function roomA02():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_02;
			clearOutput();
			encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Small, glittering bones cover the rocky ground ahead of you. Likely, these are the remains of some ancient monsters that used to live on Mareth a long time ago.");
			dungeons.setDungeonButtonsRD(roomA03, null, roomA01, null);
		}
		public function roomA03():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_03;
			clearOutput();
			encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("You spot a small lizard lazily resting on the cold, hard stone above you. The air is humid and cold. On the walls are old graffiti, likely left by ancient civilizations of animal morphs..");
			dungeons.setDungeonButtonsRD(roomA08, roomA02, null, roomA04);
			if (flags[kFLAGS.NEISA_AFFECTION] < 5 && flags[kFLAGS.NEISA_FOLLOWER] < 4) tresureRoom1A();
		}
		public function roomA04():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_04;
			clearOutput();
			encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("You can hear water running along a nearby wall from a fissure in the rock. You can only hope this thing won’t break open and flood the place while you’re deeper inside.");
			dungeons.setDungeonButtonsRD(null, null, roomA03, roomA05);
		}
		public function roomA05():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_05;
			clearOutput();
			encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Small, glittering bones cover the rocky ground ahead of you. Likely, these are the remains of some ancient monsters that used to live on Mareth a long time ago.");
			dungeons.setDungeonButtonsRD(roomA16, roomA06, roomA04, null);
		}
		public function roomA06():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_06;
			clearOutput();
			encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Small bats fly out as you walk by. Above your head hang large stalactites. It would be most unfortunate if one of these were to randomly fall and run you through.");
			dungeons.setDungeonButtonsRD(roomA05, null, null, null);
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 1) {
				if (flags[kFLAGS.NEISA_FOLLOWER] >= 3) addButton(11, "Down", roomB01);
				else addButtonDisabled(11, "Down", "You still need to find enough (two piles) of treasure to pay back the shield maiden for helping you get into this dungeon. Maybe search the whole floor carefully again?");
			}
			else addButtonDisabled(11, "Down", "You still need to beat the guardians of this floor to descend into the lower strata of the dungeon.");
		}
		public function roomA07():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_07;
			clearOutput();
			encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("You run into an old campsite. By the looks of it, an adventurer must have rested there, though the fire looks like it died a month ago. What a peculiar fire, too—just who the hell would grab bones, set them in a stone circle, and then impale a skull on a rusty longsword before setting fire to it?");
			dungeons.setDungeonButtonsRD(roomA11, null, null, roomA08);
		}
		public function roomA08():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_08;
			clearOutput();
			encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Small bats fly out as you walk by. Above your head hang large stalactites. It would be most unfortunate if one of these were to randomly fall and run you through.");
			dungeons.setDungeonButtonsRD(null, roomA03, roomA07, roomA09);
		}
		public function roomA09():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_09;
			clearOutput();
			encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("You can hear running water above you; the river is likely flowing right over your head. Guess explosive magic is ill-advised right now..");
			dungeons.setDungeonButtonsRD(roomA10, null, roomA08, null);
		}
		public function roomA10():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_10;
			clearOutput();
			encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("You spot a small lizard lazily resting on the cold, hard stone above you. The air is humid and cold. On the walls are old graffiti, likely left by animal-morph ancestors.");
			dungeons.setDungeonButtonsRD(null, roomA09, null, null);
			if (flags[kFLAGS.NEISA_AFFECTION] == 5 && flags[kFLAGS.NEISA_FOLLOWER] < 4) tresureRoom2A();
		}
		public function roomA11():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_11;
			clearOutput();
			encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The walls around you are covered with ancient lichen. You can see a fissure from which small droplets of water fall, splashing and flowing deeper into the dungeon.");
			dungeons.setDungeonButtonsRD(roomA12, roomA07, null, null);
		}
		public function roomA12():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_12;
			clearOutput();
			encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Small glowing mushrooms cover the walls of the room you move through, providing just enough light for you to see a short distance ahead.");
			dungeons.setDungeonButtonsRD(null, roomA11, roomA13, null);
		}
		public function roomA13():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_13;
			clearOutput();
			encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("A small underground lake has formed in the massive room you pass by. You tread a safe distance from the dark waters, wary of what may lurk in its depths.");
			dungeons.setDungeonButtonsRD(roomA15, null, roomA14, roomA12);
		}
		public function roomA14():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_14;
			clearOutput();
			encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The walls around you are covered with ancient lichen. You can see a fissure from which small droplets of water fall, forming rivulets that flow deeper into the dungeon.");
			dungeons.setDungeonButtonsRD(null, null, null, roomA13);
		}
		public function roomA15():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_15;
			clearOutput();
			if (flags[kFLAGS.AETHER_SINISTER_EVO] < 1) {
				flags[kFLAGS.AETHER_SINISTER_EVO] = 0.5;
				if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				outputText("As you peek into the room, a golem shakes, emerging from the shadows. Unlike most, this golem wears a gauntlet on its hand, with fleshy tendrils covering the entire side of its body. You ready your [weapon] for a fight!");
				flags[kFLAGS.GOLEM_ENEMY_TYPE] = 2;
				startCombat(new GolemDummy(), true);
			}
			else if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("You find some old bones on the ground, likely those of a beast that died here. To your alarm, these bones appear to be cow-sized, with clear signs of having been chewed on.");
			dungeons.setDungeonButtonsRD(null, roomA13, null, null);
		}
		public function roomA16():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_16;
			clearOutput();
			encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("You can hear running water above you; the river is likely flowing just overhead. An explosion could bring the entire river crashing down on top of you!");
			dungeons.setDungeonButtonsRD(roomA17, roomA05, null, null);
		}
		public function roomA17():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_17;
			clearOutput();
			encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Small glowing mushrooms cover the walls of the room you move through, providing just enough light for you to see a short distance ahead.");
			dungeons.setDungeonButtonsRD(null, roomA16, null, roomA18);
		}
		public function roomA18():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_18;
			clearOutput();
			encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("A small underground lake has formed in the massive room you pass by. You tread a safe distance from the dark waters, wary of what may lurk in its depths.");
			dungeons.setDungeonButtonsRD(roomA20, null, roomA17, roomA19);
		}
		public function roomA19():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_19;
			clearOutput();
			encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("You can hear water running along a nearby wall from a fissure in the rock. You can only hope this fissure won’t break open and flood the place.");
			dungeons.setDungeonButtonsRD(null, null, roomA18, null);
		}
		public function roomA20():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_20;
			clearOutput();
			if (flags[kFLAGS.AETHER_DEXTER_EVO] < 1) {
				flags[kFLAGS.AETHER_DEXTER_EVO] = 0.5;
				if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				outputText("As you peek into a room, a golem shakes, emerging from the shadows. Unlike most, this golem wears a gauntlet on its hand, with fleshy tendrils covering the entire side of its body. You ready your [weapon] for a fight!");
				flags[kFLAGS.GOLEM_ENEMY_TYPE] = 2;
				startCombat(new GolemDummy(), true);
			}
			else if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) encountersRuletteA();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("You find some old bones on the ground, likely those of a beast that died here. The bones are cow-sized, at least, and clearly weren't from some docile herbivore either.");
			dungeons.setDungeonButtonsRD(null, roomA18, null, null);
		}
		
		public function roomB01():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_01;
			clearOutput();
			encountersRuletteB();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Your vision is obscured by thick fog. You instinctively tense as the echoes of footsteps bounce off the walls. Enemies could be right next to you, and you wouldn't know unless you bumped into one. You break into a light sweat, or is that the moisture condensing onto your [skin]?");
			dungeons.setDungeonButtonsRD(roomB02, null, null, null);
			addButton(0, "Teleport C.", teleportCircleFloor2);
			addButton(11, "Up", roomA06);
		}
		public function roomB02():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_02;
			clearOutput();
			encountersRuletteB();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(roomB16, roomB01, null, roomB06);
		}
		public function roomB03():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_03;
			clearOutput();
			encountersRuletteB();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(roomB04, null, roomB25, null);
		}
		public function roomB04():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_04;
			clearOutput();
			encountersRuletteB();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Your vision is obscured by thick fog. You instinctively tense as the echoes of footsteps bounce off the walls. Enemies could be right next to you, and you wouldn't know unless you bumped into one. You break into a light sweat, or is that the moisture condensing onto your [skin]?");
			dungeons.setDungeonButtonsRD(roomB05, roomB03, null, roomB07);
		}
		public function roomB05():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_05;
			clearOutput();
			encountersRuletteB();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(roomB06, roomB04, null, roomB08);
		}
		public function roomB06():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_06;
			clearOutput();
			encountersRuletteB();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(null, roomB05, roomB02, roomB09);
		}
		public function roomB07():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_07;
			clearOutput();
			encountersRuletteB();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Your vision is obscured by thick fog. You instinctively tense as the echoes of footsteps bounce off the walls. Enemies could be right next to you, and you wouldn't know unless you bumped into one. You break into a light sweat, or is that the moisture condensing onto your [skin]?");
			dungeons.setDungeonButtonsRD(roomB08, null, roomB04, roomB10);
		}
		public function roomB08():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_08;
			clearOutput();//boss room
			if (player.statusEffectv1(StatusEffects.RivereDungeonIB) == 1 && player.statusEffectv2(StatusEffects.RivereDungeonIB) == 1 && player.statusEffectv3(StatusEffects.RivereDungeonIB) == 1 && player.statusEffectv4(StatusEffects.RivereDungeonIB) == 1) {
				player.addStatusValue(StatusEffects.RivereDungeonIB, 1, 1);
				player.addStatusValue(StatusEffects.RivereDungeonIB, 2, 1);
				player.addStatusValue(StatusEffects.RivereDungeonIB, 3, 1);
				player.addStatusValue(StatusEffects.RivereDungeonIB, 4, 1);
				if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				outputText("As you step into the room, four incense burners suddenly erupt with a raucous burst of flames, and the faint smell of incense fills the air. Your ears perk at the distant sound of wind within the tunnels. An echo follows, accompanied by a gentle stream of water steadily growing closer.\n\n");
				outputText("Your balance shifts as the ground quakes beneath you. You reflexively step back as the ground splits before you and a rift opens. "+(silly() ? "Is that boss music?" : "")+" From the darkness of the unsealed rift, a hand emerges, pulling itself out of the crevice.\n\n");
				outputText("The creature hovers ominously. Its ellipsoid torso is accompanied by two short arms, thin with visible segments, tapering into a single point. From its shoulders sprout two additional pairs of arms, twice the size of the smaller ones, ending in insect-like claws.\n\n");
				outputText("Tapering down from its torso is a tail much longer than the body, dangling in the still air. The being levitates with its lack of legs as you quickly examine it. Its eyes begin to open, four of them aligning into a diamond shape. The creature stares at you with a distant glare, as if it hasn’t realized its purpose in this reality.\n\n");
				outputText("Embers from the braziers slowly crawl toward the rift as the fissure begins to seal.\n\n");
				outputText("The flames merge with the being, setting its arms alight before it hurls itself toward you.\n\n");
				outputText("You brace yourself—it's a fight!\n\n");
				startCombat(new QuatroElementalBoss(), true);
			}
			else if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) encountersRuletteB();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			outputText("\n\nIn four corners of this area are incense burners.\n\nNorthwest one ");
			if (player.hasStatusEffect(StatusEffects.RivereDungeonIB) && (player.statusEffectv1(StatusEffects.RivereDungeonIB) == 1 || player.statusEffectv1(StatusEffects.RivereDungeonIB) == 3)) outputText("burning with a red flame");
			else outputText("is extinguished");
			outputText(".\nNortheast one ");
			if (player.hasStatusEffect(StatusEffects.RivereDungeonIB) && (player.statusEffectv2(StatusEffects.RivereDungeonIB) == 1 || player.statusEffectv2(StatusEffects.RivereDungeonIB) == 3)) outputText("burning with a blue flame");
			else outputText("is extinguished");
			outputText(".\nSoutheast one ");
			if (player.hasStatusEffect(StatusEffects.RivereDungeonIB) && (player.statusEffectv3(StatusEffects.RivereDungeonIB) == 1 || player.statusEffectv3(StatusEffects.RivereDungeonIB) == 3)) outputText("burning with a white flame");
			else outputText("is extinguished");
			outputText(".\nSouthwest one ");
			if (player.hasStatusEffect(StatusEffects.RivereDungeonIB) && (player.statusEffectv4(StatusEffects.RivereDungeonIB) == 1 || player.statusEffectv4(StatusEffects.RivereDungeonIB) == 3)) outputText("burning with a brown flame");
			else outputText("is extinguished");
			outputText(".");
			dungeons.setDungeonButtonsRD(roomB09, roomB07, roomB05, roomB11);
		}
		public function roomB09():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_09;
			clearOutput();
			encountersRuletteB();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(null, roomB08, roomB06, roomB12);
		}
		public function roomB10():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_10;
			clearOutput();
			encountersRuletteB();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Your vision is obscured by thick fog. You instinctively tense as the echoes of footsteps bounce off the walls. Enemies could be right next to you, and you wouldn't know unless you bumped into one. You break into a light sweat, or is that the moisture condensing onto your [skin]?");
			dungeons.setDungeonButtonsRD(roomB11, null, roomB07, roomB14);
		}
		public function roomB11():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_11;
			clearOutput();
			encountersRuletteB();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(roomB12, roomB10, roomB08, null);
		}
		public function roomB12():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_12;
			clearOutput();
			encountersRuletteB();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Your vision is obscured by thick fog. You instinctively tense as the echoes of footsteps bounce off the walls. Enemies could be right next to you, and you wouldn't know unless you bumped into one. You break into a light sweat, or is that the moisture condensing onto your [skin]?");
			dungeons.setDungeonButtonsRD(roomB13, roomB11, roomB09, null);
		}
		public function roomB13():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_13;
			clearOutput();
			encountersRuletteB();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(null, roomB12, null, roomB19);
		}
		public function roomB14():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_14;
			clearOutput();
			encountersRuletteB();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(roomB15, roomB22, roomB10, null);
		}
		public function roomB15():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_15;
			clearOutput();
			encountersRuletteB();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Your vision is obscured by thick fog. You instinctively tense as the echoes of footsteps bounce off the walls. Enemies could be right next to you, and you wouldn't know unless you bumped into one. You break into a light sweat, or is that the moisture condensing onto your [skin]?");
			dungeons.setDungeonButtonsRD(null, roomB14, null, null);
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 6) addButton(6, "Down", roomC01);
			else addButtonDisabled(6, "Down", "You still need to beat the guardian of this floor to descend further into the dungeon");
		}
		public function roomB16():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_16;
			clearOutput();
			encountersRuletteBFire();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("As you enter the new area, your breaths grow shallow. Heat washes over you as the sides of the room glow with an orange hue. \n\nPeriodically, you hear a loud hissing as steam rises into the air. Coughing, you continue through the tunnels, wary of potential dangers.");
			dungeons.setDungeonButtonsRD(null, roomB02, roomB17, null);
		}
		public function roomB17():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_17;
			clearOutput();
			encountersRuletteBFire();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("As you enter the new area, your breaths grow shallow. Heat washes over you as the sides of the room glow with an orange hue. \n\nPeriodically, you hear a loud hissing as steam rises into the air. Coughing, you continue through the tunnels, wary of potential dangers.");
			dungeons.setDungeonButtonsRD(null, roomB18, null, roomB16);
		}
		public function roomB18():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_18;
			clearOutput();
			if (player.statusEffectv1(StatusEffects.RivereDungeonIB) == 0) {
				outputText("A crackling sound emanates from the distance. You turn to face a large ball of fire rushing toward you. The ball slows, noticing you've seen it.\n\n");
				outputText("It morphs into a nine-foot-tall ifrit with a distinctly feminine shape.  Its entire body is alight as it attacks. Prepare to fight!");
				if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				flags[kFLAGS.RIVER_DUNGEON_ELEMENTAL_MIXER] = 4;
				startCombat(new FireElemental(), true);
			}
			else if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) encountersRuletteBFire();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("As you enter the new area, your breaths grow shallow as you struggle to take in fresh air. Heat washes over you as the sides of the room glow with an orange hue. \n\nPeriodically, you hear a loud hissing as steam rises into the air. Coughing, you continue through the tunnels, wary of potential dangers.");
			dungeons.setDungeonButtonsRD(roomB17, null, null, null);
		}
		public function roomB19():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_19;
			clearOutput();
			encountersRuletteBWater();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("As you step into the next room, your balance is nearly thrown off as you feel yourself sinking slightly with each step. You look down, noticing the thick mud beneath you. Best not to stand still too long, lest you get stuck.\n\nThe room is much like the densest bog you’ve ever traveled through. The mist is so thick, you can hardly see more than a few feet in front of you. ");
			outputText("You tread gingerly through the dank room, making sure not to step in anything you wouldn't want to.");
			dungeons.setDungeonButtonsRD(roomB20, null, roomB13, null);
		}
		public function roomB20():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_20;
			clearOutput();
			encountersRuletteBWater();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("As you step into the next room, your balance is nearly thrown off as you feel yourself sinking slightly with each step. Best not to stand still too long, lest you get stuck.\n\nThe room is much like the densest bog you’ve ever traveled through. The mist is so thick, you can hardly see more than a few feet in front of you. ");
			outputText("You tread gingerly through the dank room, making sure not to step in anything you wouldn't want to.");
			dungeons.setDungeonButtonsRD(null, roomB19, roomB21, null);
		}
		public function roomB21():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_21;
			clearOutput();
			if (player.statusEffectv2(StatusEffects.RivereDungeonIB) == 0) {
				outputText("A soft warble emanates from nearby; it sounds much like rolling waves, quickly approaching. You notice a large sphere of water rolling toward you.  It bounces, the ball jiggling with each hop before it quickly begins to take form.  ");
				outputText("The body of water quickly coalesces into a humanoid form with clear masculine features.  The Undine focuses its attention on you, still dripping with water, before it shifts aggressively, prepared to attack. It's a fight!");
				if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				flags[kFLAGS.RIVER_DUNGEON_ELEMENTAL_MIXER] = 4;
				startCombat(new WaterElemental(), true);
			}
			else if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) encountersRuletteBWater();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("As you step into the next room, your balance is nearly thrown off as you feel yourself sinking slightly with each step. Best not to stand still too long, lest you get stuck.\n\nThe room is much like the densest bog you’ve ever traveled through. The mist is so thick, you can hardly see more than a few feet in front of you. ");
			outputText("You tread gingerly through the dank room, making sure not to step in anything you wouldn't want to.");
			dungeons.setDungeonButtonsRD(null, null, null, roomB20);
		}
		public function roomB22():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_22;
			clearOutput();
			encountersRuletteBAir();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("A dense blanket of dark clouds covers the ceiling of the room, not unlike the storms you remember back home in Ignam. Thunder and lightning crash throughout the room at random, accompanied by forceful gusts of wind. If you're not careful, you could be thrown off your feet or struck at any moment. ");
			outputText("Small vortexes swirl within the room, spawning at random. They briefly clear a visible path ahead, but you remain careful as you push forward.");
			dungeons.setDungeonButtonsRD(roomB14, null, null, roomB23);
		}
		public function roomB23():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_23;
			clearOutput();
			encountersRuletteBAir();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("A dense blanket of dark clouds covers the ceiling of the room, not unlike the storms you remember back home in Ignam. Thunder and lightning crash throughout the room at random, accompanied by forceful gusts of wind. If you're not careful, you could be thrown off your feet or struck at any moment. ");
			outputText("Small vortexes swirl within the room, spawning at random. They briefly clear a visible path ahead, but you remain careful as you push forward.");
			dungeons.setDungeonButtonsRD(roomB24, null, roomB22, null);
		}
		public function roomB24():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_24;
			clearOutput();
			if (player.statusEffectv3(StatusEffects.RivereDungeonIB) == 0) {
				outputText("A loud howl of wind is heard nearby, drawing your attention to the source of the noise as a tornado spins toward you. The tornado is twice the size of the miniature vortexes you saw earlier. As it draws closer, it quickly shifts into a humanoid form.  ");
				outputText("As the harsh winds die out, the sylph takes on a masculine form.  Its eyes focus on you before it darts toward you. You brace yourself for combat.");
				if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				flags[kFLAGS.RIVER_DUNGEON_ELEMENTAL_MIXER] = 4;
				startCombat(new AirElemental(), true);
			}
			else if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) encountersRuletteBAir();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("A dense blanket of dark clouds covers the ceiling of the room, not unlike the storms you remember back home in Ignam. Thunder and lightning crash throughout the room at random, accompanied by forceful gusts of wind. If you're not careful, you could be thrown off your feet or struck at any moment. ");
			outputText("Small vortexes swirl within the room, spawning at random. They briefly clear a visible path ahead, but you remain careful as you push forward.");
			dungeons.setDungeonButtonsRD(null, roomB23, null, null);
		}
		public function roomB25():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_25;
			clearOutput();
			encountersRuletteBEarth();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("As you tread through the sandy, desert-like area, you're constantly buffeted by swirling sand. Dust devils whirl about, stirred by the strange wind emitting from the walls. You try to shield your eyes from the rough sand, but the howling sandstorm is deafening, to the point where you can hardly hear anything else. ");
			outputText("The eerie fog of the dungeon remains, tossed about by the raging fury of disturbed sand. Treading is nearly impossible, but you persevere, mindful of each step you take.");
			dungeons.setDungeonButtonsRD(null, roomB26, null, roomB03);
		}
		public function roomB26():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_26;
			clearOutput();
			encountersRuletteBEarth();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("As you tread through the sandy, desert-like area, you're constantly buffeted by swirling sand. Dust devils whirl about, stirred by the strange wind emitting from the walls. You try to shield your eyes from the rough sand, but the howling sandstorm is deafening, to the point where you can hardly hear anything else. ");
			outputText("The eerie fog of the dungeon remains, tossed about by the raging fury of disturbed sand. Treading is nearly impossible, but you persevere, mindful of each step you take.");
			dungeons.setDungeonButtonsRD(roomB25, null, null, roomB27);
		}
		public function roomB27():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_27;
			clearOutput();
			if (player.statusEffectv4(StatusEffects.RivereDungeonIB) == 0) {
				outputText("An avalanche of rocks rumbles the ground. You glance over and notice a series of stones rolling over each other in your direction. It's much larger than the usual elementals. As it approaches, the stones quickly take on the shape of a humanoid figure. ");
				outputText("The rocks roll over, taking on a feminine form. Its eyes focus on you before it raises a fist. You brace yourself—it looks like the fight is on!");
				if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				flags[kFLAGS.RIVER_DUNGEON_ELEMENTAL_MIXER] = 4;
				startCombat(new EarthElemental(), true);
			}
			else if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) encountersRuletteBEarth();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("As you tread through the sandy, desert-like area, you're constantly buffeted by swirling sand. Dust devils whirl about, stirred by the strange wind emitting from the walls. You try to shield your eyes from the rough sand, but the howling sandstorm is deafening, to the point where you can hardly hear anything else. ");
			outputText("The eerie fog of the dungeon remains, tossed about by the raging fury of disturbed sand. Treading is nearly impossible, but you persevere, mindful of each step you take.");
			dungeons.setDungeonButtonsRD(null, null, roomB26, null);
		}
		public function roomC01():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_01;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(null, roomC02, null, null);
			addButton(0, "Teleport C.", teleportCircleFloor3);
			addButton(6, "Up", roomB15);
		}
		public function roomC02():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_02;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(roomC01, null, roomC03, null);
		}
		public function roomC03():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_03;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(null, roomC08, roomC04, roomC02);
		}
		public function roomC04():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_04;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(roomC21, null, null, roomC03);
		}
		public function roomC05():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_05;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(null, roomC10, roomC06, null);
		}
		public function roomC06():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_06;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(null, null, roomC07, roomC05);
		}
		public function roomC07():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_07;
			clearOutput();
			encountersRuletteCDarkness();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Gloomy Underground Passage</b>\n");
			outputText("An aura of doom and gloom coats the tunnel, filling it with a dark atmosphere. Shadows flicker at the edges of your vision, as if they were living creatures encroaching just outside your field of view.");
			dungeons.setDungeonButtonsRD(null, roomC11, roomC08, roomC06);
		}
		public function roomC08():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_08;
			clearOutput();
			encountersRuletteCDarkness();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Gloomy Underground Passage</b>\n");
			outputText("An aura of doom and gloom coats the tunnel, filling it with a dark atmosphere. Shadows flicker at the edges of your vision, as if they were living creatures encroaching just outside your field of view.");
			dungeons.setDungeonButtonsRD(roomC03, roomC12, null, roomC07);
		}
		public function roomC09():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_09;
			clearOutput();
			encountersRuletteC();//one of three trigger locations
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(null, roomC15, null, null);
		}
		public function roomC10():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_10;
			clearOutput();
			encountersRuletteC();//one of three trigger locations
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(roomC05, null, null, null);
		}
		public function roomC11():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_11;
			clearOutput();
			encountersRuletteCDarkness();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Gloomy Underground Passage</b>\n");
			outputText("An aura of doom and gloom coats the tunnel, filling it with a dark atmosphere. Shadows flicker at the edges of your vision, as if they were living creatures encroaching just outside your field of view.");
			dungeons.setDungeonButtonsRD(roomC07, roomC17, null, null);
		}
		public function roomC12():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_12;
			clearOutput();
			encountersRuletteCDarkness();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Gloomy Underground Passage</b>\n");
			outputText("An aura of doom and gloom coats the tunnel, filling it with a dark atmosphere. Shadows flicker at the edges of your vision, as if they were living creatures encroaching just outside your field of view.");
			dungeons.setDungeonButtonsRD(roomC08, null, roomC13, null);
		}
		public function roomC13():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_13;
			clearOutput();
			encountersRuletteCDarkness();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Gloomy Underground Passage</b>\n");
			outputText("An aura of doom and gloom coats the tunnel, filling it with a dark atmosphere. Shadows flicker at the edges of your vision, as if they were living creatures encroaching just outside your field of view.");
			dungeons.setDungeonButtonsRD(null, roomC19, roomC14, roomC12);
		}
		public function roomC14():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_14;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(null, null, roomC15, roomC13);
		}
		public function roomC15():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_15;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(roomC09, roomC20, null, roomC14);
		}
		public function roomC16():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_16;
			clearOutput();
			encountersRuletteC();//one of three trigger locations
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(null, null, roomC17, null);
		}
		public function roomC17():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_17;
			clearOutput();
			encountersRuletteCDarkness();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Gloomy Underground Passage</b>\n");
			outputText("An aura of doom and gloom coats the tunnel, filling it with a dark atmosphere. Shadows flicker at the edges of your vision, as if they were living creatures encroaching just outside your field of view.");
			dungeons.setDungeonButtonsRD(roomC11, null, roomC18, roomC16);
		}
		public function roomC18():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_18;
			clearOutput();
			encountersRuletteCDarkness();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Gloomy Underground Passage</b>\n");
			outputText("An aura of doom and gloom coats the tunnel, filling it with a dark atmosphere. Shadows flicker at the edges of your vision, as if they were living creatures encroaching just outside your field of view.");
			dungeons.setDungeonButtonsRD(null, null, roomC19, roomC17);
		}
		public function roomC19():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_19;
			clearOutput();
			encountersRuletteCDarkness();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Gloomy Underground Passage</b>\n");
			outputText("An aura of doom and gloom coats the tunnel, filling it with a dark atmosphere. Shadows flicker at the edges of your vision, as if they were living creatures encroaching just outside your field of view.");
			dungeons.setDungeonButtonsRD(roomC13, null, null, roomC18);
		}
		public function roomC20():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_20;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(roomC15, null, null, null);
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 8) addButton(11, "Down", roomD07);
			else addButtonDisabled(11, "Down", "You still need to beat the guardian of this floor to descend into lower strata of the dungeon.");
		}
		public function roomC21():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_21;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Hall</b>\n");
			outputText("You stand in a massive hall decorated with lavishly ornate trinkets. The baubles glimmer in the light, many of them resembling ice, snowflakes, or bolts of lightning.\n\n");
			outputText("The walls of the manor have paintings depicting a battle between a man and his foes; the monsters range in size from humans to giants. It's difficult to distinguish the details of the paintings, as time has long since faded the colors. Holes in the canvas trail loose strands of material.");
			dungeons.setDungeonButtonsRD(roomC22, roomC04, null, null);
		}
		public function roomC22():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_22;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Hall</b>\n");
			outputText("You stand in a massive hall decorated with lavishly ornate trinkets. The baubles glimmer in the light, many of them resembling ice, snowflakes, or bolts of lightning.\n\n");
			outputText("The walls of the manor have paintings depicting a battle between a man and his foes; the monsters range in size from humans to giants. It's difficult to distinguish the details of the paintings, as time has long since faded the colors. Holes in the canvas trail loose strands of material.");
			dungeons.setDungeonButtonsRD(roomC23, roomC21, roomC25, null);
		}
		public function roomC23():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_23;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Hall</b>\n");
			outputText("You stand in a massive hall decorated with lavishly ornate trinkets. The baubles glimmer in the light, many of them resembling ice, snowflakes, or bolts of lightning.\n\n");
			outputText("The walls of the manor have paintings depicting a battle between a man and his foes; the monsters range in size from humans to giants. It's difficult to distinguish the details of the paintings, as time has long since faded the colors. Holes in the canvas trail loose strands of material.");
			dungeons.setDungeonButtonsRD(roomC24, roomC22, roomC26, null);
		}
		public function roomC24():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_24;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Hall</b>\n");
			outputText("You stand in a massive hall decorated with lavishly ornate trinkets. The baubles glimmer in the light, many of them resembling ice, snowflakes, or bolts of lightning.\n\n");
			outputText("The walls of the manor have paintings depicting a battle between a man and his foes; the monsters range in size from humans to giants. It's difficult to distinguish the details of the paintings, as time has long since faded the colors. Holes in the canvas trail loose strands of material.");
			dungeons.setDungeonButtonsRD(null, roomC23, roomC27, null);
		}
		public function roomC25():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_25;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Hall</b>\n");
			outputText("You stand in a massive hall decorated with lavishly ornate trinkets. The baubles glimmer in the light, many of them resembling ice, snowflakes, or bolts of lightning.\n\n");
			outputText("The walls of the manor have paintings depicting a battle between a man and his foes; the monsters range in size from humans to giants. It's difficult to distinguish the details of the paintings, as time has long since faded the colors. Holes in the canvas trail loose strands of material.");
			dungeons.setDungeonButtonsRD(roomC26, null, roomC28, roomC22);
		}
		public function roomC26():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_26;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Hall</b>\n");
			outputText("You stand in a massive hall decorated with lavishly ornate trinkets. The baubles glimmer in the light, many of them resembling ice, snowflakes, or bolts of lightning.\n\n");
			outputText("The walls of the manor have paintings depicting a battle between a man and his foes; the monsters range in size from humans to giants. It's difficult to distinguish the details of the paintings, as time has long since faded the colors. Holes in the canvas trail loose strands of material.");
			dungeons.setDungeonButtonsRD(roomC27, roomC25, roomC29, roomC23);
		}
		public function roomC27():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_27;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Hall</b>\n");
			outputText("You stand in a massive hall decorated with lavishly ornate trinkets. The baubles glimmer in the light, many of them resembling ice, snowflakes, or bolts of lightning.\n\n");
			outputText("The walls of the manor have paintings depicting a battle between a man and his foes; the monsters range in size from humans to giants. It's difficult to distinguish the details of the paintings, as time has long since faded the colors. Holes in the canvas trail loose strands of material.");
			dungeons.setDungeonButtonsRD(null, roomC26, roomC30, roomC24);
		}
		public function roomC28():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_28;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Hall</b>\n");
			outputText("You stand in a massive hall decorated with lavishly ornate trinkets. The baubles glimmer in the light, many of them resembling ice, snowflakes, or bolts of lightning.\n\n");
			outputText("The walls of the manor have paintings depicting a battle between a man and his foes; the monsters range in size from humans to giants. It's difficult to distinguish the details of the paintings, as time has long since faded the colors. Holes in the canvas trail loose strands of material.");
			dungeons.setDungeonButtonsRD(roomC29, null, roomC32, roomC25);
		}
		public function roomC29():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_29;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Hall</b>\n");
			outputText("You stand in a massive hall decorated with lavishly ornate trinkets. The baubles glimmer in the light, many of them resembling ice, snowflakes, or bolts of lightning.\n\n");
			outputText("The walls of the manor have paintings depicting a battle between a man and his foes; the monsters range in size from humans to giants. It's difficult to distinguish the details of the paintings, as time has long since faded the colors. Holes in the canvas trail loose strands of material.");
			dungeons.setDungeonButtonsRD(roomC30, roomC28, roomC33, roomC26);
		}
		public function roomC30():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_30;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Hall</b>\n");
			outputText("You stand in a massive hall decorated with lavishly ornate trinkets. The baubles glimmer in the light, many of them resembling ice, snowflakes, or bolts of lightning.\n\n");
			outputText("The walls of the manor have paintings depicting a battle between a man and his foes; the monsters range in size from humans to giants. It's difficult to distinguish the details of the paintings, as time has long since faded the colors. Holes in the canvas trail loose strands of material.");
			dungeons.setDungeonButtonsRD(null, roomC29, roomC34, roomC27);
		}
		public function roomC31():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_31;//boss room
			clearOutput();
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] == 8) {
				outputText("Cautiously, you enter the room only to notice several rows of ice pillars on either side of a gold-plated throne with elaborate lightning and snowflake inlays. As you focus, you realize that on the throne sits a... Raiju?\n\n");
				outputText("Icy blue eyes glower at you, his penetrating gaze filled with nothing but scorn. A charcoal-like crown rests atop his head, accentuating his chiseled jawline. His toned frame is cloaked in an ornate cape and glittering spaulders linked together by a chain.\n\n");
				outputText("His voice booms, \"<i>A new subject? You look... inept.</i>\" He slowly rises from his throne, grabbing a longsword resting at his side as he takes a few long strides toward you. \"<i>Still... your soul remains clean from my touch. How about I leave a mark on your essence that you'll never forget? Then hopefully, you'll remember me, the one King Vegot.</i>\"\n\n");
				outputText("He drags the tip of the blade along the ground with each step. You notice an amulet wrapped around his neck, glimmering with a frosted crust and pulsating with faint hums of electricity within.\n\n");
				outputText("\"<i>You're in my domain now.</i>\" With a single utterance, the entire room begins to freeze. A harsh wind picks up as snow swirls around the room. You brace yourself against the blizzard; <b>the fight is on!</b>\n\n");
				if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				SceneLib.glacialRift.GlacialRiftConditions();
				startCombat(new Vegot(), true);
			}
			else if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Frostlight Hall</b>\n");
			outputText("You stand in the large hall, gazing upon several rows of ice pillars on either side of a gold-plated throne with elaborate lightning and snowflake inlays.\n\n");
			outputText("The throne of ice stands empty, its previous owner having been taken away violently.");
			dungeons.setDungeonButtonsRD(roomC32, null, null, null);
		}
		public function roomC32():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_32;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Hall</b>\n");
			outputText("You stand in a massive hall decorated with lavishly ornate trinkets. The baubles glimmer in the light, many of them resembling ice, snowflakes, or bolts of lightning.\n\n");
			outputText("The walls of the manor have paintings depicting a battle between a man and his foes; the monsters range in size from humans to giants. It's difficult to distinguish the details of the paintings, as time has long since faded the colors. Holes in the canvas trail loose strands of material.");
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 7) dungeons.setDungeonButtonsRD(roomC33, roomC31, null, roomC28);
			else {
				dungeons.setDungeonButtonsRD(roomC33, null, null, roomC28);
				addButtonDisabled(11, "South", "There are massive doors with a simple keyhole in the middle of it. Maybe you should look for a key? It should still be somewhere on this floor, right?");
				if (player.hasKeyItem("Key Of Darkness") >= 0) addButton(0, "Insert Key", insertTheKey).hint("Now you have the key. Do you open the double door?");
				else addButtonDisabled(0, "Insert Key", "Would you kindly find the key first?");
			}
		}
		public function roomC33():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_33;
			clearOutput();
			encountersRuletteC();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Hall</b>\n");
			outputText("You stand in a massive hall decorated with lavishly ornate trinkets. The baubles glimmer in the light, many of them resembling ice, snowflakes, or bolts of lightning.\n\n");
			outputText("The walls of the manor display paintings depicting a battle between a man and his foes; the monsters range in size from humans to giants. It's difficult to distinguish the original details of the paintings, as they have long been worn by time and gently torn from the walls.");
			dungeons.setDungeonButtonsRD(roomC34, roomC32, null, roomC29);
		}
		public function roomC34():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_34;
			clearOutput();
			encountersRuletteC();//some unknown for now trigger locations
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Hall</b>\n");
			outputText("You stand in a massive hall decorated with lavishly ornate trinkets. The baubles glimmer in the light, many of them resembling ice, snowflakes, or bolts of lightning.\n\n");
			outputText("The walls of the manor display paintings depicting a battle between a man and his foes; the monsters range in size from humans to giants. It's difficult to distinguish the original details of the paintings, as they have long been worn by time and gently torn from the walls.");
			dungeons.setDungeonButtonsRD(null, roomC33, null, roomC30);
		}
		public function roomD01():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_01;//boss room
			clearOutput();
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] == 10) {
				outputText("The heartbeat you’ve been hearing throughout the dungeon is even louder now, echoing through the passage. As you enter, the sound suddenly changes, like…it’s reversed. The purple veins on the ceiling are flowing backwards.\n\n");
				outputText("Something about this place is wrong, but you’ve come too far to back down now. You enter the room, raising your [weapon].\n\n");
				outputText("Two portals are the first thing you notice, spiralling purple, hovering over two cylindrical, steel podiums. In unison, two beings walk through the portals, looking calmly down at you, as if they knew you’d be there.\n\n");
				outputText("The beings look like an odd cross between Kitsune and Oni, with 5 fox-tails swishing behind each. They both hold tetsubos, looking down at you with an odd familiarity. Purple mist seems to emanate from their bodies, which for some reason, doesn’t obscure them from your gaze.\n\n");
				outputText("\"<i>You’re late.</i>\" You ready your [weapon], since everything else in this place seems to fight, but the smaller Oni looks at the other in confusion.\n\n");
				outputText("\"<i>No. They’re early.</i>\" The larger one smacks his head, looking down at you with annoyance. In unison, they step down from their podiums, their odd weapons suddenly blazing into violet fire.\n\n");
				outputText("\"<i>It matters not. This was fated to occur.</i>\" The larger of the two runs towards you, the smaller dashing to one side, ready to flank you. It’s a fight!\n\n");
				if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				startCombat(new TwinBosses(), true);
			}
			else if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Room</b>\n");
			outputText("In this room, the stone appears to have been worn away, revealing more of the pulsing purple structures beneath. They visibly pulsate now, the light ebbing and flowing as they move. You feel your [skin] crawling with each pulse, an involuntary shiver running up your spine. At the end of the room, a circular structure seems to have grown into the wall from the pulsing purple...stuff. The circle itself writhes with each pulse, sending out light with a squishing, wet sound, not unlike a heartbeat.\n\nWhatever this place is...you seem to have found the literal heart of it.");
			dungeons.setDungeonButtonsRD(null, roomD05, null, null);
		}
		public function roomD02():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_02;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Several jagged rocks litter the path, showing visible signs of senescence. How long has it been since anyone ventured down here? Or perhaps nobody bothers to care for this place. The rumbling and clacking of rocks continues as you cautiously make your way through the sharp turns, the dirt walls hiding danger behind every corner.\n\nStringy lights are visible within the floor and walls, emitting a purple glow that pulsates in a steady rhythm, like a beating heart.");
			dungeons.setDungeonButtonsRD(null, roomD06, roomD03, null);
		}
		public function roomD03():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_03;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The corridor is made of smooth, natural-looking stone, almost as if the walls had been carved by water, with passages twisting and turning.\n\nThe place feels like it should be pitch-dark, but there's just enough light to see—an eerie purple glow emanating from thin streaks placed seemingly at random on the walls, floor, and ceiling. As you move across them, the purple lines have slightly more give than the stone. Treading on that odd material makes your [skin] crawl.");
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 11) dungeons.setDungeonButtonsRD(null, null, roomD04, roomD02);
			else {
				dungeons.setDungeonButtonsRD(null, null, null, roomD02);
				if (player.hasKeyItem("Black Crystal") >= 0) addButton(10, "West", useBlackCrystalRe).hint("Would you like to use the Black Crystal here?");
				else addButtonDisabled(10, "West", "There is massive rubble here that, despite previous visitors' attempts, seems impossible to clear. It looks as though the entire ceiling caved in, blocking the passage to the room beyond. So how could you go about checking what’s on the other end of the passage? Maybe somewhere on this floor, you can find a solution. You also feel the lingering aura of a floor boss here, suggesting that, even with the right solution, the boss itself might interfere with any attempts to clear this rubble...");
			}
		}
		public function roomD04():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_04;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Many fine pebbles coat your path, crunching softly beneath your feet. The dilapidated walls shed more pebbles with each of your movements, causing faint echoes to ring all around you.\n\nVeins of purple light mark the ground beneath you, pulsing with a faint glow, almost as if they were alive—beating like a living heart.");
			dungeons.setDungeonButtonsRD(null, null, null, roomD03);
			addButton(10, "Down", roomE13);
		}
		public function roomD05():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_05;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The underground passage is cramped and claustrophobic, with countless craggy pebbles and sharp rocks lining the floor, clacking as you move. The dirt walls seem to close in as you maneuver. Sharp, glowing streaks of purple pulsate along your path, fading in and out of sight. The rhythmic lights appear to mimic the beating of a heart...");
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 9) dungeons.setDungeonButtonsRD(roomD01, roomD08, null, null);
			else {
				dungeons.setDungeonButtonsRD(null, roomD08, null, null);
				if (player.hasKeyItem("Black Crystal") >= 0) addButton(6, "North", useBlackCrystal).hint("Would you like to use the Black Crystal here?");
				else addButtonDisabled(6, "North", "There is massive rubble here that, despite previous visitors' attempts, seems impossible to clear. It looks as though the entire ceiling caved in, blocking the passage to the room beyond. How could you go about checking what’s on the other end of the passage? Maybe somewhere on this floor, you can find a solution?");
			}
		}
		public function roomD06():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_06;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The corridor is made of smooth, natural-looking stone, almost as if the walls had been carved by water, with passages twisting and turning.\n\nThe place feels like it should be pitch-dark, but there's just enough light to see—an eerie purple glow emanating from thin streaks placed seemingly at random on the walls, floor, and ceiling. As you move across them, the purple lines have slightly more give than the stone. Treading on that odd material makes your [skin] crawl.");
			dungeons.setDungeonButtonsRD(roomD02, roomD11, null, null);
		}
		public function roomD07():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_07;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("As you enter the corridor, you hear a wet, unnatural crashing sound behind you, like flesh slapping against stone. You whip around, only to see a stone wall, shot through with veins of purple, where the entrance once was. Judging from the distance, the stone is at least seven feet thick. Only one way forward now.");
			dungeons.setDungeonButtonsRD(null, null, roomD08, null);
			addButton(0, "Teleport C.", teleportCircleFloor4);
			addButton(12, "Up", roomC20);
		}
		public function roomD08():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_08;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Many fine pebbles coat your path, crunching softly beneath your feet. The dilapidated walls shed more pebbles with each of your movements, causing faint echoes to ring all around you.\n\nVeins of purple light mark the ground beneath you, pulsing with a faint glow, almost as if they were alive—beating like a living heart.");
			dungeons.setDungeonButtonsRD(roomD05, null, roomD09, roomD07);
		}
		public function roomD09():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_09;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Room</b>\n");
			outputText("The corridor opens into a smooth, cavelike room. The purple lines you saw before now protrude from the ceiling, casting more light across the space... The light flickers twice, darkness pulsing around the room before returning to where you first saw it. Is it just your imagination, or are those purple lines... moving?");
			dungeons.setDungeonButtonsRD(null, roomD13, roomD10, roomD08);
		}
		public function roomD10():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_10;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The underground passage is cramped and claustrophobic, with countless craggy pebbles and sharp rocks lining the floor, clacking as you move. The dirt walls seem to close in as you maneuver. Sharp, glowing streaks of purple pulsate along your path, fading in and out of sight. The rhythmic lights appear to mimic the beating of a heart...");
			dungeons.setDungeonButtonsRD(null, null, roomD11, roomD09);
		}
		public function roomD11():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_11;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Room</b>\n");
			outputText("The corridor opens into a smooth, cavelike room. The purple lines you saw before now protrude from the ceiling, casting more light across the space... The light flickers twice, darkness pulsing around the room before returning to where you first saw it. Is it just your imagination, or are those purple lines... moving?");
			dungeons.setDungeonButtonsRD(roomD06, roomD14, null, roomD10);
		}
		public function roomD12():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_12;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("In this room, the stone appears to have been worn away, revealing more of the pulsing purple structures beneath. They visibly pulsate now, the light ebbing and flowing with each movement. You feel your [skin] crawling with each pulse, an involuntary shiver running up your spine. At the end of the room, a circular structure seems to have grown into the wall from the pulsing purple...stuff. The circle itself writhes with each pulse, emitting a squishing, wet sound, not unlike a heartbeat.");
			dungeons.setDungeonButtonsRD(null, roomD16, null, null);
			if (anvilMaterialsCheck()) addButton(0, "Anvil", anvilUncrafting).hint("Now you have needed materials. Do you uncraft them?");
			else addButtonDisabled(0, "Anvil", "You'll need to find the materials before proceeding!");
			addButton(1, "Materials List", anvilMaterialsList).hint("Displays the list of required materials.");
		}
		public function roomD13():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_13;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The underground passage is cramped and claustrophobic, with countless craggy pebbles and sharp rocks lining the floor, clacking as you move. The dirt walls seem to close in as you maneuver. Sharp, glowing streaks of purple pulsate along your path, fading in and out of sight. The rhythmic lights appear to mimic the beating of a heart...");
			dungeons.setDungeonButtonsRD(roomD09, roomD19, null, null);
		}
		public function roomD14():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_14;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Several jagged rocks litter the path, showing visible signs of senescence. How long has it been since anyone ventured down here? Or perhaps nobody bothers to care for this place. The rumbling and clacking of rocks continues as you cautiously make your way through the sharp turns, the dirt walls hiding danger behind every corner.\n\nStringy lights are visible within the floor and walls, emitting a purple glow that pulsates in a steady rhythm, like a beating heart.");
			dungeons.setDungeonButtonsRD(roomD11, null, roomD15, null);
		}
		public function roomD15():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_15;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Room</b>\n");
			outputText("The corridor opens into a smooth, cavelike room. The purple lines you saw before now protrude from the ceiling, casting more light across the space... The light flickers twice, darkness pulsing around the room before returning to where you first saw it. Is it just your imagination, or are those purple lines... moving?");
			dungeons.setDungeonButtonsRD(null, roomD21, roomD16, roomD14);
		}
		public function roomD16():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_16;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Several jagged rocks litter the path, showing visible signs of senescence. How long has it been since anyone ventured down here? Or perhaps nobody bothers to care for this place. The rumbling and clacking of rocks continues as you cautiously make your way through the sharp turns, the dirt walls hiding danger behind every corner.\n\nStringy lights are visible within the floor and walls, emitting a purple glow that pulsates in a steady rhythm, like a beating heart.");
			dungeons.setDungeonButtonsRD(roomD12, null, null, roomD15);
		}
		public function roomD17():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_17;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The corridor is made of smooth, natural-looking stone, almost as if the walls had been carved by water, with passages twisting and turning.\n\nThe place feels like it should be pitch-dark, but there's just enough light to see—an eerie purple glow emanating from thin streaks placed seemingly at random on the walls, floor, and ceiling. As you move across them, the purple lines have slightly more give than the stone. Treading on that odd material makes your [skin] crawl.");
			dungeons.setDungeonButtonsRD(null, null, roomD18, null);
		}
		public function roomD18():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_18;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Several jagged rocks litter the path, showing visible signs of senescence. How long has it been since anyone ventured down here? Or perhaps nobody bothers to care for this place. The rumbling and clacking of rocks continues as you cautiously make your way through the sharp turns, the dirt walls hiding danger behind every corner.\n\nStringy lights are visible within the floor and walls, emitting a purple glow that pulsates in a steady rhythm, like a beating heart.");
			dungeons.setDungeonButtonsRD(null, roomD22, roomD19, roomD17);
		}
		public function roomD19():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_19;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Room</b>\n");
			outputText("The corridor opens into a smooth, cavelike room. The purple lines you saw before now protrude from the ceiling, casting more light across the space... The light flickers twice, darkness pulsing around the room before returning to where you first saw it. Is it just your imagination, or are those purple lines... moving?");
			dungeons.setDungeonButtonsRD(roomD13, null, roomD20, roomD18);
		}
		public function roomD20():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_20;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Several jagged rocks litter the path, showing visible signs of senescence. How long has it been since anyone ventured down here? Or perhaps nobody bothers to care for this place. The rumbling and clacking of rocks continues as you cautiously make your way through the sharp turns, the dirt walls hiding danger behind every corner.\n\nStringy lights are visible within the floor and walls, emitting a purple glow that pulsates in a steady rhythm, like a beating heart.");
			dungeons.setDungeonButtonsRD(null, roomD23, null, roomD19);
		}
		public function roomD21():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_21;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Many fine pebbles coat your path, crunching softly beneath your feet. The dilapidated walls shed more pebbles with each of your movements, causing faint echoes to ring all around you.\n\nVeins of purple light mark the ground beneath you, pulsing with a faint glow, almost as if they were alive—beating like a living heart.");
			dungeons.setDungeonButtonsRD(roomD15, roomD25, null, null);
		}
		public function roomD22():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_22;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The corridor is made of smooth, natural-looking stone, almost as if the walls had been carved by water, with passages twisting and turning.\n\nThe place feels like it should be pitch-dark, but there's just enough light to see—an eerie purple glow emanating from thin streaks placed seemingly at random on the walls, floor, and ceiling. As you move across them, the purple lines have slightly more give than the stone. Treading on that odd material makes your [skin] crawl.");
			dungeons.setDungeonButtonsRD(roomD18, null, null, null);
		}
		public function roomD23():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_23;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Many fine pebbles coat your path, crunching softly beneath your feet. The dilapidated walls shed more pebbles with each of your movements, causing faint echoes to ring all around you.\n\nVeins of purple light mark the ground beneath you, pulsing with a faint glow, almost as if they were alive—beating like a living heart.");
			dungeons.setDungeonButtonsRD(roomD20, null, roomD24, null);
		}
		public function roomD24():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_24;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The underground passage is cramped and claustrophobic, with countless craggy pebbles and sharp rocks lining the floor, clacking as you move. The dirt walls seem to close in as you maneuver. Sharp, glowing streaks of purple pulsate along your path, fading in and out of sight. The rhythmic lights appear to mimic the beating of a heart...");
			dungeons.setDungeonButtonsRD(null, null, roomD25, roomD23);
		}
		public function roomD25():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_25;
			clearOutput();
			encountersRuletteD();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Several jagged rocks litter the path, showing visible signs of senescence. How long has it been since anyone ventured down here? Or perhaps nobody bothers to care for this place. The rumbling and clacking of rocks continues as you cautiously make your way through the sharp turns, the dirt walls hiding danger behind every corner.\n\nStringy lights are visible within the floor and walls, emitting a purple glow that pulsates in a steady rhythm, like a beating heart.");
			dungeons.setDungeonButtonsRD(roomD21, null, null, roomD24);
		}
		public function roomE01():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_01;
			clearOutput();
			encountersRuletteE1();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The space around this floor is decorated with an array of floral herbs that bloom in a wild variety of colors. Each flower shares the same large, bulbous stamen, yet the petals of each one have a unique shape and color.\n\n");
			outputText("The ground squelches softly beneath you as you move. Bits of pollen float in the air, giving the place a slightly sticky feel.\n\n");
			outputText("The sweet aroma is impossible to ignore, being very reminiscent of honey.\n\n");
			dungeons.setDungeonButtonsRD(null, null, null, roomE02);
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 12) addButton(10, "Down", roomF01);
			else addButtonDisabled(10, "Down", "The staircase is blocked by an impenetrable wall of thorns. Maybe you should check the floor boss first to see if something can be done about this wall?");
		}
		public function roomE02():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_02;
			clearOutput();
			encountersRuletteE1();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The sweet smell is stronger over here. Honeycombs cluster along the walls, surrounded by even more blooming flowers. There's a faint buzzing nearby—whatever is pollinating these plants may be getting closer.\n\n");
			outputText("The wall is coated in honey, perhaps it'd be unwise to touch it.\n\n");
			dungeons.setDungeonButtonsRD(null, null, roomE01, roomE03);
		}
		public function roomE03():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_03;
			clearOutput();
			encountersRuletteE1();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Rays of light shine from an unseen source between the cracks. The blooming flowers turn toward the light, opening their petals as if to welcome it in and begin synthesizing.\n\n");
			outputText("The flowers move almost as if they were sentient beings, quickly folding as the light passes away, only to open up again as more light draws in.\n\n");
			dungeons.setDungeonButtonsRD(null, roomE07, roomE02, null);
		}
		public function roomE04():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_04;
			clearOutput();
			encountersRuletteE1();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Rays of light shine from an unseen source between the cracks. The blooming flowers turn toward the light, opening their petals as if to welcome it in and begin synthesizing.\n\n");
			outputText("The flowers move almost as if they were sentient beings, quickly folding as the light passes away, only to open up again as more light draws in.\n\n");
			dungeons.setDungeonButtonsRD(null, roomE09, null, roomE05);
		}
		public function roomE05():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_05;
			clearOutput();
			encountersRuletteE1();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The sweet smell is stronger over here. Honeycombs cluster along the walls, surrounded by even more blooming flowers. There's a faint buzzing nearby—whatever is pollinating these plants may be getting closer.\n\n");
			outputText("The wall is coated in honey, perhaps it'd be unwise to touch it.\n\n");
			dungeons.setDungeonButtonsRD(null, null, roomE04, roomE06);
		}
		public function roomE06():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_06;
			clearOutput();
			encountersRuletteE1();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The space around this floor is decorated with an array of floral herbs that bloom in a wild variety of colors. Each flower shares the same large, bulbous stamen, yet the petals of each one have a unique shape and color.\n\n");
			outputText("The ground squelches softly beneath you as you move. Bits of pollen float in the air, giving the place a slightly sticky feel.\n\n");
			outputText("The sweet aroma is impossible to ignore, being very reminiscent of honey.\n\n");
			dungeons.setDungeonButtonsRD(null, null, roomE05, null);
		}
		public function roomE07():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_07;
			clearOutput();
			encountersRuletteE1();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Rays of light shine from an unseen source between the cracks. The blooming flowers turn toward the light, opening their petals as if to welcome it in and begin synthesizing.\n\n");
			outputText("The flowers move almost as if they were sentient beings, quickly folding as the light passes away, only to open up again as more light draws in.\n\n");
			dungeons.setDungeonButtonsRD(roomE03, roomE11, null, roomE08);
		}
		public function roomE08():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_08;
			clearOutput();
			encountersRuletteE1();//1st slab for boss summon
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The space around this floor is decorated with an array of floral herbs that bloom in a wild variety of colors. Each flower shares the same large, bulbous stamen, yet the petals of each one have a unique shape and color.\n\n");
			outputText("The ground squelches softly beneath you as you move. Bits of pollen float in the air, giving the place a slightly sticky feel.\n\n");
			outputText("The sweet aroma is impossible to ignore, being very reminiscent of honey.\n\n");
			dungeons.setDungeonButtonsRD(null, null, roomE07, roomE09);
		}
		public function roomE09():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_09;
			clearOutput();
			encountersRuletteE1();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The sweet smell is stronger over here. Honeycombs cluster along the walls, surrounded by even more blooming flowers. There's a faint buzzing nearby—whatever is pollinating these plants may be getting closer.\n\n");
			outputText("The wall is coated in honey, perhaps it'd be unwise to touch it.\n\n");
			dungeons.setDungeonButtonsRD(roomE04, roomE12, roomE08, null);
		}
		public function roomE10():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_10;
			clearOutput();
			encountersRuletteE3();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The flowers around your feet are completely still. Dewdrops along the petals quickly crystallize into small flakes of ice that slowly flake away, dropping from the flowers like snowfall. The honey along the walls is solid and dense—still liquid, but as motionless as the flowers.\n\n");
			outputText("The chilly air is pervasive, almost enough to freeze any moisture in the air. It’s bearable, but not the most welcome feeling.\n\n");
			dungeons.setDungeonButtonsRD(null, roomE14, null, null);
		}
		public function roomE11():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_11;
			clearOutput();
			if (rand(2) == 0) encountersRuletteE1();
			else encountersRuletteE3();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The flowers around your feet are completely still. Dewdrops along the petals quickly crystallize into small flakes of ice that slowly flake away, dropping from the flowers like snowfall. The honey along the walls is solid and dense—still liquid, but as motionless as the flowers.\n\n");
			outputText("The chilly air is pervasive, almost enough to freeze any moisture in the air. It’s bearable, but not the most welcome feeling.\n\n");
			dungeons.setDungeonButtonsRD(roomE07, roomE16, null, null);
		}
		public function roomE12():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_12;
			clearOutput();
			if (rand(2) == 0) encountersRuletteE1();
			else encountersRuletteE2();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The flowers around your feet are wilting slightly, petals falling off in a slow cascade as the stems sway gently, as if the flora were breathing heavily. The honey around you runs quickly, as if melting off the wall.\n\n");
			outputText("The unwelcoming heat is almost enough to cause blisters. It’s bearable but noticeably uncomfortable with the shift in temperature.\n\n");
			dungeons.setDungeonButtonsRD(roomE09, roomE17, null, null);
		}
		public function roomE13():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_13;
			clearOutput();
			encountersRuletteE2();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The flowers around your feet are wilting slightly, petals falling off in a slow cascade as the stems sway gently, as if the flora were breathing heavily. The honey around you runs quickly, as if melting off the wall.\n\n");
			outputText("The unwelcoming heat is almost enough to cause blisters. It’s bearable but noticeably uncomfortable with the shift in temperature.\n\n");
			dungeons.setDungeonButtonsRD(null, roomE19, null, null);
			addButton(0, "Teleport C.", teleportCircleFloor5);
			addButton(12, "Up", roomD04);
		}
		public function roomE14():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_14;
			clearOutput();
			encountersRuletteE3();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The ceiling in this room is cracked, with occasional droplets of moisture falling from the floor above. The droplets freeze upon hitting the ground, adding to the formation of icicles. Each time a droplet lands, the icy spike grows, ever so slightly. A few of these icy spikes have reached the ceiling, with water pressure slowly building within.\n\n");
			outputText("A few hives have survived in this room, clustered around the scant warmth provided by the cracks. Two trees, covered in small white flowers, stand near the center of the room, offering the hives their only source of nectar.\n\n");
			dungeons.setDungeonButtonsRD(roomE10, roomE20, null, roomE15);
		}
		public function roomE15():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_15;
			clearOutput();
			encountersRuletteE3();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Your breath freezes over as you enter, sending a visible puff of frozen air into the room with each inhale. A row of saplings, covered in frost, lines each side of the room. You hear a faint, uneven buzzing from a few of the trees. With a bit of effort, you can tell that the hives have been built among the roots. A small amount of honey, frozen solid, drips from a few points on the ceiling...but it’s clear those hives have long been dead.\n\n");
			dungeons.setDungeonButtonsRD(null, null, roomE14, roomE16);
		}
		public function roomE16():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_16;
			clearOutput();
			encountersRuletteE3();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The ceiling in this room is cracked, with occasional droplets of moisture falling from the floor above. The droplets freeze upon hitting the ground, adding to the formation of icicles. Each time a droplet lands, the icy spike grows, ever so slightly. A few of these icy spikes have reached the ceiling, with water pressure slowly building within.\n\n");
			outputText("A few hives have survived in this room, clustered around the scant warmth provided by the cracks. Two trees, covered in small white flowers, stand near the center of the room, offering the hives their only source of nectar.\n\n");
			dungeons.setDungeonButtonsRD(roomE11, roomE21, roomE15, null);
		}
		public function roomE17():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_17;
			clearOutput();
			encountersRuletteE2();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("This room is...odd. The floor is made of an almost alien, sticky stone with a thin layer of waxy crust that peels away when you step on it. Honey flows from the walls, collecting on the floor. As you step further into the room, a sudden vibration courses beneath your feet, and the floor erupts in the center of the room, sending shards of the strange stone flying. A sickly sweet scent fills the air as honey flows across the floor, dousing the flame.\n\n");
			dungeons.setDungeonButtonsRD(roomE12, roomE23, null, roomE18);
		}
		public function roomE18():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_18;
			clearOutput();
			encountersRuletteE2();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("In this room, a single charred tree stands, its blackened branches spreading from the center to the four corners of the room. Honey flows like water from the combs on the walls, down the branches, and to the trunk itself. Where the honey flows, the tree appears less damaged, and flowers bloom on the branches.\n\n");
			dungeons.setDungeonButtonsRD(null, null, roomE17, roomE19);
		}
		public function roomE19():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_19;
			clearOutput();
			encountersRuletteE2();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("This room is...odd. The floor is made of an almost alien, sticky stone with a thin layer of waxy crust that peels away when you step on it. Honey flows from the walls, collecting on the floor. As you step further into the room, a sudden vibration courses beneath your feet, and the floor erupts in the center of the room, sending shards of the strange stone flying. A sickly sweet scent fills the air as honey flows across the floor, dousing the flame.\n\n");
			dungeons.setDungeonButtonsRD(roomE13, roomE24, roomE18, null);
		}
		public function roomE20():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_20;
			clearOutput();
			encountersRuletteE3();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The flowers around your feet are completely still. Dewdrops along the petals quickly crystallize into small flakes of ice that slowly flake away, dropping from the flowers like snowfall. The honey along the walls is solid and dense—still liquid, but as motionless as the flowers.\n\n");
			outputText("The chilly air is pervasive, almost enough to freeze any moisture in the air. It’s bearable, but not the most welcome feeling.\n\n");
			dungeons.setDungeonButtonsRD(roomE14, roomE25, null, null);
		}
		public function roomE21():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_21;
			clearOutput();
			encountersRuletteE3();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The flowers around your feet are completely still. Dewdrops along the petals quickly crystallize into small flakes of ice that slowly flake away, dropping from the flowers like snowfall. The honey along the walls is solid and dense—still liquid, but as motionless as the flowers.\n\n");
			outputText("The chilly air is pervasive, almost enough to freeze any moisture in the air. It’s bearable, but not the most welcome feeling.\n\n");
			dungeons.setDungeonButtonsRD(roomE16, null, null, roomE22);
		}
		public function roomE22():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_22;
			clearOutput();
			encountersRuletteE2and3();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The walls flicker from a soft, glowing orange to a pale lavender as you step forward. It’s as if the air has completely changed, split between this hall. You feel as though you could be sweating and shivering at the same time.\n\n");
			outputText("The flowers on the warm side are wilting and moving with slow, deliberate motions, while the flowers on the cooler side remain motionless as flakes of ice dance around their leaves.\n\n");
			outputText("It's a strange feeling with how quickly the temperature shifts in this place.\n\n");
			dungeons.setDungeonButtonsRD(null, roomE26, roomE21, roomE23);
		}
		public function roomE23():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_23;
			clearOutput();
			encountersRuletteE2();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The flowers around your feet are wilting slightly, petals falling off in a slow cascade as the stems sway gently, as if the flora were breathing heavily. The honey around you runs quickly, as if melting off the wall.\n\n");
			outputText("The unwelcoming heat is almost enough to cause blisters. It’s bearable but noticeably uncomfortable with the shift in temperature.\n\n");
			dungeons.setDungeonButtonsRD(roomE17, null, roomE22, null);
		}
		public function roomE24():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_24;
			clearOutput();
			encountersRuletteE2();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The flowers around your feet are wilting slightly, petals falling off in a slow cascade as the stems sway gently, as if the flora were breathing heavily. The honey around you runs quickly, as if melting off the wall.\n\n");
			outputText("The unwelcoming heat is almost enough to cause blisters. It’s bearable but noticeably uncomfortable with the shift in temperature.\n\n");
			dungeons.setDungeonButtonsRD(roomE19, roomE27, null, null);
		}
		public function roomE25():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_25;
			clearOutput();
			encountersRuletteE3();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The ceiling in this room is cracked, with occasional droplets of moisture falling from the floor above. The droplets freeze upon hitting the ground, adding to the formation of icicles. Each time a droplet lands, the icy spike grows, ever so slightly. A few of these icy spikes have reached the ceiling, with water pressure slowly building within.\n\n");
			outputText("A few hives have survived in this room, clustered around the scant warmth provided by the cracks. Two trees, covered in small white flowers, stand near the center of the room, offering the hives their only source of nectar.\n\n");
			dungeons.setDungeonButtonsRD(roomE20, roomE28, null, null);
		}
		public function roomE26():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_26;
			clearOutput();
			encountersRuletteE2and3();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The walls flicker from a soft, glowing orange to a pale lavender as you step forward. It’s as if the air has completely changed, split between this hall. You feel as though you could be sweating and shivering at the same time.\n\n");
			outputText("The flowers on the warm side are wilting and moving with slow, deliberate motions, while the flowers on the cooler side remain motionless as flakes of ice dance around their leaves.\n\n");
			outputText("It's a strange feeling with how quickly the temperature shifts in this place.\n\n");
			dungeons.setDungeonButtonsRD(roomE22, roomE30, null, null);
		}
		public function roomE27():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_27;
			clearOutput();
			encountersRuletteE2();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Your breath freezes over as you enter, sending a visible puff of frozen air into the room with each inhale. A row of saplings, covered in frost, lines each side of the room. You hear a faint, uneven buzzing from a few of the trees. With a bit of effort, you can tell that the hives have been built among the roots. A small amount of honey, frozen solid, drips from a few points on the ceiling...but it’s clear those hives have long been dead.\n\n");
			dungeons.setDungeonButtonsRD(roomE24, roomE32, null, null);
		}
		public function roomE28():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_28;
			clearOutput();
			encountersRuletteE3();//3rd slab for boss summon
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The ceiling in this room is cracked, with occasional droplets of moisture falling from the floor above. The droplets freeze upon hitting the ground, adding to the formation of icicles. Each time a droplet lands, the icy spike grows, ever so slightly. A few of these icy spikes have reached the ceiling, with water pressure slowly building within.\n\n");
			outputText("A few hives have survived in this room, clustered around the scant warmth provided by the cracks. Two trees, covered in small white flowers, stand near the center of the room, offering the hives their only source of nectar.\n\n");
			dungeons.setDungeonButtonsRD(roomE25, null, null, roomE29);
		}
		public function roomE29():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_29;
			clearOutput();
			encountersRuletteE3();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Your breath freezes over as you enter, sending a visible puff of frozen air into the room with each inhale. A row of saplings, covered in frost, lines each side of the room. You hear a faint, uneven buzzing from a few of the trees. With a bit of effort, you can tell that the hives have been built among the roots. A small amount of honey, frozen solid, drips from a few points on the ceiling...but it’s clear those hives have long been dead.\n\n");
			dungeons.setDungeonButtonsRD(null, null, roomE28, null);
		}
		public function roomE30():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_30;
			clearOutput();
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] == 12) {
				outputText("As you enter the central chamber of the fifth floor, a flat, almost mechanical buzzing sounds from behind you. You turn, only to see a swarm of locusts, each nearly the size of your fist, flying past you into the room. Those that hit you…vanish into light purple mist. Despite feeling no impact, you stagger, your chest tightening. You feel yourself drawn into the center, almost forced in by another wave of those odd mist-locusts.\n\n");
				outputText("The room is large, with jagged stone stairs leading up from all sides to a raised dais in the center. As you shake yourself, the mist pooling behind you in a malevolent purple cloud, you notice insects of all shapes and forms crawling from small holes in the walls: termites, spiders, flies, beetles… You can’t keep track of them all as they form a single, writhing mass and inch closer to your feet.\n\n");
				outputText("Filled with sudden repulsion, you shakily climb the stairs. Roots smash through the stone as you ascend, trying to bind your [legs] to the ground. Dodging the onslaught of plants, you make your way up the rapidly splintering stairs…\n\n");
				outputText("A floating gold idol hovers above the raised dais—an otherworldly shape rendered in natural-looking gold. Rings resembling wood, covered in what look like insect eyes, orbit around it. A ringing fills your ears, rising to an excruciating whine. Your breathing slows, your [chest] heaving as roots rise to form a cage around you.\n\n");
				outputText("Insects crawl between the root-bars, and a cold mist stifles your vision. The golden glow of the idol shines, but it feels like tiny legs crawling across your [skin]. The wheels begin to turn, and from behind it, small wings—similar to those of the locusts—unfurl.\n\n");
				outputText("You instinctively curl in as the whispering, hissing legs and wings draw closer. The roots underfoot grind the unstable stone to sand. The idol’s glow is all your [eyes] can see, the insects and roots blocking out any remaining light. Beyond the skittering and the agonizing ringing… you can almost make out something.\n\n");
				outputText("\"<i>.peed nur swodahs dna ,smrof ruoloc on ,etihw dna kcalB fo dlrow a nI .hself edam nis dna eutriv ,semertxe eht raeF .thgiL eht raeF .krad eht raeF</i>\"\n\n");
				outputText("\"<i>.htaed rieht dna...efil rieht fo tcapmi eht ssentiW .noisnecsa tsrif eht oT .dednecsa gnuoy ,kcab oG</i>\"\n\n");
				outputText("You close your eyes, the cacophony overwhelming… and then, suddenly, there is silence. Wind rustles, and you hear the soft shiver of autumn leaves. You open your eyes and stand, looking around.\n\n");
				outputText("You’re on a small hill, overlooking a sizable farm irrigated by a gurgling river. A dozen or so people are hard at work, their conical hats shielding them from the harsh sun. A few channels have been dug, bringing water further in, and you notice several crops being grown. By the river is a flooded plain perfect for rice, with wheat and other grains further inland. A few people are hard at work by the river, hauling a net full of fish to shore.\n\n");
				outputText("The place seems… eerily familiar. The shape of the river, the style of the few buildings you can see… The air is cleaner than anything you’ve felt since coming to Mareth… but there’s something odd in the air.\n\n");
				outputText("A bell tolls from the middle of the buildings… a bell you’ve seen before. It sat in the center of… He Din Xiao! Now that you recognize it, everything comes together—the river, the single bridge crossing it… But it’s far smaller, and you don’t see any of the flying swords. Where the arena usually is, there’s a field of vegetables, and only a single shop in the middle of town.\n\n");
				outputText("Before you can do much more than look around, a buzzing catches your attention. <i>That</i> familiar buzzing. From the east, a cloud gathers—a veritable storm of insects large enough to blot out part of the sky as it makes its way toward the crops.\n\n");
				outputText("The farmers see the swarm coming and immediately panic, dropping their tools and fleeing. Only a few even try to stay, batting at the locusts with their rakes, but they quickly lose heart, leaving a single farmer standing alone in the field. He’s faster than his fellows, and each swipe of his rake scatters dozens of locusts to the ground. He stands firm, picking up speed as the swarm scatters before him… only to encircle him.\n\n");
				outputText("Struck by a sudden urge, you start to move, running towards the embattled farmer. You see his rake swing again and again, but as you get closer, the swarm splits in front of you. The wind suddenly picks up, and you flatten to the ground as the locusts are blasted back, just like in the temple.\n\n");
				outputText("The farmer’s eyes alight with a silver glow, and as he sees you, he blinks, confused. He’s human, in his mid-20s, with short black hair pulled back in a practical ponytail. He wears a robe and wooden sandals, and as you swipe some locusts away, he simply nods, swinging his rake like a spear.\n\n");
				outputText("After a few moments, the locusts fall back, the buzzing slowing. You breathe a sigh of relief… and see why they flew away. It’s… Some kind of insect-plant… angel? It’s giant, with rings of wood orbiting a blackened insect eye. It… <i>sees</i> you. You feel you shouldn’t be here. A ticking sound fills the air, and the scene begins to blur around you… But the farmer puts his hand on your shoulder, and the world solidifies. You feel more grounded, silver light trailing from the farmer’s eyes as he glares down at the insect-angel.\n\n");
				outputText("\"<i>I don’t know who you are… But this thing cannot be allowed to enter.</i>\" His voice, deep and steady, belies the nervousness in his eyes. \"<i>And I don’t know what is happening to me. Please help us, traveler.</i>\"\n\n");
				outputText("You ready your [weapon], standing beside the young farmer as the angel bears down upon you both!\n\n");
				if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
				startCombat(new Demetrial(), true);
			}
			else if (!player.hasStatusEffect(StatusEffects.ThereCouldBeOnlyOne)) encountersRuletteE2and3();//altair to summon floor boss
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("The walls flicker from a soft, glowing orange to a pale lavender as you step forward. It’s as if the air has completely changed, split between this hall. You feel as though you could be sweating and shivering at the same time.\n\n");
			outputText("The flowers on the warm side are wilting and moving with slow, deliberate motions, while the flowers on the cooler side remain motionless as flakes of ice dance around their leaves.\n\n");
			outputText("It's a strange feeling with how quickly the temperature shifts in this place.\n\n");
			dungeons.setDungeonButtonsRD(roomE26, null, null, null);
		}
		public function roomE31():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_31;
			clearOutput();
			encountersRuletteE2();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("In this room, a single charred tree stands, its blackened branches spreading from the center to the four corners of the room. Honey flows like water from the combs on the walls, down the branches, and to the trunk itself. Where the honey flows, the tree appears less damaged, and flowers bloom on the branches.\n\n");
			dungeons.setDungeonButtonsRD(null, null, null, roomE32);
		}
		public function roomE32():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_32;
			clearOutput();
			encountersRuletteE2();//2nd slab for boss summon
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("This room is...odd. The floor is made of an almost alien, sticky stone with a thin layer of waxy crust that peels away when you step on it. Honey flows from the walls, collecting on the floor. As you step further into the room, a sudden vibration courses beneath your feet, and the floor erupts in the center of the room, sending shards of the strange stone flying. A sickly sweet scent fills the air as honey flows across the floor, dousing the flame.\n\n");
			dungeons.setDungeonButtonsRD(roomE27, null, roomE31, null);
		}
		public function roomF01():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_06_ROOM_01;
			clearOutput();
			//encountersRuletteF();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(null, null, null, null);
			addButton(0, "Teleport C.", teleportCircleFloor6);
			addButton(12, "Up", roomE01);
		}
		/*
		public function roomF02():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_06_ROOM_02;
			clearOutput();
			encountersRuletteF();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(null, null, null, null);
		}
		public function roomF03():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_06_ROOM_03;
			clearOutput();
			encountersRuletteF();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(null, null, null, null);
		}
		public function roomF04():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_06_ROOM_04;
			clearOutput();
			encountersRuletteF();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(null, null, null, null);
		}
		public function roomF05():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_06_ROOM_05;
			clearOutput();
			encountersRuletteF();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(null, null, null, null);
		}
		public function roomF06():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_06_ROOM_06;
			clearOutput();
			encountersRuletteF();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(null, null, null, null);
		}
		public function roomF07():void {
			dungeonLoc = DUNGEON_RIVER_FLOOR_06_ROOM_04;
			clearOutput();
			encountersRuletteF();
			if (CoC.instance.inCombat) return;
			outputText("<b><u></u>Underground Passage</b>\n");
			outputText("Roiling mist covers your surroundings, making it impossible to see anything beyond a few feet.");
			dungeons.setDungeonButtonsRD(null, null, null, null);
		}
		*/
		private function tresureRoom1A():void {
			clearOutput();
			outputText("You notice a faint glimmer in the distance and approach it. The glimmer reveals itself to be a mosaic, glittering gems embedded into the wall. Neisa is quick to notice it, too.\n\n");
			outputText("\"<i>Heya, [name], this is my pay. Thank Marae that I brought a pair of pickaxes just in case, now lets get digging.</i>\"\n\n");
			outputText("The two of you proceed to carefully extract the precious gemstones from the wall as Nessa pockets her payment.\n\n");
			flags[kFLAGS.NEISA_AFFECTION] = 5;
			doNext(roomA03);
		}
		private function tresureRoom2A():void {
			clearOutput();
			outputText("As you tread deeper into the dungeon, you come across what appears to be a pile of loot. Is it a trap? More likely, it’s the hoard and gear of some adventurer he was taken by demons... or worse. Having seen the horrors of Mareth firsthand, you know the risks of adventuring. Neisa is quick to notice the loot as well.\n\n");
			outputText("\"<i>Aye, I guess one person's misfortune is our benefit. Help me put these into a bag. This should help cover my pay.</i>\"\n\n");
			outputText("After looting the corpse, the two of you continue on your way.\n\n");
			flags[kFLAGS.NEISA_AFFECTION] = 10;
			doNext(roomA10);
		}
		private function insertTheKey():void {
			clearOutput();
			var compcou:Number = 0;
			if (flags[kFLAGS.PLAYER_COMPANION_1] != "") compcou += 1;
			if (flags[kFLAGS.PLAYER_COMPANION_2] != "") compcou += 1;
			if (flags[kFLAGS.PLAYER_COMPANION_3] != "") compcou += 1;
			var compname:String = "";
			if (flags[kFLAGS.PLAYER_COMPANION_1] != "") compname = ""+flags[kFLAGS.PLAYER_COMPANION_1]+"";
			else if (flags[kFLAGS.PLAYER_COMPANION_2] != "") compname = ""+flags[kFLAGS.PLAYER_COMPANION_2]+"";
			else if (flags[kFLAGS.PLAYER_COMPANION_3] != "") compname = ""+flags[kFLAGS.PLAYER_COMPANION_3]+"";
			outputText("You insert the key, only for it to immediately begin fusing with the doors. You step back as symbols start to emerge, glowing faintly as they form text:\n\n");
			outputText("<i>This is my kingdom</i>\n");
			outputText("<i>This is my domain</i>\n");
			outputText("<i>You can't take it from me, the greatest you've seen</i>\n");
			outputText("<i>You'll remember my name</i>\n");
			outputText("<i>Call me a god, call me a king</i>\n");
			outputText("<i>You're out of my realm, so bend the knee</i>\n\n");
			outputText("Whoever this is, they seem to be rather conceited. You glance over at your companion"+(compcou > 1 ? "s":"")+", making sure "+(compcou > 1 ? "they are":""+compname+" is")+" ready to continue. With a nod, the two of you push open the door, as a wave of cold air hits your face. You feel a faint hum of electricity emanating from inside as the door opens fully.\n\n");
			if (player.hasKeyItem("Key Of Darkness") >= 0) player.removeKeyItem("Key Of Darkness");
			player.createStatusEffect(StatusEffects.ThereCouldBeOnlyOne, 0, 0, 0, 0);
			flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS]++;
			doNext(roomC32);
		}
		private function anvilMaterialsCheck():Boolean {
			return (/*(player.hasItem(useables.ELCRYST, 4)) ||
					(player.hasItem(useables.LELSHARD, 4)) ||
					(player.hasItem(useables.ELSHARD, 4)) ||
					*/(player.hasItem(useables.PCSHARD, 6)) ||
					/*(player.hasItem(useables.PCSHARD, 3) && player.hasItem(useables.SRESIDUE, 3)) ||*/
					(player.hasItem(useables.RED_GEL, 1) && player.hasItem(consumables.CHOCBOX, 1) && player.hasItem(consumables.LETH0TE, 1) && player.hasItem(consumables.SALAMFW, 1) && player.hasItem(useables.SRESIDUE, 1) && player.hasItem(consumables.ONISAKE, 1)));
		}
		private function anvilMaterialsList():void {
			clearOutput();
			outputText("<b>BP's</b>:");
			outputText("\n<i>-1x clump of red gel + 1x box of chocolate + 1x chunk of lethicite + 1x hip flask of Salamander Firewater + 1x Soul Residue + 1x bottle of Onikiri Sake</i>");
			//outputText("\n<i>-3x purple crystal shards + 3x Soul Residues</i>");
			outputText("\n<i>-6x purple crystal shards</i>");
			doNext(roomD12);
		}
		private function anvilUncrafting():void {
			clearOutput();
			menu();
			if (player.hasItem(useables.PCSHARD, 6)) addButton(0, "???", anvilUncrafting2, 2).hint("Purple Crystal");
			//if (player.hasItem(useables.PCSHARD, 3) && player.hasItem(useables.SRESIDUE, 3)) addButton(1, "???", anvilUncrafting2, 3).hint("Large Purple Soul Crystal Shard");
			if (player.hasItem(useables.RED_GEL, 1) && player.hasItem(consumables.CHOCBOX, 1) && player.hasItem(consumables.LETH0TE, 1) && player.hasItem(consumables.SALAMFW, 1) && player.hasItem(useables.SRESIDUE, 1) && player.hasItem(consumables.ONISAKE, 1)) {
				if (player.hasKeyItem("Black Crystal") >= 0) addButtonDisabled(7, "Black Crystal", "You can't craft a 2nd one until you use the one you have.");
				else addButton(7, "Black Crystal", anvilUncrafting2, 1);
			}
			addButton(14, "Back", roomD12);
		}
		private function anvilUncrafting2(type:Number = 0):void {
			clearOutput();
			var mainitem:String = "item";
			var splititems:String = "six small item";
			var item:ItemType;
			if (type == 1) {
				player.destroyItems(useables.RED_GEL, 1);
				player.destroyItems(consumables.CHOCBOX, 1);
				player.destroyItems(consumables.LETH0TE, 1);
				player.destroyItems(consumables.SALAMFW, 1);
				player.destroyItems(useables.SRESIDUE, 1);
				player.destroyItems(consumables.ONISAKE, 1);
				player.createKeyItem("Black Crystal", 0, 0, 0, 0);
				mainitem = "Black Crystal";
				splititems = "clump of red gel, box of chocolate, chunk of lethicite, hip flask of Salamander Firewater, Soul Residue and bottle of Onikiri Sake";
			}
			if (type == 2) {
				player.destroyItems(useables.PCSHARD, 6);
				mainitem = "Purple Crystal";
				splititems = "six small Purple Crystal Shards";
				item = useables.PCRYSTA;
			}
			if (type == 3) {
				player.destroyItems(useables.PCSHARD, 3);
				player.destroyItems(useables.SRESIDUE, 3);
				mainitem = "Large Purple Soul Crystal Shard";
				splititems = "three small Purple Crystal Shards and Soul Residues";
				item = useables.LPSCSHA;
			}
			outputText("Gathering the "+splititems+", you place them on the center of the anvil and reach for the hammer. The anvil seems to alter the flow of time in the thick mist around you as you raise the tool, focusing your intent before smashing the pieces with the hammer. All six scattered fragments immediately coalesce, reforming into a larger whole as "+mainitem+" returns to what it was before it shattered. Putting the hammer away, you reach for the single piece and stow it in your bag. ");
			if (mainitem == "Black Crystal") outputText("<b>You have gained Key Item: Black Crystal</b>");
			if (mainitem == "Black Crystal") doNext(anvilUncrafting);
			else inventory.takeItem(item, anvilUncrafting);
		}
		private function useBlackCrystal():void {
			clearOutput();
			outputText("You approach the ceiling-high pile of rubble blocking your path. Taking the Black crystal from your pocket, you throw it at the top of the pile. The crystal shatters, the sound far louder than it has any right to be, echoing through the cavern. Black liquid pours from the point of impact, spreading down, seeping into the displaced stone below. Your [hair] stands on end as static fills the air, white sparks popping from the black liquid.\n\n");
			outputText("<i>Tick…</i> The sound echoes, far louder than the shattering before. The stone rumbles, quivering slightly.\n\n");
			outputText("<i>Tock…</i> The stone begins to rise, slowly at first.\n\n");
			outputText("<i>Tick…</i> The stone leaps skyward, merging seamlessly with the ceiling above it. The ticking sounds get faster and faster, the cacophony of falling stone echoing in reverse, an unnatural sound that makes your [skin] crawl. You close your eyes instinctively as a stone from the other side of the cavern shoots into the pile, narrowly missing your head.\n\n");
			outputText("<i>Tock. Tick. Tock. TICKTOCKTICKTOCKTICKTOCK</i>\n\n");
			outputText("...\n\n");
			outputText("Silence fills the cave. You open your [eyes] to find a black and white tiled room on the other side of where the stone pile once was. The ceiling is pristine, as if it had never collapsed at all. Your path forward is clear.\n\n");
			if (player.hasKeyItem("Black Crystal") >= 0) player.removeKeyItem("Black Crystal");
			flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS]++;
			doNext(roomD05);
		}
		private function useBlackCrystalRe():void {
			clearOutput();
			outputText("You approach the ceiling-high pile of rubble blocking your path. Taking the Black crystal from your pocket, you throw it at the top of the pile. The crystal shatters, the sound far louder than it has any right to be, echoing through the cavern. Black liquid pours from the point of impact, spreading down, seeping into the displaced stone below. Your [hair] stands on end, as static fills the air, white sparks popping from the black liquid.\n\n");
			outputText("<i>Tick…</i> The sound echoes, far louder than the shattering before. The stone rumbles, quivering slightly.\n\n");
			outputText("<i>Tock…</i> The stone begins to rise, slowly at first.\n\n");
			outputText("<i>Tick…</i> The stone leaps skyward, merging seamlessly with the ceiling above it. The ticking sounds get faster and faster, the cacophony of falling stone echoing in reverse, an unnatural sound that makes your [skin] crawl. You close your eyes instinctively as a stone from the other side of the cavern shoots into the pile, narrowly missing your head.\n\n");
			outputText("<i>Tock. Tick. Tock. TICKTOCKTICKTOCKTICKTOCK</i>\n\n");
			outputText("...\n\n");
			outputText("Silence fills the cave. You open your [eyes] to find a black and white tiled room on the other side of where the stone pile once was. The ceiling is pristine, as if it had never collapsed at all. Your path forward is clear.\n\n");
			if (player.hasKeyItem("Black Crystal") >= 0) player.removeKeyItem("Black Crystal");
			flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS]++;
			doNext(roomD03);
		}
		public function dishHelperTB():void {
			menu();
			if (flags[kFLAGS.PLAYER_COMPANION_1] != "") addButton(0, "1st", dishHelperTB2, 1).hint("Ask your first henchman to deal with it.");
			if (flags[kFLAGS.PLAYER_COMPANION_2] != "") addButton(1, "2nd", dishHelperTB2, 2).hint("Ask your second henchman to deal with it.");
		}
		public function dishHelperTB2(henchman:Number = 0):void {
			clearOutput();
			player.createStatusEffect(StatusEffects.MinoKing,henchman,0,0,0);
			if ((henchman == 1 && flags[kFLAGS.PLAYER_COMPANION_1] == "Neisa") || (henchman == 2 && flags[kFLAGS.PLAYER_COMPANION_2] == "Neisa")) {
				outputText("You tell Neisa you need her to keep the suspended onisune from recovering!\n\n");
				outputText("Neisa nods, \"<i>A great stratagem, leave it to me!</i>\" She raises her shield before charging at the onisune, repeatedly bashing it with her shield to keep them out of the fight.\n\n");
				if (silly()) outputText("She speaks through her exertion, \"<i>Stop resisting! I said stop resisting! You onisunes think you’re so high and mighty, just above the law, don’t you?!</i>\"\n\n");
				else outputText("She speaks through her exertion, \"<i>I need you to stay down!</i>\"\n\n");
			}
			if ((henchman == 1 && flags[kFLAGS.PLAYER_COMPANION_1] == "Etna") || (henchman == 2 && flags[kFLAGS.PLAYER_COMPANION_2] == "Etna")) {
				outputText("You tell Etna you need her to keep the suspended onisune from recovering!\n\n");
				outputText("Etna smirks, \"<i>Hmm, how long can an onisune last against my tail? Time to find out!</i>\"\n\n");
				outputText("Wasting no time, The manticore leaps with a hungry lunge, diving at the onisune as she quickly wraps her tail around them to keep them out of the fight.\n\n");
			}
			if ((henchman == 1 && flags[kFLAGS.PLAYER_COMPANION_1] == "Aurora") || (henchman == 2 && flags[kFLAGS.PLAYER_COMPANION_2] == "Aurora")) {
				outputText("You tell Aurora you need her to keep the suspended onisune from recovering!\n\n");
				outputText("Aurora nods, raising her wings before swooping down onto the onisune, pinning them beneath her stone frame, keeping them out of the fight.\n\n");
				outputText("\"<i>Prevention is the best method to stop danger, now, let’s put a halt to this nuisance.</i>\"\n\n");
			}
			if ((henchman == 1 && flags[kFLAGS.PLAYER_COMPANION_1] == "Alvina") || (henchman == 2 && flags[kFLAGS.PLAYER_COMPANION_2] == "Alvina")) {
				outputText("You tell Alvina you need her to handle one of the onisunes before you.\n\n");
				outputText("Alvina rolls her eyes, \"<i>Oh, why, of course… Leave me to do the dirty work.</i>\"\n\n");
				outputText("She sets down her scythe before drawing somatic symbols with a single finger. The onisune is imprisoned in shadowy chains as they’re thrust into the ground.\n\n");
				outputText("A faint grin curls up her face, \"<i>It’s so easy to keep them locked down…</i>\"\n\n");
			}
			if ((henchman == 1 && flags[kFLAGS.PLAYER_COMPANION_1] == "Mitzi") || (henchman == 2 && flags[kFLAGS.PLAYER_COMPANION_2] == "Mitzi")) {
				outputText("You tell Mitzi and her daughters that you need them to keep the suspended onisune from recovering!\n\n");
				outputText("Mitzi raises her fist as her several daughters cheer, \"<i>Let’s get that bitch!</i>\"\n\n");
				outputText("Furxia, Lidea, Mitzi and Roxy rush the onisune, trapping them within their onslaught as they try to keep it pinned and out of the fight.\n\n");
			}
			if ((henchman == 1 && flags[kFLAGS.PLAYER_COMPANION_1] == "Excellia") || (henchman == 2 && flags[kFLAGS.PLAYER_COMPANION_2] == "Excellia")) {
				outputText("You tell Excellia you need her to keep the suspended onisune from recovering!\n\n");
				outputText("Excellia rolls her shoulders briefly, \"<i>I can handle that easily.</i>\" Without further hesitation, she rushes in, using the weight of her body to smash into the onisune and keep them out of the fight.\n\n");
			}
			if ((henchman == 1 && flags[kFLAGS.PLAYER_COMPANION_1] == "Amily") || (henchman == 2 && flags[kFLAGS.PLAYER_COMPANION_2] == "Amily")) {
				outputText("You tell Amily you need her to keep the suspended onisune from recovering!\n\n");
				outputText("Amily nods before coating a dagger in some poison, \"<i>A little more paralytic poison should do the trick…</i>\"\n\n");
				outputText("Amily quickly rushes to the onisune before driving her dagger into them to keep them out of the fight. \"<i>Now I just need to make sure they don’t get up… Let’s hope I have enough to last.</i>\"\n\n");
			}
			if ((henchman == 1 && flags[kFLAGS.PLAYER_COMPANION_1] == "Zenji") || (henchman == 2 && flags[kFLAGS.PLAYER_COMPANION_2] == "Zenji")) {
				outputText("You tell Zenji you need him to keep the suspended onisune from recovering!\n\n");
				outputText("Zenji nods, \"<i>Leave it to me, champion!</i>\"\n\n");
				outputText("He readies his spear before pouncing on the onisune, smacking them with the blunt side of his spear to keep them out of the fight.\n\n");
			}
			if ((henchman == 1 && flags[kFLAGS.PLAYER_COMPANION_1] == "Kiha") || (henchman == 2 && flags[kFLAGS.PLAYER_COMPANION_2] == "Kiha")) {
				outputText("You tell Kiha you need her to keep the suspended onisune from recovering!\n\n");
				outputText("She scoffs teasingly, \"<i>Oh, an idiot like you can’t manage against multiple foes? Yeah, don’t worry, I’ll totally take care of it.</i>\" Axe in hand, Kiha charges at the onisune, bashing it with the blunt side of her axe to keep them out of the fight.\n\n");
			}
			if ((henchman == 1 && flags[kFLAGS.PLAYER_COMPANION_1] == "Tyrantia") || (henchman == 2 && flags[kFLAGS.PLAYER_COMPANION_2] == "Tyrantia")) {
				outputText("You notice the onisunes eyeing your Drider giantess, disgust all over their expressions. In response, you can <i>feel</i> her aura thickening, her eyes narrowing.\n\n");
				outputText("\"<i>What?!</i>\" She demands, the hairs on her legs standing straight up. \"<i>WHAT?!</i>\"\n\n");
				outputText("You point at the onisune, telling your Amazoness that you need her to keep him down, so you can focus on the other.\n\n");
				outputText("\"<i>Oh…I am all OVER that.</i>\" Tyrantia lets out a guttural roar, shooting a glob of her “webbing” at onisune. He dodges, but her black and pink aura flares, and she rushes in, black aura hiding the onisune’s light from your view.\n\n");
			}
			SceneLib.combat.enemyAIImpl();
		}
		private function teleportCircleFloor1():void {
			menu();
			addButtonDisabled(0, "Floor 1", "You're currently at Floor 1.");
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 1 && flags[kFLAGS.NEISA_FOLLOWER] >= 3) addButton(1, "Floor 2", teleportToFloor2);
			else addButtonDisabled(1, "Floor 2", "You still need to beat the guardians of floor 1 to use this teleport option. Also need to be able to leave dungeon at any time (paying back shield maiden for her help).");
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 6) addButton(2, "Floor 3", teleportToFloor3);
			else addButtonDisabled(2, "Floor 3", "You still need to beat the guardian of floor 2 to use this teleport option.");
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 8) addButton(3, "Floor 4", teleportToFloor4);
			else addButtonDisabled(3, "Floor 4", "You still need to beat the guardian of floor 3 to use this teleport option.");
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 11) addButton(4, "Floor 5", teleportToFloor5);
			else addButtonDisabled(4, "Floor 5", "You still need to beat the guardians of floor 4 to use this teleport option.");
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 12) addButton(5, "Floor 6", teleportToFloor6);
			else addButtonDisabled(5, "Floor 6", "You still need to beat the guardian of floor 5 to use this teleport option.");
			//7
			addButton(14, "Back", roomA01);
		}
		private function teleportCircleFloor2():void {
			menu();
			addButton(0, "Floor 1", teleportToFloor1);
			addButtonDisabled(1, "Floor 2", "You're currently at Floor 2.");
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 6) addButton(2, "Floor 3", teleportToFloor3);
			else addButtonDisabled(2, "Floor 3", "You need to beat the guardian of floor 2 to use this teleport.");
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 8) addButton(3, "Floor 4", teleportToFloor4);
			else addButtonDisabled(3, "Floor 4", "You still need to beat the guardian of floor 3 to use this teleport option.");
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 11) addButton(4, "Floor 5", teleportToFloor5);
			else addButtonDisabled(4, "Floor 5", "You still need to beat the guardians of floor 4 to use this teleport option.");
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 12) addButton(5, "Floor 6", teleportToFloor6);
			else addButtonDisabled(5, "Floor 6", "You still need to beat the guardian of floor 5 to use this teleport option.");
			//7
			addButton(14, "Back", roomB01);
		}
		private function teleportCircleFloor3():void {
			menu();
			addButton(0, "Floor 1", teleportToFloor1);
			addButton(1, "Floor 2", teleportToFloor2);
			addButtonDisabled(2, "Floor 3", "You're currently at Floor 3.");
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 8) addButton(3, "Floor 4", teleportToFloor4);
			else addButtonDisabled(3, "Floor 4", "You still need to beat the guardian of floor 3 to use this teleport option.");
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 11) addButton(4, "Floor 5", teleportToFloor5);
			else addButtonDisabled(4, "Floor 5", "You still need to beat the guardians of floor 4 to use this teleport option.");
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 12) addButton(5, "Floor 6", teleportToFloor6);
			else addButtonDisabled(5, "Floor 6", "You still need to beat the guardian of floor 5 to use this teleport option.");
			//7
			addButton(14, "Back", roomC01);
		}
		private function teleportCircleFloor4():void {
			menu();
			addButton(0, "Floor 1", teleportToFloor1);
			addButton(1, "Floor 2", teleportToFloor2);
			addButton(2, "Floor 3", teleportToFloor3);
			addButtonDisabled(3, "Floor 4", "You're currently at Floor 4.");
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 11) addButton(4, "Floor 5", teleportToFloor5);
			else addButtonDisabled(4, "Floor 5", "You still need to beat the guardians of floor 4 to use this teleport option.");
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 12) addButton(5, "Floor 6", teleportToFloor6);
			else addButtonDisabled(5, "Floor 6", "You still need to beat the guardian of floor 5 to use this teleport option.");
			//7
			addButton(14, "Back", roomD07);
		}
		private function teleportCircleFloor5():void {
			menu();
			addButton(0, "Floor 1", teleportToFloor1);
			addButton(1, "Floor 2", teleportToFloor2);
			addButton(2, "Floor 3", teleportToFloor3);
			addButton(3, "Floor 4", teleportToFloor4);
			addButtonDisabled(4, "Floor 5", "You're currently at Floor 5.");
			if (flags[kFLAGS.RIVER_DUNGEON_FLOORS_PROGRESS] > 12) addButton(5, "Floor 6", teleportToFloor6);
			else addButtonDisabled(5, "Floor 6", "You still need to beat the guardian of floor 5 to use this teleport option.");
			//7
			addButton(14, "Back", roomE13);
		}
		private function teleportCircleFloor6():void {
			menu();
			addButton(0, "Floor 1", teleportToFloor1);
			addButton(1, "Floor 2", teleportToFloor2);
			addButton(2, "Floor 3", teleportToFloor3);
			addButton(3, "Floor 4", teleportToFloor4);
			addButton(4, "Floor 5", teleportToFloor5);
			addButtonDisabled(5, "Floor 6", "You're currently at Floor 6.");
			//7
			addButton(14, "Back", roomE13);
		}
		private function teleportCircleFloor7():void {
			menu();
			addButton(0, "Floor 1", teleportToFloor1);//02-04-06->09
			addButton(1, "Floor 2", teleportToFloor2);//12-14-16-18->21->24
			addButton(2, "Floor 3", teleportToFloor3);//26-28-30-32-34->37->40
			addButton(3, "Floor 4", teleportToFloor4);//42-44-46-48-50-52->55
			addButton(4, "Floor 5", teleportToFloor5);//58-60-62-64-66-68-70->73
			addButton(5, "Floor 6", teleportToFloor6);//76-78-80-82-84-86-88-90->93
			addButtonDisabled(6, "Floor 7", "You're currently at Floor 7.");//96
			addButton(14, "Back", roomE13);
		}
		private function teleportToFloor1():void {
			clearOutput();
			outputText("A circle of energy slowly emerges, wrapping around your team. Magic surges as your vision blurs. In nearly an instant, you're transported to the first floor.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_01_ROOM_01;
			playerMenu();
		}
		private function teleportToFloor2():void {
			clearOutput();
			outputText("A circle of energy slowly emerges, wrapping around your team. Magic surges as your vision blurs. In nearly an instant, you're transported to the second floor.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_02_ROOM_01;
			playerMenu();
		}
		private function teleportToFloor3():void {
			clearOutput();
			outputText("A circle of energy slowly emerges, wrapping around your team. Magic surges as your vision blurs. In nearly an instant, you're transported to the third floor.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_03_ROOM_01;
			playerMenu();
		}
		private function teleportToFloor4():void {
			clearOutput();
			outputText("A circle of energy slowly emerges, wrapping around your team. Magic surges as your vision blurs. In nearly an instant, you're transported to the fourth floor.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_04_ROOM_07;
			playerMenu();
		}
		private function teleportToFloor5():void {
			clearOutput();
			outputText("A circle of energy slowly emerges, wrapping around your team. Magic surges as your vision blurs. In nearly an instant, you're transported to the fifth floor.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_05_ROOM_13;
			playerMenu();
		}
		private function teleportToFloor6():void {
			clearOutput();
			outputText("A circle of energy slowly emerges, wrapping around your team. Magic surges as your vision blurs. In nearly an instant, you're transported to the sixth floor.\n\n");
			dungeonLoc = DUNGEON_RIVER_FLOOR_06_ROOM_01;
			playerMenu();
		}
	}
}