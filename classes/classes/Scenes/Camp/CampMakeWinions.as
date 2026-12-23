/**
 * ...
 * @author Ormael / Liadri
 */
package classes.Scenes.Camp
{
import classes.*;
import classes.GlobalFlags.kFLAGS;
import classes.Scenes.SceneLib;
import classes.Scenes.Combat.CombatAbilities;
import classes.internals.Utils;
import coc.view.ButtonDataList;

public class CampMakeWinions extends BaseContent
	{
		public function CampMakeWinions()
		{}

		//------------------
		//
		//  TAMED MONSTERS
		//
		//------------------

		private var retrycount:Number = 0;
		public function playerAlreadyHaveAnyTamedMonster():Boolean {
			return player.hasStatusEffect(StatusEffects.TamedMonster01) || player.hasStatusEffect(StatusEffects.TamedMonster02) || player.hasStatusEffect(StatusEffects.TamedMonster03)
				|| player.hasStatusEffect(StatusEffects.TamedMonster04)	|| player.hasStatusEffect(StatusEffects.TamedMonster05) || player.hasStatusEffect(StatusEffects.TamedMonster06)
				|| player.hasStatusEffect(StatusEffects.TamedMonster07) || player.hasStatusEffect(StatusEffects.TamedMonster08) || player.hasStatusEffect(StatusEffects.TamedMonster09)
				|| player.hasStatusEffect(StatusEffects.TamedMonster10) || player.hasStatusEffect(StatusEffects.TamedMonster11) || player.hasStatusEffect(StatusEffects.TamedMonster12)
				|| player.hasStatusEffect(StatusEffects.TamedMonster13) || player.hasStatusEffect(StatusEffects.TamedMonster14) || player.hasStatusEffect(StatusEffects.TamedMonster15)
				|| player.hasStatusEffect(StatusEffects.TamedMonster16) || player.hasStatusEffect(StatusEffects.TamedMonster17) || player.hasStatusEffect(StatusEffects.TamedMonster18)
				|| player.hasStatusEffect(StatusEffects.TamedMonster19) || player.hasStatusEffect(StatusEffects.TamedMonster20)
				|| player.hasStatusEffect(StatusEffects.TamedMonster51) || player.hasStatusEffect(StatusEffects.TamedMonster52) || player.hasStatusEffect(StatusEffects.TamedMonster53)
				|| player.hasStatusEffect(StatusEffects.TamedMonster54) || player.hasStatusEffect(StatusEffects.TamedMonster55) || player.hasStatusEffect(StatusEffects.TamedMonster56)
				|| player.hasStatusEffect(StatusEffects.TamedMonster57) || player.hasStatusEffect(StatusEffects.TamedMonster58) || player.hasStatusEffect(StatusEffects.TamedMonster59);
		}
		private function currentTamedMonstersCount():Number {
			var cTMC:Number = 0;
			if (player.hasStatusEffect(StatusEffects.TamedMonster01)) cTMC += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster02)) cTMC += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster03)) cTMC += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster04)) cTMC += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster05)) cTMC += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster06)) cTMC += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster07)) cTMC += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster08)) cTMC += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster09)) cTMC += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster10)) cTMC += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster11)) cTMC += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster12)) cTMC += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster13)) cTMC += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster14)) cTMC += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster15)) cTMC += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster16)) cTMC += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster17)) cTMC += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster18)) cTMC += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster19)) cTMC += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster20)) cTMC += 1;
			return cTMC;
		}
		private function currentTamedMonstersCount2():Number {
			var cTMC2:Number = 0;
			if (player.hasStatusEffect(StatusEffects.TamedMonster51)) cTMC2 += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster52)) cTMC2 += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster53)) cTMC2 += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster54)) cTMC2 += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster55)) cTMC2 += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster56)) cTMC2 += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster57)) cTMC2 += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster58)) cTMC2 += 1;
			if (player.hasStatusEffect(StatusEffects.TamedMonster59)) cTMC2 += 1;
			return cTMC2;
		}
		public function currentTamedMonstersIncludingGroupsCount():Number {
			var cTMIGC:Number = currentTamedMonstersCount();
			if (currentTamedMonstersCount2() > 0) cTMIGC += currentTamedMonstersCount2();
			if (player.statusEffectv4(StatusEffects.TamedMonster01) > 0) cTMIGC += player.statusEffectv4(StatusEffects.TamedMonster01);
			if (player.statusEffectv4(StatusEffects.TamedMonster02) > 0) cTMIGC += player.statusEffectv4(StatusEffects.TamedMonster02);
			if (player.statusEffectv4(StatusEffects.TamedMonster03) > 0) cTMIGC += player.statusEffectv4(StatusEffects.TamedMonster03);
			if (player.statusEffectv4(StatusEffects.TamedMonster04) > 0) cTMIGC += player.statusEffectv4(StatusEffects.TamedMonster04);
			if (player.statusEffectv4(StatusEffects.TamedMonster05) > 0) cTMIGC += player.statusEffectv4(StatusEffects.TamedMonster05);
			if (player.statusEffectv4(StatusEffects.TamedMonster06) > 0) cTMIGC += player.statusEffectv4(StatusEffects.TamedMonster06);
			if (player.statusEffectv4(StatusEffects.TamedMonster07) > 0) cTMIGC += player.statusEffectv4(StatusEffects.TamedMonster07);
			if (player.statusEffectv4(StatusEffects.TamedMonster08) > 0) cTMIGC += player.statusEffectv4(StatusEffects.TamedMonster08);
			if (player.statusEffectv4(StatusEffects.TamedMonster09) > 0) cTMIGC += player.statusEffectv4(StatusEffects.TamedMonster09);
			if (player.statusEffectv4(StatusEffects.TamedMonster10) > 0) cTMIGC += player.statusEffectv4(StatusEffects.TamedMonster10);
			if (player.statusEffectv4(StatusEffects.TamedMonster11) > 0) cTMIGC += player.statusEffectv4(StatusEffects.TamedMonster11);
			if (player.statusEffectv4(StatusEffects.TamedMonster12) > 0) cTMIGC += player.statusEffectv4(StatusEffects.TamedMonster12);
			return cTMIGC;
		}
		private function currentTamingCap():Number {
			var cTC:Number = 1;
			if (player.hasPerk(PerkLib.Beast02)) cTC += 1;
			if (player.hasPerk(PerkLib.ThreeTimesATame)) cTC += 1;
			if (player.hasPerk(PerkLib.FourthTamerOfTheApocalypse)) cTC += 1;
			if (player.hasPerk(PerkLib.FifthTamed)) cTC += 1;
			if (player.hasPerk(PerkLib.SicEmSix)) cTC += 1;
			if (player.hasPerk(PerkLib.LuckyNumberTamer)) cTC += 1;
			if (player.hasPerk(PerkLib.KaijuNo8)) cTC += 1;
			if (player.hasPerk(PerkLib.CloudNumber9)) cTC += 1;
			if (player.hasPerk(PerkLib.ThereIs10TypesOfTamedMonsters)) cTC += 1;
			if (player.hasPerk(PerkLib.UpToEleven)) cTC += 1;
			if (player.hasPerk(PerkLib.DirtyDozen)) cTC += 1;
			if (player.hasPerk(PerkLib.Friday13th)) cTC += 1;
			if (player.hasPerk(PerkLib.Lucky14)) cTC += 1;
			if (player.hasPerk(PerkLib.YodhHeh)) cTC += 1;
			if (player.hasPerk(PerkLib.SweetSixteen)) cTC += 1;
			if (player.hasPerk(PerkLib.HaikuPoemsWriter)) cTC += 1;
			if (player.hasPerk(PerkLib.EighteenLevelsOfHell)) cTC += 1;
			return cTC;
		}
		private function currentTamingCap2():Number {
			var cTC2:Number = 0;
			if (player.hasPerk(PerkLib.MoreApes)) cTC2 += 2;
			if (player.hasPerk(PerkLib.EvenMoreApes)) cTC2 += 2;
			if (player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom)) cTC2 += 2;
			if (player.hasPerk(PerkLib.ThatsEnoughApes)) cTC2 += 3;
			return cTC2;
		}
		private function currentGroupSizeCap():Number {
			var cGC:Number = 2;
			if (player.hasPerk(PerkLib.ApesTogetherStrongEx)) cGC += 1;
			if (player.hasPerk(PerkLib.ApesTogetherStrongSu)) cGC += 2;
			if (player.hasPerk(PerkLib.ApesTogetherStronger)) cGC += 1;
			if (player.hasPerk(PerkLib.ApesTogetherStrongerEx)) cGC += 1;
			if (player.hasPerk(PerkLib.ApesTogetherStrongest)) cGC += 2;
			if (player.hasPerk(PerkLib.ApesTogetherStrongAve)) cGC += 12;
			if (player.hasPerk(PerkLib.EvenMoreApes)) cGC += 2;
			if (player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom)) cGC += 3;
			if (player.hasPerk(PerkLib.ThatsEnoughApes)) {
				cGC += 1;
				cGC *= 2;
			}
			return cGC;
		}
		private function currentGroupCountCap():Number {
			var cGCC:Number = 1;
			if (player.hasPerk(PerkLib.ApesTogetherStrongEx)) cGCC += 1;
			if (player.hasPerk(PerkLib.ApesTogetherStronger)) cGCC += 1;
			if (player.hasPerk(PerkLib.ApesTogetherStrongerEx)) cGCC += 1;
			if (player.hasPerk(PerkLib.ApesTogetherStrongest)) cGCC += 2;
			if (player.hasPerk(PerkLib.ApesTogetherStrongAve)) cGCC += 8
			if (player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom)) cGCC += 1;
			if (player.hasPerk(PerkLib.ThatsEnoughApes)) cGCC += 2;
			return cGCC;
		}
		private function playerWisdomCheck():Number {
			var pWc:Number = 0;
			pWc += player.wis;
			if ((player.jewelry1 == jewelries.RINGOAMI || player.jewelry2 == jewelries.RINGOAMI || player.jewelry3 == jewelries.RINGOAMI || player.jewelry4 == jewelries.RINGOAMI) &&
				(player.hasStatusEffect(StatusEffects.BonusEffectsTamerSet) || monster.hasPerk(PerkLib.EnemyBeastOrAnimalMorphType))) pWc += player.wis;
			if (player.hasPerk(PerkLib.BeastKnowledge)) pWc += player.wis*1.5;
			if (retrycount > 0) pWc += rand(player.wis);
			if (retrycount > 1) pWc += rand(player.wis);
			if (retrycount > 2) pWc += rand(player.wis);
			return pWc;
		}
		private function monsterWisdomCheck():Number {
			var mWc:Number = 0;
			mWc += monster.wis;
			var mWc1:Number = 10;
			if (monster.hasPerk(PerkLib.EnemyFeralType)) mWc1 *= 0.1;
			if (!monster.hasPerk(PerkLib.EnemyFeralType) && monster.hasPerk(PerkLib.EnemyTrueDemon)) mWc1 *= 0.5;
			if (player.hasPerk(PerkLib.EmpoweredTaming)) mWc1 *= 0.2;
			mWc *= mWc1;
			if (retrycount > 0) mWc -= rand(monster.wis);
			if (retrycount > 1) mWc -= rand(monster.wis);
			if (retrycount > 2) mWc -= rand(monster.wis);
			if (mWc < 1) mWc = 1;
			return mWc;
		}
		public function monsterBaseStatsMultiplier(group:Number = 0):Number {
			var mBSM:Number = 1;
			if (player.hasPerk(PerkLib.StrongerTamedMosters)) mBSM += 1;
			if (player.hasPerk(PerkLib.StrongerTamedMostersEx)) mBSM += (0.1 * player.level);
			if (player.hasPerk(PerkLib.JobTamer) && player.hasStatusEffect(StatusEffects.RingOfTamingCount)) mBSM += player.statusEffectv1(StatusEffects.RingOfTamingCount);
			if (player.hasStatusEffect(StatusEffects.BonusEffectsTamerSet)) mBSM += 1;
			var mGBSM:Number = 1.5;
			if (player.hasPerk(PerkLib.ApesTogetherStronger)) mBSM += 0.5;
			if (player.hasPerk(PerkLib.ApesTogetherStrongerEx)) mBSM += 0.5;
			if (player.hasPerk(PerkLib.ApesTogetherStrongest)) mBSM += 2;
			if (player.hasPerk(PerkLib.ApesTogetherStrongSu)) mBSM += 1.5;
			if (player.hasPerk(PerkLib.ApesTogetherStrongAve)) mBSM += 7.5;
			if (group == 1 && player.statusEffectv4(StatusEffects.TamedMonster01) > 0) mBSM *= mGBSM;
			if (group == 2 && player.statusEffectv4(StatusEffects.TamedMonster02) > 0) mBSM *= mGBSM;
			if (group == 3 && player.statusEffectv4(StatusEffects.TamedMonster03) > 0) mBSM *= mGBSM;
			if (group == 4 && player.statusEffectv4(StatusEffects.TamedMonster04) > 0) mBSM *= mGBSM;
			if (group == 5 && player.statusEffectv4(StatusEffects.TamedMonster05) > 0) mBSM *= mGBSM;
			if (group == 6 && player.statusEffectv4(StatusEffects.TamedMonster06) > 0) mBSM *= mGBSM;
			if (group == 7 && player.statusEffectv4(StatusEffects.TamedMonster07) > 0) mBSM *= mGBSM;
			if (group == 8 && player.statusEffectv4(StatusEffects.TamedMonster08) > 0) mBSM *= mGBSM;
			if (group == 9 && player.statusEffectv4(StatusEffects.TamedMonster09) > 0) mBSM *= mGBSM;
			if (group == 10 && player.statusEffectv4(StatusEffects.TamedMonster10) > 0) mBSM *= mGBSM;
			if (player.hasPerk(PerkLib.NoLimits)) {
				if (flags[kFLAGS.PRIMARY_DIFFICULTY] == 1) mBSM *= 2;
				if (flags[kFLAGS.PRIMARY_DIFFICULTY] == 2) mBSM *= 3;
				if (flags[kFLAGS.PRIMARY_DIFFICULTY] == 3) mBSM *= 6;
				if (flags[kFLAGS.PRIMARY_DIFFICULTY] == 4) mBSM *= 16;
				if (flags[kFLAGS.PRIMARY_DIFFICULTY] == 5) mBSM *= 61;
				if (flags[kFLAGS.PRIMARY_DIFFICULTY] == 6) mBSM *= 61;
				if (flags[kFLAGS.PRIMARY_DIFFICULTY] >= 7) mBSM *= 61;
				if (flags[kFLAGS.SECONDARY_STATS_SCALING] == 1) mBSM *= 5;
				if (flags[kFLAGS.SECONDARY_STATS_SCALING] == 2) mBSM *= 10;
				if (flags[kFLAGS.SECONDARY_STATS_SCALING] == 3) mBSM *= 25;
				if (flags[kFLAGS.SECONDARY_STATS_SCALING] == 4) mBSM *= 100;
				if (flags[kFLAGS.SECONDARY_STATS_SCALING] == 5) mBSM *= 500;
				if (flags[kFLAGS.SECONDARY_STATS_SCALING] >= 6) mBSM *= 3000;
			}
			return mBSM;
		}
		public function accessTamedWinionsMainMenu(page:int = 1):void {
			clearOutput();
			outputText("Check on your tamed monsters.\n\n");
			//outputText("<b>Tamed Monster No.0 (ring of taming):</b> ");TAMED_00_NAME - for monsters tamed using ring of taming (after it's added)
			outputText("<b>Tamed Monster No.1:</b> ");
			if (player.hasStatusEffect(StatusEffects.TamedMonster01)) {
				outputText(flags[kFLAGS.TAMED_01_NAME] + (player.statusEffectv4(StatusEffects.TamedMonster01)>0?" ("+(player.statusEffectv4(StatusEffects.TamedMonster01)+1)+"x)":"") + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster01)*monsterBaseStatsMultiplier(1)) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster01a)*monsterBaseStatsMultiplier(1)) + ", ");
				outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster01a)*monsterBaseStatsMultiplier(1)) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster01a)*monsterBaseStatsMultiplier(1)) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster01b)*monsterBaseStatsMultiplier(1)) + ", ");
				outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster01b)*monsterBaseStatsMultiplier(1)) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster01b)*monsterBaseStatsMultiplier(1)) + ")\n");
				outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster01) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster01) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster01a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster01a) + "":"") + ")");
			}
			else outputText("None");
			if (player.hasPerk(PerkLib.Beast02)) {
				outputText("\n<b>Tamed Monster No.2:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster02)) {
					outputText(flags[kFLAGS.TAMED_02_NAME] + (player.statusEffectv4(StatusEffects.TamedMonster02)>0?" ("+(player.statusEffectv4(StatusEffects.TamedMonster02)+1)+"x)":"") + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster02)*monsterBaseStatsMultiplier(2)) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster02a)*monsterBaseStatsMultiplier(2)) + ", ");
					outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster02a)*monsterBaseStatsMultiplier(2)) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster02a)*monsterBaseStatsMultiplier(2)) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster02b)*monsterBaseStatsMultiplier(2)) + ", ");
					outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster02b)*monsterBaseStatsMultiplier(2)) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster02b)*monsterBaseStatsMultiplier(2)) + ")\n");
					outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster02) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster02) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster02a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster02a) + "":"") + ")");
				}
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.ThreeTimesATame)) {
				outputText("\n<b>Tamed Monster No.3:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster03)) {
					outputText(flags[kFLAGS.TAMED_03_NAME] + (player.statusEffectv4(StatusEffects.TamedMonster03)>0?" ("+(player.statusEffectv4(StatusEffects.TamedMonster03)+1)+"x)":"") + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster03)*monsterBaseStatsMultiplier(3)) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster03a)*monsterBaseStatsMultiplier(3)) + ", ");
					outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster03a)*monsterBaseStatsMultiplier(3)) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster03a)*monsterBaseStatsMultiplier(3)) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster03b)*monsterBaseStatsMultiplier(3)) + ", ");
					outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster03b)*monsterBaseStatsMultiplier(3)) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster03b)*monsterBaseStatsMultiplier(3)) + ")\n");
					outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster03) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster03) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster03a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster03a) + "":"") + ")");
				}
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.FourthTamerOfTheApocalypse)) {
				outputText("\n<b>Tamed Monster No.4:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster04)) {
					outputText(flags[kFLAGS.TAMED_04_NAME] + (player.statusEffectv4(StatusEffects.TamedMonster04)>0?" ("+(player.statusEffectv4(StatusEffects.TamedMonster04)+1)+"x)":"") + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster04)*monsterBaseStatsMultiplier(4)) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster04a)*monsterBaseStatsMultiplier(4)) + ", ");
					outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster04a)*monsterBaseStatsMultiplier(4)) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster04a)*monsterBaseStatsMultiplier(4)) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster04b)*monsterBaseStatsMultiplier(4)) + ", ");
					outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster04b)*monsterBaseStatsMultiplier(4)) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster04b)*monsterBaseStatsMultiplier(4)) + ")\n");
					outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster04) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster04) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster04a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster04a) + "":"") + ")");
				}
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.FifthTamed)) {
				outputText("\n<b>Tamed Monster No.5:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster05)) {
					outputText(flags[kFLAGS.TAMED_05_NAME] + (player.statusEffectv4(StatusEffects.TamedMonster05)>0?" ("+(player.statusEffectv4(StatusEffects.TamedMonster05)+1)+"x)":"") + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster05)*monsterBaseStatsMultiplier(5)) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster05a)*monsterBaseStatsMultiplier(5)) + ", ");
					outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster05a)*monsterBaseStatsMultiplier(5)) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster05a)*monsterBaseStatsMultiplier(5)) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster05b)*monsterBaseStatsMultiplier(5)) + ", ");
					outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster05b)*monsterBaseStatsMultiplier(5)) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster05b)*monsterBaseStatsMultiplier(5)) + ")\n");
					outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster05) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster05) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster05a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster05a) + "":"") + ")");
				}
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.SicEmSix)) {
				outputText("\n<b>Tamed Monster No.6:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster06)) {
					outputText(flags[kFLAGS.TAMED_06_NAME] + (player.statusEffectv4(StatusEffects.TamedMonster06)>0?" ("+(player.statusEffectv4(StatusEffects.TamedMonster06)+1)+"x)":"") + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster06)*monsterBaseStatsMultiplier(6)) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster06a)*monsterBaseStatsMultiplier(6)) + ", ");
					outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster06a)*monsterBaseStatsMultiplier(6)) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster06a)*monsterBaseStatsMultiplier(6)) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster06b)*monsterBaseStatsMultiplier(6)) + ", ");
					outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster06b)*monsterBaseStatsMultiplier(6)) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster06b)*monsterBaseStatsMultiplier(6)) + ")\n");
					outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster06) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster06) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster06a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster06a) + "":"") + ")");
				}
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.LuckyNumberTamer)) {
				outputText("\n<b>Tamed Monster No.7:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster07)) {
					outputText(flags[kFLAGS.TAMED_07_NAME] + (player.statusEffectv4(StatusEffects.TamedMonster07)>0?" ("+(player.statusEffectv4(StatusEffects.TamedMonster07)+1)+"x)":"") + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster07)*monsterBaseStatsMultiplier()) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster07a)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster07a)*monsterBaseStatsMultiplier()) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster07a)*monsterBaseStatsMultiplier()) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster07b)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster07b)*monsterBaseStatsMultiplier()) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster07b)*monsterBaseStatsMultiplier()) + ")\n");
					outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster07) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster07) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster07a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster07a) + "":"") + ")");
				}
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.KaijuNo8)) {
				outputText("\n<b>Tamed Monster No.8:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster08)) {
					outputText(flags[kFLAGS.TAMED_08_NAME] + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster08)*monsterBaseStatsMultiplier()) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster08a)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster08a)*monsterBaseStatsMultiplier()) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster08a)*monsterBaseStatsMultiplier()) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster08b)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster08b)*monsterBaseStatsMultiplier()) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster08b)*monsterBaseStatsMultiplier()) + ")\n");
					outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster08) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster08) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster08a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster08a) + "":"") + ")");
				}
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.CloudNumber9)) {
				outputText("\n<b>Tamed Monster No.9:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster09)) {
					outputText(flags[kFLAGS.TAMED_09_NAME] + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster09)*monsterBaseStatsMultiplier()) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster09a)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster09a)*monsterBaseStatsMultiplier()) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster09a)*monsterBaseStatsMultiplier()) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster09b)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster09b)*monsterBaseStatsMultiplier()) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster09b)*monsterBaseStatsMultiplier()) + ")\n");
					outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster09) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster09) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster09a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster09a) + "":"") + ")");
				}
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.ThereIs10TypesOfTamedMonsters)) {
				outputText("\n<b>Tamed Monster No.10:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster10)) {
					outputText(flags[kFLAGS.TAMED_10_NAME] + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster10)*monsterBaseStatsMultiplier()) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster10a)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster10a)*monsterBaseStatsMultiplier()) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster10a)*monsterBaseStatsMultiplier()) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster10b)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster10b)*monsterBaseStatsMultiplier()) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster10b)*monsterBaseStatsMultiplier()) + ")\n");
					outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster10) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster10) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster10a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster10a) + "":"") + ")");
				}
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.UpToEleven)) {
				outputText("\n<b>Tamed Monster No.11:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster11)) {
					outputText(flags[kFLAGS.TAMED_11_NAME] + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster11)*monsterBaseStatsMultiplier()) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster11a)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster11a)*monsterBaseStatsMultiplier()) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster11a)*monsterBaseStatsMultiplier()) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster11b)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster11b)*monsterBaseStatsMultiplier()) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster11b)*monsterBaseStatsMultiplier()) + ")\n");
					outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster11) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster11) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster11a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster11a) + "":"") + ")");
				}
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.DirtyDozen)) {
				outputText("\n<b>Tamed Monster No.12:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster12)) {
					outputText(flags[kFLAGS.TAMED_12_NAME] + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster12)*monsterBaseStatsMultiplier()) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster12a)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster12a)*monsterBaseStatsMultiplier()) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster12a)*monsterBaseStatsMultiplier()) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster12b)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster12b)*monsterBaseStatsMultiplier()) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster12b)*monsterBaseStatsMultiplier()) + ")\n");
					outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster12) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster12) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster12a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster12a) + "":"") + ")");
				}
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.Friday13th)) {
				outputText("\n<b>Tamed Monster No.13:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster13)) {
					outputText(flags[kFLAGS.TAMED_13_NAME] + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster13)*monsterBaseStatsMultiplier()) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster13a)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster13a)*monsterBaseStatsMultiplier()) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster13a)*monsterBaseStatsMultiplier()) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster13b)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster13b)*monsterBaseStatsMultiplier()) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster13b)*monsterBaseStatsMultiplier()) + ")\n");
					outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster13) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster13) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster13a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster13a) + "":"") + ")");
				}
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.Lucky14)) {
				outputText("\n<b>Tamed Monster No.14:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster14)) {
					outputText(flags[kFLAGS.TAMED_14_NAME] + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster14)*monsterBaseStatsMultiplier()) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster14a)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster14a)*monsterBaseStatsMultiplier()) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster14a)*monsterBaseStatsMultiplier()) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster14b)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster14b)*monsterBaseStatsMultiplier()) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster14b)*monsterBaseStatsMultiplier()) + ")\n");
					outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster14) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster14) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster14a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster14a) + "":"") + ")");
				}
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.YodhHeh)) {
				outputText("\n<b>Tamed Monster No.15:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster15)) {
					outputText(flags[kFLAGS.TAMED_15_NAME] + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster15)*monsterBaseStatsMultiplier()) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster15a)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster15a)*monsterBaseStatsMultiplier()) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster15a)*monsterBaseStatsMultiplier()) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster15b)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster15b)*monsterBaseStatsMultiplier()) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster15b)*monsterBaseStatsMultiplier()) + ")\n");
					outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster15) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster15) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster15a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster15a) + "":"") + ")");
				}
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.SweetSixteen)) {
				outputText("\n<b>Tamed Monster No.16:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster16)) {
					outputText(flags[kFLAGS.TAMED_16_NAME] + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster16)*monsterBaseStatsMultiplier()) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster16a)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster16a)*monsterBaseStatsMultiplier()) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster16a)*monsterBaseStatsMultiplier()) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster16b)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster16b)*monsterBaseStatsMultiplier()) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster16b)*monsterBaseStatsMultiplier()) + ")\n");
					outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster16) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster16) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster16a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster16a) + "":"") + ")");
				}
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.HaikuPoemsWriter)) {
				outputText("\n<b>Tamed Monster No.17:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster17)) {
					outputText(flags[kFLAGS.TAMED_17_NAME] + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster17)*monsterBaseStatsMultiplier()) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster17a)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster17a)*monsterBaseStatsMultiplier()) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster17a)*monsterBaseStatsMultiplier()) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster17b)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster17b)*monsterBaseStatsMultiplier()) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster17b)*monsterBaseStatsMultiplier()) + ")\n");
					outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster17) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster17) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster17a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster17a) + "":"") + ")");
				}
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.EighteenLevelsOfHell)) {
				outputText("\n<b>Tamed Monster No.18:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster18)) {
					outputText(flags[kFLAGS.TAMED_18_NAME] + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster18)*monsterBaseStatsMultiplier()) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster18a)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster18a)*monsterBaseStatsMultiplier()) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster18a)*monsterBaseStatsMultiplier()) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster18b)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster18b)*monsterBaseStatsMultiplier()) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster18b)*monsterBaseStatsMultiplier()) + ")\n");
					outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster18) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster18) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster18a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster18a) + "":"") + ")");
				}
				else outputText("None");
			}/*
			if (player.hasPerk(PerkLib.)) {
				outputText("\n<b>Tamed Monster No.19:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster19)) {
					outputText(flags[kFLAGS.TAMED_19_NAME] + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster19)*monsterBaseStatsMultiplier()) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster19a)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster19a)*monsterBaseStatsMultiplier()) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster19a)*monsterBaseStatsMultiplier()) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster19b)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster19b)*monsterBaseStatsMultiplier()) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster19b)*monsterBaseStatsMultiplier()) + ")\n");
					outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster19) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster19) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster19a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster19a) + "":"") + ")");
				}
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.)) {
				outputText("\n<b>Tamed Monster No.20:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster20)) {
					outputText(flags[kFLAGS.TAMED_20_NAME] + "\n(Atk: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster20)*monsterBaseStatsMultiplier()) + ", Str: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster20a)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Tou: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster20a)*monsterBaseStatsMultiplier()) + ", Spe: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster20a)*monsterBaseStatsMultiplier()) + ", Int: " + Math.round(player.statusEffectv1(StatusEffects.TamedMonster20b)*monsterBaseStatsMultiplier()) + ", ");
					outputText("Wis: " + Math.round(player.statusEffectv2(StatusEffects.TamedMonster20b)*monsterBaseStatsMultiplier()) + ", Lib: " + Math.round(player.statusEffectv3(StatusEffects.TamedMonster20b)*monsterBaseStatsMultiplier()) + ")\n");
					outputText("(Spellcaster: " + (player.statusEffectv2(StatusEffects.TamedMonster20) > 0?"Yes":"No") + ", Flyer: " + (player.statusEffectv3(StatusEffects.TamedMonster20) > 0?"Yes":"No") + "" + (player.statusEffectv4(StatusEffects.TamedMonster20a) > 0?", Multiattack: " + player.statusEffectv4(StatusEffects.TamedMonster20a) + "":"") + ")");
				}
				else outputText("None");
			}*/
			if (player.hasPerk(PerkLib.MoreApes)) {
				outputText("\n<b>Tamed Monster No.A1:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster51)) outputText(flags[kFLAGS.TAMED_A1_NAME]);
				else outputText("None");
				outputText("\n<b>Tamed Monster No.A2:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster52)) outputText(flags[kFLAGS.TAMED_A2_NAME]);
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.EvenMoreApes)) {
				outputText("\n<b>Tamed Monster No.A3:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster53)) outputText(flags[kFLAGS.TAMED_A3_NAME]);
				else outputText("None");
				outputText("\n<b>Tamed Monster No.A4:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster54)) outputText(flags[kFLAGS.TAMED_A4_NAME]);
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom)) {
				outputText("\n<b>Tamed Monster No.A5:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster55)) outputText(flags[kFLAGS.TAMED_A5_NAME]);
				else outputText("None");
				outputText("\n<b>Tamed Monster No.A6:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster56)) outputText(flags[kFLAGS.TAMED_A6_NAME]);
				else outputText("None");
			}
			if (player.hasPerk(PerkLib.ThatsEnoughApes)) {
				outputText("\n<b>Tamed Monster No.A7:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster57)) outputText(flags[kFLAGS.TAMED_A7_NAME]);
				else outputText("None");
				outputText("\n<b>Tamed Monster No.A8:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster58)) outputText(flags[kFLAGS.TAMED_A8_NAME]);
				else outputText("None");
				outputText("\n<b>Tamed Monster No.A9:</b> ");
				if (player.hasStatusEffect(StatusEffects.TamedMonster59)) outputText(flags[kFLAGS.TAMED_A9_NAME]);
				else outputText("None");
			}
			menu();
			if (page == 1) {
				addButtonIfTrue(0, "No.1", curry(tamingAttemptRelease, 1, true), "You do not have Monster No.1 tamed", player.hasStatusEffect(StatusEffects.TamedMonster01), "Release Monster No.1");
				if (player.hasPerk(PerkLib.Beast02)) addButtonIfTrue(1, "No.2", curry(tamingAttemptRelease, 2, true), "You do not have Monster No.2 tamed", player.hasStatusEffect(StatusEffects.TamedMonster02), "Release Monster No.2");
				if (player.hasPerk(PerkLib.ThreeTimesATame)) addButtonIfTrue(2, "No.3", curry(tamingAttemptRelease, 3, true), "You do not have Monster No.3 tamed", player.hasStatusEffect(StatusEffects.TamedMonster03), "Release Monster No.3");
				if (player.hasPerk(PerkLib.FourthTamerOfTheApocalypse)) addButtonIfTrue(3, "No.4", curry(tamingAttemptRelease, 4, true), "You do not have Monster No.4 tamed", player.hasStatusEffect(StatusEffects.TamedMonster04), "Release Monster No.4");
				if (player.hasPerk(PerkLib.FifthTamed)) addButtonIfTrue(4, "No.5", curry(tamingAttemptRelease, 5, true), "You do not have Monster No.5 tamed", player.hasStatusEffect(StatusEffects.TamedMonster05), "Release Monster No.5");
				if (player.hasPerk(PerkLib.SicEmSix)) addButtonIfTrue(5, "No.6", curry(tamingAttemptRelease, 6, true), "You do not have Monster No.6 tamed", player.hasStatusEffect(StatusEffects.TamedMonster06), "Release Monster No.6");
				if (player.hasPerk(PerkLib.LuckyNumberTamer)) addButtonIfTrue(6, "No.7", curry(tamingAttemptRelease, 7, true), "You do not have Monster No.7 tamed", player.hasStatusEffect(StatusEffects.TamedMonster07), "Release Monster No.7");
				if (player.hasPerk(PerkLib.KaijuNo8)) addButtonIfTrue(7, "No.8", curry(tamingAttemptRelease, 8, true), "You do not have Monster No.8 tamed", player.hasStatusEffect(StatusEffects.TamedMonster08), "Release Monster No.8");
				if (player.hasPerk(PerkLib.CloudNumber9)) addButtonIfTrue(8, "No.9", curry(tamingAttemptRelease, 9, true), "You do not have Monster No.9 tamed", player.hasStatusEffect(StatusEffects.TamedMonster09), "Release Monster No.9");
				if (player.hasPerk(PerkLib.ThereIs10TypesOfTamedMonsters)) addButtonIfTrue(9, "No.10", curry(tamingAttemptRelease, 10, true), "You do not have Monster No.10 tamed", player.hasStatusEffect(StatusEffects.TamedMonster10), "Release Monster No.10");
				addButton(10, "Next", accessTamedWinionsMainMenu, page + 1);
				addButton(11, "Prev", accessTamedWinionsMainMenu, page + 2);
			}
			if (page == 2) {
				if (player.hasPerk(PerkLib.UpToEleven)) addButtonIfTrue(0, "No.11", curry(tamingAttemptRelease, 11, true), "You do not have Monster No.11 tamed", player.hasStatusEffect(StatusEffects.TamedMonster11), "Release Monster No.11");
				if (player.hasPerk(PerkLib.DirtyDozen)) addButtonIfTrue(1, "No.12", curry(tamingAttemptRelease, 12, true), "You do not have Monster No.12 tamed", player.hasStatusEffect(StatusEffects.TamedMonster12), "Release Monster No.12");
				if (player.hasPerk(PerkLib.Friday13th)) addButtonIfTrue(2, "No.13", curry(tamingAttemptRelease, 13, true), "You do not have Monster No.13 tamed", player.hasStatusEffect(StatusEffects.TamedMonster13), "Release Monster No.13");
				if (player.hasPerk(PerkLib.Lucky14)) addButtonIfTrue(3, "No.14", curry(tamingAttemptRelease, 14, true), "You do not have Monster No.14 tamed", player.hasStatusEffect(StatusEffects.TamedMonster14), "Release Monster No.14");
				if (player.hasPerk(PerkLib.YodhHeh)) addButtonIfTrue(4, "No.15", curry(tamingAttemptRelease, 15, true), "You do not have Monster No.15 tamed", player.hasStatusEffect(StatusEffects.TamedMonster15), "Release Monster No.15");
				if (player.hasPerk(PerkLib.SweetSixteen)) addButtonIfTrue(5, "No.16", curry(tamingAttemptRelease, 16, true), "You do not have Monster No.16 tamed", player.hasStatusEffect(StatusEffects.TamedMonster16), "Release Monster No.16");
				if (player.hasPerk(PerkLib.HaikuPoemsWriter)) addButtonIfTrue(6, "No.17", curry(tamingAttemptRelease, 17, true), "You do not have Monster No.17 tamed", player.hasStatusEffect(StatusEffects.TamedMonster17), "Release Monster No.17");
				if (player.hasPerk(PerkLib.EighteenLevelsOfHell)) addButtonIfTrue(7, "No.18", curry(tamingAttemptRelease, 18, true), "You do not have Monster No.18 tamed", player.hasStatusEffect(StatusEffects.TamedMonster18), "Release Monster No.18");
				addButton(10, "Next", accessTamedWinionsMainMenu, page + 1);
				addButton(11, "Prev", accessTamedWinionsMainMenu, page - 1);
			}
			if (page == 3) {
				if (player.hasPerk(PerkLib.MoreApes)) {
					addButtonIfTrue(0, "No.A1", curry(tamingAttemptRelease, 51, true), "You do not have Monster No.A1 tamed", player.hasStatusEffect(StatusEffects.TamedMonster51), "Release Monster No.A1");
					addButtonIfTrue(1, "No.A2", curry(tamingAttemptRelease, 52, true), "You do not have Monster No.A2 tamed", player.hasStatusEffect(StatusEffects.TamedMonster52), "Release Monster No.A2");
				}
				if (player.hasPerk(PerkLib.EvenMoreApes)) {
					addButtonIfTrue(2, "No.A3", curry(tamingAttemptRelease, 53, true), "You do not have Monster No.A3 tamed", player.hasStatusEffect(StatusEffects.TamedMonster53), "Release Monster No.A3");
					addButtonIfTrue(3, "No.A4", curry(tamingAttemptRelease, 54, true), "You do not have Monster No.A4 tamed", player.hasStatusEffect(StatusEffects.TamedMonster54), "Release Monster No.A4");
				}
				if (player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom)) {
					addButtonIfTrue(4, "No.A5", curry(tamingAttemptRelease, 55, true), "You do not have Monster No.A5 tamed", player.hasStatusEffect(StatusEffects.TamedMonster55), "Release Monster No.A5");
					addButtonIfTrue(5, "No.A6", curry(tamingAttemptRelease, 56, true), "You do not have Monster No.A6 tamed", player.hasStatusEffect(StatusEffects.TamedMonster56), "Release Monster No.A6");
				}
				if (player.hasPerk(PerkLib.ThatsEnoughApes)) {
					addButtonIfTrue(6, "No.A7", curry(tamingAttemptRelease, 57, true), "You do not have Monster No.A7 tamed", player.hasStatusEffect(StatusEffects.TamedMonster57), "Release Monster No.A7");
					addButtonIfTrue(7, "No.A8", curry(tamingAttemptRelease, 58, true), "You do not have Monster No.A8 tamed", player.hasStatusEffect(StatusEffects.TamedMonster58), "Release Monster No.A8");
					addButtonIfTrue(8, "No.A9", curry(tamingAttemptRelease, 59, true), "You do not have Monster No.A9 tamed", player.hasStatusEffect(StatusEffects.TamedMonster59), "Release Monster No.A9");
				}
				addButton(10, "Next", accessTamedWinionsMainMenu, page - 2);
				addButton(11, "Prev", accessTamedWinionsMainMenu, page - 1);
			}
			addButtonIfTrue(12, "Move", curry(moveTamedMonsters, 1), "You do not have Apes Together Strong OR Apest Together Strong (Ave) perk.", (player.hasPerk(PerkLib.ApesTogetherStrong) || player.hasPerk(PerkLib.ApesTogetherStrongAve)), "Move your tamed monsters from main roster to reserve roster. (for monsters intended to group with other monsters)");
			addButtonIfTrue(13, "Group", curry(groupUpTamedMonsters, 1), "You do not have Apes Together Strong OR Apest Together Strong (Ave) perk.", (player.hasPerk(PerkLib.ApesTogetherStrong) || player.hasPerk(PerkLib.ApesTogetherStrongAve)), "Group your tamed monsters.");
			addButton(14, "Back", camp.campWinionsArmySim);
		}
		public function tamingAttempt():void {
			clearOutput();
			if (playerAlreadyHaveAnyTamedMonster()) tamingAttempt2(1);
			else tamingAttemptYes();
		}
		public function tamingAttempt2(page:int = 1):void {
			menu();
			addButton(10, "Don't Tame", cleanupAfterCombat);
			addButtonIfTrue(11, "Tame", tamingAttemptYes, "Taming this monster would exceed the limit of monsters you can currently control. If you want to tame it, release another tamed monster first.", ((currentTamedMonstersCount() + currentTamedMonstersCount2()) < (currentTamingCap() + currentTamingCap2())));
			if (page == 1) {
				addButtonIfTrue(0, "Release 01", curry(tamingAttemptRelease, 1), "You do not have any tamed monster No.1", player.hasStatusEffect(StatusEffects.TamedMonster01), "Release Monster No.1");
				if (player.hasPerk(PerkLib.Beast02)) addButtonIfTrue(1, "Release 02", curry(tamingAttemptRelease, 2), "You do not have any tamed monster No.2", player.hasStatusEffect(StatusEffects.TamedMonster02), "Release Monster No.2");
				if (player.hasPerk(PerkLib.ThreeTimesATame)) addButtonIfTrue(2, "Release 03", curry(tamingAttemptRelease, 3), "You do not have any tamed monster No.3", player.hasStatusEffect(StatusEffects.TamedMonster03), "Release Monster No.3");
				if (player.hasPerk(PerkLib.FourthTamerOfTheApocalypse)) addButtonIfTrue(3, "Release 04", curry(tamingAttemptRelease, 4), "You do not have any tamed monster No.4", player.hasStatusEffect(StatusEffects.TamedMonster04), "Release Monster No.4");
				if (player.hasPerk(PerkLib.FifthTamed)) addButtonIfTrue(4, "Release 05", curry(tamingAttemptRelease, 5), "You do not have any tamed monster No.5", player.hasStatusEffect(StatusEffects.TamedMonster05), "Release Monster No.5");
				if (player.hasPerk(PerkLib.SicEmSix)) addButtonIfTrue(5, "Release 06", curry(tamingAttemptRelease, 6), "You do not have any tamed monster No.6", player.hasStatusEffect(StatusEffects.TamedMonster06), "Release Monster No.6");
				if (player.hasPerk(PerkLib.LuckyNumberTamer)) addButtonIfTrue(6, "Release 07", curry(tamingAttemptRelease, 7), "You do not have any tamed monster No.7", player.hasStatusEffect(StatusEffects.TamedMonster07), "Release Monster No.7");
				if (player.hasPerk(PerkLib.KaijuNo8)) addButtonIfTrue(7, "Release 08", curry(tamingAttemptRelease, 8), "You do not have any tamed monster No.8", player.hasStatusEffect(StatusEffects.TamedMonster08), "Release Monster No.8");
				if (player.hasPerk(PerkLib.CloudNumber9)) addButtonIfTrue(8, "Release 09", curry(tamingAttemptRelease, 9), "You do not have any tamed monster No.9", player.hasStatusEffect(StatusEffects.TamedMonster09), "Release Monster No.9");
				if (player.hasPerk(PerkLib.ThereIs10TypesOfTamedMonsters)) addButtonIfTrue(9, "Release 10", curry(tamingAttemptRelease, 10), "You do not have any tamed monster No.10", player.hasStatusEffect(StatusEffects.TamedMonster10), "Release Monster No.10");
				addButton(13, "Next", tamingAttempt2, page + 1);
				addButton(14, "Prev", tamingAttempt2, page + 2);
			}
			if (page == 2) {
				if (player.hasPerk(PerkLib.UpToEleven)) addButtonIfTrue(0, "Release 11", curry(tamingAttemptRelease, 11), "You do not have any tamed monster No.11", player.hasStatusEffect(StatusEffects.TamedMonster11), "Release Monster No.11");
				if (player.hasPerk(PerkLib.DirtyDozen)) addButtonIfTrue(1, "Release 12", curry(tamingAttemptRelease, 12), "You do not have any tamed monster No.12", player.hasStatusEffect(StatusEffects.TamedMonster12), "Release Monster No.12");
				if (player.hasPerk(PerkLib.Friday13th)) addButtonIfTrue(2, "Release 13", curry(tamingAttemptRelease, 13), "You do not have any tamed monster No.13", player.hasStatusEffect(StatusEffects.TamedMonster13), "Release Monster No.13");
				if (player.hasPerk(PerkLib.Lucky14)) addButtonIfTrue(3, "Release 14", curry(tamingAttemptRelease, 14), "You do not have any tamed monster No.14", player.hasStatusEffect(StatusEffects.TamedMonster14), "Release Monster No.14");
				if (player.hasPerk(PerkLib.YodhHeh)) addButtonIfTrue(4, "Release 15", curry(tamingAttemptRelease, 15), "You do not have any tamed monster No.15", player.hasStatusEffect(StatusEffects.TamedMonster15), "Release Monster No.15");
				if (player.hasPerk(PerkLib.SweetSixteen)) addButtonIfTrue(5, "Release 16", curry(tamingAttemptRelease, 16), "You do not have any tamed monster No.16", player.hasStatusEffect(StatusEffects.TamedMonster16), "Release Monster No.16");
				if (player.hasPerk(PerkLib.HaikuPoemsWriter)) addButtonIfTrue(6, "Release 17", curry(tamingAttemptRelease, 17), "You do not have any tamed monster No.17", player.hasStatusEffect(StatusEffects.TamedMonster17), "Release Monster No.17");
				if (player.hasPerk(PerkLib.EighteenLevelsOfHell)) addButtonIfTrue(7, "Release 18", curry(tamingAttemptRelease, 18), "You do not have any tamed monster No.18", player.hasStatusEffect(StatusEffects.TamedMonster18), "Release Monster No.18");
				//9 - "Release 19"
				addButton(13, "Next", tamingAttempt2, page + 1);
				addButton(14, "Prev", tamingAttempt2, page - 1);
			}
			if (page == 3) {
				if (player.hasPerk(PerkLib.MoreApes)) {
					addButtonIfTrue(2, "Release A1", curry(tamingAttemptRelease, 51), "You do not have any tamed monster No.A1", player.hasStatusEffect(StatusEffects.TamedMonster51), "Release Monster No.A1");
					addButtonIfTrue(3, "Release A2", curry(tamingAttemptRelease, 52), "You do not have any tamed monster No.A2", player.hasStatusEffect(StatusEffects.TamedMonster52), "Release Monster No.A2");
				}
				if (player.hasPerk(PerkLib.EvenMoreApes)) {
					addButtonIfTrue(4, "Release A3", curry(tamingAttemptRelease, 53), "You do not have any tamed monster No.A3", player.hasStatusEffect(StatusEffects.TamedMonster53), "Release Monster No.A3");
					addButtonIfTrue(5, "Release A4", curry(tamingAttemptRelease, 54), "You do not have any tamed monster No.A4", player.hasStatusEffect(StatusEffects.TamedMonster54), "Release Monster No.A4");
				}
				if (player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom)) {
					addButtonIfTrue(6, "Release A5", curry(tamingAttemptRelease, 55), "You do not have any tamed monster No.A5", player.hasStatusEffect(StatusEffects.TamedMonster55), "Release Monster No.A5");
					addButtonIfTrue(7, "Release A6", curry(tamingAttemptRelease, 56), "You do not have any tamed monster No.A6", player.hasStatusEffect(StatusEffects.TamedMonster56), "Release Monster No.A6");
				}
				if (player.hasPerk(PerkLib.ThatsEnoughApes)) {
					addButtonIfTrue(8, "Release A7", curry(tamingAttemptRelease, 57), "You do not have any tamed monster No.A7", player.hasStatusEffect(StatusEffects.TamedMonster57), "Release Monster No.A7");
					addButtonIfTrue(9, "Release A8", curry(tamingAttemptRelease, 58), "You do not have any tamed monster No.A8", player.hasStatusEffect(StatusEffects.TamedMonster58), "Release Monster No.A8");
					addButtonIfTrue(10, "Release A9", curry(tamingAttemptRelease, 59), "You do not have any tamed monster No.A9", player.hasStatusEffect(StatusEffects.TamedMonster59), "Release Monster No.A9");
				}
				addButton(13, "Next", tamingAttempt2, page - 2);
				addButton(14, "Prev", tamingAttempt2, page - 1);
			}
		}
		public function tamingAttemptYes():void {
			outputText("With [themonster] weakened, you deftly approach, attempting to tame it. Avoiding any chance of harm, you put your skills to the test, using every trick and tool at your disposal to subdue [monster him], turning him into a manageable companion. ");
			if (playerWisdomCheck() > monsterWisdomCheck()) {
				outputText("Fortunately, after some effort, you manage to successfully claim a new ally—for now, at least.");
				var onlyOneTamingAtTime:Boolean = false;
				if (!player.hasStatusEffect(StatusEffects.TamedMonster01)) {
					flags[kFLAGS.TAMED_01_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster01, monster.weaponAttack, 0, 0, 0);
					player.createStatusEffect(StatusEffects.TamedMonster01a, monster.strStat.core.value, monster.touStat.core.value, monster.speStat.core.value, 0);
					player.createStatusEffect(StatusEffects.TamedMonster01b, monster.intStat.core.value, monster.wisStat.core.value, monster.libStat.core.value, 0);
					if (monster.magicuser) player.addStatusValue(StatusEffects.TamedMonster01, 2, 1);
					if (monster.flyer) player.addStatusValue(StatusEffects.TamedMonster01, 3, 1);
					if (monster.meleemultiatks > 1) player.addStatusValue(StatusEffects.TamedMonster01a, 4, monster.meleemultiatks);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster02) && !onlyOneTamingAtTime) {
					flags[kFLAGS.TAMED_02_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster02, monster.weaponAttack, 0, 0, 0);
					player.createStatusEffect(StatusEffects.TamedMonster02a, monster.strStat.core.value, monster.touStat.core.value, monster.speStat.core.value, 0);
					player.createStatusEffect(StatusEffects.TamedMonster02b, monster.intStat.core.value, monster.wisStat.core.value, monster.libStat.core.value, 0);
					if (monster.magicuser) player.addStatusValue(StatusEffects.TamedMonster02, 2, 1);
					if (monster.flyer) player.addStatusValue(StatusEffects.TamedMonster02, 3, 1);
					if (monster.meleemultiatks > 1) player.addStatusValue(StatusEffects.TamedMonster02a, 4, monster.meleemultiatks);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster03) && !onlyOneTamingAtTime && (currentTamedMonstersCount() < currentTamingCap())) {
					flags[kFLAGS.TAMED_03_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster03, monster.weaponAttack, 0, 0, 0);
					player.createStatusEffect(StatusEffects.TamedMonster03a, monster.strStat.core.value, monster.touStat.core.value, monster.speStat.core.value, 0);
					player.createStatusEffect(StatusEffects.TamedMonster03b, monster.intStat.core.value, monster.wisStat.core.value, monster.libStat.core.value, 0);
					if (monster.magicuser) player.addStatusValue(StatusEffects.TamedMonster03, 2, 1);
					if (monster.flyer) player.addStatusValue(StatusEffects.TamedMonster03, 3, 1);
					if (monster.meleemultiatks > 1) player.addStatusValue(StatusEffects.TamedMonster03a, 4, monster.meleemultiatks);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster04) && !onlyOneTamingAtTime && (currentTamedMonstersCount() < currentTamingCap())) {
					flags[kFLAGS.TAMED_04_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster04, monster.weaponAttack, 0, 0, 0);
					player.createStatusEffect(StatusEffects.TamedMonster04a, monster.strStat.core.value, monster.touStat.core.value, monster.speStat.core.value, 0);
					player.createStatusEffect(StatusEffects.TamedMonster04b, monster.intStat.core.value, monster.wisStat.core.value, monster.libStat.core.value, 0);
					if (monster.magicuser) player.addStatusValue(StatusEffects.TamedMonster04, 2, 1);
					if (monster.flyer) player.addStatusValue(StatusEffects.TamedMonster04, 3, 1);
					if (monster.meleemultiatks > 1) player.addStatusValue(StatusEffects.TamedMonster04a, 4, monster.meleemultiatks);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster05) && !onlyOneTamingAtTime && (currentTamedMonstersCount() < currentTamingCap())) {
					flags[kFLAGS.TAMED_05_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster05, monster.weaponAttack, 0, 0, 0);
					player.createStatusEffect(StatusEffects.TamedMonster05a, monster.strStat.core.value, monster.touStat.core.value, monster.speStat.core.value, 0);
					player.createStatusEffect(StatusEffects.TamedMonster05b, monster.intStat.core.value, monster.wisStat.core.value, monster.libStat.core.value, 0);
					if (monster.magicuser) player.addStatusValue(StatusEffects.TamedMonster05, 2, 1);
					if (monster.flyer) player.addStatusValue(StatusEffects.TamedMonster05, 3, 1);
					if (monster.meleemultiatks > 1) player.addStatusValue(StatusEffects.TamedMonster05a, 4, monster.meleemultiatks);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster06) && !onlyOneTamingAtTime && (currentTamedMonstersCount() < currentTamingCap())) {
					flags[kFLAGS.TAMED_06_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster06, monster.weaponAttack, 0, 0, 0);
					player.createStatusEffect(StatusEffects.TamedMonster06a, monster.strStat.core.value, monster.touStat.core.value, monster.speStat.core.value, 0);
					player.createStatusEffect(StatusEffects.TamedMonster06b, monster.intStat.core.value, monster.wisStat.core.value, monster.libStat.core.value, 0);
					if (monster.magicuser) player.addStatusValue(StatusEffects.TamedMonster06, 2, 1);
					if (monster.flyer) player.addStatusValue(StatusEffects.TamedMonster06, 3, 1);
					if (monster.meleemultiatks > 1) player.addStatusValue(StatusEffects.TamedMonster06a, 4, monster.meleemultiatks);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster07) && !onlyOneTamingAtTime && (currentTamedMonstersCount() < currentTamingCap())) {
					flags[kFLAGS.TAMED_07_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster07, monster.weaponAttack, 0, 0, 0);
					player.createStatusEffect(StatusEffects.TamedMonster07a, monster.strStat.core.value, monster.touStat.core.value, monster.speStat.core.value, 0);
					player.createStatusEffect(StatusEffects.TamedMonster07b, monster.intStat.core.value, monster.wisStat.core.value, monster.libStat.core.value, 0);
					if (monster.magicuser) player.addStatusValue(StatusEffects.TamedMonster07, 2, 1);
					if (monster.flyer) player.addStatusValue(StatusEffects.TamedMonster07, 3, 1);
					if (monster.meleemultiatks > 1) player.addStatusValue(StatusEffects.TamedMonster07a, 4, monster.meleemultiatks);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster08) && !onlyOneTamingAtTime && (currentTamedMonstersCount() < currentTamingCap())) {
					flags[kFLAGS.TAMED_08_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster08, monster.weaponAttack, 0, 0, 0);
					player.createStatusEffect(StatusEffects.TamedMonster08a, monster.strStat.core.value, monster.touStat.core.value, monster.speStat.core.value, 0);
					player.createStatusEffect(StatusEffects.TamedMonster08b, monster.intStat.core.value, monster.wisStat.core.value, monster.libStat.core.value, 0);
					if (monster.magicuser) player.addStatusValue(StatusEffects.TamedMonster08, 2, 1);
					if (monster.flyer) player.addStatusValue(StatusEffects.TamedMonster08, 3, 1);
					if (monster.meleemultiatks > 1) player.addStatusValue(StatusEffects.TamedMonster08a, 4, monster.meleemultiatks);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster09) && !onlyOneTamingAtTime && (currentTamedMonstersCount() < currentTamingCap())) {
					flags[kFLAGS.TAMED_09_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster09, monster.weaponAttack, 0, 0, 0);
					player.createStatusEffect(StatusEffects.TamedMonster09a, monster.strStat.core.value, monster.touStat.core.value, monster.speStat.core.value, 0);
					player.createStatusEffect(StatusEffects.TamedMonster09b, monster.intStat.core.value, monster.wisStat.core.value, monster.libStat.core.value, 0);
					if (monster.magicuser) player.addStatusValue(StatusEffects.TamedMonster09, 2, 1);
					if (monster.flyer) player.addStatusValue(StatusEffects.TamedMonster09, 3, 1);
					if (monster.meleemultiatks > 1) player.addStatusValue(StatusEffects.TamedMonster09a, 4, monster.meleemultiatks);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster10) && !onlyOneTamingAtTime && (currentTamedMonstersCount() < currentTamingCap())) {
					flags[kFLAGS.TAMED_10_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster10, monster.weaponAttack, 0, 0, 0);
					player.createStatusEffect(StatusEffects.TamedMonster10a, monster.strStat.core.value, monster.touStat.core.value, monster.speStat.core.value, 0);
					player.createStatusEffect(StatusEffects.TamedMonster10b, monster.intStat.core.value, monster.wisStat.core.value, monster.libStat.core.value, 0);
					if (monster.magicuser) player.addStatusValue(StatusEffects.TamedMonster10, 2, 1);
					if (monster.flyer) player.addStatusValue(StatusEffects.TamedMonster10, 3, 1);
					if (monster.meleemultiatks > 1) player.addStatusValue(StatusEffects.TamedMonster10a, 4, monster.meleemultiatks);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster11) && !onlyOneTamingAtTime && (currentTamedMonstersCount() < currentTamingCap())) {
					flags[kFLAGS.TAMED_11_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster11, monster.weaponAttack, 0, 0, 0);
					player.createStatusEffect(StatusEffects.TamedMonster11a, monster.strStat.core.value, monster.touStat.core.value, monster.speStat.core.value, 0);
					player.createStatusEffect(StatusEffects.TamedMonster11b, monster.intStat.core.value, monster.wisStat.core.value, monster.libStat.core.value, 0);
					if (monster.magicuser) player.addStatusValue(StatusEffects.TamedMonster11, 2, 1);
					if (monster.flyer) player.addStatusValue(StatusEffects.TamedMonster11, 3, 1);
					if (monster.meleemultiatks > 1) player.addStatusValue(StatusEffects.TamedMonster11a, 4, monster.meleemultiatks);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster12) && !onlyOneTamingAtTime && (currentTamedMonstersCount() < currentTamingCap())) {
					flags[kFLAGS.TAMED_12_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster12, monster.weaponAttack, 0, 0, 0);
					player.createStatusEffect(StatusEffects.TamedMonster12a, monster.strStat.core.value, monster.touStat.core.value, monster.speStat.core.value, 0);
					player.createStatusEffect(StatusEffects.TamedMonster12b, monster.intStat.core.value, monster.wisStat.core.value, monster.libStat.core.value, 0);
					if (monster.magicuser) player.addStatusValue(StatusEffects.TamedMonster12, 2, 1);
					if (monster.flyer) player.addStatusValue(StatusEffects.TamedMonster12, 3, 1);
					if (monster.meleemultiatks > 1) player.addStatusValue(StatusEffects.TamedMonster12a, 4, monster.meleemultiatks);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster13) && !onlyOneTamingAtTime && (currentTamedMonstersCount() < currentTamingCap())) {
					flags[kFLAGS.TAMED_13_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster13, monster.weaponAttack, 0, 0, 0);
					player.createStatusEffect(StatusEffects.TamedMonster13a, monster.strStat.core.value, monster.touStat.core.value, monster.speStat.core.value, 0);
					player.createStatusEffect(StatusEffects.TamedMonster13b, monster.intStat.core.value, monster.wisStat.core.value, monster.libStat.core.value, 0);
					if (monster.magicuser) player.addStatusValue(StatusEffects.TamedMonster13, 2, 1);
					if (monster.flyer) player.addStatusValue(StatusEffects.TamedMonster13, 3, 1);
					if (monster.meleemultiatks > 1) player.addStatusValue(StatusEffects.TamedMonster13a, 4, monster.meleemultiatks);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster14) && !onlyOneTamingAtTime && (currentTamedMonstersCount() < currentTamingCap())) {
					flags[kFLAGS.TAMED_14_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster14, monster.weaponAttack, 0, 0, 0);
					player.createStatusEffect(StatusEffects.TamedMonster14a, monster.strStat.core.value, monster.touStat.core.value, monster.speStat.core.value, 0);
					player.createStatusEffect(StatusEffects.TamedMonster14b, monster.intStat.core.value, monster.wisStat.core.value, monster.libStat.core.value, 0);
					if (monster.magicuser) player.addStatusValue(StatusEffects.TamedMonster14, 2, 1);
					if (monster.flyer) player.addStatusValue(StatusEffects.TamedMonster14, 3, 1);
					if (monster.meleemultiatks > 1) player.addStatusValue(StatusEffects.TamedMonster14a, 4, monster.meleemultiatks);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster15) && !onlyOneTamingAtTime && (currentTamedMonstersCount() < currentTamingCap())) {
					flags[kFLAGS.TAMED_15_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster15, monster.weaponAttack, 0, 0, 0);
					player.createStatusEffect(StatusEffects.TamedMonster15a, monster.strStat.core.value, monster.touStat.core.value, monster.speStat.core.value, 0);
					player.createStatusEffect(StatusEffects.TamedMonster15b, monster.intStat.core.value, monster.wisStat.core.value, monster.libStat.core.value, 0);
					if (monster.magicuser) player.addStatusValue(StatusEffects.TamedMonster15, 2, 1);
					if (monster.flyer) player.addStatusValue(StatusEffects.TamedMonster15, 3, 1);
					if (monster.meleemultiatks > 1) player.addStatusValue(StatusEffects.TamedMonster15a, 4, monster.meleemultiatks);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster16) && !onlyOneTamingAtTime && (currentTamedMonstersCount() < currentTamingCap())) {
					flags[kFLAGS.TAMED_16_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster16, monster.weaponAttack, 0, 0, 0);
					player.createStatusEffect(StatusEffects.TamedMonster16a, monster.strStat.core.value, monster.touStat.core.value, monster.speStat.core.value, 0);
					player.createStatusEffect(StatusEffects.TamedMonster16b, monster.intStat.core.value, monster.wisStat.core.value, monster.libStat.core.value, 0);
					if (monster.magicuser) player.addStatusValue(StatusEffects.TamedMonster16, 2, 1);
					if (monster.flyer) player.addStatusValue(StatusEffects.TamedMonster16, 3, 1);
					if (monster.meleemultiatks > 1) player.addStatusValue(StatusEffects.TamedMonster16a, 4, monster.meleemultiatks);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster17) && !onlyOneTamingAtTime && (currentTamedMonstersCount() < currentTamingCap())) {
					flags[kFLAGS.TAMED_17_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster17, monster.weaponAttack, 0, 0, 0);
					player.createStatusEffect(StatusEffects.TamedMonster17a, monster.strStat.core.value, monster.touStat.core.value, monster.speStat.core.value, 0);
					player.createStatusEffect(StatusEffects.TamedMonster17b, monster.intStat.core.value, monster.wisStat.core.value, monster.libStat.core.value, 0);
					if (monster.magicuser) player.addStatusValue(StatusEffects.TamedMonster17, 2, 1);
					if (monster.flyer) player.addStatusValue(StatusEffects.TamedMonster17, 3, 1);
					if (monster.meleemultiatks > 1) player.addStatusValue(StatusEffects.TamedMonster17a, 4, monster.meleemultiatks);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster18) && !onlyOneTamingAtTime && (currentTamedMonstersCount() < currentTamingCap())) {
					flags[kFLAGS.TAMED_18_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster18, monster.weaponAttack, 0, 0, 0);
					player.createStatusEffect(StatusEffects.TamedMonster18a, monster.strStat.core.value, monster.touStat.core.value, monster.speStat.core.value, 0);
					player.createStatusEffect(StatusEffects.TamedMonster18b, monster.intStat.core.value, monster.wisStat.core.value, monster.libStat.core.value, 0);
					if (monster.magicuser) player.addStatusValue(StatusEffects.TamedMonster18, 2, 1);
					if (monster.flyer) player.addStatusValue(StatusEffects.TamedMonster18, 3, 1);
					if (monster.meleemultiatks > 1) player.addStatusValue(StatusEffects.TamedMonster18a, 4, monster.meleemultiatks);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster51) && !onlyOneTamingAtTime) {
					flags[kFLAGS.TAMED_A1_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster51, 0, 0, 0, 0);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster52) && !onlyOneTamingAtTime) {
					flags[kFLAGS.TAMED_A2_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster52, 0, 0, 0, 0);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster53) && !onlyOneTamingAtTime) {
					flags[kFLAGS.TAMED_A3_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster53, 0, 0, 0, 0);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster54) && !onlyOneTamingAtTime) {
					flags[kFLAGS.TAMED_A4_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster54, 0, 0, 0, 0);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster55) && !onlyOneTamingAtTime) {
					flags[kFLAGS.TAMED_A5_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster55, 0, 0, 0, 0);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster56) && !onlyOneTamingAtTime) {
					flags[kFLAGS.TAMED_A6_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster56, 0, 0, 0, 0);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster57) && !onlyOneTamingAtTime) {
					flags[kFLAGS.TAMED_A7_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster57, 0, 0, 0, 0);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster58) && !onlyOneTamingAtTime) {
					flags[kFLAGS.TAMED_A8_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster58, 0, 0, 0, 0);
					onlyOneTamingAtTime = true;
				}
				if (!player.hasStatusEffect(StatusEffects.TamedMonster59) && !onlyOneTamingAtTime) {
					flags[kFLAGS.TAMED_A9_NAME] = monster.short;
					player.createStatusEffect(StatusEffects.TamedMonster59, 0, 0, 0, 0);
					onlyOneTamingAtTime = true;
				}
				retrycount = 0;
			}
			else {
				if (player.hasPerk(PerkLib.TheHopelessHandler) && retrycount < 1) {
					if (player.hasPerk(PerkLib.TheDesperateDegenerate) && retrycount < 2) {
						if (player.hasPerk(PerkLib.TheLoveableLoser) && retrycount < 3) {
							retrycount = 3;
							tamingAttempt();
						}
						else {
							retrycount = 2;
							tamingAttempt();
						}
					}
					else {
						retrycount = 1;
						tamingAttempt();
					}
				}
				else outputText("Yet, despite your efforts, [themonster] refuses to back down and scampers off before you can establish any rapport.");
			}
			cleanupAfterCombat();
		}
		public function moveTamedMonsters(page:int = 1):void {
			clearOutput();
			outputText("Which one tamed monsters you decide to move from main roster to reserve roster?\n\n");
			menu();
			if (page == 1) {
				addButtonIfTrue(0, "-1-", curry(moveTamedMonsters2, 1, 01), "You do not have Monster No.1 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster01) && player.statusEffectv4(StatusEffects.TamedMonster01) == 0), "Move monster from slot 1.");
				addButtonIfTrue(1, "-2-", curry(moveTamedMonsters2, 1, 02), "You do not have Monster No.2 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster02) && player.statusEffectv4(StatusEffects.TamedMonster02) == 0), "Move monster from slot 2.");
				addButtonIfTrue(2, "-3-", curry(moveTamedMonsters2, 1, 03), "You do not have Monster No.3 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster03) && player.statusEffectv4(StatusEffects.TamedMonster03) == 0), "Move monster from slot 3.");
				addButtonIfTrue(3, "-4-", curry(moveTamedMonsters2, 1, 04), "You do not have Monster No.4 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster04) && player.statusEffectv4(StatusEffects.TamedMonster04) == 0), "Move monster from slot 4.");
				addButtonIfTrue(4, "-5-", curry(moveTamedMonsters2, 1, 05), "You do not have Monster No.5 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster05) && player.statusEffectv4(StatusEffects.TamedMonster05) == 0), "Move monster from slot 5.");
				addButtonIfTrue(5, "-6-", curry(moveTamedMonsters2, 1, 06), "You do not have Monster No.6 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster06) && player.statusEffectv4(StatusEffects.TamedMonster06) == 0), "Move monster from slot 6.");
				addButtonIfTrue(6, "-7-", curry(moveTamedMonsters2, 1, 07), "You do not have Monster No.7 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster07) && player.statusEffectv4(StatusEffects.TamedMonster07) == 0), "Move monster from slot 7.");
				addButtonIfTrue(7, "-8-", curry(moveTamedMonsters2, 1, 08), "You do not have Monster No.8 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster08) && player.statusEffectv4(StatusEffects.TamedMonster08) == 0), "Move monster from slot 8.");
				addButtonIfTrue(8, "-9-", curry(moveTamedMonsters2, 1, 09), "You do not have Monster No.9 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster09) && player.statusEffectv4(StatusEffects.TamedMonster09) == 0), "Move monster from slot 9.");
				addButtonIfTrue(9, "-10-", curry(moveTamedMonsters2, 1, 10), "You do not have Monster No.10 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster10) && player.statusEffectv4(StatusEffects.TamedMonster10) == 0), "Move monster from slot 10.");
				addButton(12, "Next", moveTamedMonsters, page + 1);
				//addButton(13, "Prev", moveTamedMonsters, page + 2);
			}
			if (page == 2) {
				addButtonIfTrue(0, "-11-", curry(moveTamedMonsters2, 1, 11), "You do not have Monster No.11 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster11) && player.statusEffectv4(StatusEffects.TamedMonster11) == 0), "Move monster from slot 11.");
				addButtonIfTrue(1, "-12-", curry(moveTamedMonsters2, 1, 12), "You do not have Monster No.12 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster12) && player.statusEffectv4(StatusEffects.TamedMonster12) == 0), "Move monster from slot 12.");
				addButtonIfTrue(2, "-13-", curry(moveTamedMonsters2, 1, 13), "You do not have Monster No.13 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster13) && player.statusEffectv4(StatusEffects.TamedMonster13) == 0), "Move monster from slot 13.");
				addButtonIfTrue(3, "-14-", curry(moveTamedMonsters2, 1, 14), "You do not have Monster No.14 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster14) && player.statusEffectv4(StatusEffects.TamedMonster14) == 0), "Move monster from slot 14.");
				addButtonIfTrue(4, "-15-", curry(moveTamedMonsters2, 1, 15), "You do not have Monster No.15 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster15) && player.statusEffectv4(StatusEffects.TamedMonster15) == 0), "Move monster from slot 15.");
				addButtonIfTrue(5, "-16-", curry(moveTamedMonsters2, 1, 16), "You do not have Monster No.16 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster16) && player.statusEffectv4(StatusEffects.TamedMonster16) == 0), "Move monster from slot 16.");
				addButtonIfTrue(6, "-17-", curry(moveTamedMonsters2, 1, 17), "You do not have Monster No.17 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster17) && player.statusEffectv4(StatusEffects.TamedMonster17) == 0), "Move monster from slot 17.");
				addButtonIfTrue(7, "-18-", curry(moveTamedMonsters2, 1, 18), "You do not have Monster No.18 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster18) && player.statusEffectv4(StatusEffects.TamedMonster18) == 0), "Move monster from slot 18.");
				//addButton(12, "Next", moveTamedMonsters, page + 1);
				addButton(13, "Prev", moveTamedMonsters, page - 1);
			}
			if (page == 3) {
				//addButton(12, "Next", moveTamedMonsters, page - 2);
				addButton(13, "Prev", moveTamedMonsters, page - 1);
			}
			addButton(14, "Back", accessTamedWinionsMainMenu, 1);
		}
		public function moveTamedMonsters2(page:Number, tameMonA:Number):void {//strona, z którego slotu
			menu();
			if (tameMonA == 01) {
				addButton(1, "-A1-", curry(moveTamedMonsters3, 1, 1, 1, flags[kFLAGS.TAMED_01_NAME])).hint("Move monster to slot A1.");
				addButton(2, "-A2-", curry(moveTamedMonsters3, 1, 2, 1, flags[kFLAGS.TAMED_01_NAME])).hint("Move monster to slot A2.");
				addButtonIfTrue(3, "-A3-",  curry(moveTamedMonsters3, 1, 3, 1, flags[kFLAGS.TAMED_01_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A3.");
				addButtonIfTrue(4, "-A4-",  curry(moveTamedMonsters3, 1, 4, 1, flags[kFLAGS.TAMED_01_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A4.");
				addButtonIfTrue(5, "-A5-",  curry(moveTamedMonsters3, 1, 5, 1, flags[kFLAGS.TAMED_01_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A5.");
				addButtonIfTrue(6, "-A6-",  curry(moveTamedMonsters3, 1, 6, 1, flags[kFLAGS.TAMED_01_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A6.");
				addButtonIfTrue(7, "-A7-",  curry(moveTamedMonsters3, 1, 7, 1, flags[kFLAGS.TAMED_01_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A7.");
				addButtonIfTrue(8, "-A8-",  curry(moveTamedMonsters3, 1, 8, 1, flags[kFLAGS.TAMED_01_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A8.");
				addButtonIfTrue(9, "-A9-",  curry(moveTamedMonsters3, 1, 9, 1, flags[kFLAGS.TAMED_01_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A9.");
			}
			if (tameMonA == 02) {
				addButton(1, "-A1-", curry(moveTamedMonsters3, 1, 1, 2, flags[kFLAGS.TAMED_02_NAME])).hint("Move monster to slot A1.");
				addButton(2, "-A2-", curry(moveTamedMonsters3, 1, 2, 2, flags[kFLAGS.TAMED_02_NAME])).hint("Move monster to slot A2.");
				addButtonIfTrue(3, "-A3-",  curry(moveTamedMonsters3, 1, 3, 2, flags[kFLAGS.TAMED_02_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A3.");
				addButtonIfTrue(4, "-A4-",  curry(moveTamedMonsters3, 1, 4, 2, flags[kFLAGS.TAMED_02_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A4.");
				addButtonIfTrue(5, "-A5-",  curry(moveTamedMonsters3, 1, 5, 2, flags[kFLAGS.TAMED_02_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A5.");
				addButtonIfTrue(6, "-A6-",  curry(moveTamedMonsters3, 1, 6, 2, flags[kFLAGS.TAMED_02_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A6.");
				addButtonIfTrue(7, "-A7-",  curry(moveTamedMonsters3, 1, 7, 2, flags[kFLAGS.TAMED_02_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A7.");
				addButtonIfTrue(8, "-A8-",  curry(moveTamedMonsters3, 1, 8, 2, flags[kFLAGS.TAMED_02_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A8.");
				addButtonIfTrue(9, "-A9-",  curry(moveTamedMonsters3, 1, 9, 2, flags[kFLAGS.TAMED_02_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A9.");
			}
			if (tameMonA == 03) {
				addButton(1, "-A1-", curry(moveTamedMonsters3, 1, 1, 3, flags[kFLAGS.TAMED_03_NAME])).hint("Move monster to slot A1.");
				addButton(2, "-A2-", curry(moveTamedMonsters3, 1, 2, 3, flags[kFLAGS.TAMED_03_NAME])).hint("Move monster to slot A2.");
				addButtonIfTrue(3, "-A3-",  curry(moveTamedMonsters3, 1, 3, 3, flags[kFLAGS.TAMED_03_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A3.");
				addButtonIfTrue(4, "-A4-",  curry(moveTamedMonsters3, 1, 4, 3, flags[kFLAGS.TAMED_03_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A4.");
				addButtonIfTrue(5, "-A5-",  curry(moveTamedMonsters3, 1, 5, 3, flags[kFLAGS.TAMED_03_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A5.");
				addButtonIfTrue(6, "-A6-",  curry(moveTamedMonsters3, 1, 6, 3, flags[kFLAGS.TAMED_03_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A6.");
				addButtonIfTrue(7, "-A7-",  curry(moveTamedMonsters3, 1, 7, 3, flags[kFLAGS.TAMED_03_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A7.");
				addButtonIfTrue(8, "-A8-",  curry(moveTamedMonsters3, 1, 8, 3, flags[kFLAGS.TAMED_03_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A8.");
				addButtonIfTrue(9, "-A9-",  curry(moveTamedMonsters3, 1, 9, 3, flags[kFLAGS.TAMED_03_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A9.");
			}
			if (tameMonA == 04) {
				addButton(1, "-A1-", curry(moveTamedMonsters3, 1, 1, 4, flags[kFLAGS.TAMED_04_NAME])).hint("Move monster to slot A1.");
				addButton(2, "-A2-", curry(moveTamedMonsters3, 1, 2, 4, flags[kFLAGS.TAMED_04_NAME])).hint("Move monster to slot A2.");
				addButtonIfTrue(3, "-A3-",  curry(moveTamedMonsters3, 1, 3, 4, flags[kFLAGS.TAMED_04_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A3.");
				addButtonIfTrue(4, "-A4-",  curry(moveTamedMonsters3, 1, 4, 4, flags[kFLAGS.TAMED_04_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A4.");
				addButtonIfTrue(5, "-A5-",  curry(moveTamedMonsters3, 1, 5, 4, flags[kFLAGS.TAMED_04_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A5.");
				addButtonIfTrue(6, "-A6-",  curry(moveTamedMonsters3, 1, 6, 4, flags[kFLAGS.TAMED_04_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A6.");
				addButtonIfTrue(7, "-A7-",  curry(moveTamedMonsters3, 1, 7, 4, flags[kFLAGS.TAMED_04_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A7.");
				addButtonIfTrue(8, "-A8-",  curry(moveTamedMonsters3, 1, 8, 4, flags[kFLAGS.TAMED_04_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A8.");
				addButtonIfTrue(9, "-A9-",  curry(moveTamedMonsters3, 1, 9, 4, flags[kFLAGS.TAMED_04_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A9.");
			}
			if (tameMonA == 05) {
				addButton(1, "-A1-", curry(moveTamedMonsters3, 1, 1, 5, flags[kFLAGS.TAMED_05_NAME])).hint("Move monster to slot A1.");
				addButton(2, "-A2-", curry(moveTamedMonsters3, 1, 2, 5, flags[kFLAGS.TAMED_05_NAME])).hint("Move monster to slot A2.");
				addButtonIfTrue(3, "-A3-",  curry(moveTamedMonsters3, 1, 3, 5, flags[kFLAGS.TAMED_05_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A3.");
				addButtonIfTrue(4, "-A4-",  curry(moveTamedMonsters3, 1, 4, 5, flags[kFLAGS.TAMED_05_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A4.");
				addButtonIfTrue(5, "-A5-",  curry(moveTamedMonsters3, 1, 5, 5, flags[kFLAGS.TAMED_05_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A5.");
				addButtonIfTrue(6, "-A6-",  curry(moveTamedMonsters3, 1, 6, 5, flags[kFLAGS.TAMED_05_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A6.");
				addButtonIfTrue(7, "-A7-",  curry(moveTamedMonsters3, 1, 7, 5, flags[kFLAGS.TAMED_05_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A7.");
				addButtonIfTrue(8, "-A8-",  curry(moveTamedMonsters3, 1, 8, 5, flags[kFLAGS.TAMED_05_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A8.");
				addButtonIfTrue(9, "-A9-",  curry(moveTamedMonsters3, 1, 9, 5, flags[kFLAGS.TAMED_05_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A9.");
			}
			if (tameMonA == 06) {
				addButton(1, "-A1-", curry(moveTamedMonsters3, 1, 1, 6, flags[kFLAGS.TAMED_06_NAME])).hint("Move monster to slot A1.");
				addButton(2, "-A2-", curry(moveTamedMonsters3, 1, 2, 6, flags[kFLAGS.TAMED_06_NAME])).hint("Move monster to slot A2.");
				addButtonIfTrue(3, "-A3-",  curry(moveTamedMonsters3, 1, 3, 6, flags[kFLAGS.TAMED_06_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A3.");
				addButtonIfTrue(4, "-A4-",  curry(moveTamedMonsters3, 1, 4, 6, flags[kFLAGS.TAMED_06_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A4.");
				addButtonIfTrue(5, "-A5-",  curry(moveTamedMonsters3, 1, 5, 6, flags[kFLAGS.TAMED_06_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A5.");
				addButtonIfTrue(6, "-A6-",  curry(moveTamedMonsters3, 1, 6, 6, flags[kFLAGS.TAMED_06_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A6.");
				addButtonIfTrue(7, "-A7-",  curry(moveTamedMonsters3, 1, 7, 6, flags[kFLAGS.TAMED_06_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A7.");
				addButtonIfTrue(8, "-A8-",  curry(moveTamedMonsters3, 1, 8, 6, flags[kFLAGS.TAMED_06_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A8.");
				addButtonIfTrue(9, "-A9-",  curry(moveTamedMonsters3, 1, 9, 6, flags[kFLAGS.TAMED_06_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A9.");
			}
			if (tameMonA == 07) {
				addButton(1, "-A1-", curry(moveTamedMonsters3, 1, 1, 7, flags[kFLAGS.TAMED_07_NAME])).hint("Move monster to slot A1.");
				addButton(2, "-A2-", curry(moveTamedMonsters3, 1, 2, 7, flags[kFLAGS.TAMED_07_NAME])).hint("Move monster to slot A2.");
				addButtonIfTrue(3, "-A3-",  curry(moveTamedMonsters3, 1, 3, 7, flags[kFLAGS.TAMED_07_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A3.");
				addButtonIfTrue(4, "-A4-",  curry(moveTamedMonsters3, 1, 4, 7, flags[kFLAGS.TAMED_07_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A4.");
				addButtonIfTrue(5, "-A5-",  curry(moveTamedMonsters3, 1, 5, 7, flags[kFLAGS.TAMED_07_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A5.");
				addButtonIfTrue(6, "-A6-",  curry(moveTamedMonsters3, 1, 6, 7, flags[kFLAGS.TAMED_07_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A6.");
				addButtonIfTrue(7, "-A7-",  curry(moveTamedMonsters3, 1, 7, 7, flags[kFLAGS.TAMED_07_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A7.");
				addButtonIfTrue(8, "-A8-",  curry(moveTamedMonsters3, 1, 8, 7, flags[kFLAGS.TAMED_07_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A8.");
				addButtonIfTrue(9, "-A9-",  curry(moveTamedMonsters3, 1, 9, 7, flags[kFLAGS.TAMED_07_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A9.");
			}
			if (tameMonA == 08) {
				addButton(1, "-A1-", curry(moveTamedMonsters3, 1, 1, 8, flags[kFLAGS.TAMED_08_NAME])).hint("Move monster to slot A1.");
				addButton(2, "-A2-", curry(moveTamedMonsters3, 1, 2, 8, flags[kFLAGS.TAMED_08_NAME])).hint("Move monster to slot A2.");
				addButtonIfTrue(3, "-A3-",  curry(moveTamedMonsters3, 1, 3, 8, flags[kFLAGS.TAMED_08_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A3.");
				addButtonIfTrue(4, "-A4-",  curry(moveTamedMonsters3, 1, 4, 8, flags[kFLAGS.TAMED_08_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A4.");
				addButtonIfTrue(5, "-A5-",  curry(moveTamedMonsters3, 1, 5, 8, flags[kFLAGS.TAMED_08_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A5.");
				addButtonIfTrue(6, "-A6-",  curry(moveTamedMonsters3, 1, 6, 8, flags[kFLAGS.TAMED_08_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A6.");
				addButtonIfTrue(7, "-A7-",  curry(moveTamedMonsters3, 1, 7, 8, flags[kFLAGS.TAMED_08_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A7.");
				addButtonIfTrue(8, "-A8-",  curry(moveTamedMonsters3, 1, 8, 8, flags[kFLAGS.TAMED_08_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A8.");
				addButtonIfTrue(9, "-A9-",  curry(moveTamedMonsters3, 1, 9, 8, flags[kFLAGS.TAMED_08_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A9.");
			}
			if (tameMonA == 09) {
				addButton(1, "-A1-", curry(moveTamedMonsters3, 1, 1, 9, flags[kFLAGS.TAMED_09_NAME])).hint("Move monster to slot A1.");
				addButton(2, "-A2-", curry(moveTamedMonsters3, 1, 2, 9, flags[kFLAGS.TAMED_09_NAME])).hint("Move monster to slot A2.");
				addButtonIfTrue(3, "-A3-",  curry(moveTamedMonsters3, 1, 3, 9, flags[kFLAGS.TAMED_09_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A3.");
				addButtonIfTrue(4, "-A4-",  curry(moveTamedMonsters3, 1, 4, 9, flags[kFLAGS.TAMED_09_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A4.");
				addButtonIfTrue(5, "-A5-",  curry(moveTamedMonsters3, 1, 5, 9, flags[kFLAGS.TAMED_09_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A5.");
				addButtonIfTrue(6, "-A6-",  curry(moveTamedMonsters3, 1, 6, 9, flags[kFLAGS.TAMED_09_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A6.");
				addButtonIfTrue(7, "-A7-",  curry(moveTamedMonsters3, 1, 7, 9, flags[kFLAGS.TAMED_09_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A7.");
				addButtonIfTrue(8, "-A8-",  curry(moveTamedMonsters3, 1, 8, 9, flags[kFLAGS.TAMED_09_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A8.");
				addButtonIfTrue(9, "-A9-",  curry(moveTamedMonsters3, 1, 9, 9, flags[kFLAGS.TAMED_09_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A9.");
			}
			if (tameMonA == 10) {
				addButton(1, "-A1-", curry(moveTamedMonsters3, 2, 1, 10, flags[kFLAGS.TAMED_10_NAME])).hint("Move monster to slot A1.");
				addButton(2, "-A2-", curry(moveTamedMonsters3, 2, 2, 10, flags[kFLAGS.TAMED_10_NAME])).hint("Move monster to slot A2.");
				addButtonIfTrue(3, "-A3-",  curry(moveTamedMonsters3, 2, 3, 10, flags[kFLAGS.TAMED_10_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A3.");
				addButtonIfTrue(4, "-A4-",  curry(moveTamedMonsters3, 2, 4, 10, flags[kFLAGS.TAMED_10_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A4.");
				addButtonIfTrue(5, "-A5-",  curry(moveTamedMonsters3, 2, 5, 10, flags[kFLAGS.TAMED_10_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A5.");
				addButtonIfTrue(6, "-A6-",  curry(moveTamedMonsters3, 2, 6, 10, flags[kFLAGS.TAMED_10_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A6.");
				addButtonIfTrue(7, "-A7-",  curry(moveTamedMonsters3, 2, 7, 10, flags[kFLAGS.TAMED_10_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A7.");
				addButtonIfTrue(8, "-A8-",  curry(moveTamedMonsters3, 2, 8, 10, flags[kFLAGS.TAMED_10_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A8.");
				addButtonIfTrue(9, "-A9-",  curry(moveTamedMonsters3, 2, 9, 10, flags[kFLAGS.TAMED_10_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A9.");
			}
			if (tameMonA == 11) {
				addButton(1, "-A1-", curry(moveTamedMonsters3, 2, 1, 11, flags[kFLAGS.TAMED_11_NAME])).hint("Move monster to slot A1.");
				addButton(2, "-A2-", curry(moveTamedMonsters3, 2, 2, 11, flags[kFLAGS.TAMED_11_NAME])).hint("Move monster to slot A2.");
				addButtonIfTrue(3, "-A3-",  curry(moveTamedMonsters3, 2, 3, 11, flags[kFLAGS.TAMED_11_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A3.");
				addButtonIfTrue(4, "-A4-",  curry(moveTamedMonsters3, 2, 4, 11, flags[kFLAGS.TAMED_11_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A4.");
				addButtonIfTrue(5, "-A5-",  curry(moveTamedMonsters3, 2, 5, 11, flags[kFLAGS.TAMED_11_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A5.");
				addButtonIfTrue(6, "-A6-",  curry(moveTamedMonsters3, 2, 6, 11, flags[kFLAGS.TAMED_11_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A6.");
				addButtonIfTrue(7, "-A7-",  curry(moveTamedMonsters3, 2, 7, 11, flags[kFLAGS.TAMED_11_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A7.");
				addButtonIfTrue(8, "-A8-",  curry(moveTamedMonsters3, 2, 8, 11, flags[kFLAGS.TAMED_11_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A8.");
				addButtonIfTrue(9, "-A9-",  curry(moveTamedMonsters3, 2, 9, 11, flags[kFLAGS.TAMED_11_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A9.");
			}
			if (tameMonA == 12) {
				addButton(1, "-A1-", curry(moveTamedMonsters3, 2, 1, 12, flags[kFLAGS.TAMED_12_NAME])).hint("Move monster to slot A1.");
				addButton(2, "-A2-", curry(moveTamedMonsters3, 2, 2, 12, flags[kFLAGS.TAMED_12_NAME])).hint("Move monster to slot A2.");
				addButtonIfTrue(3, "-A3-",  curry(moveTamedMonsters3, 2, 3, 12, flags[kFLAGS.TAMED_12_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A3.");
				addButtonIfTrue(4, "-A4-",  curry(moveTamedMonsters3, 2, 4, 12, flags[kFLAGS.TAMED_12_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A4.");
				addButtonIfTrue(5, "-A5-",  curry(moveTamedMonsters3, 2, 5, 12, flags[kFLAGS.TAMED_12_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A5.");
				addButtonIfTrue(6, "-A6-",  curry(moveTamedMonsters3, 2, 6, 12, flags[kFLAGS.TAMED_12_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A6.");
				addButtonIfTrue(7, "-A7-",  curry(moveTamedMonsters3, 2, 7, 12, flags[kFLAGS.TAMED_12_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A7.");
				addButtonIfTrue(8, "-A8-",  curry(moveTamedMonsters3, 2, 8, 12, flags[kFLAGS.TAMED_12_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A8.");
				addButtonIfTrue(9, "-A9-",  curry(moveTamedMonsters3, 2, 9, 12, flags[kFLAGS.TAMED_12_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A9.");
			}
			if (tameMonA == 13) {
				addButton(1, "-A1-", curry(moveTamedMonsters3, 2, 1, 13, flags[kFLAGS.TAMED_13_NAME])).hint("Move monster to slot A1.");
				addButton(2, "-A2-", curry(moveTamedMonsters3, 2, 2, 13, flags[kFLAGS.TAMED_13_NAME])).hint("Move monster to slot A2.");
				addButtonIfTrue(3, "-A3-",  curry(moveTamedMonsters3, 2, 3, 13, flags[kFLAGS.TAMED_13_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A3.");
				addButtonIfTrue(4, "-A4-",  curry(moveTamedMonsters3, 2, 4, 13, flags[kFLAGS.TAMED_13_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A4.");
				addButtonIfTrue(5, "-A5-",  curry(moveTamedMonsters3, 2, 5, 13, flags[kFLAGS.TAMED_13_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A5.");
				addButtonIfTrue(6, "-A6-",  curry(moveTamedMonsters3, 2, 6, 13, flags[kFLAGS.TAMED_13_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A6.");
				addButtonIfTrue(7, "-A7-",  curry(moveTamedMonsters3, 2, 7, 13, flags[kFLAGS.TAMED_13_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A7.");
				addButtonIfTrue(8, "-A8-",  curry(moveTamedMonsters3, 2, 8, 13, flags[kFLAGS.TAMED_13_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A8.");
				addButtonIfTrue(9, "-A9-",  curry(moveTamedMonsters3, 2, 9, 13, flags[kFLAGS.TAMED_13_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A9.");
			}
			if (tameMonA == 14) {
				addButton(1, "-A1-", curry(moveTamedMonsters3, 2, 1, 14, flags[kFLAGS.TAMED_14_NAME])).hint("Move monster to slot A1.");
				addButton(2, "-A2-", curry(moveTamedMonsters3, 2, 2, 14, flags[kFLAGS.TAMED_14_NAME])).hint("Move monster to slot A2.");
				addButtonIfTrue(3, "-A3-",  curry(moveTamedMonsters3, 2, 3, 14, flags[kFLAGS.TAMED_14_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A3.");
				addButtonIfTrue(4, "-A4-",  curry(moveTamedMonsters3, 2, 4, 14, flags[kFLAGS.TAMED_14_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A4.");
				addButtonIfTrue(5, "-A5-",  curry(moveTamedMonsters3, 2, 5, 14, flags[kFLAGS.TAMED_14_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A5.");
				addButtonIfTrue(6, "-A6-",  curry(moveTamedMonsters3, 2, 6, 14, flags[kFLAGS.TAMED_14_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A6.");
				addButtonIfTrue(7, "-A7-",  curry(moveTamedMonsters3, 2, 7, 14, flags[kFLAGS.TAMED_14_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A7.");
				addButtonIfTrue(8, "-A8-",  curry(moveTamedMonsters3, 2, 8, 14, flags[kFLAGS.TAMED_14_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A8.");
				addButtonIfTrue(9, "-A9-",  curry(moveTamedMonsters3, 2, 9, 14, flags[kFLAGS.TAMED_14_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A9.");
			}
			if (tameMonA == 15) {
				addButton(1, "-A1-", curry(moveTamedMonsters3, 2, 1, 15, flags[kFLAGS.TAMED_15_NAME])).hint("Move monster to slot A1.");
				addButton(2, "-A2-", curry(moveTamedMonsters3, 2, 2, 15, flags[kFLAGS.TAMED_15_NAME])).hint("Move monster to slot A2.");
				addButtonIfTrue(3, "-A3-",  curry(moveTamedMonsters3, 2, 3, 15, flags[kFLAGS.TAMED_15_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A3.");
				addButtonIfTrue(4, "-A4-",  curry(moveTamedMonsters3, 2, 4, 15, flags[kFLAGS.TAMED_15_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A4.");
				addButtonIfTrue(5, "-A5-",  curry(moveTamedMonsters3, 2, 5, 15, flags[kFLAGS.TAMED_15_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A5.");
				addButtonIfTrue(6, "-A6-",  curry(moveTamedMonsters3, 2, 6, 15, flags[kFLAGS.TAMED_15_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A6.");
				addButtonIfTrue(7, "-A7-",  curry(moveTamedMonsters3, 2, 7, 15, flags[kFLAGS.TAMED_15_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A7.");
				addButtonIfTrue(8, "-A8-",  curry(moveTamedMonsters3, 2, 8, 15, flags[kFLAGS.TAMED_15_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A8.");
				addButtonIfTrue(9, "-A9-",  curry(moveTamedMonsters3, 2, 9, 15, flags[kFLAGS.TAMED_15_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A9.");
			}
			if (tameMonA == 16) {
				addButton(1, "-A1-", curry(moveTamedMonsters3, 2, 1, 16, flags[kFLAGS.TAMED_16_NAME])).hint("Move monster to slot A1.");
				addButton(2, "-A2-", curry(moveTamedMonsters3, 2, 2, 16, flags[kFLAGS.TAMED_16_NAME])).hint("Move monster to slot A2.");
				addButtonIfTrue(3, "-A3-",  curry(moveTamedMonsters3, 2, 3, 16, flags[kFLAGS.TAMED_16_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A3.");
				addButtonIfTrue(4, "-A4-",  curry(moveTamedMonsters3, 2, 4, 16, flags[kFLAGS.TAMED_16_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A4.");
				addButtonIfTrue(5, "-A5-",  curry(moveTamedMonsters3, 2, 5, 16, flags[kFLAGS.TAMED_16_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A5.");
				addButtonIfTrue(6, "-A6-",  curry(moveTamedMonsters3, 2, 6, 16, flags[kFLAGS.TAMED_16_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A6.");
				addButtonIfTrue(7, "-A7-",  curry(moveTamedMonsters3, 2, 7, 16, flags[kFLAGS.TAMED_16_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A7.");
				addButtonIfTrue(8, "-A8-",  curry(moveTamedMonsters3, 2, 8, 16, flags[kFLAGS.TAMED_16_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A8.");
				addButtonIfTrue(9, "-A9-",  curry(moveTamedMonsters3, 2, 9, 16, flags[kFLAGS.TAMED_16_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A9.");
			}
			if (tameMonA == 17) {
				addButton(1, "-A1-", curry(moveTamedMonsters3, 2, 1, 17, flags[kFLAGS.TAMED_17_NAME])).hint("Move monster to slot A1.");
				addButton(2, "-A2-", curry(moveTamedMonsters3, 2, 2, 17, flags[kFLAGS.TAMED_17_NAME])).hint("Move monster to slot A2.");
				addButtonIfTrue(3, "-A3-",  curry(moveTamedMonsters3, 2, 3, 17, flags[kFLAGS.TAMED_17_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A3.");
				addButtonIfTrue(4, "-A4-",  curry(moveTamedMonsters3, 2, 4, 17, flags[kFLAGS.TAMED_17_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A4.");
				addButtonIfTrue(5, "-A5-",  curry(moveTamedMonsters3, 2, 5, 17, flags[kFLAGS.TAMED_17_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A5.");
				addButtonIfTrue(6, "-A6-",  curry(moveTamedMonsters3, 2, 6, 17, flags[kFLAGS.TAMED_17_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A6.");
				addButtonIfTrue(7, "-A7-",  curry(moveTamedMonsters3, 2, 7, 17, flags[kFLAGS.TAMED_17_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A7.");
				addButtonIfTrue(8, "-A8-",  curry(moveTamedMonsters3, 2, 8, 17, flags[kFLAGS.TAMED_17_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A8.");
				addButtonIfTrue(9, "-A9-",  curry(moveTamedMonsters3, 2, 9, 17, flags[kFLAGS.TAMED_17_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A9.");
			}
			if (tameMonA == 18) {
				addButton(1, "-A1-", curry(moveTamedMonsters3, 2, 1, 18, flags[kFLAGS.TAMED_18_NAME])).hint("Move monster to slot A1.");
				addButton(2, "-A2-", curry(moveTamedMonsters3, 2, 2, 18, flags[kFLAGS.TAMED_18_NAME])).hint("Move monster to slot A2.");
				addButtonIfTrue(3, "-A3-",  curry(moveTamedMonsters3, 2, 3, 18, flags[kFLAGS.TAMED_18_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A3.");
				addButtonIfTrue(4, "-A4-",  curry(moveTamedMonsters3, 2, 4, 18, flags[kFLAGS.TAMED_18_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A4.");
				addButtonIfTrue(5, "-A5-",  curry(moveTamedMonsters3, 2, 5, 18, flags[kFLAGS.TAMED_18_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A5.");
				addButtonIfTrue(6, "-A6-",  curry(moveTamedMonsters3, 2, 6, 18, flags[kFLAGS.TAMED_18_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A6.");
				addButtonIfTrue(7, "-A7-",  curry(moveTamedMonsters3, 2, 7, 18, flags[kFLAGS.TAMED_18_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A7.");
				addButtonIfTrue(8, "-A8-",  curry(moveTamedMonsters3, 2, 8, 18, flags[kFLAGS.TAMED_18_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A8.");
				addButtonIfTrue(9, "-A9-",  curry(moveTamedMonsters3, 2, 9, 18, flags[kFLAGS.TAMED_18_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A9.");
			}/*
			if (tameMonA == 19) {
				addButton(1, "-A1-", curry(moveTamedMonsters3, 2, 1, 19, flags[kFLAGS.TAMED_19_NAME])).hint("Move monster to slot A1.");
				addButton(2, "-A2-", curry(moveTamedMonsters3, 2, 2, 19, flags[kFLAGS.TAMED_19_NAME])).hint("Move monster to slot A2.");
				addButtonIfTrue(3, "-A3-",  curry(moveTamedMonsters3, 2, 3, 19, flags[kFLAGS.TAMED_19_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A3.");
				addButtonIfTrue(4, "-A4-",  curry(moveTamedMonsters3, 2, 4, 19, flags[kFLAGS.TAMED_19_NAME]), "Req. Even More Apes perk.", player.hasPerk(PerkLib.EvenMoreApes), "Move monster to slot A4.");
				addButtonIfTrue(5, "-A5-",  curry(moveTamedMonsters3, 2, 5, 19, flags[kFLAGS.TAMED_19_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A5.");
				addButtonIfTrue(6, "-A6-",  curry(moveTamedMonsters3, 2, 6, 19, flags[kFLAGS.TAMED_19_NAME]), "Req. Where are you getting all these Apes from? perk.", player.hasPerk(PerkLib.WhereAreYouGettingAllTheseApesFrom), "Move monster to slot A6.");
				addButtonIfTrue(7, "-A7-",  curry(moveTamedMonsters3, 2, 7, 19, flags[kFLAGS.TAMED_19_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A7.");
				addButtonIfTrue(8, "-A8-",  curry(moveTamedMonsters3, 2, 8, 19, flags[kFLAGS.TAMED_19_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A8.");
				addButtonIfTrue(9, "-A9-",  curry(moveTamedMonsters3, 2, 9, 19, flags[kFLAGS.TAMED_19_NAME]), "Req. That's enough Apes! perk.", player.hasPerk(PerkLib.ThatsEnoughApes), "Move monster to slot A9.");
			}
			if (tameMonA == 20) {
				
			}*/
			addButton(14, "Back", curry(moveTamedMonsters, page));
		}
		public function moveTamedMonsters3(page:Number, tameMon1:Number, tameMon2:Number, tameMon3:String):void {//strona, do którego slotu, z którego slotu (numer i nazwa)
			if (tameMon1 == 1) {
				if (player.hasStatusEffect(StatusEffects.TamedMonster51)) moveTamedMonstersFail(page);
				else moveTamedMonstersSuccess(1, 1, tameMon2, tameMon3);
			}
			if (tameMon1 == 2) {
				if (player.hasStatusEffect(StatusEffects.TamedMonster52)) moveTamedMonstersFail(page);
				else moveTamedMonstersSuccess(1, 2, tameMon2, tameMon3);
			}
			if (tameMon1 == 3) {
				if (player.hasStatusEffect(StatusEffects.TamedMonster53)) moveTamedMonstersFail(page);
				else moveTamedMonstersSuccess(1, 3, tameMon2, tameMon3);
			}
			if (tameMon1 == 4) {
				if (player.hasStatusEffect(StatusEffects.TamedMonster54)) moveTamedMonstersFail(page);
				else moveTamedMonstersSuccess(1, 4, tameMon2, tameMon3);
			}
			if (tameMon1 == 5) {
				if (player.hasStatusEffect(StatusEffects.TamedMonster55)) moveTamedMonstersFail(page);
				else moveTamedMonstersSuccess(1, 5, tameMon2, tameMon3);
			}
			if (tameMon1 == 6) {
				if (player.hasStatusEffect(StatusEffects.TamedMonster56)) moveTamedMonstersFail(page);
				else moveTamedMonstersSuccess(1, 6, tameMon2, tameMon3);
			}
			if (tameMon1 == 7) {
				if (player.hasStatusEffect(StatusEffects.TamedMonster57)) moveTamedMonstersFail(page);
				else moveTamedMonstersSuccess(1, 7, tameMon2, tameMon3);
			}
			if (tameMon1 == 8) {
				if (player.hasStatusEffect(StatusEffects.TamedMonster58)) moveTamedMonstersFail(page);
				else moveTamedMonstersSuccess(1, 8, tameMon2, tameMon3);
			}
			if (tameMon1 == 9) {
				if (player.hasStatusEffect(StatusEffects.TamedMonster59)) moveTamedMonstersFail(page);
				else moveTamedMonstersSuccess(1, 9, tameMon2, tameMon3);
			}
		}
		public function moveTamedMonstersSuccess(page:Number, tameMonA:Number, tameMonB:Number, tameMonC:String):void {
			clearOutput();
			outputText("You succeed to move monster to selected reserve roster slot.");
			if (tameMonA == 1) {
				flags[kFLAGS.TAMED_A1_NAME] = tameMonC;
				player.createStatusEffect(StatusEffects.TamedMonster51, 0, 0, 0, 0);
			}
			if (tameMonA == 2) {
				flags[kFLAGS.TAMED_A2_NAME] = tameMonC;
				player.createStatusEffect(StatusEffects.TamedMonster52, 0, 0, 0, 0);
			}
			if (tameMonA == 3) {
				flags[kFLAGS.TAMED_A3_NAME] = tameMonC;
				player.createStatusEffect(StatusEffects.TamedMonster53, 0, 0, 0, 0);
			}
			if (tameMonA == 4) {
				flags[kFLAGS.TAMED_A4_NAME] = tameMonC;
				player.createStatusEffect(StatusEffects.TamedMonster54, 0, 0, 0, 0);
			}
			if (tameMonA == 5) {
				flags[kFLAGS.TAMED_A5_NAME] = tameMonC;
				player.createStatusEffect(StatusEffects.TamedMonster55, 0, 0, 0, 0);
			}
			if (tameMonA == 6) {
				flags[kFLAGS.TAMED_A6_NAME] = tameMonC;
				player.createStatusEffect(StatusEffects.TamedMonster56, 0, 0, 0, 0);
			}
			if (tameMonA == 7) {
				flags[kFLAGS.TAMED_A7_NAME] = tameMonC;
				player.createStatusEffect(StatusEffects.TamedMonster57, 0, 0, 0, 0);
			}
			if (tameMonA == 8) {
				flags[kFLAGS.TAMED_A8_NAME] = tameMonC;
				player.createStatusEffect(StatusEffects.TamedMonster58, 0, 0, 0, 0);
			}
			if (tameMonA == 9) {
				flags[kFLAGS.TAMED_A9_NAME] = tameMonC;
				player.createStatusEffect(StatusEffects.TamedMonster59, 0, 0, 0, 0);
			}
			clearingTamedMonsterSlot(tameMonB);
			doNext(moveTamedMonsters, page);
		}
		public function moveTamedMonstersFail(page:Number):void {
			clearOutput();
			outputText("You failed to move monster to selected reserve roster slot due to been already occupied by some monster.");
			doNext(moveTamedMonsters, page);
		}
		public function groupUpTamedMonsters(page:int = 1):void {
			clearOutput();
			outputText("Which one tamed monsters you decide to group up?\n\n");
			outputText("Group 1: "+(player.statusEffectv4(StatusEffects.TamedMonster01)+1)+" / "+currentGroupSizeCap()+"\n");
			if (currentGroupCountCap() > 1) outputText("Group 2: "+(player.statusEffectv4(StatusEffects.TamedMonster02)+1)+" / "+currentGroupSizeCap()+"\n");
			if (currentGroupCountCap() > 2) outputText("Group 3: "+(player.statusEffectv4(StatusEffects.TamedMonster03)+1)+" / "+currentGroupSizeCap()+"\n");
			if (currentGroupCountCap() > 3) outputText("Group 4: "+(player.statusEffectv4(StatusEffects.TamedMonster04)+1)+" / "+currentGroupSizeCap()+"\n");
			if (currentGroupCountCap() > 4) outputText("Group 5: "+(player.statusEffectv4(StatusEffects.TamedMonster05)+1)+" / "+currentGroupSizeCap()+"\n");
			if (currentGroupCountCap() > 5) outputText("Group 6: "+(player.statusEffectv4(StatusEffects.TamedMonster06)+1)+" / "+currentGroupSizeCap()+"\n");
			if (currentGroupCountCap() > 6) outputText("Group 7: "+(player.statusEffectv4(StatusEffects.TamedMonster07)+1)+" / "+currentGroupSizeCap()+"\n");
			if (currentGroupCountCap() > 7) outputText("Group 8: "+(player.statusEffectv4(StatusEffects.TamedMonster08)+1)+" / "+currentGroupSizeCap()+"\n");
			if (currentGroupCountCap() > 8) outputText("Group 9: "+(player.statusEffectv4(StatusEffects.TamedMonster09)+1)+" / "+currentGroupSizeCap()+"\n");
			if (currentGroupCountCap() > 9) outputText("Group 10: "+(player.statusEffectv4(StatusEffects.TamedMonster10)+1)+" / "+currentGroupSizeCap()+"\n");
			if (currentGroupCountCap() > 10) outputText("Group 11: "+(player.statusEffectv4(StatusEffects.TamedMonster11)+1)+" / "+currentGroupSizeCap()+"\n");
			if (currentGroupCountCap() > 11) outputText("Group 12: "+(player.statusEffectv4(StatusEffects.TamedMonster12)+1)+" / "+currentGroupSizeCap()+"\n");
			menu();
			if (page == 1) {
				addButtonIfTrue(0, "-1-", curry(groupUpTamedMonsters2, 01, 1), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster01) && (player.statusEffectv4(StatusEffects.TamedMonster01) < (currentGroupSizeCap() - 1)), "Add monster to No.1 tamed group.");
				addButtonIfTrue(1, "-1-", curry(groupUpTamedMonsters2, 02, 1), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster01) && (player.statusEffectv4(StatusEffects.TamedMonster01) < (currentGroupSizeCap() - 1)), "Add monster to No.1 tamed group.");
				addButtonIfTrue(2, "-1A-", curry(groupUpTamedMonsters2, 03, 1), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster01) && (player.statusEffectv4(StatusEffects.TamedMonster01) < (currentGroupSizeCap() - 1)), "Add monster to No.1 tamed group.");
				if (currentGroupCountCap() > 1) {
					addButtonIfTrue(3, "-2-", curry(groupUpTamedMonsters2, 04, 1), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster02) && (player.statusEffectv4(StatusEffects.TamedMonster02) < (currentGroupSizeCap() - 1)), "Add monster to No.2 tamed group.");
					addButtonIfTrue(4, "-2-", curry(groupUpTamedMonsters2, 05, 1), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster02) && (player.statusEffectv4(StatusEffects.TamedMonster02) < (currentGroupSizeCap() - 1)), "Add monster to No.2 tamed group.");
					addButtonIfTrue(5, "-2A-", curry(groupUpTamedMonsters2, 06, 1), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster02) && (player.statusEffectv4(StatusEffects.TamedMonster02) < (currentGroupSizeCap() - 1)), "Add monster to No.2 tamed group.");
				}
				else {
					addButtonDisabled(3, "-2-", "Req. one of perks allowing to have 2nd group.");
					addButtonDisabled(4, "-2-", "Req. one of perks allowing to have 2nd group.");
					addButtonDisabled(5, "-2A-", "Req. one of perks allowing to have 2nd group.");
				}
				if (currentGroupCountCap() > 2) {
					addButtonIfTrue(6, "-3-", curry(groupUpTamedMonsters2, 07, 1), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster03) && (player.statusEffectv4(StatusEffects.TamedMonster03) < (currentGroupSizeCap() - 1)), "Add monster to No.3 tamed group.");
					addButtonIfTrue(7, "-3-", curry(groupUpTamedMonsters2, 08, 1), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster03) && (player.statusEffectv4(StatusEffects.TamedMonster03) < (currentGroupSizeCap() - 1)), "Add monster to No.3 tamed group.");
					addButtonIfTrue(8, "-3A-", curry(groupUpTamedMonsters2, 09, 1), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster03) && (player.statusEffectv4(StatusEffects.TamedMonster03) < (currentGroupSizeCap() - 1)), "Add monster to No.3 tamed group.");
				}
				else {
					addButtonDisabled(6, "-3-", "Req. one of perks allowing to have 3rd group.");
					addButtonDisabled(7, "-3-", "Req. one of perks allowing to have 3rd group.");
					addButtonDisabled(8, "-3A-", "Req. one of perks allowing to have 3rd group.");
				}
				addButton(12, "Prev", groupUpTamedMonsters, page + 3);
				addButton(13, "Next", groupUpTamedMonsters, page + 1);
			}
			if (page == 2) {
				if (currentGroupCountCap() > 3) {
					addButtonIfTrue(0, "-4-", curry(groupUpTamedMonsters2, 10, 2), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster04) && (player.statusEffectv4(StatusEffects.TamedMonster04) < (currentGroupSizeCap() - 1)), "Add monster to No.4 tamed group.");
					addButtonIfTrue(1, "-4-", curry(groupUpTamedMonsters2, 11, 2), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster04) && (player.statusEffectv4(StatusEffects.TamedMonster04) < (currentGroupSizeCap() - 1)), "Add monster to No.4 tamed group.");
					addButtonIfTrue(2, "-4A-", curry(groupUpTamedMonsters2, 12, 2), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster04) && (player.statusEffectv4(StatusEffects.TamedMonster04) < (currentGroupSizeCap() - 1)), "Add monster to No.4 tamed group.");
				}
				else {
					addButtonDisabled(0, "-4-", "Req. one of perks allowing to have 4th group.");
					addButtonDisabled(1, "-4-", "Req. one of perks allowing to have 4th group.");
					addButtonDisabled(2, "-4A-", "Req. one of perks allowing to have 4th group.");
				}
				if (currentGroupCountCap() > 4) {
					addButtonIfTrue(3, "-5-", curry(groupUpTamedMonsters2, 13, 2), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster05) && (player.statusEffectv4(StatusEffects.TamedMonster05) < (currentGroupSizeCap() - 1)), "Add monster to No.5 tamed group.");
					addButtonIfTrue(4, "-5-", curry(groupUpTamedMonsters2, 14, 2), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster05) && (player.statusEffectv4(StatusEffects.TamedMonster05) < (currentGroupSizeCap() - 1)), "Add monster to No.5 tamed group.");
					addButtonIfTrue(5, "-5A-", curry(groupUpTamedMonsters2, 15, 2), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster05) && (player.statusEffectv4(StatusEffects.TamedMonster05) < (currentGroupSizeCap() - 1)), "Add monster to No.5 tamed group.");
				}
				else {
					addButtonDisabled(3, "-5-", "Req. one of perks allowing to have 5th group.");
					addButtonDisabled(4, "-5-", "Req. one of perks allowing to have 5th group.");
					addButtonDisabled(5, "-5A-", "Req. one of perks allowing to have 5th group.");
				}
				if (currentGroupCountCap() > 5) {
					addButtonIfTrue(6, "-6-", curry(groupUpTamedMonsters2, 16, 2), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster06) && (player.statusEffectv4(StatusEffects.TamedMonster06) < (currentGroupSizeCap() - 1)), "Add monster to No.6 tamed group.");
					addButtonIfTrue(7, "-6-", curry(groupUpTamedMonsters2, 17, 2), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster06) && (player.statusEffectv4(StatusEffects.TamedMonster06) < (currentGroupSizeCap() - 1)), "Add monster to No.6 tamed group.");
					addButtonIfTrue(8, "-6A-", curry(groupUpTamedMonsters2, 18, 2), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster06) && (player.statusEffectv4(StatusEffects.TamedMonster06) < (currentGroupSizeCap() - 1)), "Add monster to No.6 tamed group.");
				}
				else {
					addButtonDisabled(6, "-6-", "Req. one of perks allowing to have 6th group.");
					addButtonDisabled(7, "-6-", "Req. one of perks allowing to have 6th group.");
					addButtonDisabled(8, "-6A-", "Req. one of perks allowing to have 6th group.");
				}
				addButton(12, "Prev", groupUpTamedMonsters, page - 1);
				addButton(13, "Next", groupUpTamedMonsters, page + 1);
			}
			if (page == 3) {
				if (currentGroupCountCap() > 6) {
					addButtonIfTrue(0, "-7-", curry(groupUpTamedMonsters2, 19, 3), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster07) && (player.statusEffectv4(StatusEffects.TamedMonster07) < (currentGroupSizeCap() - 1)), "Add monster to No.7 tamed group.");
					addButtonIfTrue(1, "-7-", curry(groupUpTamedMonsters2, 20, 3), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster07) && (player.statusEffectv4(StatusEffects.TamedMonster07) < (currentGroupSizeCap() - 1)), "Add monster to No.7 tamed group.");
					addButtonIfTrue(2, "-7A-", curry(groupUpTamedMonsters2, 21, 3), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster07) && (player.statusEffectv4(StatusEffects.TamedMonster07) < (currentGroupSizeCap() - 1)), "Add monster to No.7 tamed group.");
				}
				else {
					addButtonDisabled(0, "-7-", "Req. one of perks allowing to have 7th group.");
					addButtonDisabled(1, "-7-", "Req. one of perks allowing to have 7th group.");
					addButtonDisabled(2, "-7A-", "Req. one of perks allowing to have 7th group.");
				}
				if (currentGroupCountCap() > 7) {
					addButtonIfTrue(3, "-8-", curry(groupUpTamedMonsters2, 22, 3), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster08) && (player.statusEffectv4(StatusEffects.TamedMonster08) < (currentGroupSizeCap() - 1)), "Add monster to No.8 tamed group.");
					addButtonIfTrue(4, "-8-", curry(groupUpTamedMonsters2, 23, 3), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster08) && (player.statusEffectv4(StatusEffects.TamedMonster08) < (currentGroupSizeCap() - 1)), "Add monster to No.8 tamed group.");
					addButtonIfTrue(5, "-8A-", curry(groupUpTamedMonsters2, 24, 3), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster08) && (player.statusEffectv4(StatusEffects.TamedMonster08) < (currentGroupSizeCap() - 1)), "Add monster to No.8 tamed group.");
				}
				else {
					addButtonDisabled(3, "-8-", "Req. one of perks allowing to have 8th group.");
					addButtonDisabled(4, "-8-", "Req. one of perks allowing to have 8th group.");
					addButtonDisabled(5, "-8A-", "Req. one of perks allowing to have 8th group.");
				}
				if (currentGroupCountCap() > 8) {
					addButtonIfTrue(6, "-9-", curry(groupUpTamedMonsters2, 25, 3), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster09) && (player.statusEffectv4(StatusEffects.TamedMonster09) < (currentGroupSizeCap() - 1)), "Add monster to No.9 tamed group.");
					addButtonIfTrue(7, "-9-", curry(groupUpTamedMonsters2, 26, 3), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster09) && (player.statusEffectv4(StatusEffects.TamedMonster09) < (currentGroupSizeCap() - 1)), "Add monster to No.9 tamed group.");
					addButtonIfTrue(8, "-9A-", curry(groupUpTamedMonsters2, 27, 3), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster09) && (player.statusEffectv4(StatusEffects.TamedMonster09) < (currentGroupSizeCap() - 1)), "Add monster to No.9 tamed group.");
				}
				else {
					addButtonDisabled(6, "-9-", "Req. one of perks allowing to have 9th group.");
					addButtonDisabled(7, "-9-", "Req. one of perks allowing to have 9th group.");
					addButtonDisabled(8, "-9A-", "Req. one of perks allowing to have 9th group.");
				}
				addButton(12, "Prev", groupUpTamedMonsters, page - 1);
				addButton(13, "Next", groupUpTamedMonsters, page + 1);
			}
			if (page == 4) {
				if (currentGroupCountCap() > 9) {
					addButtonIfTrue(0, "-10-", curry(groupUpTamedMonsters2, 28, 4), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster10) && (player.statusEffectv4(StatusEffects.TamedMonster10) < (currentGroupSizeCap() - 1)), "Add monster to No.10 tamed group.");
					addButtonIfTrue(1, "-10-", curry(groupUpTamedMonsters2, 29, 4), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster10) && (player.statusEffectv4(StatusEffects.TamedMonster10) < (currentGroupSizeCap() - 1)), "Add monster to No.10 tamed group.");
					addButtonIfTrue(2, "-10A-", curry(groupUpTamedMonsters2, 30, 4), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster10) && (player.statusEffectv4(StatusEffects.TamedMonster10) < (currentGroupSizeCap() - 1)), "Add monster to No.10 tamed group.");
				}
				else {
					addButtonDisabled(0, "-10-", "Req. one of perks allowing to have 10th group.");
					addButtonDisabled(1, "-10-", "Req. one of perks allowing to have 10th group.");
					addButtonDisabled(2, "-10A-", "Req. one of perks allowing to have 10th group.");
				}
				if (currentGroupCountCap() > 10) {
					addButtonIfTrue(3, "-11-", curry(groupUpTamedMonsters2, 31, 4), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster11) && (player.statusEffectv4(StatusEffects.TamedMonster11) < (currentGroupSizeCap() - 1)), "Add monster to No.11 tamed group.");
					addButtonIfTrue(4, "-11-", curry(groupUpTamedMonsters2, 32, 4), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster11) && (player.statusEffectv4(StatusEffects.TamedMonster11) < (currentGroupSizeCap() - 1)), "Add monster to No.11 tamed group.");
					addButtonIfTrue(5, "-11A-", curry(groupUpTamedMonsters2, 33, 4), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster11) && (player.statusEffectv4(StatusEffects.TamedMonster11) < (currentGroupSizeCap() - 1)), "Add monster to No.11 tamed group.");
				}
				else {
					addButtonDisabled(3, "-11-", "Req. one of perks allowing to have 11th group.");
					addButtonDisabled(4, "-11-", "Req. one of perks allowing to have 11th group.");
					addButtonDisabled(5, "-11A-", "Req. one of perks allowing to have 11th group.");
				}
				if (currentGroupCountCap() > 11) {
					addButtonIfTrue(6, "-12-", curry(groupUpTamedMonsters2, 34, 4), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster12) && (player.statusEffectv4(StatusEffects.TamedMonster12) < (currentGroupSizeCap() - 1)), "Add monster to No.12 tamed group.");
					addButtonIfTrue(7, "-12-", curry(groupUpTamedMonsters2, 35, 4), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster12) && (player.statusEffectv4(StatusEffects.TamedMonster12) < (currentGroupSizeCap() - 1)), "Add monster to No.12 tamed group.");
					addButtonIfTrue(8, "-12A-", curry(groupUpTamedMonsters2, 36, 4), "You can't add more monsters to this group or you not have any tamed monster in this slot.", player.hasStatusEffect(StatusEffects.TamedMonster12) && (player.statusEffectv4(StatusEffects.TamedMonster12) < (currentGroupSizeCap() - 1)), "Add monster to No.12 tamed group.");
				}
				else {
					addButtonDisabled(6, "-12-", "Req. one of perks allowing to have 12th group.");
					addButtonDisabled(7, "-12-", "Req. one of perks allowing to have 12th group.");
					addButtonDisabled(8, "-12A-", "Req. one of perks allowing to have 12th group.");
				}
				addButton(12, "Prev", groupUpTamedMonsters, page - 1);
				addButton(13, "Next", groupUpTamedMonsters, page - 3);
			}
			addButton(14, "Back", accessTamedWinionsMainMenu, 1);
		}
		public function groupUpTamedMonsters2(tameMon:Number, page:Number):void {
			menu();
			if (tameMon == 01) {
				addButtonIfTrue(0, "-2-",  curry(groupUpTamedMonsters3, 1, 2, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_02_NAME]), "You do not have Monster No.2 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster02) && player.statusEffectv4(StatusEffects.TamedMonster02) == 0), "Add to Group No.1 monster from slot 2.");
				addButtonIfTrue(1, "-3-",  curry(groupUpTamedMonsters3, 1, 3, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_03_NAME]), "You do not have Monster No.3 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster03) && player.statusEffectv4(StatusEffects.TamedMonster03) == 0), "Add to Group No.1 monster from slot 3.");
				addButtonIfTrue(2, "-4-",  curry(groupUpTamedMonsters3, 1, 4, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_04_NAME]), "You do not have Monster No.4 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster04) && player.statusEffectv4(StatusEffects.TamedMonster04) == 0), "Add to Group No.1 monster from slot 4.");
				addButtonIfTrue(3, "-5-",  curry(groupUpTamedMonsters3, 1, 5, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_05_NAME]), "You do not have Monster No.5 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster05) && player.statusEffectv4(StatusEffects.TamedMonster05) == 0), "Add to Group No.1 monster from slot 5.");
				addButtonIfTrue(4, "-6-",  curry(groupUpTamedMonsters3, 1, 6, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_06_NAME]), "You do not have Monster No.6 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster06) && player.statusEffectv4(StatusEffects.TamedMonster06) == 0), "Add to Group No.1 monster from slot 6.");
				addButtonIfTrue(5, "-7-",  curry(groupUpTamedMonsters3, 1, 7, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_07_NAME]), "You do not have Monster No.7 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster07) && player.statusEffectv4(StatusEffects.TamedMonster07) == 0), "Add to Group No.1 monster from slot 7.");
				addButtonIfTrue(6, "-8-",  curry(groupUpTamedMonsters3, 1, 8, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_08_NAME]), "You do not have Monster No.8 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster08) && player.statusEffectv4(StatusEffects.TamedMonster08) == 0), "Add to Group No.1 monster from slot 8.");
				addButtonIfTrue(7, "-9-",  curry(groupUpTamedMonsters3, 1, 9, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_09_NAME]), "You do not have Monster No.9 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster09) && player.statusEffectv4(StatusEffects.TamedMonster09) == 0), "Add to Group No.1 monster from slot 9.");
				addButtonIfTrue(8, "-10-",  curry(groupUpTamedMonsters3, 1, 10, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_10_NAME]), "You do not have Monster No.10 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster10) && player.statusEffectv4(StatusEffects.TamedMonster10) == 0), "Add to Group No.1 monster from slot 10.");
				addButtonIfTrue(9, "-11-",  curry(groupUpTamedMonsters3, 1, 11, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_11_NAME]), "You do not have Monster No.11 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster11) && player.statusEffectv4(StatusEffects.TamedMonster11) == 0), "Add to Group No.1 monster from slot 11.");
			}
			if (tameMon == 02) {
				addButtonIfTrue(0, "-12-",  curry(groupUpTamedMonsters3, 1, 12, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_12_NAME]), "You do not have Monster No.12 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster12) && player.statusEffectv4(StatusEffects.TamedMonster12) == 0), "Add to Group No.1 monster from slot 12.");
				addButtonIfTrue(1, "-13-",  curry(groupUpTamedMonsters3, 1, 13, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_13_NAME]), "You do not have Monster No.13 tamed", player.hasStatusEffect(StatusEffects.TamedMonster13), "Add to Group No.1 monster from slot 13.");
				addButtonIfTrue(2, "-14-",  curry(groupUpTamedMonsters3, 1, 14, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_14_NAME]), "You do not have Monster No.14 tamed", player.hasStatusEffect(StatusEffects.TamedMonster14), "Add to Group No.1 monster from slot 14.");
				addButtonIfTrue(3, "-15-",  curry(groupUpTamedMonsters3, 1, 15, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_15_NAME]), "You do not have Monster No.15 tamed", player.hasStatusEffect(StatusEffects.TamedMonster15), "Add to Group No.1 monster from slot 15.");
				addButtonIfTrue(4, "-16-",  curry(groupUpTamedMonsters3, 1, 16, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_16_NAME]), "You do not have Monster No.16 tamed", player.hasStatusEffect(StatusEffects.TamedMonster16), "Add to Group No.1 monster from slot 16.");
				addButtonIfTrue(5, "-17-",  curry(groupUpTamedMonsters3, 1, 17, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_17_NAME]), "You do not have Monster No.17 tamed", player.hasStatusEffect(StatusEffects.TamedMonster17), "Add to Group No.1 monster from slot 17.");
				addButtonIfTrue(6, "-18-",  curry(groupUpTamedMonsters3, 1, 18, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_18_NAME]), "You do not have Monster No.18 tamed", player.hasStatusEffect(StatusEffects.TamedMonster18), "Add to Group No.1 monster from slot 18.");
			}
			if (tameMon == 03) {
				addButtonIfTrue(0, "-A1-",  curry(groupUpTamedMonsters3, 1, 51, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_A1_NAME]), "You do not have Monster No.A1 tamed", player.hasStatusEffect(StatusEffects.TamedMonster51), "Add to Group No.1 monster from slot A1.");
				addButtonIfTrue(1, "-A2-",  curry(groupUpTamedMonsters3, 1, 52, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_A2_NAME]), "You do not have Monster No.A2 tamed", player.hasStatusEffect(StatusEffects.TamedMonster52), "Add to Group No.1 monster from slot A2.");
				addButtonIfTrue(2, "-A3-",  curry(groupUpTamedMonsters3, 1, 53, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_A3_NAME]), "You do not have Monster No.A3 tamed", player.hasStatusEffect(StatusEffects.TamedMonster53), "Add to Group No.1 monster from slot A3.");
				addButtonIfTrue(3, "-A4-",  curry(groupUpTamedMonsters3, 1, 54, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_A4_NAME]), "You do not have Monster No.A4 tamed", player.hasStatusEffect(StatusEffects.TamedMonster54), "Add to Group No.1 monster from slot A4.");
				addButtonIfTrue(4, "-A5-",  curry(groupUpTamedMonsters3, 1, 55, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_A5_NAME]), "You do not have Monster No.A5 tamed", player.hasStatusEffect(StatusEffects.TamedMonster55), "Add to Group No.1 monster from slot A5.");
				addButtonIfTrue(5, "-A6-",  curry(groupUpTamedMonsters3, 1, 56, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_A6_NAME]), "You do not have Monster No.A6 tamed", player.hasStatusEffect(StatusEffects.TamedMonster56), "Add to Group No.1 monster from slot A6.");
				addButtonIfTrue(6, "-A7-",  curry(groupUpTamedMonsters3, 1, 57, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_A7_NAME]), "You do not have Monster No.A7 tamed", player.hasStatusEffect(StatusEffects.TamedMonster57), "Add to Group No.1 monster from slot A7.");
				addButtonIfTrue(7, "-A8-",  curry(groupUpTamedMonsters3, 1, 58, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_A8_NAME]), "You do not have Monster No.A8 tamed", player.hasStatusEffect(StatusEffects.TamedMonster58), "Add to Group No.1 monster from slot A8.");
				addButtonIfTrue(8, "-A9-",  curry(groupUpTamedMonsters3, 1, 59, flags[kFLAGS.TAMED_01_NAME], flags[kFLAGS.TAMED_A9_NAME]), "You do not have Monster No.A9 tamed", player.hasStatusEffect(StatusEffects.TamedMonster59), "Add to Group No.1 monster from slot A9.");
			}
			if (tameMon == 04) {
				addButtonIfTrue(0, "-1-",  curry(groupUpTamedMonsters3, 2, 1, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_01_NAME]), "You do not have Monster No.1 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster01) && player.statusEffectv4(StatusEffects.TamedMonster01) == 0), "Add to Group No.2 monster from slot 1.");
				addButtonIfTrue(1, "-3-",  curry(groupUpTamedMonsters3, 2, 3, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_03_NAME]), "You do not have Monster No.3 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster03) && player.statusEffectv4(StatusEffects.TamedMonster03) == 0), "Add to Group No.2 monster from slot 3.");
				addButtonIfTrue(2, "-4-",  curry(groupUpTamedMonsters3, 2, 4, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_04_NAME]), "You do not have Monster No.4 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster04) && player.statusEffectv4(StatusEffects.TamedMonster04) == 0), "Add to Group No.2 monster from slot 4.");
				addButtonIfTrue(3, "-5-",  curry(groupUpTamedMonsters3, 2, 5, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_05_NAME]), "You do not have Monster No.5 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster05) && player.statusEffectv4(StatusEffects.TamedMonster05) == 0), "Add to Group No.2 monster from slot 5.");
				addButtonIfTrue(4, "-6-",  curry(groupUpTamedMonsters3, 2, 6, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_06_NAME]), "You do not have Monster No.6 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster06) && player.statusEffectv4(StatusEffects.TamedMonster06) == 0), "Add to Group No.2 monster from slot 6.");
				addButtonIfTrue(5, "-7-",  curry(groupUpTamedMonsters3, 2, 7, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_07_NAME]), "You do not have Monster No.7 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster07) && player.statusEffectv4(StatusEffects.TamedMonster07) == 0), "Add to Group No.2 monster from slot 7.");
				addButtonIfTrue(6, "-8-",  curry(groupUpTamedMonsters3, 2, 8, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_08_NAME]), "You do not have Monster No.8 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster08) && player.statusEffectv4(StatusEffects.TamedMonster08) == 0), "Add to Group No.2 monster from slot 8.");
				addButtonIfTrue(7, "-9-",  curry(groupUpTamedMonsters3, 2, 9, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_09_NAME]), "You do not have Monster No.9 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster09) && player.statusEffectv4(StatusEffects.TamedMonster09) == 0), "Add to Group No.2 monster from slot 9.");
				addButtonIfTrue(8, "-10-",  curry(groupUpTamedMonsters3, 2, 10, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_10_NAME]), "You do not have Monster No.10 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster10) && player.statusEffectv4(StatusEffects.TamedMonster10) == 0), "Add to Group No.2 monster from slot 10.");
				addButtonIfTrue(9, "-11-",  curry(groupUpTamedMonsters3, 2, 11, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_11_NAME]), "You do not have Monster No.11 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster11) && player.statusEffectv4(StatusEffects.TamedMonster11) == 0), "Add to Group No.2 monster from slot 11.");
			}
			if (tameMon == 05) {
				addButtonIfTrue(0, "-12-",  curry(groupUpTamedMonsters3, 2, 12, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_12_NAME]), "You do not have Monster No.12 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster12) && player.statusEffectv4(StatusEffects.TamedMonster12) == 0), "Add to Group No.2 monster from slot 12.");
				addButtonIfTrue(1, "-13-",  curry(groupUpTamedMonsters3, 2, 13, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_13_NAME]), "You do not have Monster No.13 tamed", player.hasStatusEffect(StatusEffects.TamedMonster13), "Add to Group No.2 monster from slot 13.");
				addButtonIfTrue(2, "-14-",  curry(groupUpTamedMonsters3, 2, 14, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_14_NAME]), "You do not have Monster No.14 tamed", player.hasStatusEffect(StatusEffects.TamedMonster14), "Add to Group No.2 monster from slot 14.");
				addButtonIfTrue(3, "-15-",  curry(groupUpTamedMonsters3, 2, 15, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_15_NAME]), "You do not have Monster No.15 tamed", player.hasStatusEffect(StatusEffects.TamedMonster15), "Add to Group No.2 monster from slot 15.");
				addButtonIfTrue(4, "-16-",  curry(groupUpTamedMonsters3, 2, 16, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_16_NAME]), "You do not have Monster No.16 tamed", player.hasStatusEffect(StatusEffects.TamedMonster16), "Add to Group No.2 monster from slot 16.");
				addButtonIfTrue(5, "-17-",  curry(groupUpTamedMonsters3, 2, 17, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_17_NAME]), "You do not have Monster No.17 tamed", player.hasStatusEffect(StatusEffects.TamedMonster17), "Add to Group No.2 monster from slot 17.");
				addButtonIfTrue(6, "-18-",  curry(groupUpTamedMonsters3, 2, 18, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_18_NAME]), "You do not have Monster No.18 tamed", player.hasStatusEffect(StatusEffects.TamedMonster18), "Add to Group No.2 monster from slot 18.");
			}
			if (tameMon == 06) {
				addButtonIfTrue(0, "-A1-",  curry(groupUpTamedMonsters3, 2, 51, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_A1_NAME]), "You do not have Monster No.A1 tamed", player.hasStatusEffect(StatusEffects.TamedMonster51), "Add to Group No.2 monster from slot A1.");
				addButtonIfTrue(1, "-A2-",  curry(groupUpTamedMonsters3, 2, 52, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_A2_NAME]), "You do not have Monster No.A2 tamed", player.hasStatusEffect(StatusEffects.TamedMonster52), "Add to Group No.2 monster from slot A2.");
				addButtonIfTrue(2, "-A3-",  curry(groupUpTamedMonsters3, 2, 53, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_A3_NAME]), "You do not have Monster No.A3 tamed", player.hasStatusEffect(StatusEffects.TamedMonster53), "Add to Group No.2 monster from slot A3.");
				addButtonIfTrue(3, "-A4-",  curry(groupUpTamedMonsters3, 2, 54, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_A4_NAME]), "You do not have Monster No.A4 tamed", player.hasStatusEffect(StatusEffects.TamedMonster54), "Add to Group No.2 monster from slot A4.");
				addButtonIfTrue(4, "-A5-",  curry(groupUpTamedMonsters3, 2, 55, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_A5_NAME]), "You do not have Monster No.A5 tamed", player.hasStatusEffect(StatusEffects.TamedMonster55), "Add to Group No.2 monster from slot A5.");
				addButtonIfTrue(5, "-A6-",  curry(groupUpTamedMonsters3, 2, 56, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_A6_NAME]), "You do not have Monster No.A6 tamed", player.hasStatusEffect(StatusEffects.TamedMonster56), "Add to Group No.2 monster from slot A6.");
				addButtonIfTrue(6, "-A7-",  curry(groupUpTamedMonsters3, 2, 57, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_A7_NAME]), "You do not have Monster No.A7 tamed", player.hasStatusEffect(StatusEffects.TamedMonster57), "Add to Group No.2 monster from slot A7.");
				addButtonIfTrue(7, "-A8-",  curry(groupUpTamedMonsters3, 2, 58, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_A8_NAME]), "You do not have Monster No.A8 tamed", player.hasStatusEffect(StatusEffects.TamedMonster58), "Add to Group No.2 monster from slot A8.");
				addButtonIfTrue(8, "-A9-",  curry(groupUpTamedMonsters3, 2, 59, flags[kFLAGS.TAMED_02_NAME], flags[kFLAGS.TAMED_A9_NAME]), "You do not have Monster No.A9 tamed", player.hasStatusEffect(StatusEffects.TamedMonster59), "Add to Group No.2 monster from slot A9.");
			}
			if (tameMon == 07) {
				addButtonIfTrue(0, "-1-",  curry(groupUpTamedMonsters3, 3, 1, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_01_NAME]), "You do not have Monster No.1 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster01) && player.statusEffectv4(StatusEffects.TamedMonster01) == 0), "Add to Group No.3 monster from slot 1.");
				addButtonIfTrue(1, "-2-",  curry(groupUpTamedMonsters3, 3, 2, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_02_NAME]), "You do not have Monster No.2 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster02) && player.statusEffectv4(StatusEffects.TamedMonster02) == 0), "Add to Group No.3 monster from slot 2.");
				addButtonIfTrue(2, "-4-",  curry(groupUpTamedMonsters3, 3, 4, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_04_NAME]), "You do not have Monster No.4 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster04) && player.statusEffectv4(StatusEffects.TamedMonster04) == 0), "Add to Group No.3 monster from slot 4.");
				addButtonIfTrue(3, "-5-",  curry(groupUpTamedMonsters3, 3, 5, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_05_NAME]), "You do not have Monster No.5 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster05) && player.statusEffectv4(StatusEffects.TamedMonster05) == 0), "Add to Group No.3 monster from slot 5.");
				addButtonIfTrue(4, "-6-",  curry(groupUpTamedMonsters3, 3, 6, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_06_NAME]), "You do not have Monster No.6 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster06) && player.statusEffectv4(StatusEffects.TamedMonster06) == 0), "Add to Group No.3 monster from slot 6.");
				addButtonIfTrue(5, "-7-",  curry(groupUpTamedMonsters3, 3, 7, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_07_NAME]), "You do not have Monster No.7 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster07) && player.statusEffectv4(StatusEffects.TamedMonster07) == 0), "Add to Group No.3 monster from slot 7.");
				addButtonIfTrue(6, "-8-",  curry(groupUpTamedMonsters3, 3, 8, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_08_NAME]), "You do not have Monster No.8 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster08) && player.statusEffectv4(StatusEffects.TamedMonster08) == 0), "Add to Group No.3 monster from slot 8.");
				addButtonIfTrue(7, "-9-",  curry(groupUpTamedMonsters3, 3, 9, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_09_NAME]), "You do not have Monster No.9 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster09) && player.statusEffectv4(StatusEffects.TamedMonster09) == 0), "Add to Group No.3 monster from slot 9.");
				addButtonIfTrue(8, "-10-",  curry(groupUpTamedMonsters3, 3, 10, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_10_NAME]), "You do not have Monster No.10 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster10) && player.statusEffectv4(StatusEffects.TamedMonster10) == 0), "Add to Group No.3 monster from slot 10.");
				addButtonIfTrue(9, "-11-",  curry(groupUpTamedMonsters3, 3, 11, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_11_NAME]), "You do not have Monster No.11 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster11) && player.statusEffectv4(StatusEffects.TamedMonster11) == 0), "Add to Group No.3 monster from slot 11.");
			}
			if (tameMon == 08) {
				addButtonIfTrue(0, "-12-",  curry(groupUpTamedMonsters3, 3, 12, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_12_NAME]), "You do not have Monster No.12 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster12) && player.statusEffectv4(StatusEffects.TamedMonster12) == 0), "Add to Group No.3 monster from slot 12.");
				addButtonIfTrue(1, "-13-",  curry(groupUpTamedMonsters3, 3, 13, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_13_NAME]), "You do not have Monster No.13 tamed", player.hasStatusEffect(StatusEffects.TamedMonster13), "Add to Group No.3 monster from slot 13.");
				addButtonIfTrue(2, "-14-",  curry(groupUpTamedMonsters3, 3, 14, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_14_NAME]), "You do not have Monster No.14 tamed", player.hasStatusEffect(StatusEffects.TamedMonster14), "Add to Group No.3 monster from slot 14.");
				addButtonIfTrue(3, "-15-",  curry(groupUpTamedMonsters3, 3, 15, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_15_NAME]), "You do not have Monster No.15 tamed", player.hasStatusEffect(StatusEffects.TamedMonster15), "Add to Group No.3 monster from slot 15.");
				addButtonIfTrue(4, "-16-",  curry(groupUpTamedMonsters3, 3, 16, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_16_NAME]), "You do not have Monster No.16 tamed", player.hasStatusEffect(StatusEffects.TamedMonster16), "Add to Group No.3 monster from slot 16.");
				addButtonIfTrue(5, "-17-",  curry(groupUpTamedMonsters3, 3, 17, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_17_NAME]), "You do not have Monster No.17 tamed", player.hasStatusEffect(StatusEffects.TamedMonster17), "Add to Group No.3 monster from slot 17.");
				addButtonIfTrue(6, "-18-",  curry(groupUpTamedMonsters3, 3, 18, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_18_NAME]), "You do not have Monster No.18 tamed", player.hasStatusEffect(StatusEffects.TamedMonster18), "Add to Group No.3 monster from slot 18.");
			}
			if (tameMon == 09) {
				addButtonIfTrue(0, "-A1-",  curry(groupUpTamedMonsters3, 3, 51, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_A1_NAME]), "You do not have Monster No.A1 tamed", player.hasStatusEffect(StatusEffects.TamedMonster51), "Add to Group No.3 monster from slot A1.");
				addButtonIfTrue(1, "-A2-",  curry(groupUpTamedMonsters3, 3, 52, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_A2_NAME]), "You do not have Monster No.A2 tamed", player.hasStatusEffect(StatusEffects.TamedMonster52), "Add to Group No.3 monster from slot A2.");
				addButtonIfTrue(2, "-A3-",  curry(groupUpTamedMonsters3, 3, 53, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_A3_NAME]), "You do not have Monster No.A3 tamed", player.hasStatusEffect(StatusEffects.TamedMonster53), "Add to Group No.3 monster from slot A3.");
				addButtonIfTrue(3, "-A4-",  curry(groupUpTamedMonsters3, 3, 54, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_A4_NAME]), "You do not have Monster No.A4 tamed", player.hasStatusEffect(StatusEffects.TamedMonster54), "Add to Group No.3 monster from slot A4.");
				addButtonIfTrue(4, "-A5-",  curry(groupUpTamedMonsters3, 3, 55, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_A5_NAME]), "You do not have Monster No.A5 tamed", player.hasStatusEffect(StatusEffects.TamedMonster55), "Add to Group No.3 monster from slot A5.");
				addButtonIfTrue(5, "-A6-",  curry(groupUpTamedMonsters3, 3, 56, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_A6_NAME]), "You do not have Monster No.A6 tamed", player.hasStatusEffect(StatusEffects.TamedMonster56), "Add to Group No.3 monster from slot A6.");
				addButtonIfTrue(6, "-A7-",  curry(groupUpTamedMonsters3, 3, 57, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_A7_NAME]), "You do not have Monster No.A7 tamed", player.hasStatusEffect(StatusEffects.TamedMonster57), "Add to Group No.3 monster from slot A7.");
				addButtonIfTrue(7, "-A8-",  curry(groupUpTamedMonsters3, 3, 58, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_A8_NAME]), "You do not have Monster No.A8 tamed", player.hasStatusEffect(StatusEffects.TamedMonster58), "Add to Group No.3 monster from slot A8.");
				addButtonIfTrue(8, "-A9-",  curry(groupUpTamedMonsters3, 3, 59, flags[kFLAGS.TAMED_03_NAME], flags[kFLAGS.TAMED_A9_NAME]), "You do not have Monster No.A9 tamed", player.hasStatusEffect(StatusEffects.TamedMonster59), "Add to Group No.3 monster from slot A9.");
			}
			if (tameMon == 10) {
				addButtonIfTrue(0, "-1-",  curry(groupUpTamedMonsters3, 4, 1, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_01_NAME]), "You do not have Monster No.1 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster01) && player.statusEffectv4(StatusEffects.TamedMonster01) == 0), "Add to Group No.4 monster from slot 1.");
				addButtonIfTrue(1, "-2-",  curry(groupUpTamedMonsters3, 4, 2, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_02_NAME]), "You do not have Monster No.2 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster02) && player.statusEffectv4(StatusEffects.TamedMonster02) == 0), "Add to Group No.4 monster from slot 2.");
				addButtonIfTrue(2, "-3-",  curry(groupUpTamedMonsters3, 4, 3, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_03_NAME]), "You do not have Monster No.3 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster03) && player.statusEffectv4(StatusEffects.TamedMonster03) == 0), "Add to Group No.4 monster from slot 3.");
				addButtonIfTrue(3, "-5-",  curry(groupUpTamedMonsters3, 4, 5, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_05_NAME]), "You do not have Monster No.5 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster05) && player.statusEffectv4(StatusEffects.TamedMonster05) == 0), "Add to Group No.4 monster from slot 5.");
				addButtonIfTrue(4, "-6-",  curry(groupUpTamedMonsters3, 4, 6, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_06_NAME]), "You do not have Monster No.6 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster06) && player.statusEffectv4(StatusEffects.TamedMonster06) == 0), "Add to Group No.4 monster from slot 6.");
				addButtonIfTrue(5, "-7-",  curry(groupUpTamedMonsters3, 4, 7, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_07_NAME]), "You do not have Monster No.7 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster07) && player.statusEffectv4(StatusEffects.TamedMonster07) == 0), "Add to Group No.4 monster from slot 7.");
				addButtonIfTrue(6, "-8-",  curry(groupUpTamedMonsters3, 4, 8, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_08_NAME]), "You do not have Monster No.8 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster08) && player.statusEffectv4(StatusEffects.TamedMonster08) == 0), "Add to Group No.4 monster from slot 8.");
				addButtonIfTrue(7, "-9-",  curry(groupUpTamedMonsters3, 4, 9, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_09_NAME]), "You do not have Monster No.9 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster09) && player.statusEffectv4(StatusEffects.TamedMonster09) == 0), "Add to Group No.4 monster from slot 9.");
				addButtonIfTrue(8, "-10-",  curry(groupUpTamedMonsters3, 4, 10, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_10_NAME]), "You do not have Monster No.10 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster10) && player.statusEffectv4(StatusEffects.TamedMonster10) == 0), "Add to Group No.4 monster from slot 10.");
				addButtonIfTrue(9, "-11-",  curry(groupUpTamedMonsters3, 4, 11, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_11_NAME]), "You do not have Monster No.11 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster11) && player.statusEffectv4(StatusEffects.TamedMonster11) == 0), "Add to Group No.4 monster from slot 11.");
			}
			if (tameMon == 11) {
				addButtonIfTrue(0, "-12-",  curry(groupUpTamedMonsters3, 4, 12, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_12_NAME]), "You do not have Monster No.12 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster12) && player.statusEffectv4(StatusEffects.TamedMonster12) == 0), "Add to Group No.4 monster from slot 12.");
				addButtonIfTrue(1, "-13-",  curry(groupUpTamedMonsters3, 4, 13, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_13_NAME]), "You do not have Monster No.13 tamed", player.hasStatusEffect(StatusEffects.TamedMonster13), "Add to Group No.4 monster from slot 13.");
				addButtonIfTrue(2, "-14-",  curry(groupUpTamedMonsters3, 4, 14, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_14_NAME]), "You do not have Monster No.14 tamed", player.hasStatusEffect(StatusEffects.TamedMonster14), "Add to Group No.4 monster from slot 14.");
				addButtonIfTrue(3, "-15-",  curry(groupUpTamedMonsters3, 4, 15, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_15_NAME]), "You do not have Monster No.15 tamed", player.hasStatusEffect(StatusEffects.TamedMonster15), "Add to Group No.4 monster from slot 15.");
				addButtonIfTrue(4, "-16-",  curry(groupUpTamedMonsters3, 4, 16, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_16_NAME]), "You do not have Monster No.16 tamed", player.hasStatusEffect(StatusEffects.TamedMonster16), "Add to Group No.4 monster from slot 16.");
				addButtonIfTrue(5, "-17-",  curry(groupUpTamedMonsters3, 4, 17, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_17_NAME]), "You do not have Monster No.17 tamed", player.hasStatusEffect(StatusEffects.TamedMonster17), "Add to Group No.4 monster from slot 17.");
				addButtonIfTrue(6, "-18-",  curry(groupUpTamedMonsters3, 4, 18, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_18_NAME]), "You do not have Monster No.18 tamed", player.hasStatusEffect(StatusEffects.TamedMonster18), "Add to Group No.4 monster from slot 18.");
			}
			if (tameMon == 12) {
				addButtonIfTrue(0, "-A1-",  curry(groupUpTamedMonsters3, 4, 51, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_A1_NAME]), "You do not have Monster No.A1 tamed", player.hasStatusEffect(StatusEffects.TamedMonster51), "Add to Group No.4 monster from slot A1.");
				addButtonIfTrue(1, "-A2-",  curry(groupUpTamedMonsters3, 4, 52, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_A2_NAME]), "You do not have Monster No.A2 tamed", player.hasStatusEffect(StatusEffects.TamedMonster52), "Add to Group No.4 monster from slot A2.");
				addButtonIfTrue(2, "-A3-",  curry(groupUpTamedMonsters3, 4, 53, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_A3_NAME]), "You do not have Monster No.A3 tamed", player.hasStatusEffect(StatusEffects.TamedMonster53), "Add to Group No.4 monster from slot A3.");
				addButtonIfTrue(3, "-A4-",  curry(groupUpTamedMonsters3, 4, 54, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_A4_NAME]), "You do not have Monster No.A4 tamed", player.hasStatusEffect(StatusEffects.TamedMonster54), "Add to Group No.4 monster from slot A4.");
				addButtonIfTrue(4, "-A5-",  curry(groupUpTamedMonsters3, 4, 55, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_A5_NAME]), "You do not have Monster No.A5 tamed", player.hasStatusEffect(StatusEffects.TamedMonster55), "Add to Group No.4 monster from slot A5.");
				addButtonIfTrue(5, "-A6-",  curry(groupUpTamedMonsters3, 4, 56, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_A6_NAME]), "You do not have Monster No.A6 tamed", player.hasStatusEffect(StatusEffects.TamedMonster56), "Add to Group No.4 monster from slot A6.");
				addButtonIfTrue(6, "-A7-",  curry(groupUpTamedMonsters3, 4, 57, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_A7_NAME]), "You do not have Monster No.A7 tamed", player.hasStatusEffect(StatusEffects.TamedMonster57), "Add to Group No.4 monster from slot A7.");
				addButtonIfTrue(7, "-A8-",  curry(groupUpTamedMonsters3, 4, 58, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_A8_NAME]), "You do not have Monster No.A8 tamed", player.hasStatusEffect(StatusEffects.TamedMonster58), "Add to Group No.4 monster from slot A8.");
				addButtonIfTrue(8, "-A9-",  curry(groupUpTamedMonsters3, 4, 59, flags[kFLAGS.TAMED_04_NAME], flags[kFLAGS.TAMED_A9_NAME]), "You do not have Monster No.A9 tamed", player.hasStatusEffect(StatusEffects.TamedMonster59), "Add to Group No.4 monster from slot A9.");
			}
			if (tameMon == 13) {
				addButtonIfTrue(0, "-1-",  curry(groupUpTamedMonsters3, 5, 1, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_01_NAME]), "You do not have Monster No.1 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster01) && player.statusEffectv4(StatusEffects.TamedMonster01) == 0), "Add to Group No.5 monster from slot 1.");
				addButtonIfTrue(1, "-2-",  curry(groupUpTamedMonsters3, 5, 2, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_02_NAME]), "You do not have Monster No.2 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster02) && player.statusEffectv4(StatusEffects.TamedMonster02) == 0), "Add to Group No.5 monster from slot 2.");
				addButtonIfTrue(2, "-3-",  curry(groupUpTamedMonsters3, 5, 3, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_03_NAME]), "You do not have Monster No.3 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster03) && player.statusEffectv4(StatusEffects.TamedMonster03) == 0), "Add to Group No.5 monster from slot 3.");
				addButtonIfTrue(3, "-4-",  curry(groupUpTamedMonsters3, 5, 4, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_04_NAME]), "You do not have Monster No.4 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster04) && player.statusEffectv4(StatusEffects.TamedMonster04) == 0), "Add to Group No.5 monster from slot 4.");
				addButtonIfTrue(4, "-6-",  curry(groupUpTamedMonsters3, 5, 6, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_06_NAME]), "You do not have Monster No.6 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster06) && player.statusEffectv4(StatusEffects.TamedMonster06) == 0), "Add to Group No.5 monster from slot 6.");
				addButtonIfTrue(5, "-7-",  curry(groupUpTamedMonsters3, 5, 7, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_07_NAME]), "You do not have Monster No.7 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster07) && player.statusEffectv4(StatusEffects.TamedMonster07) == 0), "Add to Group No.5 monster from slot 7.");
				addButtonIfTrue(6, "-8-",  curry(groupUpTamedMonsters3, 5, 8, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_08_NAME]), "You do not have Monster No.8 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster08) && player.statusEffectv4(StatusEffects.TamedMonster08) == 0), "Add to Group No.5 monster from slot 8.");
				addButtonIfTrue(7, "-9-",  curry(groupUpTamedMonsters3, 5, 9, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_09_NAME]), "You do not have Monster No.9 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster09) && player.statusEffectv4(StatusEffects.TamedMonster09) == 0), "Add to Group No.5 monster from slot 9.");
				addButtonIfTrue(8, "-10-",  curry(groupUpTamedMonsters3, 5, 10, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_10_NAME]), "You do not have Monster No.10 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster10) && player.statusEffectv4(StatusEffects.TamedMonster10) == 0), "Add to Group No.5 monster from slot 10.");
				addButtonIfTrue(9, "-11-",  curry(groupUpTamedMonsters3, 5, 11, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_11_NAME]), "You do not have Monster No.11 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster11) && player.statusEffectv4(StatusEffects.TamedMonster11) == 0), "Add to Group No.5 monster from slot 11.");
			}
			if (tameMon == 14) {
				addButtonIfTrue(0, "-12-",  curry(groupUpTamedMonsters3, 5, 12, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_12_NAME]), "You do not have Monster No.12 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster12) && player.statusEffectv4(StatusEffects.TamedMonster12) == 0), "Add to Group No.5 monster from slot 12.");
				addButtonIfTrue(1, "-13-",  curry(groupUpTamedMonsters3, 5, 13, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_13_NAME]), "You do not have Monster No.13 tamed", player.hasStatusEffect(StatusEffects.TamedMonster13), "Add to Group No.5 monster from slot 13.");
				addButtonIfTrue(2, "-14-",  curry(groupUpTamedMonsters3, 5, 14, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_14_NAME]), "You do not have Monster No.14 tamed", player.hasStatusEffect(StatusEffects.TamedMonster14), "Add to Group No.5 monster from slot 14.");
				addButtonIfTrue(3, "-15-",  curry(groupUpTamedMonsters3, 5, 15, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_15_NAME]), "You do not have Monster No.15 tamed", player.hasStatusEffect(StatusEffects.TamedMonster15), "Add to Group No.5 monster from slot 15.");
				addButtonIfTrue(4, "-16-",  curry(groupUpTamedMonsters3, 5, 16, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_16_NAME]), "You do not have Monster No.16 tamed", player.hasStatusEffect(StatusEffects.TamedMonster16), "Add to Group No.5 monster from slot 16.");
				addButtonIfTrue(5, "-17-",  curry(groupUpTamedMonsters3, 5, 17, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_17_NAME]), "You do not have Monster No.17 tamed", player.hasStatusEffect(StatusEffects.TamedMonster17), "Add to Group No.5 monster from slot 17.");
				addButtonIfTrue(6, "-18-",  curry(groupUpTamedMonsters3, 5, 18, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_18_NAME]), "You do not have Monster No.18 tamed", player.hasStatusEffect(StatusEffects.TamedMonster18), "Add to Group No.5 monster from slot 18.");
			}
			if (tameMon == 15) {
				addButtonIfTrue(0, "-A1-",  curry(groupUpTamedMonsters3, 5, 51, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_A1_NAME]), "You do not have Monster No.A1 tamed", player.hasStatusEffect(StatusEffects.TamedMonster51), "Add to Group No.5 monster from slot A1.");
				addButtonIfTrue(1, "-A2-",  curry(groupUpTamedMonsters3, 5, 52, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_A2_NAME]), "You do not have Monster No.A2 tamed", player.hasStatusEffect(StatusEffects.TamedMonster52), "Add to Group No.5 monster from slot A2.");
				addButtonIfTrue(2, "-A3-",  curry(groupUpTamedMonsters3, 5, 53, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_A3_NAME]), "You do not have Monster No.A3 tamed", player.hasStatusEffect(StatusEffects.TamedMonster53), "Add to Group No.5 monster from slot A3.");
				addButtonIfTrue(3, "-A4-",  curry(groupUpTamedMonsters3, 5, 54, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_A4_NAME]), "You do not have Monster No.A4 tamed", player.hasStatusEffect(StatusEffects.TamedMonster54), "Add to Group No.5 monster from slot A4.");
				addButtonIfTrue(4, "-A5-",  curry(groupUpTamedMonsters3, 5, 55, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_A5_NAME]), "You do not have Monster No.A5 tamed", player.hasStatusEffect(StatusEffects.TamedMonster55), "Add to Group No.5 monster from slot A5.");
				addButtonIfTrue(5, "-A6-",  curry(groupUpTamedMonsters3, 5, 56, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_A6_NAME]), "You do not have Monster No.A6 tamed", player.hasStatusEffect(StatusEffects.TamedMonster56), "Add to Group No.5 monster from slot A6.");
				addButtonIfTrue(6, "-A7-",  curry(groupUpTamedMonsters3, 5, 57, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_A7_NAME]), "You do not have Monster No.A7 tamed", player.hasStatusEffect(StatusEffects.TamedMonster57), "Add to Group No.5 monster from slot A7.");
				addButtonIfTrue(7, "-A8-",  curry(groupUpTamedMonsters3, 5, 58, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_A8_NAME]), "You do not have Monster No.A8 tamed", player.hasStatusEffect(StatusEffects.TamedMonster58), "Add to Group No.5 monster from slot A8.");
				addButtonIfTrue(8, "-A9-",  curry(groupUpTamedMonsters3, 5, 59, flags[kFLAGS.TAMED_05_NAME], flags[kFLAGS.TAMED_A9_NAME]), "You do not have Monster No.A9 tamed", player.hasStatusEffect(StatusEffects.TamedMonster59), "Add to Group No.5 monster from slot A9.");
			}
			if (tameMon == 16) {
				addButtonIfTrue(0, "-1-",  curry(groupUpTamedMonsters3, 6, 1, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_01_NAME]), "You do not have Monster No.1 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster01) && player.statusEffectv4(StatusEffects.TamedMonster01) == 0), "Add to Group No.6 monster from slot 1.");
				addButtonIfTrue(1, "-2-",  curry(groupUpTamedMonsters3, 6, 2, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_02_NAME]), "You do not have Monster No.2 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster02) && player.statusEffectv4(StatusEffects.TamedMonster02) == 0), "Add to Group No.6 monster from slot 2.");
				addButtonIfTrue(2, "-3-",  curry(groupUpTamedMonsters3, 6, 3, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_03_NAME]), "You do not have Monster No.3 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster03) && player.statusEffectv4(StatusEffects.TamedMonster03) == 0), "Add to Group No.6 monster from slot 3.");
				addButtonIfTrue(3, "-4-",  curry(groupUpTamedMonsters3, 6, 4, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_04_NAME]), "You do not have Monster No.4 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster04) && player.statusEffectv4(StatusEffects.TamedMonster04) == 0), "Add to Group No.6 monster from slot 4.");
				addButtonIfTrue(4, "-5-",  curry(groupUpTamedMonsters3, 6, 5, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_05_NAME]), "You do not have Monster No.5 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster05) && player.statusEffectv4(StatusEffects.TamedMonster05) == 0), "Add to Group No.6 monster from slot 5.");
				addButtonIfTrue(5, "-7-",  curry(groupUpTamedMonsters3, 6, 7, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_07_NAME]), "You do not have Monster No.7 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster07) && player.statusEffectv4(StatusEffects.TamedMonster07) == 0), "Add to Group No.6 monster from slot 7.");
				addButtonIfTrue(6, "-8-",  curry(groupUpTamedMonsters3, 6, 8, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_08_NAME]), "You do not have Monster No.8 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster08) && player.statusEffectv4(StatusEffects.TamedMonster08) == 0), "Add to Group No.6 monster from slot 8.");
				addButtonIfTrue(7, "-9-",  curry(groupUpTamedMonsters3, 6, 9, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_09_NAME]), "You do not have Monster No.9 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster09) && player.statusEffectv4(StatusEffects.TamedMonster09) == 0), "Add to Group No.6 monster from slot 9.");
				addButtonIfTrue(8, "-10-",  curry(groupUpTamedMonsters3, 6, 10, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_10_NAME]), "You do not have Monster No.10 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster10) && player.statusEffectv4(StatusEffects.TamedMonster10) == 0), "Add to Group No.6 monster from slot 10.");
				addButtonIfTrue(9, "-11-",  curry(groupUpTamedMonsters3, 6, 11, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_11_NAME]), "You do not have Monster No.11 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster11) && player.statusEffectv4(StatusEffects.TamedMonster11) == 0), "Add to Group No.6 monster from slot 11.");
			}
			if (tameMon == 17) {
				addButtonIfTrue(0, "-12-",  curry(groupUpTamedMonsters3, 6, 12, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_12_NAME]), "You do not have Monster No.12 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster12) && player.statusEffectv4(StatusEffects.TamedMonster12) == 0), "Add to Group No.6 monster from slot 12.");
				addButtonIfTrue(1, "-13-",  curry(groupUpTamedMonsters3, 6, 13, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_13_NAME]), "You do not have Monster No.13 tamed", player.hasStatusEffect(StatusEffects.TamedMonster13), "Add to Group No.6 monster from slot 13.");
				addButtonIfTrue(2, "-14-",  curry(groupUpTamedMonsters3, 6, 14, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_14_NAME]), "You do not have Monster No.14 tamed", player.hasStatusEffect(StatusEffects.TamedMonster14), "Add to Group No.6 monster from slot 14.");
				addButtonIfTrue(3, "-15-",  curry(groupUpTamedMonsters3, 6, 15, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_15_NAME]), "You do not have Monster No.15 tamed", player.hasStatusEffect(StatusEffects.TamedMonster15), "Add to Group No.6 monster from slot 15.");
				addButtonIfTrue(4, "-16-",  curry(groupUpTamedMonsters3, 6, 16, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_16_NAME]), "You do not have Monster No.16 tamed", player.hasStatusEffect(StatusEffects.TamedMonster16), "Add to Group No.6 monster from slot 16.");
				addButtonIfTrue(5, "-17-",  curry(groupUpTamedMonsters3, 6, 17, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_17_NAME]), "You do not have Monster No.17 tamed", player.hasStatusEffect(StatusEffects.TamedMonster17), "Add to Group No.6 monster from slot 17.");
				addButtonIfTrue(6, "-18-",  curry(groupUpTamedMonsters3, 6, 18, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_18_NAME]), "You do not have Monster No.18 tamed", player.hasStatusEffect(StatusEffects.TamedMonster18), "Add to Group No.6 monster from slot 18.");
			}
			if (tameMon == 18) {
				addButtonIfTrue(0, "-A1-",  curry(groupUpTamedMonsters3, 6, 51, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_A1_NAME]), "You do not have Monster No.A1 tamed", player.hasStatusEffect(StatusEffects.TamedMonster51), "Add to Group No.6 monster from slot A1.");
				addButtonIfTrue(1, "-A2-",  curry(groupUpTamedMonsters3, 6, 52, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_A2_NAME]), "You do not have Monster No.A2 tamed", player.hasStatusEffect(StatusEffects.TamedMonster52), "Add to Group No.6 monster from slot A2.");
				addButtonIfTrue(2, "-A3-",  curry(groupUpTamedMonsters3, 6, 53, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_A3_NAME]), "You do not have Monster No.A3 tamed", player.hasStatusEffect(StatusEffects.TamedMonster53), "Add to Group No.6 monster from slot A3.");
				addButtonIfTrue(3, "-A4-",  curry(groupUpTamedMonsters3, 6, 54, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_A4_NAME]), "You do not have Monster No.A4 tamed", player.hasStatusEffect(StatusEffects.TamedMonster54), "Add to Group No.6 monster from slot A4.");
				addButtonIfTrue(4, "-A5-",  curry(groupUpTamedMonsters3, 6, 55, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_A5_NAME]), "You do not have Monster No.A5 tamed", player.hasStatusEffect(StatusEffects.TamedMonster55), "Add to Group No.6 monster from slot A5.");
				addButtonIfTrue(5, "-A6-",  curry(groupUpTamedMonsters3, 6, 56, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_A6_NAME]), "You do not have Monster No.A6 tamed", player.hasStatusEffect(StatusEffects.TamedMonster56), "Add to Group No.6 monster from slot A6.");
				addButtonIfTrue(6, "-A7-",  curry(groupUpTamedMonsters3, 6, 57, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_A7_NAME]), "You do not have Monster No.A7 tamed", player.hasStatusEffect(StatusEffects.TamedMonster57), "Add to Group No.6 monster from slot A7.");
				addButtonIfTrue(7, "-A8-",  curry(groupUpTamedMonsters3, 6, 58, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_A8_NAME]), "You do not have Monster No.A8 tamed", player.hasStatusEffect(StatusEffects.TamedMonster58), "Add to Group No.6 monster from slot A8.");
				addButtonIfTrue(8, "-A9-",  curry(groupUpTamedMonsters3, 6, 59, flags[kFLAGS.TAMED_06_NAME], flags[kFLAGS.TAMED_A9_NAME]), "You do not have Monster No.A9 tamed", player.hasStatusEffect(StatusEffects.TamedMonster59), "Add to Group No.6 monster from slot A9.");
			}
			if (tameMon == 19) {
				addButtonIfTrue(0, "-1-",  curry(groupUpTamedMonsters3, 7, 1, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_01_NAME]), "You do not have Monster No.1 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster01) && player.statusEffectv4(StatusEffects.TamedMonster01) == 0), "Add to Group No.7 monster from slot 1.");
				addButtonIfTrue(1, "-2-",  curry(groupUpTamedMonsters3, 7, 2, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_02_NAME]), "You do not have Monster No.2 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster02) && player.statusEffectv4(StatusEffects.TamedMonster02) == 0), "Add to Group No.7 monster from slot 2.");
				addButtonIfTrue(2, "-3-",  curry(groupUpTamedMonsters3, 7, 3, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_03_NAME]), "You do not have Monster No.3 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster03) && player.statusEffectv4(StatusEffects.TamedMonster03) == 0), "Add to Group No.7 monster from slot 3.");
				addButtonIfTrue(3, "-4-",  curry(groupUpTamedMonsters3, 7, 4, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_04_NAME]), "You do not have Monster No.4 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster04) && player.statusEffectv4(StatusEffects.TamedMonster04) == 0), "Add to Group No.7 monster from slot 4.");
				addButtonIfTrue(4, "-5-",  curry(groupUpTamedMonsters3, 7, 5, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_05_NAME]), "You do not have Monster No.5 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster05) && player.statusEffectv4(StatusEffects.TamedMonster05) == 0), "Add to Group No.7 monster from slot 5.");
				addButtonIfTrue(5, "-6-",  curry(groupUpTamedMonsters3, 7, 6, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_06_NAME]), "You do not have Monster No.6 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster06) && player.statusEffectv4(StatusEffects.TamedMonster06) == 0), "Add to Group No.7 monster from slot 6.");
				addButtonIfTrue(6, "-8-",  curry(groupUpTamedMonsters3, 7, 8, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_08_NAME]), "You do not have Monster No.8 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster08) && player.statusEffectv4(StatusEffects.TamedMonster08) == 0), "Add to Group No.7 monster from slot 8.");
				addButtonIfTrue(7, "-9-",  curry(groupUpTamedMonsters3, 7, 9, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_09_NAME]), "You do not have Monster No.9 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster09) && player.statusEffectv4(StatusEffects.TamedMonster09) == 0), "Add to Group No.7 monster from slot 9.");
				addButtonIfTrue(8, "-10-",  curry(groupUpTamedMonsters3, 7, 10, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_10_NAME]), "You do not have Monster No.10 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster10) && player.statusEffectv4(StatusEffects.TamedMonster10) == 0), "Add to Group No.7 monster from slot 10.");
				addButtonIfTrue(9, "-11-",  curry(groupUpTamedMonsters3, 7, 11, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_11_NAME]), "You do not have Monster No.11 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster11) && player.statusEffectv4(StatusEffects.TamedMonster11) == 0), "Add to Group No.7 monster from slot 11.");
			}
			if (tameMon == 20) {
				addButtonIfTrue(0, "-12-",  curry(groupUpTamedMonsters3, 7, 12, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_12_NAME]), "You do not have Monster No.12 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster12) && player.statusEffectv4(StatusEffects.TamedMonster12) == 0), "Add to Group No.7 monster from slot 12.");
				addButtonIfTrue(1, "-13-",  curry(groupUpTamedMonsters3, 7, 13, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_13_NAME]), "You do not have Monster No.13 tamed", player.hasStatusEffect(StatusEffects.TamedMonster13), "Add to Group No.7 monster from slot 13.");
				addButtonIfTrue(2, "-14-",  curry(groupUpTamedMonsters3, 7, 14, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_14_NAME]), "You do not have Monster No.14 tamed", player.hasStatusEffect(StatusEffects.TamedMonster14), "Add to Group No.7 monster from slot 14.");
				addButtonIfTrue(3, "-15-",  curry(groupUpTamedMonsters3, 7, 15, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_15_NAME]), "You do not have Monster No.15 tamed", player.hasStatusEffect(StatusEffects.TamedMonster15), "Add to Group No.7 monster from slot 15.");
				addButtonIfTrue(4, "-16-",  curry(groupUpTamedMonsters3, 7, 16, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_16_NAME]), "You do not have Monster No.16 tamed", player.hasStatusEffect(StatusEffects.TamedMonster16), "Add to Group No.7 monster from slot 16.");
				addButtonIfTrue(5, "-17-",  curry(groupUpTamedMonsters3, 7, 17, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_17_NAME]), "You do not have Monster No.17 tamed", player.hasStatusEffect(StatusEffects.TamedMonster17), "Add to Group No.7 monster from slot 17.");
				addButtonIfTrue(6, "-18-",  curry(groupUpTamedMonsters3, 7, 18, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_18_NAME]), "You do not have Monster No.18 tamed", player.hasStatusEffect(StatusEffects.TamedMonster18), "Add to Group No.7 monster from slot 18.");
			}
			if (tameMon == 21) {
				addButtonIfTrue(0, "-A1-",  curry(groupUpTamedMonsters3, 7, 51, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_A1_NAME]), "You do not have Monster No.A1 tamed", player.hasStatusEffect(StatusEffects.TamedMonster51), "Add to Group No.7 monster from slot A1.");
				addButtonIfTrue(1, "-A2-",  curry(groupUpTamedMonsters3, 7, 52, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_A2_NAME]), "You do not have Monster No.A2 tamed", player.hasStatusEffect(StatusEffects.TamedMonster52), "Add to Group No.7 monster from slot A2.");
				addButtonIfTrue(2, "-A3-",  curry(groupUpTamedMonsters3, 7, 53, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_A3_NAME]), "You do not have Monster No.A3 tamed", player.hasStatusEffect(StatusEffects.TamedMonster53), "Add to Group No.7 monster from slot A3.");
				addButtonIfTrue(3, "-A4-",  curry(groupUpTamedMonsters3, 7, 54, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_A4_NAME]), "You do not have Monster No.A4 tamed", player.hasStatusEffect(StatusEffects.TamedMonster54), "Add to Group No.7 monster from slot A4.");
				addButtonIfTrue(4, "-A5-",  curry(groupUpTamedMonsters3, 7, 55, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_A5_NAME]), "You do not have Monster No.A5 tamed", player.hasStatusEffect(StatusEffects.TamedMonster55), "Add to Group No.7 monster from slot A5.");
				addButtonIfTrue(5, "-A6-",  curry(groupUpTamedMonsters3, 7, 56, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_A6_NAME]), "You do not have Monster No.A6 tamed", player.hasStatusEffect(StatusEffects.TamedMonster56), "Add to Group No.7 monster from slot A6.");
				addButtonIfTrue(6, "-A7-",  curry(groupUpTamedMonsters3, 7, 57, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_A7_NAME]), "You do not have Monster No.A7 tamed", player.hasStatusEffect(StatusEffects.TamedMonster57), "Add to Group No.7 monster from slot A7.");
				addButtonIfTrue(7, "-A8-",  curry(groupUpTamedMonsters3, 7, 58, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_A8_NAME]), "You do not have Monster No.A8 tamed", player.hasStatusEffect(StatusEffects.TamedMonster58), "Add to Group No.7 monster from slot A8.");
				addButtonIfTrue(8, "-A9-",  curry(groupUpTamedMonsters3, 7, 59, flags[kFLAGS.TAMED_07_NAME], flags[kFLAGS.TAMED_A9_NAME]), "You do not have Monster No.A9 tamed", player.hasStatusEffect(StatusEffects.TamedMonster59), "Add to Group No.7 monster from slot A9.");
			}
			if (tameMon == 22) {
				addButtonIfTrue(0, "-1-",  curry(groupUpTamedMonsters3, 8, 1, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_01_NAME]), "You do not have Monster No.1 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster01) && player.statusEffectv4(StatusEffects.TamedMonster01) == 0), "Add to Group No.8 monster from slot 1.");
				addButtonIfTrue(1, "-2-",  curry(groupUpTamedMonsters3, 8, 2, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_02_NAME]), "You do not have Monster No.2 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster02) && player.statusEffectv4(StatusEffects.TamedMonster02) == 0), "Add to Group No.8 monster from slot 2.");
				addButtonIfTrue(2, "-3-",  curry(groupUpTamedMonsters3, 8, 3, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_03_NAME]), "You do not have Monster No.3 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster03) && player.statusEffectv4(StatusEffects.TamedMonster03) == 0), "Add to Group No.8 monster from slot 3.");
				addButtonIfTrue(3, "-4-",  curry(groupUpTamedMonsters3, 8, 4, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_04_NAME]), "You do not have Monster No.4 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster04) && player.statusEffectv4(StatusEffects.TamedMonster04) == 0), "Add to Group No.8 monster from slot 4.");
				addButtonIfTrue(4, "-5-",  curry(groupUpTamedMonsters3, 8, 5, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_05_NAME]), "You do not have Monster No.5 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster05) && player.statusEffectv4(StatusEffects.TamedMonster05) == 0), "Add to Group No.8 monster from slot 5.");
				addButtonIfTrue(5, "-6-",  curry(groupUpTamedMonsters3, 8, 6, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_06_NAME]), "You do not have Monster No.6 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster06) && player.statusEffectv4(StatusEffects.TamedMonster06) == 0), "Add to Group No.8 monster from slot 6.");
				addButtonIfTrue(6, "-7-",  curry(groupUpTamedMonsters3, 8, 7, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_07_NAME]), "You do not have Monster No.7 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster07) && player.statusEffectv4(StatusEffects.TamedMonster07) == 0), "Add to Group No.8 monster from slot 7.");
				addButtonIfTrue(7, "-9-",  curry(groupUpTamedMonsters3, 8, 9, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_09_NAME]), "You do not have Monster No.9 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster09) && player.statusEffectv4(StatusEffects.TamedMonster09) == 0), "Add to Group No.8 monster from slot 9.");
				addButtonIfTrue(8, "-10-",  curry(groupUpTamedMonsters3, 8, 10, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_10_NAME]), "You do not have Monster No.10 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster10) && player.statusEffectv4(StatusEffects.TamedMonster10) == 0), "Add to Group No.8 monster from slot 10.");
				addButtonIfTrue(9, "-11-",  curry(groupUpTamedMonsters3, 8, 11, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_11_NAME]), "You do not have Monster No.11 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster11) && player.statusEffectv4(StatusEffects.TamedMonster11) == 0), "Add to Group No.8 monster from slot 11.");
			}
			if (tameMon == 23) {
				addButtonIfTrue(0, "-12-",  curry(groupUpTamedMonsters3, 8, 12, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_12_NAME]), "You do not have Monster No.12 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster12) && player.statusEffectv4(StatusEffects.TamedMonster12) == 0), "Add to Group No.8 monster from slot 12.");
				addButtonIfTrue(1, "-13-",  curry(groupUpTamedMonsters3, 8, 13, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_13_NAME]), "You do not have Monster No.13 tamed", player.hasStatusEffect(StatusEffects.TamedMonster13), "Add to Group No.8 monster from slot 13.");
				addButtonIfTrue(2, "-14-",  curry(groupUpTamedMonsters3, 8, 14, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_14_NAME]), "You do not have Monster No.14 tamed", player.hasStatusEffect(StatusEffects.TamedMonster14), "Add to Group No.8 monster from slot 14.");
				addButtonIfTrue(3, "-15-",  curry(groupUpTamedMonsters3, 8, 15, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_15_NAME]), "You do not have Monster No.15 tamed", player.hasStatusEffect(StatusEffects.TamedMonster15), "Add to Group No.8 monster from slot 15.");
				addButtonIfTrue(4, "-16-",  curry(groupUpTamedMonsters3, 8, 16, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_16_NAME]), "You do not have Monster No.16 tamed", player.hasStatusEffect(StatusEffects.TamedMonster16), "Add to Group No.8 monster from slot 16.");
				addButtonIfTrue(5, "-17-",  curry(groupUpTamedMonsters3, 8, 17, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_17_NAME]), "You do not have Monster No.17 tamed", player.hasStatusEffect(StatusEffects.TamedMonster17), "Add to Group No.8 monster from slot 17.");
				addButtonIfTrue(6, "-18-",  curry(groupUpTamedMonsters3, 8, 18, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_18_NAME]), "You do not have Monster No.18 tamed", player.hasStatusEffect(StatusEffects.TamedMonster18), "Add to Group No.8 monster from slot 18.");
			}
			if (tameMon == 24) {
				addButtonIfTrue(0, "-A1-",  curry(groupUpTamedMonsters3, 8, 51, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_A1_NAME]), "You do not have Monster No.A1 tamed", player.hasStatusEffect(StatusEffects.TamedMonster51), "Add to Group No.8 monster from slot A1.");
				addButtonIfTrue(1, "-A2-",  curry(groupUpTamedMonsters3, 8, 52, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_A2_NAME]), "You do not have Monster No.A2 tamed", player.hasStatusEffect(StatusEffects.TamedMonster52), "Add to Group No.8 monster from slot A2.");
				addButtonIfTrue(2, "-A3-",  curry(groupUpTamedMonsters3, 8, 53, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_A3_NAME]), "You do not have Monster No.A3 tamed", player.hasStatusEffect(StatusEffects.TamedMonster53), "Add to Group No.8 monster from slot A3.");
				addButtonIfTrue(3, "-A4-",  curry(groupUpTamedMonsters3, 8, 54, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_A4_NAME]), "You do not have Monster No.A4 tamed", player.hasStatusEffect(StatusEffects.TamedMonster54), "Add to Group No.8 monster from slot A4.");
				addButtonIfTrue(4, "-A5-",  curry(groupUpTamedMonsters3, 8, 55, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_A5_NAME]), "You do not have Monster No.A5 tamed", player.hasStatusEffect(StatusEffects.TamedMonster55), "Add to Group No.8 monster from slot A5.");
				addButtonIfTrue(5, "-A6-",  curry(groupUpTamedMonsters3, 8, 56, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_A6_NAME]), "You do not have Monster No.A6 tamed", player.hasStatusEffect(StatusEffects.TamedMonster56), "Add to Group No.8 monster from slot A6.");
				addButtonIfTrue(6, "-A7-",  curry(groupUpTamedMonsters3, 8, 57, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_A7_NAME]), "You do not have Monster No.A7 tamed", player.hasStatusEffect(StatusEffects.TamedMonster57), "Add to Group No.8 monster from slot A7.");
				addButtonIfTrue(7, "-A8-",  curry(groupUpTamedMonsters3, 8, 58, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_A8_NAME]), "You do not have Monster No.A8 tamed", player.hasStatusEffect(StatusEffects.TamedMonster58), "Add to Group No.8 monster from slot A8.");
				addButtonIfTrue(8, "-A9-",  curry(groupUpTamedMonsters3, 8, 59, flags[kFLAGS.TAMED_08_NAME], flags[kFLAGS.TAMED_A9_NAME]), "You do not have Monster No.A9 tamed", player.hasStatusEffect(StatusEffects.TamedMonster59), "Add to Group No.8 monster from slot A9.");
			}
			if (tameMon == 25) {
				addButtonIfTrue(0, "-1-",  curry(groupUpTamedMonsters3, 9, 1, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_01_NAME]), "You do not have Monster No.1 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster01) && player.statusEffectv4(StatusEffects.TamedMonster01) == 0), "Add to Group No.9 monster from slot 1.");
				addButtonIfTrue(1, "-2-",  curry(groupUpTamedMonsters3, 9, 2, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_02_NAME]), "You do not have Monster No.2 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster02) && player.statusEffectv4(StatusEffects.TamedMonster02) == 0), "Add to Group No.9 monster from slot 2.");
				addButtonIfTrue(2, "-3-",  curry(groupUpTamedMonsters3, 9, 3, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_03_NAME]), "You do not have Monster No.3 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster03) && player.statusEffectv4(StatusEffects.TamedMonster03) == 0), "Add to Group No.9 monster from slot 3.");
				addButtonIfTrue(3, "-4-",  curry(groupUpTamedMonsters3, 9, 4, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_04_NAME]), "You do not have Monster No.4 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster04) && player.statusEffectv4(StatusEffects.TamedMonster04) == 0), "Add to Group No.9 monster from slot 4.");
				addButtonIfTrue(4, "-5-",  curry(groupUpTamedMonsters3, 9, 5, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_05_NAME]), "You do not have Monster No.5 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster05) && player.statusEffectv4(StatusEffects.TamedMonster05) == 0), "Add to Group No.9 monster from slot 5.");
				addButtonIfTrue(5, "-6-",  curry(groupUpTamedMonsters3, 9, 6, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_06_NAME]), "You do not have Monster No.6 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster06) && player.statusEffectv4(StatusEffects.TamedMonster06) == 0), "Add to Group No.9 monster from slot 6.");
				addButtonIfTrue(6, "-7-",  curry(groupUpTamedMonsters3, 9, 7, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_07_NAME]), "You do not have Monster No.7 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster07) && player.statusEffectv4(StatusEffects.TamedMonster07) == 0), "Add to Group No.9 monster from slot 7.");
				addButtonIfTrue(7, "-8-",  curry(groupUpTamedMonsters3, 9, 8, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_08_NAME]), "You do not have Monster No.8 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster08) && player.statusEffectv4(StatusEffects.TamedMonster08) == 0), "Add to Group No.9 monster from slot 8.");
				addButtonIfTrue(8, "-10-",  curry(groupUpTamedMonsters3, 9, 10, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_10_NAME]), "You do not have Monster No.10 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster10) && player.statusEffectv4(StatusEffects.TamedMonster10) == 0), "Add to Group No.9 monster from slot 10.");
				addButtonIfTrue(9, "-11-",  curry(groupUpTamedMonsters3, 9, 11, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_11_NAME]), "You do not have Monster No.11 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster11) && player.statusEffectv4(StatusEffects.TamedMonster11) == 0), "Add to Group No.9 monster from slot 11.");
			}
			if (tameMon == 26) {
				addButtonIfTrue(0, "-12-",  curry(groupUpTamedMonsters3, 9, 12, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_12_NAME]), "You do not have Monster No.12 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster12) && player.statusEffectv4(StatusEffects.TamedMonster12) == 0), "Add to Group No.9 monster from slot 12.");
				addButtonIfTrue(1, "-13-",  curry(groupUpTamedMonsters3, 9, 13, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_13_NAME]), "You do not have Monster No.13 tamed", player.hasStatusEffect(StatusEffects.TamedMonster13), "Add to Group No.9 monster from slot 13.");
				addButtonIfTrue(2, "-14-",  curry(groupUpTamedMonsters3, 9, 14, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_14_NAME]), "You do not have Monster No.14 tamed", player.hasStatusEffect(StatusEffects.TamedMonster14), "Add to Group No.9 monster from slot 14.");
				addButtonIfTrue(3, "-15-",  curry(groupUpTamedMonsters3, 9, 15, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_15_NAME]), "You do not have Monster No.15 tamed", player.hasStatusEffect(StatusEffects.TamedMonster15), "Add to Group No.9 monster from slot 15.");
				addButtonIfTrue(4, "-16-",  curry(groupUpTamedMonsters3, 9, 16, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_16_NAME]), "You do not have Monster No.16 tamed", player.hasStatusEffect(StatusEffects.TamedMonster16), "Add to Group No.9 monster from slot 16.");
				addButtonIfTrue(5, "-17-",  curry(groupUpTamedMonsters3, 9, 17, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_17_NAME]), "You do not have Monster No.17 tamed", player.hasStatusEffect(StatusEffects.TamedMonster17), "Add to Group No.9 monster from slot 17.");
				addButtonIfTrue(6, "-18-",  curry(groupUpTamedMonsters3, 9, 18, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_18_NAME]), "You do not have Monster No.18 tamed", player.hasStatusEffect(StatusEffects.TamedMonster18), "Add to Group No.9 monster from slot 18.");
			}
			if (tameMon == 27) {
				addButtonIfTrue(0, "-A1-",  curry(groupUpTamedMonsters3, 9, 51, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_A1_NAME]), "You do not have Monster No.A1 tamed", player.hasStatusEffect(StatusEffects.TamedMonster51), "Add to Group No.9 monster from slot A1.");
				addButtonIfTrue(1, "-A2-",  curry(groupUpTamedMonsters3, 9, 52, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_A2_NAME]), "You do not have Monster No.A2 tamed", player.hasStatusEffect(StatusEffects.TamedMonster52), "Add to Group No.9 monster from slot A2.");
				addButtonIfTrue(2, "-A3-",  curry(groupUpTamedMonsters3, 9, 53, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_A3_NAME]), "You do not have Monster No.A3 tamed", player.hasStatusEffect(StatusEffects.TamedMonster53), "Add to Group No.9 monster from slot A3.");
				addButtonIfTrue(3, "-A4-",  curry(groupUpTamedMonsters3, 9, 54, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_A4_NAME]), "You do not have Monster No.A4 tamed", player.hasStatusEffect(StatusEffects.TamedMonster54), "Add to Group No.9 monster from slot A4.");
				addButtonIfTrue(4, "-A5-",  curry(groupUpTamedMonsters3, 9, 55, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_A5_NAME]), "You do not have Monster No.A5 tamed", player.hasStatusEffect(StatusEffects.TamedMonster55), "Add to Group No.9 monster from slot A5.");
				addButtonIfTrue(5, "-A6-",  curry(groupUpTamedMonsters3, 9, 56, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_A6_NAME]), "You do not have Monster No.A6 tamed", player.hasStatusEffect(StatusEffects.TamedMonster56), "Add to Group No.9 monster from slot A6.");
				addButtonIfTrue(6, "-A7-",  curry(groupUpTamedMonsters3, 9, 57, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_A7_NAME]), "You do not have Monster No.A7 tamed", player.hasStatusEffect(StatusEffects.TamedMonster57), "Add to Group No.9 monster from slot A7.");
				addButtonIfTrue(7, "-A8-",  curry(groupUpTamedMonsters3, 9, 58, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_A8_NAME]), "You do not have Monster No.A8 tamed", player.hasStatusEffect(StatusEffects.TamedMonster58), "Add to Group No.9 monster from slot A8.");
				addButtonIfTrue(8, "-A9-",  curry(groupUpTamedMonsters3, 9, 59, flags[kFLAGS.TAMED_09_NAME], flags[kFLAGS.TAMED_A9_NAME]), "You do not have Monster No.A9 tamed", player.hasStatusEffect(StatusEffects.TamedMonster59), "Add to Group No.9 monster from slot A9.");
			}
			if (tameMon == 28) {
				addButtonIfTrue(0, "-1-",  curry(groupUpTamedMonsters3, 10, 1, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_01_NAME]), "You do not have Monster No.1 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster01) && player.statusEffectv4(StatusEffects.TamedMonster01) == 0), "Add to Group No.10 monster from slot 1.");
				addButtonIfTrue(1, "-2-",  curry(groupUpTamedMonsters3, 10, 2, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_02_NAME]), "You do not have Monster No.2 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster02) && player.statusEffectv4(StatusEffects.TamedMonster02) == 0), "Add to Group No.10 monster from slot 2.");
				addButtonIfTrue(2, "-3-",  curry(groupUpTamedMonsters3, 10, 3, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_03_NAME]), "You do not have Monster No.3 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster03) && player.statusEffectv4(StatusEffects.TamedMonster03) == 0), "Add to Group No.10 monster from slot 3.");
				addButtonIfTrue(3, "-4-",  curry(groupUpTamedMonsters3, 10, 4, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_04_NAME]), "You do not have Monster No.4 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster04) && player.statusEffectv4(StatusEffects.TamedMonster04) == 0), "Add to Group No.10 monster from slot 4.");
				addButtonIfTrue(4, "-5-",  curry(groupUpTamedMonsters3, 10, 5, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_05_NAME]), "You do not have Monster No.5 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster05) && player.statusEffectv4(StatusEffects.TamedMonster05) == 0), "Add to Group No.10 monster from slot 5.");
				addButtonIfTrue(5, "-6-",  curry(groupUpTamedMonsters3, 10, 6, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_06_NAME]), "You do not have Monster No.6 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster06) && player.statusEffectv4(StatusEffects.TamedMonster06) == 0), "Add to Group No.10 monster from slot 6.");
				addButtonIfTrue(6, "-7-",  curry(groupUpTamedMonsters3, 10, 7, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_07_NAME]), "You do not have Monster No.7 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster07) && player.statusEffectv4(StatusEffects.TamedMonster07) == 0), "Add to Group No.10 monster from slot 7.");
				addButtonIfTrue(7, "-8-",  curry(groupUpTamedMonsters3, 10, 8, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_08_NAME]), "You do not have Monster No.8 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster08) && player.statusEffectv4(StatusEffects.TamedMonster08) == 0), "Add to Group No.10 monster from slot 8.");
				addButtonIfTrue(8, "-9-",  curry(groupUpTamedMonsters3, 10, 9, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_09_NAME]), "You do not have Monster No.9 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster09) && player.statusEffectv4(StatusEffects.TamedMonster09) == 0), "Add to Group No.10 monster from slot 9.");
				addButtonIfTrue(9, "-11-",  curry(groupUpTamedMonsters3, 10, 11, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_11_NAME]), "You do not have Monster No.11 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster11) && player.statusEffectv4(StatusEffects.TamedMonster11) == 0), "Add to Group No.10 monster from slot 11.");
			}
			if (tameMon == 29) {
				addButtonIfTrue(0, "-12-",  curry(groupUpTamedMonsters3, 10, 12, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_12_NAME]), "You do not have Monster No.12 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster12) && player.statusEffectv4(StatusEffects.TamedMonster12) == 0), "Add to Group No.10 monster from slot 12.");
				addButtonIfTrue(1, "-13-",  curry(groupUpTamedMonsters3, 10, 13, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_13_NAME]), "You do not have Monster No.13 tamed", player.hasStatusEffect(StatusEffects.TamedMonster13), "Add to Group No.10 monster from slot 13.");
				addButtonIfTrue(2, "-14-",  curry(groupUpTamedMonsters3, 10, 14, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_14_NAME]), "You do not have Monster No.14 tamed", player.hasStatusEffect(StatusEffects.TamedMonster14), "Add to Group No.10 monster from slot 14.");
				addButtonIfTrue(3, "-15-",  curry(groupUpTamedMonsters3, 10, 15, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_15_NAME]), "You do not have Monster No.15 tamed", player.hasStatusEffect(StatusEffects.TamedMonster15), "Add to Group No.10 monster from slot 15.");
				addButtonIfTrue(4, "-16-",  curry(groupUpTamedMonsters3, 10, 16, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_16_NAME]), "You do not have Monster No.16 tamed", player.hasStatusEffect(StatusEffects.TamedMonster16), "Add to Group No.10 monster from slot 16.");
				addButtonIfTrue(5, "-17-",  curry(groupUpTamedMonsters3, 10, 17, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_17_NAME]), "You do not have Monster No.17 tamed", player.hasStatusEffect(StatusEffects.TamedMonster17), "Add to Group No.10 monster from slot 17.");
				addButtonIfTrue(6, "-18-",  curry(groupUpTamedMonsters3, 10, 18, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_18_NAME]), "You do not have Monster No.18 tamed", player.hasStatusEffect(StatusEffects.TamedMonster18), "Add to Group No.10 monster from slot 18.");
			}
			if (tameMon == 30) {
				addButtonIfTrue(0, "-A1-",  curry(groupUpTamedMonsters3, 10, 51, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_A1_NAME]), "You do not have Monster No.A1 tamed", player.hasStatusEffect(StatusEffects.TamedMonster51), "Add to Group No.10 monster from slot A1.");
				addButtonIfTrue(1, "-A2-",  curry(groupUpTamedMonsters3, 10, 52, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_A2_NAME]), "You do not have Monster No.A2 tamed", player.hasStatusEffect(StatusEffects.TamedMonster52), "Add to Group No.10 monster from slot A2.");
				addButtonIfTrue(2, "-A3-",  curry(groupUpTamedMonsters3, 10, 53, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_A3_NAME]), "You do not have Monster No.A3 tamed", player.hasStatusEffect(StatusEffects.TamedMonster53), "Add to Group No.10 monster from slot A3.");
				addButtonIfTrue(3, "-A4-",  curry(groupUpTamedMonsters3, 10, 54, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_A4_NAME]), "You do not have Monster No.A4 tamed", player.hasStatusEffect(StatusEffects.TamedMonster54), "Add to Group No.10 monster from slot A4.");
				addButtonIfTrue(4, "-A5-",  curry(groupUpTamedMonsters3, 10, 55, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_A5_NAME]), "You do not have Monster No.A5 tamed", player.hasStatusEffect(StatusEffects.TamedMonster55), "Add to Group No.10 monster from slot A5.");
				addButtonIfTrue(5, "-A6-",  curry(groupUpTamedMonsters3, 10, 56, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_A6_NAME]), "You do not have Monster No.A6 tamed", player.hasStatusEffect(StatusEffects.TamedMonster56), "Add to Group No.10 monster from slot A6.");
				addButtonIfTrue(6, "-A7-",  curry(groupUpTamedMonsters3, 10, 57, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_A7_NAME]), "You do not have Monster No.A7 tamed", player.hasStatusEffect(StatusEffects.TamedMonster57), "Add to Group No.10 monster from slot A7.");
				addButtonIfTrue(7, "-A8-",  curry(groupUpTamedMonsters3, 10, 58, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_A8_NAME]), "You do not have Monster No.A8 tamed", player.hasStatusEffect(StatusEffects.TamedMonster58), "Add to Group No.10 monster from slot A8.");
				addButtonIfTrue(8, "-A9-",  curry(groupUpTamedMonsters3, 10, 59, flags[kFLAGS.TAMED_10_NAME], flags[kFLAGS.TAMED_A9_NAME]), "You do not have Monster No.A9 tamed", player.hasStatusEffect(StatusEffects.TamedMonster59), "Add to Group No.10 monster from slot A9.");
			}
			if (tameMon == 31) {
				addButtonIfTrue(0, "-1-",  curry(groupUpTamedMonsters3, 11, 1, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_01_NAME]), "You do not have Monster No.1 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster01) && player.statusEffectv4(StatusEffects.TamedMonster01) == 0), "Add to Group No.11 monster from slot 1.");
				addButtonIfTrue(1, "-2-",  curry(groupUpTamedMonsters3, 11, 2, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_02_NAME]), "You do not have Monster No.2 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster02) && player.statusEffectv4(StatusEffects.TamedMonster02) == 0), "Add to Group No.11 monster from slot 2.");
				addButtonIfTrue(2, "-3-",  curry(groupUpTamedMonsters3, 11, 3, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_03_NAME]), "You do not have Monster No.3 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster03) && player.statusEffectv4(StatusEffects.TamedMonster03) == 0), "Add to Group No.11 monster from slot 3.");
				addButtonIfTrue(3, "-4-",  curry(groupUpTamedMonsters3, 11, 4, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_04_NAME]), "You do not have Monster No.4 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster04) && player.statusEffectv4(StatusEffects.TamedMonster04) == 0), "Add to Group No.11 monster from slot 4.");
				addButtonIfTrue(4, "-5-",  curry(groupUpTamedMonsters3, 11, 5, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_05_NAME]), "You do not have Monster No.5 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster05) && player.statusEffectv4(StatusEffects.TamedMonster05) == 0), "Add to Group No.11 monster from slot 5.");
				addButtonIfTrue(5, "-6-",  curry(groupUpTamedMonsters3, 11, 6, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_06_NAME]), "You do not have Monster No.6 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster06) && player.statusEffectv4(StatusEffects.TamedMonster06) == 0), "Add to Group No.11 monster from slot 6.");
				addButtonIfTrue(6, "-7-",  curry(groupUpTamedMonsters3, 11, 7, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_07_NAME]), "You do not have Monster No.7 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster07) && player.statusEffectv4(StatusEffects.TamedMonster07) == 0), "Add to Group No.11 monster from slot 7.");
				addButtonIfTrue(7, "-8-",  curry(groupUpTamedMonsters3, 11, 8, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_08_NAME]), "You do not have Monster No.8 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster08) && player.statusEffectv4(StatusEffects.TamedMonster08) == 0), "Add to Group No.11 monster from slot 8.");
				addButtonIfTrue(8, "-9-",  curry(groupUpTamedMonsters3, 11, 9, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_09_NAME]), "You do not have Monster No.9 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster09) && player.statusEffectv4(StatusEffects.TamedMonster09) == 0), "Add to Group No.11 monster from slot 9.");
				addButtonIfTrue(9, "-10-",  curry(groupUpTamedMonsters3, 11, 10, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_10_NAME]), "You do not have Monster No.10 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster10) && player.statusEffectv4(StatusEffects.TamedMonster10) == 0), "Add to Group No.11 monster from slot 10.");
			}
			if (tameMon == 32) {
				addButtonIfTrue(0, "-12-",  curry(groupUpTamedMonsters3, 11, 12, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_12_NAME]), "You do not have Monster No.12 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster12) && player.statusEffectv4(StatusEffects.TamedMonster12) == 0), "Add to Group No.11 monster from slot 12.");
				addButtonIfTrue(1, "-13-",  curry(groupUpTamedMonsters3, 11, 13, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_13_NAME]), "You do not have Monster No.13 tamed", player.hasStatusEffect(StatusEffects.TamedMonster13), "Add to Group No.11 monster from slot 13.");
				addButtonIfTrue(2, "-14-",  curry(groupUpTamedMonsters3, 11, 14, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_14_NAME]), "You do not have Monster No.14 tamed", player.hasStatusEffect(StatusEffects.TamedMonster14), "Add to Group No.11 monster from slot 14.");
				addButtonIfTrue(3, "-15-",  curry(groupUpTamedMonsters3, 11, 15, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_15_NAME]), "You do not have Monster No.15 tamed", player.hasStatusEffect(StatusEffects.TamedMonster15), "Add to Group No.11 monster from slot 15.");
				addButtonIfTrue(4, "-16-",  curry(groupUpTamedMonsters3, 11, 16, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_16_NAME]), "You do not have Monster No.16 tamed", player.hasStatusEffect(StatusEffects.TamedMonster16), "Add to Group No.11 monster from slot 16.");
				addButtonIfTrue(5, "-17-",  curry(groupUpTamedMonsters3, 11, 17, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_17_NAME]), "You do not have Monster No.17 tamed", player.hasStatusEffect(StatusEffects.TamedMonster17), "Add to Group No.11 monster from slot 17.");
				addButtonIfTrue(6, "-18-",  curry(groupUpTamedMonsters3, 11, 18, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_18_NAME]), "You do not have Monster No.18 tamed", player.hasStatusEffect(StatusEffects.TamedMonster18), "Add to Group No.11 monster from slot 18.");
			}
			if (tameMon == 33) {
				addButtonIfTrue(0, "-A1-",  curry(groupUpTamedMonsters3, 11, 51, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_A1_NAME]), "You do not have Monster No.A1 tamed", player.hasStatusEffect(StatusEffects.TamedMonster51), "Add to Group No.11 monster from slot A1.");
				addButtonIfTrue(1, "-A2-",  curry(groupUpTamedMonsters3, 11, 52, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_A2_NAME]), "You do not have Monster No.A2 tamed", player.hasStatusEffect(StatusEffects.TamedMonster52), "Add to Group No.11 monster from slot A2.");
				addButtonIfTrue(2, "-A3-",  curry(groupUpTamedMonsters3, 11, 53, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_A3_NAME]), "You do not have Monster No.A3 tamed", player.hasStatusEffect(StatusEffects.TamedMonster53), "Add to Group No.11 monster from slot A3.");
				addButtonIfTrue(3, "-A4-",  curry(groupUpTamedMonsters3, 11, 54, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_A4_NAME]), "You do not have Monster No.A4 tamed", player.hasStatusEffect(StatusEffects.TamedMonster54), "Add to Group No.11 monster from slot A4.");
				addButtonIfTrue(4, "-A5-",  curry(groupUpTamedMonsters3, 11, 55, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_A5_NAME]), "You do not have Monster No.A5 tamed", player.hasStatusEffect(StatusEffects.TamedMonster55), "Add to Group No.11 monster from slot A5.");
				addButtonIfTrue(5, "-A6-",  curry(groupUpTamedMonsters3, 11, 56, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_A6_NAME]), "You do not have Monster No.A6 tamed", player.hasStatusEffect(StatusEffects.TamedMonster56), "Add to Group No.11 monster from slot A6.");
				addButtonIfTrue(6, "-A7-",  curry(groupUpTamedMonsters3, 11, 57, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_A7_NAME]), "You do not have Monster No.A7 tamed", player.hasStatusEffect(StatusEffects.TamedMonster57), "Add to Group No.11 monster from slot A7.");
				addButtonIfTrue(7, "-A8-",  curry(groupUpTamedMonsters3, 11, 58, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_A8_NAME]), "You do not have Monster No.A8 tamed", player.hasStatusEffect(StatusEffects.TamedMonster58), "Add to Group No.11 monster from slot A8.");
				addButtonIfTrue(8, "-A9-",  curry(groupUpTamedMonsters3, 11, 59, flags[kFLAGS.TAMED_11_NAME], flags[kFLAGS.TAMED_A9_NAME]), "You do not have Monster No.A9 tamed", player.hasStatusEffect(StatusEffects.TamedMonster59), "Add to Group No.11 monster from slot A9.");
			}
			if (tameMon == 34) {
				addButtonIfTrue(0, "-1-",  curry(groupUpTamedMonsters3, 12, 1, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_01_NAME]), "You do not have Monster No.1 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster01) && player.statusEffectv4(StatusEffects.TamedMonster01) == 0), "Add to Group No.12 monster from slot 1.");
				addButtonIfTrue(1, "-2-",  curry(groupUpTamedMonsters3, 12, 2, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_02_NAME]), "You do not have Monster No.2 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster02) && player.statusEffectv4(StatusEffects.TamedMonster02) == 0), "Add to Group No.12 monster from slot 2.");
				addButtonIfTrue(2, "-3-",  curry(groupUpTamedMonsters3, 12, 3, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_03_NAME]), "You do not have Monster No.3 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster03) && player.statusEffectv4(StatusEffects.TamedMonster03) == 0), "Add to Group No.12 monster from slot 3.");
				addButtonIfTrue(3, "-4-",  curry(groupUpTamedMonsters3, 12, 4, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_04_NAME]), "You do not have Monster No.4 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster04) && player.statusEffectv4(StatusEffects.TamedMonster04) == 0), "Add to Group No.12 monster from slot 4.");
				addButtonIfTrue(4, "-5-",  curry(groupUpTamedMonsters3, 12, 5, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_05_NAME]), "You do not have Monster No.5 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster05) && player.statusEffectv4(StatusEffects.TamedMonster05) == 0), "Add to Group No.12 monster from slot 5.");
				addButtonIfTrue(5, "-6-",  curry(groupUpTamedMonsters3, 12, 6, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_06_NAME]), "You do not have Monster No.6 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster06) && player.statusEffectv4(StatusEffects.TamedMonster06) == 0), "Add to Group No.12 monster from slot 6.");
				addButtonIfTrue(6, "-7-",  curry(groupUpTamedMonsters3, 12, 7, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_07_NAME]), "You do not have Monster No.7 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster07) && player.statusEffectv4(StatusEffects.TamedMonster07) == 0), "Add to Group No.12 monster from slot 7.");
				addButtonIfTrue(7, "-8-",  curry(groupUpTamedMonsters3, 12, 8, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_08_NAME]), "You do not have Monster No.8 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster08) && player.statusEffectv4(StatusEffects.TamedMonster08) == 0), "Add to Group No.12 monster from slot 8.");
				addButtonIfTrue(8, "-9-",  curry(groupUpTamedMonsters3, 12, 9, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_09_NAME]), "You do not have Monster No.9 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster09) && player.statusEffectv4(StatusEffects.TamedMonster09) == 0), "Add to Group No.12 monster from slot 9.");
				addButtonIfTrue(9, "-10-",  curry(groupUpTamedMonsters3, 12, 10, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_10_NAME]), "You do not have Monster No.10 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster10) && player.statusEffectv4(StatusEffects.TamedMonster10) == 0), "Add to Group No.12 monster from slot 10.");
			}
			if (tameMon == 35) {
				addButtonIfTrue(0, "-11-",  curry(groupUpTamedMonsters3, 12, 11, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_11_NAME]), "You do not have Monster No.11 tamed or it's not single monster in that slot", (player.hasStatusEffect(StatusEffects.TamedMonster11) && player.statusEffectv4(StatusEffects.TamedMonster11) == 0), "Add to Group No.12 monster from slot 11.");
				addButtonIfTrue(1, "-13-",  curry(groupUpTamedMonsters3, 12, 13, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_13_NAME]), "You do not have Monster No.13 tamed", player.hasStatusEffect(StatusEffects.TamedMonster13), "Add to Group No.12 monster from slot 13.");
				addButtonIfTrue(2, "-14-",  curry(groupUpTamedMonsters3, 12, 14, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_14_NAME]), "You do not have Monster No.14 tamed", player.hasStatusEffect(StatusEffects.TamedMonster14), "Add to Group No.12 monster from slot 14.");
				addButtonIfTrue(3, "-15-",  curry(groupUpTamedMonsters3, 12, 15, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_15_NAME]), "You do not have Monster No.15 tamed", player.hasStatusEffect(StatusEffects.TamedMonster15), "Add to Group No.12 monster from slot 15.");
				addButtonIfTrue(4, "-16-",  curry(groupUpTamedMonsters3, 12, 16, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_16_NAME]), "You do not have Monster No.16 tamed", player.hasStatusEffect(StatusEffects.TamedMonster16), "Add to Group No.12 monster from slot 16.");
				addButtonIfTrue(5, "-17-",  curry(groupUpTamedMonsters3, 12, 17, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_17_NAME]), "You do not have Monster No.17 tamed", player.hasStatusEffect(StatusEffects.TamedMonster17), "Add to Group No.12 monster from slot 17.");
				addButtonIfTrue(6, "-18-",  curry(groupUpTamedMonsters3, 12, 18, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_18_NAME]), "You do not have Monster No.18 tamed", player.hasStatusEffect(StatusEffects.TamedMonster18), "Add to Group No.12 monster from slot 18.");
			}
			if (tameMon == 36) {
				addButtonIfTrue(0, "-A1-",  curry(groupUpTamedMonsters3, 12, 51, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_A1_NAME]), "You do not have Monster No.A1 tamed", player.hasStatusEffect(StatusEffects.TamedMonster51), "Add to Group No.12 monster from slot A1.");
				addButtonIfTrue(1, "-A2-",  curry(groupUpTamedMonsters3, 12, 52, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_A2_NAME]), "You do not have Monster No.A2 tamed", player.hasStatusEffect(StatusEffects.TamedMonster52), "Add to Group No.12 monster from slot A2.");
				addButtonIfTrue(2, "-A3-",  curry(groupUpTamedMonsters3, 12, 53, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_A3_NAME]), "You do not have Monster No.A3 tamed", player.hasStatusEffect(StatusEffects.TamedMonster53), "Add to Group No.12 monster from slot A3.");
				addButtonIfTrue(3, "-A4-",  curry(groupUpTamedMonsters3, 12, 54, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_A4_NAME]), "You do not have Monster No.A4 tamed", player.hasStatusEffect(StatusEffects.TamedMonster54), "Add to Group No.12 monster from slot A4.");
				addButtonIfTrue(4, "-A5-",  curry(groupUpTamedMonsters3, 12, 55, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_A5_NAME]), "You do not have Monster No.A5 tamed", player.hasStatusEffect(StatusEffects.TamedMonster55), "Add to Group No.12 monster from slot A5.");
				addButtonIfTrue(5, "-A6-",  curry(groupUpTamedMonsters3, 12, 56, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_A6_NAME]), "You do not have Monster No.A6 tamed", player.hasStatusEffect(StatusEffects.TamedMonster56), "Add to Group No.12 monster from slot A6.");
				addButtonIfTrue(6, "-A7-",  curry(groupUpTamedMonsters3, 12, 57, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_A7_NAME]), "You do not have Monster No.A7 tamed", player.hasStatusEffect(StatusEffects.TamedMonster57), "Add to Group No.12 monster from slot A7.");
				addButtonIfTrue(7, "-A8-",  curry(groupUpTamedMonsters3, 12, 58, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_A8_NAME]), "You do not have Monster No.A8 tamed", player.hasStatusEffect(StatusEffects.TamedMonster58), "Add to Group No.12 monster from slot A8.");
				addButtonIfTrue(8, "-A9-",  curry(groupUpTamedMonsters3, 12, 59, flags[kFLAGS.TAMED_12_NAME], flags[kFLAGS.TAMED_A9_NAME]), "You do not have Monster No.A9 tamed", player.hasStatusEffect(StatusEffects.TamedMonster59), "Add to Group No.12 monster from slot A9.");
			}
			addButton(14, "Back", curry(groupUpTamedMonsters, page));
		}
		public function groupUpTamedMonsters3(tameMonA:Number, tameMonB:Number, tameMon1:String, tameMon2:String):void {
			if (tameMonA == 1) {
				if (tameMon1 == tameMon2) groupUpTamedMonstersSuccess(tameMonA, tameMonB);
				else groupUpTamedMonstersFail();
			}
			if (tameMonA == 2) {
				if (tameMon1 == tameMon2) groupUpTamedMonstersSuccess(tameMonA, tameMonB);
				else groupUpTamedMonstersFail();
			}
			if (tameMonA == 3) {
				if (tameMon1 == tameMon2) groupUpTamedMonstersSuccess(tameMonA, tameMonB);
				else groupUpTamedMonstersFail();
			}
			if (tameMonA == 4) {
				if (tameMon1 == tameMon2) groupUpTamedMonstersSuccess(tameMonA, tameMonB);
				else groupUpTamedMonstersFail();
			}
			if (tameMonA == 5) {
				if (tameMon1 == tameMon2) groupUpTamedMonstersSuccess(tameMonA, tameMonB);
				else groupUpTamedMonstersFail();
			}
			if (tameMonA == 6) {
				if (tameMon1 == tameMon2) groupUpTamedMonstersSuccess(tameMonA, tameMonB);
				else groupUpTamedMonstersFail();
			}
			if (tameMonA == 7) {
				if (tameMon1 == tameMon2) groupUpTamedMonstersSuccess(tameMonA, tameMonB);
				else groupUpTamedMonstersFail();
			}
			if (tameMonA == 8) {
				if (tameMon1 == tameMon2) groupUpTamedMonstersSuccess(tameMonA, tameMonB);
				else groupUpTamedMonstersFail();
			}
			if (tameMonA == 9) {
				if (tameMon1 == tameMon2) groupUpTamedMonstersSuccess(tameMonA, tameMonB);
				else groupUpTamedMonstersFail();
			}
			if (tameMonA == 10) {
				if (tameMon1 == tameMon2) groupUpTamedMonstersSuccess(tameMonA, tameMonB);
				else groupUpTamedMonstersFail();
			}
			if (tameMonA == 11) {
				if (tameMon1 == tameMon2) groupUpTamedMonstersSuccess(tameMonA, tameMonB);
				else groupUpTamedMonstersFail();
			}
			if (tameMonA == 12) {
				if (tameMon1 == tameMon2) groupUpTamedMonstersSuccess(tameMonA, tameMonB);
				else groupUpTamedMonstersFail();
			}
		}
		public function groupUpTamedMonstersSuccess(tameMonA:Number, tameMonB:Number):void {
			clearOutput();
			outputText("You succeed to add monster to form/expand group of monsters.");
			if (tameMonA == 1) player.addStatusValue(StatusEffects.TamedMonster01, 4, 1);
			if (tameMonA == 2) player.addStatusValue(StatusEffects.TamedMonster02, 4, 1);
			if (tameMonA == 3) player.addStatusValue(StatusEffects.TamedMonster03, 4, 1);
			if (tameMonA == 4) player.addStatusValue(StatusEffects.TamedMonster04, 4, 1);
			if (tameMonA == 5) player.addStatusValue(StatusEffects.TamedMonster05, 4, 1);
			if (tameMonA == 6) player.addStatusValue(StatusEffects.TamedMonster06, 4, 1);
			if (tameMonA == 7) player.addStatusValue(StatusEffects.TamedMonster07, 4, 1);
			if (tameMonA == 8) player.addStatusValue(StatusEffects.TamedMonster08, 4, 1);
			if (tameMonA == 9) player.addStatusValue(StatusEffects.TamedMonster09, 4, 1);
			if (tameMonA == 10) player.addStatusValue(StatusEffects.TamedMonster10, 4, 1);
			if (tameMonA == 11) player.addStatusValue(StatusEffects.TamedMonster11, 4, 1);
			if (tameMonA == 12) player.addStatusValue(StatusEffects.TamedMonster12, 4, 1);
			clearingTamedMonsterSlot(tameMonB);
			doNext(accessTamedWinionsMainMenu, 1);
		}
		public function groupUpTamedMonstersFail():void {
			clearOutput();
			outputText("You failed to add monster to form/expand group of monsters.");
			doNext(accessTamedWinionsMainMenu, 1);
		}
		public function tamingAttemptRelease(tameMon:Number, inCamp:Boolean = false):void {
			outputText("\n\nYou decide to set ");
			clearingTamedMonsterSlot(tameMon, true);
			outputText(" free, unleashing your friend back into Mareth.");
			if (inCamp) doNext(accessTamedWinionsMainMenu, 1);
			else doNext(tamingAttemptYes);
		}

		private function clearingTamedMonsterSlot(tameMon:Number, textOn:Boolean = false):void {
			if (tameMon == 1) {
				if (textOn) outputText("" + flags[kFLAGS.TAMED_01_NAME] + "");
				player.removeStatusEffect(StatusEffects.TamedMonster01);
				player.removeStatusEffect(StatusEffects.TamedMonster01a);
				player.removeStatusEffect(StatusEffects.TamedMonster01b);
				flags[kFLAGS.TAMED_01_NAME] = "";
			}
			if (tameMon == 2) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_02_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster02);
				player.removeStatusEffect(StatusEffects.TamedMonster02a);
				player.removeStatusEffect(StatusEffects.TamedMonster02b);
				flags[kFLAGS.TAMED_02_NAME] = "";
			}
			if (tameMon == 3) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_03_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster03);
				player.removeStatusEffect(StatusEffects.TamedMonster03a);
				player.removeStatusEffect(StatusEffects.TamedMonster03b);
				flags[kFLAGS.TAMED_03_NAME] = "";
			}
			if (tameMon == 4) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_04_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster04);
				player.removeStatusEffect(StatusEffects.TamedMonster04a);
				player.removeStatusEffect(StatusEffects.TamedMonster04b);
				flags[kFLAGS.TAMED_04_NAME] = "";
			}
			if (tameMon == 5) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_05_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster05);
				player.removeStatusEffect(StatusEffects.TamedMonster05a);
				player.removeStatusEffect(StatusEffects.TamedMonster05b);
				flags[kFLAGS.TAMED_05_NAME] = "";
			}
			if (tameMon == 6) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_06_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster06);
				player.removeStatusEffect(StatusEffects.TamedMonster06a);
				player.removeStatusEffect(StatusEffects.TamedMonster06b);
				flags[kFLAGS.TAMED_06_NAME] = "";
			}
			if (tameMon == 7) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_07_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster07);
				player.removeStatusEffect(StatusEffects.TamedMonster07a);
				player.removeStatusEffect(StatusEffects.TamedMonster07b);
				flags[kFLAGS.TAMED_07_NAME] = "";
			}
			if (tameMon == 8) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_08_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster08);
				player.removeStatusEffect(StatusEffects.TamedMonster08a);
				player.removeStatusEffect(StatusEffects.TamedMonster08b);
				flags[kFLAGS.TAMED_08_NAME] = "";
			}
			if (tameMon == 9) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_09_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster09);
				player.removeStatusEffect(StatusEffects.TamedMonster09a);
				player.removeStatusEffect(StatusEffects.TamedMonster09b);
				flags[kFLAGS.TAMED_09_NAME] = "";
			}
			if (tameMon == 10) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_10_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster10);
				player.removeStatusEffect(StatusEffects.TamedMonster10a);
				player.removeStatusEffect(StatusEffects.TamedMonster10b);
				flags[kFLAGS.TAMED_10_NAME] = "";
			}
			if (tameMon == 11) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_11_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster11);
				player.removeStatusEffect(StatusEffects.TamedMonster11a);
				player.removeStatusEffect(StatusEffects.TamedMonster11b);
				flags[kFLAGS.TAMED_11_NAME] = "";
			}
			if (tameMon == 12) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_12_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster12);
				player.removeStatusEffect(StatusEffects.TamedMonster12a);
				player.removeStatusEffect(StatusEffects.TamedMonster12b);
				flags[kFLAGS.TAMED_12_NAME] = "";
			}
			if (tameMon == 13) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_13_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster13);
				player.removeStatusEffect(StatusEffects.TamedMonster13a);
				player.removeStatusEffect(StatusEffects.TamedMonster13b);
				flags[kFLAGS.TAMED_13_NAME] = "";
			}
			if (tameMon == 14) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_14_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster14);
				player.removeStatusEffect(StatusEffects.TamedMonster14a);
				player.removeStatusEffect(StatusEffects.TamedMonster14b);
				flags[kFLAGS.TAMED_14_NAME] = "";
			}
			if (tameMon == 15) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_15_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster15);
				player.removeStatusEffect(StatusEffects.TamedMonster15a);
				player.removeStatusEffect(StatusEffects.TamedMonster15b);
				flags[kFLAGS.TAMED_15_NAME] = "";
			}
			if (tameMon == 16) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_16_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster16);
				player.removeStatusEffect(StatusEffects.TamedMonster16a);
				player.removeStatusEffect(StatusEffects.TamedMonster16b);
				flags[kFLAGS.TAMED_16_NAME] = "";
			}
			if (tameMon == 17) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_17_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster17);
				player.removeStatusEffect(StatusEffects.TamedMonster17a);
				player.removeStatusEffect(StatusEffects.TamedMonster17b);
				flags[kFLAGS.TAMED_17_NAME] = "";
			}
			if (tameMon == 18) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_18_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster18);
				player.removeStatusEffect(StatusEffects.TamedMonster18a);
				player.removeStatusEffect(StatusEffects.TamedMonster18b);
				flags[kFLAGS.TAMED_18_NAME] = "";
			}
			if (tameMon == 19) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_19_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster19);
				player.removeStatusEffect(StatusEffects.TamedMonster19a);
				player.removeStatusEffect(StatusEffects.TamedMonster19b);
				flags[kFLAGS.TAMED_19_NAME] = "";
			}
			if (tameMon == 20) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_20_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster20);
				player.removeStatusEffect(StatusEffects.TamedMonster20a);
				player.removeStatusEffect(StatusEffects.TamedMonster20b);
				flags[kFLAGS.TAMED_20_NAME] = "";
			}
			if (tameMon == 51) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_A1_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster51);
				flags[kFLAGS.TAMED_A1_NAME] = "";
			}
			if (tameMon == 52) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_A2_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster52);
				flags[kFLAGS.TAMED_A2_NAME] = "";
			}
			if (tameMon == 53) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_A3_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster53);
				flags[kFLAGS.TAMED_A3_NAME] = "";
			}
			if (tameMon == 54) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_A4_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster54);
				flags[kFLAGS.TAMED_A4_NAME] = "";
			}
			if (tameMon == 55) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_A5_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster55);
				flags[kFLAGS.TAMED_A5_NAME] = "";
			}
			if (tameMon == 56) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_A6_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster56);
				flags[kFLAGS.TAMED_A6_NAME] = "";
			}
			if (tameMon == 57) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_A7_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster57);
				flags[kFLAGS.TAMED_A7_NAME] = "";
			}
			if (tameMon == 58) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_A8_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster58);
				flags[kFLAGS.TAMED_A8_NAME] = "";
			}
			if (tameMon == 59) {
				if (textOn) outputText(""+flags[kFLAGS.TAMED_A9_NAME]+"");
				player.removeStatusEffect(StatusEffects.TamedMonster59);
				flags[kFLAGS.TAMED_A9_NAME] = "";
			}
		}
		public function equipRingOfTaming():void {
			if (player.hasStatusEffect(StatusEffects.RingOfTamingCount)) player.addStatusValue(StatusEffects.RingOfTamingCount, 1, 1);
			else player.createStatusEffect(StatusEffects.RingOfTamingCount, 1, 0, 0, 0);
		}
		public function unequipRingOfTaming():void {
			if (player.statusEffectv1(StatusEffects.RingOfTamingCount) > 1) player.addStatusValue(StatusEffects.RingOfTamingCount, 1, -1);
			else player.removeStatusEffect(StatusEffects.RingOfTamingCount);
		}

		//----------
		//
		//  GOLEMS
		//
		//----------

		public function maxTemporalGolemsBagSize():Number {
			var maxTemporalGolemsBagSizeCounter:Number = 0;
			if (player.hasPerk(PerkLib.JobGolemancer)) maxTemporalGolemsBagSizeCounter += 15;
			if (player.hasPerk(PerkLib.BeginnerGolemMaker)) maxTemporalGolemsBagSizeCounter += 6;
			if (player.hasPerk(PerkLib.ApprenticeGolemMaker)) maxTemporalGolemsBagSizeCounter += 6;
			if (player.hasPerk(PerkLib.ExpertGolemMaker)) maxTemporalGolemsBagSizeCounter += 6;
			if (player.hasPerk(PerkLib.GolemArmyJuniorLieutenant)) maxTemporalGolemsBagSizeCounter += 2;
			if (player.hasPerk(PerkLib.GolemArmyLieutenant)) maxTemporalGolemsBagSizeCounter += 4;
			if (player.hasPerk(PerkLib.GolemArmyCaptain)) maxTemporalGolemsBagSizeCounter += 6;
			if (player.hasPerk(PerkLib.GolemArmyMajor)) maxTemporalGolemsBagSizeCounter += 8;
			if (player.hasPerk(PerkLib.GolemArmyLieutenantColonel)) maxTemporalGolemsBagSizeCounter += 10;
			if (player.hasPerk(PerkLib.GolemArmyColonel)) maxTemporalGolemsBagSizeCounter += 12;
			if (player.hasPerk(PerkLib.GolemArmyGeneral)) maxTemporalGolemsBagSizeCounter += 14;
			if (player.hasPerk(PerkLib.GolemArmyMajorGeneral)) maxTemporalGolemsBagSizeCounter += 16;
			if (player.hasPerk(PerkLib.TemporalGolemsRestructuration)) maxTemporalGolemsBagSizeCounter += 5;
			if (player.hasPerk(PerkLib.TemporalGolemsRestructurationEx)) maxTemporalGolemsBagSizeCounter += 10;
			if (player.hasPerk(PerkLib.BiggerGolemBagI)) maxTemporalGolemsBagSizeCounter += 6;
			if (player.hasPerk(PerkLib.BiggerGolemBagII)) maxTemporalGolemsBagSizeCounter += 6;
			if (player.hasPerk(PerkLib.BiggerGolemBagIII)) maxTemporalGolemsBagSizeCounter += 6;
			if (player.hasPerk(PerkLib.BiggerGolemBagIV)) maxTemporalGolemsBagSizeCounter += 6;
			if (player.hasPerk(PerkLib.BiggerGolemBagV)) maxTemporalGolemsBagSizeCounter += 6;
			if (player.hasPerk(PerkLib.BiggerGolemBagVI)) maxTemporalGolemsBagSizeCounter += 6;
			return maxTemporalGolemsBagSizeCounter;
		}
		public function maxPermanentStoneGolemsBagSize():Number {
			var maxPermanentStoneGolemsBagSizeCounter:Number = 0;
			if (player.hasPerk(PerkLib.MasterGolemMaker)) maxPermanentStoneGolemsBagSizeCounter += 1;
			if (player.hasPerk(PerkLib.GrandMasterGolemMaker)) maxPermanentStoneGolemsBagSizeCounter += 1;
			if (player.hasPerk(PerkLib.EpicGolemMaker)) maxPermanentStoneGolemsBagSizeCounter += 2;
			if (player.hasPerk(PerkLib.EpicGolemMaker2ndCircle)) maxPermanentStoneGolemsBagSizeCounter += 2;
			if (player.hasPerk(PerkLib.EpicGolemMaker3rdCircle)) maxPermanentStoneGolemsBagSizeCounter += 2;
			if (player.hasPerk(PerkLib.LegendaryGolemMaker)) maxPermanentStoneGolemsBagSizeCounter += 2;
			if (player.hasPerk(PerkLib.LegendaryGolemMaker2ndCircle)) maxPermanentStoneGolemsBagSizeCounter += 2;
			if (player.hasPerk(PerkLib.GolemArmyJuniorLieutenant)) maxPermanentStoneGolemsBagSizeCounter += 1;
			if (player.hasPerk(PerkLib.GolemArmyLieutenant)) maxPermanentStoneGolemsBagSizeCounter += 2;
			if (player.hasPerk(PerkLib.GolemArmyCaptain)) maxPermanentStoneGolemsBagSizeCounter += 3;
			if (player.hasPerk(PerkLib.GolemArmyMajor)) maxPermanentStoneGolemsBagSizeCounter += 4;
			if (player.hasPerk(PerkLib.GolemArmyLieutenantColonel)) maxPermanentStoneGolemsBagSizeCounter += 5;
			if (player.hasPerk(PerkLib.GolemArmyColonel)) maxPermanentStoneGolemsBagSizeCounter += 6;
			if (player.hasPerk(PerkLib.GolemArmyGeneral)) maxPermanentStoneGolemsBagSizeCounter += 7;
			if (player.hasPerk(PerkLib.GolemArmyMajorGeneral)) maxPermanentStoneGolemsBagSizeCounter += 8;
			if (player.hasPerk(PerkLib.MasterGolemMaker)) {
				if (player.hasPerk(PerkLib.BiggerGolemBagI)) maxPermanentStoneGolemsBagSizeCounter += 1;
				if (player.hasPerk(PerkLib.BiggerGolemBagII)) maxPermanentStoneGolemsBagSizeCounter += 1;
				if (player.hasPerk(PerkLib.BiggerGolemBagIII)) maxPermanentStoneGolemsBagSizeCounter += 1;
				if (player.hasPerk(PerkLib.BiggerGolemBagIV)) maxPermanentStoneGolemsBagSizeCounter += 1;
				if (player.hasPerk(PerkLib.BiggerGolemBagV)) maxPermanentStoneGolemsBagSizeCounter += 1;
				if (player.hasPerk(PerkLib.BiggerGolemBagVI)) maxPermanentStoneGolemsBagSizeCounter += 1;
			}
			return maxPermanentStoneGolemsBagSizeCounter;
		}
		public function maxPermanentImprovedStoneGolemsBagSize():Number {
			var maxPermanentImprovedStoneGolemsBagSizeCounter:Number = 0;
			if (player.hasPerk(PerkLib.EpicGolemMaker)) maxPermanentImprovedStoneGolemsBagSizeCounter += 1;
			if (player.hasPerk(PerkLib.GolemArmyCaptain)) maxPermanentImprovedStoneGolemsBagSizeCounter += 1;
			if (player.hasPerk(PerkLib.GolemArmyMajor)) maxPermanentImprovedStoneGolemsBagSizeCounter += 1;
			if (player.hasPerk(PerkLib.GolemArmyLieutenantColonel)) maxPermanentImprovedStoneGolemsBagSizeCounter += 1;
			if (player.hasPerk(PerkLib.GolemArmyColonel)) maxPermanentImprovedStoneGolemsBagSizeCounter += 1;
			if (player.hasPerk(PerkLib.GolemArmyGeneral)) maxPermanentImprovedStoneGolemsBagSizeCounter += 1;
			if (player.hasPerk(PerkLib.GolemArmyMajorGeneral)) maxPermanentImprovedStoneGolemsBagSizeCounter += 1;
			return maxPermanentImprovedStoneGolemsBagSizeCounter;
		}
		public function maxPermanentSteelGolemsBagSize():Number {
			var maxPermanentSteelGolemsBagSizeCounter:Number = 0;
			if (player.hasPerk(PerkLib.AdvancedGolemancyTheory)) maxPermanentSteelGolemsBagSizeCounter += 1;
			if (player.hasPerk(PerkLib.GolemArmyCaptain)) maxPermanentSteelGolemsBagSizeCounter += 1;
			if (player.hasPerk(PerkLib.GolemArmyMajor)) maxPermanentSteelGolemsBagSizeCounter += 1;
			if (player.hasPerk(PerkLib.GolemArmyLieutenantColonel)) maxPermanentSteelGolemsBagSizeCounter += 1;
			if (player.hasPerk(PerkLib.GolemArmyColonel)) maxPermanentSteelGolemsBagSizeCounter += 1;
			if (player.hasPerk(PerkLib.GolemArmyGeneral)) maxPermanentSteelGolemsBagSizeCounter += 1;
			if (player.hasPerk(PerkLib.GolemArmyMajorGeneral)) maxPermanentSteelGolemsBagSizeCounter += 1;
			return maxPermanentSteelGolemsBagSizeCounter;
		}
		public function maxPermanentImprovedSteelGolemsBagSize():Number {
			var maxPermanentImprovedSteelGolemsBagSizeCounter:Number = 0;
			if (player.hasPerk(PerkLib.LegendaryGolemMaker)) maxPermanentImprovedSteelGolemsBagSizeCounter += 1;
			if (player.hasPerk(PerkLib.GolemArmyColonel)) maxPermanentImprovedSteelGolemsBagSizeCounter += 1;
			if (player.hasPerk(PerkLib.GolemArmyGeneral)) maxPermanentImprovedSteelGolemsBagSizeCounter += 1;
			if (player.hasPerk(PerkLib.GolemArmyMajorGeneral)) maxPermanentImprovedSteelGolemsBagSizeCounter += 1;
			return maxPermanentImprovedSteelGolemsBagSizeCounter;
		}
		public function maxReusableGolemCoresBagSize():Number {
			var maxReusableGolemCoresBagSizeCounter:Number = 0;
			if (maxTemporalGolemsBagSize() > 0) maxReusableGolemCoresBagSizeCounter += maxTemporalGolemsBagSize();
			if (maxPermanentStoneGolemsBagSize() > 0) maxReusableGolemCoresBagSizeCounter += maxPermanentStoneGolemsBagSize();
			if (maxPermanentImprovedStoneGolemsBagSize() > 0) maxReusableGolemCoresBagSizeCounter += (maxPermanentImprovedStoneGolemsBagSize() * 2);
			if (maxPermanentSteelGolemsBagSize() > 0) maxReusableGolemCoresBagSizeCounter += (maxPermanentSteelGolemsBagSize() * 2);
			if (maxPermanentImprovedSteelGolemsBagSize() > 0) maxReusableGolemCoresBagSizeCounter += (maxPermanentImprovedSteelGolemsBagSize() * 3);
			if (player.hasPerk(PerkLib.BeginnerGolemMaker)) maxReusableGolemCoresBagSizeCounter += 2;
			maxReusableGolemCoresBagSizeCounter *= 3;
			return maxReusableGolemCoresBagSizeCounter;
		}
		public function temporalGolemMakingCost():Number {
			var tempGolemCost:Number = 50;
			if (player.hasPerk(PerkLib.ApprenticeGolemMaker)) tempGolemCost -= 10;
			if (player.hasPerk(PerkLib.ChargedCore)) tempGolemCost += 20;
			if (player.hasPerk(PerkLib.SuperChargedCore)) tempGolemCost += 20;
			return tempGolemCost;
		}
		public function permanentStoneGolemMakingCost():Number {
			var permGolemCost:Number = 90;
			if (player.hasPerk(PerkLib.GrandMasterGolemMaker)) permGolemCost += 10;
			if (player.hasPerk(PerkLib.EpicGolemMaker)) permGolemCost += 50;
			if (player.hasPerk(PerkLib.EpicGolemMaker2ndCircle)) permGolemCost += 150;
			if (player.hasPerk(PerkLib.EpicGolemMaker3rdCircle)) permGolemCost += 400;
			if ((player.hasStatusEffect(StatusEffects.GolemUpgrades1) && player.statusEffectv1(StatusEffects.GolemUpgrades1) == 1)) permGolemCost *= 2;
			if ((player.hasStatusEffect(StatusEffects.GolemUpgrades1) && player.statusEffectv2(StatusEffects.GolemUpgrades1) == 1)) permGolemCost *= 2;
			permGolemCost = Math.round(permGolemCost);
			return permGolemCost;
		}
		public function permanentImprovedStoneGolemMakingCost():Number {
			var permIGolemCost:Number = 900;
			if ((player.hasStatusEffect(StatusEffects.GolemUpgrades1) && player.statusEffectv1(StatusEffects.GolemUpgrades1) == 1)) permIGolemCost *= 2;
			if ((player.hasStatusEffect(StatusEffects.GolemUpgrades1) && player.statusEffectv2(StatusEffects.GolemUpgrades1) == 1)) permIGolemCost *= 2;
			permIGolemCost = Math.round(permIGolemCost);
			return permIGolemCost;
		}
		public function permanentSteelGolemMakingCost():Number {
			var permSGolemCost:Number = 200;
			if ((player.hasStatusEffect(StatusEffects.GolemUpgrades1) && player.statusEffectv1(StatusEffects.GolemUpgrades1) == 1)) permSGolemCost *= 2;
			if ((player.hasStatusEffect(StatusEffects.GolemUpgrades1) && player.statusEffectv2(StatusEffects.GolemUpgrades1) == 1)) permSGolemCost *= 2;
			permSGolemCost = Math.round(permSGolemCost);
			return permSGolemCost;
		}
		public function permanentImprovedSteelGolemMakingCost():Number {
			var permISGolemCost:Number = 2000;
			if ((player.hasStatusEffect(StatusEffects.GolemUpgrades1) && player.statusEffectv1(StatusEffects.GolemUpgrades1) == 1)) permISGolemCost *= 2;
			if ((player.hasStatusEffect(StatusEffects.GolemUpgrades1) && player.statusEffectv2(StatusEffects.GolemUpgrades1) == 1)) permISGolemCost *= 2;
			permISGolemCost = Math.round(permISGolemCost);
			return permISGolemCost;
		}
		private function counterOfPermanentGolems():Number {
			var counterOfPermanentGolems:Number = 0;
			counterOfPermanentGolems += flags[kFLAGS.PERMANENT_GOLEMS_BAG];
			counterOfPermanentGolems += flags[kFLAGS.IMPROVED_PERMANENT_GOLEMS_BAG];
			counterOfPermanentGolems += flags[kFLAGS.PERMANENT_STEEL_GOLEMS_BAG];
			counterOfPermanentGolems += flags[kFLAGS.IMPROVED_PERMANENT_STEEL_GOLEMS_BAG];
			return counterOfPermanentGolems;
		}

		public function accessMakeWinionsMainMenu():void {
			clearOutput();
			outputText("What helper would you like to make?\n\n");
			outputText("<b>Stored golem cores for future reuse when making new golems:</b> " + flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] + " / " + maxReusableGolemCoresBagSize() + "\n");
			if (player.hasPerk(PerkLib.AdvancedGolemancyTheory) || player.hasPerk(PerkLib.EpicGolemMaker)) outputText("<b>Energy Cores:</b> " + CampStatsAndResources.EnergyCoreResc + "\n");
			outputText("<b>Stones:</b> " + CampStatsAndResources.StonesResc + "\n");
			if (player.hasPerk(PerkLib.AdvancedGolemancyTheory)) {
				outputText("<b>Metal Pieces:</b> " + CampStatsAndResources.MetalPieces + "\n");
				outputText("<b>Mechanisms:</b> " + CampStatsAndResources.MechanismResc + "\n");
			}
			if (player.hasPerk(PerkLib.JobGolemancer)) outputText("\n<b>Temporal Golems Bag:</b> " + flags[kFLAGS.TEMPORAL_GOLEMS_BAG] + " / " + maxTemporalGolemsBagSize() + " golems");
			if (player.hasStatusEffect(StatusEffects.SemiTemporalGolems)) {
				if (player.statusEffectv1(StatusEffects.SemiTemporalGolems) > 0) outputText("\n<i>Semi-Temporal Golem No 1:</i> " + player.statusEffectv1(StatusEffects.SemiTemporalGolems) + " hours left until it fall apart");
				if (player.statusEffectv2(StatusEffects.SemiTemporalGolems) > 0) outputText("\n<i>Semi-Temporal Golem No 2:</i> " + player.statusEffectv2(StatusEffects.SemiTemporalGolems) + " hours left until it fall apart");
				if (player.statusEffectv3(StatusEffects.SemiTemporalGolems) > 0) outputText("\n<i>Semi-Temporal Golem No 3:</i> " + player.statusEffectv3(StatusEffects.SemiTemporalGolems) + " hours left until it fall apart");
			}
			if (player.hasPerk(PerkLib.MasterGolemMaker)) outputText("\n<b>Stone Golems Bag:</b> " + flags[kFLAGS.PERMANENT_GOLEMS_BAG] + " / " + maxPermanentStoneGolemsBagSize() + " golems\n");
			if (player.hasPerk(PerkLib.EpicGolemMaker)) outputText("<b>Improved Stone Golems Bag:</b> " + flags[kFLAGS.IMPROVED_PERMANENT_GOLEMS_BAG] + " / " + maxPermanentImprovedStoneGolemsBagSize() + " golems\n");
			if (player.hasPerk(PerkLib.AdvancedGolemancyTheory)) outputText("<b>Steel Golems Bag:</b> " + flags[kFLAGS.PERMANENT_STEEL_GOLEMS_BAG] + " / " + maxPermanentSteelGolemsBagSize() + " golems\n");
			if (player.hasPerk(PerkLib.LegendaryGolemMaker)) outputText("<b>Improved Steel Golems Bag:</b> " + flags[kFLAGS.IMPROVED_PERMANENT_STEEL_GOLEMS_BAG] + " / " + maxPermanentImprovedSteelGolemsBagSize() + " golems\n");
			var eleShardCost:String = "";
			if (player.hasStatusEffect(StatusEffects.GolemUpgrades1) && player.statusEffectv3(StatusEffects.GolemUpgrades1) > 0) eleShardCost = "1 Elemental Shard, ";
			menu();
			if (player.hasPerk(PerkLib.MasterGolemMaker)) addButton(0, "P.S.Golem", makePermanentStoneGolem).hint("Make a stone golem.\n\nCost: 1 Golem Core, 10 Stones, " + eleShardCost + permanentStoneGolemMakingCost() + " Mana");
			else addButtonDisabled(0, "P.S.Golem", "Req. Master Golem Maker perk.");
			if (player.hasPerk(PerkLib.AdvancedGolemancyTheory)) addButton(1, "M.Golem", makePermanentSteelGolem).hint("Make a steel golem.\n\nCost: 1 Golem Core, 2 Energy Cores, 10 Metal Plates, 4 Mechanisms, " + eleShardCost + permanentSteelGolemMakingCost() + " Mana");
			else addButtonDisabled(1, "M.Golem", "Req. Advanced Golemancy Theory perk.");
			if (player.hasPerk(PerkLib.EpicGolemMaker)) addButton(5, "I.P.S.Golem", makePermanentImprovedStoneGolem).hint("Make an improved stone golem.\n\nCost: 3 Golem Cores, 1 Energy Core, 50 Stones, " + eleShardCost + permanentImprovedStoneGolemMakingCost() + " Mana");
			else addButtonDisabled(5, "I.P.S.Golem", "Req. Epic Golem Maker perk.");
			if (player.hasPerk(PerkLib.LegendaryGolemMaker)) addButton(6, "I.M.Golem", makePermanentImprovedSteelGolem).hint("Make an improved steel golem.\n\nCost: 3 Golem Cores, 6 Energy Cores, 50 Metal Plates, 12 Mechanisms, " + eleShardCost + permanentImprovedSteelGolemMakingCost() + " Mana");
			else addButtonDisabled(6, "I.M.Golem", "Req. Legendary Golem Maker perk.");
			addButton(10, "TempGolems", makeTemporalGolemsMenu);
			if (player.hasItem(useables.GOLCORE, 1) && (flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] < maxReusableGolemCoresBagSize())) addButton(11, "PutInCore", putInGolemCoreIntoGolemBag).hint("Put one golem core into 'golem bag'.")
			else addButtonDisabled(11, "PutInCore", "You don't have any golem cores in your inventory to put in the 'golem bag'.");
			if (flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] > 0) addButton(12, "TakeOutCore", takeOutGolemCoreFromGolemBag).hint("Take out one golem core from the 'golem bag'.");
			else addButtonDisabled(12, "TakeOutCore", "Your 'golem bag' not have any golem cores in it.");
			if (player.hasKeyItem("Golems, Animations and You") >= 0) {
				if (counterOfPermanentGolems() > 0) addButton(13, "Upgrades", upgradesForPermanentGolems).hint("Options to upgrade permanent golems.");
				else addButtonDisabled(13, "Upgrades", "You don't have any permanent golems created yet.");
			}
			else addButtonDisabled(13, "Upgrades", "Req. 'Golems, Animations and You' manual.");
			addButton(14, "Back", camp.campWinionsArmySim);
		}

		//temporal golems
		public function makeTemporalGolemsMenu():void {
			clearOutput();
			outputText("What helper would you like to make?\n\n");
			outputText("<b>Stored golem cores for future reuse when making new golems:</b> " + flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] + " / " + maxReusableGolemCoresBagSize() + "\n");
			if (player.hasPerk(PerkLib.JobGolemancer)) outputText("\n<b>Temporal Golems Bag:</b> " + flags[kFLAGS.TEMPORAL_GOLEMS_BAG] + " / " + maxTemporalGolemsBagSize() + " golems");
			if (player.hasStatusEffect(StatusEffects.SemiTemporalGolems)) {
				if (player.statusEffectv1(StatusEffects.SemiTemporalGolems) > 0) outputText("\n<i>Semi-Temporal Golem No 1:</i> " + player.statusEffectv1(StatusEffects.SemiTemporalGolems) + " hours left until it fall apart");
				if (player.statusEffectv2(StatusEffects.SemiTemporalGolems) > 0) outputText("\n<i>Semi-Temporal Golem No 2:</i> " + player.statusEffectv2(StatusEffects.SemiTemporalGolems) + " hours left until it fall apart");
				if (player.statusEffectv3(StatusEffects.SemiTemporalGolems) > 0) outputText("\n<i>Semi-Temporal Golem No 3:</i> " + player.statusEffectv3(StatusEffects.SemiTemporalGolems) + " hours left until it fall apart");
			}
			menu();
			addButton(0, "T.S.Golem", makeTemporalStoneGolem).hint("Make the most simple golem out of a pile of stones.  <b>It will crumble after one attack!</b>\n\nCost: 1 Golem Core, " + temporalGolemMakingCost() + " Mana");
			if (player.hasPerk(PerkLib.TemporalGolemsRestructuration)) addButton(1, "T.S.Golem(5x)", makeTemporalStoneGolems).hint("Make five of the most simple golems.  <b>They will crumble after one attack!</b>\n\nCost: 5 Golem Core, " + temporalGolemMakingCost() * 5 + " Mana");
			else addButtonDisabled(1, "T.S.Golem(5x)", "Req. Temporal Golems Restructuration perk.");
			if (player.hasPerk(PerkLib.TemporalGolemsRestructurationEx)) addButton(2, "T.S.Golem(20x)", makeTemporalStoneGolemsMore).hint("Make twenty of the most simple golems.  <b>They will crumble after one attack!</b>\n\nCost: 20 Golem Core, " + temporalGolemMakingCost() * 20 + " Mana");
			else addButtonDisabled(2, "T.S.Golem(20x)", "Req. Temporal Golems Restructuration (Ex) perk.");
			if (player.mana < temporalGolemMakingCost()) addButtonDisabled(13, "Semi Temporal", "Require " + temporalGolemMakingCost() + " Mana.");
			else if (flags[kFLAGS.TEMPORAL_GOLEMS_BAG] == 0) addButtonDisabled(13, "Semi Temporal", "Require to have at least 1 temporal golem.");
			else addButton(13, "Semi Temporal", makeSemiTemporalStoneGolem).hint("Turn one of temporal golems into semi-temporal version that would crumble after set of time then after 1 attack.\n\nCost: 1 Golem Core, " + temporalGolemMakingCost() + " Mana");
			addButton(14, "Back", accessMakeWinionsMainMenu);
		}
		public function makeTemporalStoneGolem():void {
			clearOutput();
			if (player.mana < temporalGolemMakingCost()) {
				outputText("Your mana runs dry halfway through the golem creation process. The rocks you were using crumble and fall apart as the magic binding them together fades.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (!player.hasItem(useables.GOLCORE, 1) && flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] == 0) {
				outputText("You lack a golem core to complete the creation of the golem.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (flags[kFLAGS.TEMPORAL_GOLEMS_BAG] == maxTemporalGolemsBagSize()) {
				outputText("You try to place your new golem into your bag, but it’s already full. You groan, annoyed by your embarrassing mistake.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			if (flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] > 0) flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG]--;
			else player.destroyItems(useables.GOLCORE, 1);
			useMana(temporalGolemMakingCost());
			statScreenRefresh();
			outputText("You draw a seal in the ground, placing a ring of stones along the inside edge. Next, you put the golem core in the middle of the seal, surrounded by a smaller circle of stones. With the groundwork done, you step back and begin to chant, mana flowing from your hands into the seal. The stones glow, the smaller ring coating the core as it rises from the ground. One by one, the stones from the outer ring leap up, attaching to the core and forming a rough humanoid shape, just over six feet tall. The golem stands, and the seal vanishes from the earth. You command the newly created golem to come to you and store it in your golem bag.");
			if (flags[kFLAGS.TEMPORAL_GOLEMS_BAG] < 1) flags[kFLAGS.TEMPORAL_GOLEMS_BAG] = 1;
			else flags[kFLAGS.TEMPORAL_GOLEMS_BAG]++;
			doNext(makeTemporalGolemsMenu);
			if (player.hasPerk(PerkLib.TemporalGolemsRestructuration)) advanceMinutes(5);
			else advanceMinutes(10);
		}
		public function makeTemporalStoneGolems():void {
			clearOutput();
			if (player.mana < (temporalGolemMakingCost() * 5)) {
				outputText("Your mana runs dry halfway through the golem creation process. The rocks you were using crumble and fall apart as the magic binding them together fades.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (!player.hasItem(useables.GOLCORE, 5) && flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] < 5) {
				outputText("You lack golem cores to finish the creation of the golems.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (flags[kFLAGS.TEMPORAL_GOLEMS_BAG] > (maxTemporalGolemsBagSize() - 5)) {
				outputText("You try to place your new golem into your bag, but it's already full. You groan, annoyed by your embarrassing mistake.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			if (flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] > 4) flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] -= 5;
			else player.destroyItems(useables.GOLCORE, 5);
			useMana(temporalGolemMakingCost() * 5);
			statScreenRefresh();
			outputText("You draw five seals in the ground, each with a ring of stones, golem core in the middle and another line of smaller stones. With the groundwork done, you stand back and begin to chant, mana flowing from your hands into the seals. The stones glow, the smaller rings coating the five cores as they rise from the ground. One by one, the stones cover the cores, forming five rough humanoid shapes. The golems stand, the seals vanishing from the earth. You order the newly created golems to come to you, storing them in your golem bag.");
			flags[kFLAGS.TEMPORAL_GOLEMS_BAG] += 5;
			doNext(makeTemporalGolemsMenu);
			if (player.hasPerk(PerkLib.TemporalGolemsRestructurationEx)) advanceMinutes(15);
			else advanceMinutes(20);
		}
		public function makeTemporalStoneGolemsMore():void {
			clearOutput();
			if (player.mana < (temporalGolemMakingCost() * 20)) {
				outputText("Your mana runs dry halfway through the golem creation process. The rocks you were using crumble and fall apart as the magic binding them together fades.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (!player.hasItem(useables.GOLCORE, 20) && flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] < 20) {
				outputText("You lack golem cores to finish the creation of the golems.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (flags[kFLAGS.TEMPORAL_GOLEMS_BAG] > (maxTemporalGolemsBagSize() - 20)) {
				outputText("Your golem bag may be able to store 20 golems, but you still have too many.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			if (flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] > 19) flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] -= 20;
			else player.destroyItems(useables.GOLCORE, 20);
			useMana(temporalGolemMakingCost() * 20);
			statScreenRefresh();
			outputText("You draw a complex seal on the ground with 20 node points, complete with golem core and a pile of stones. Once done, you stand back and begin to seep your mana into the seal. Each pile becomes a 6 feet tall golem. Finishing the work on your creations, you store them in your 'golem bag'.");
			flags[kFLAGS.TEMPORAL_GOLEMS_BAG] += 20;
			doNext(makeTemporalGolemsMenu);
			advanceMinutes(40);
		}
		public function makeSemiTemporalStoneGolem():void {
			clearOutput();
			if (player.hasStatusEffect(StatusEffects.SemiTemporalGolems) && player.statusEffectv4(StatusEffects.SemiTemporalGolems) == 3) {
				outputText("You can't keep more then three semi-temporal golems.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			useMana(temporalGolemMakingCost());
			statScreenRefresh();
			outputText("You draw a seal in the ground, placing a ring of stones along the inside edge. Next, you command one of your temporal golems to stand in the middle of the seal, surrounded by a smaller circle of stones. With the groundwork done, you step back and begin to chant, mana flowing from your hands into the seal. One by one, the stones from the outer ring leap up, attaching to the golem. You command the newly created semi-temopral golem to come to you and store it in your golem bag.");
			var lifespan:Number = 24;
			if (player.hasPerk(PerkLib.BeginnerGolemMaker)) lifespan += 24;
			if (player.hasPerk(PerkLib.ApprenticeGolemMaker)) lifespan += 24;
			if (player.hasPerk(PerkLib.ExpertGolemMaker)) lifespan += 24;
			if (player.hasStatusEffect(StatusEffects.SemiTemporalGolems)) {
				player.addStatusValue(StatusEffects.SemiTemporalGolems, 4, 1);
				if (player.statusEffectv1(StatusEffects.SemiTemporalGolems) == 0) player.addStatusValue(StatusEffects.SemiTemporalGolems, 1, lifespan);
				else if (player.statusEffectv2(StatusEffects.SemiTemporalGolems) == 0) player.addStatusValue(StatusEffects.SemiTemporalGolems, 2, lifespan);
				else if (player.statusEffectv3(StatusEffects.SemiTemporalGolems) == 0) player.addStatusValue(StatusEffects.SemiTemporalGolems, 3, lifespan);
			}
			else player.createStatusEffect(StatusEffects.SemiTemporalGolems, lifespan, 0, 0, 1);
			doNext(makeTemporalGolemsMenu);
			if (player.hasPerk(PerkLib.TemporalGolemsRestructuration)) advanceMinutes(5);
			else advanceMinutes(10);
		}
		//pernament golems
		public function makePermanentStoneGolem():void {
			clearOutput();
			if (player.mana < permanentStoneGolemMakingCost()) {
				outputText("Your mana is too low to finish the golem creation.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (!player.hasItem(useables.GOLCORE, 1) && flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] < 1) {
				outputText("You lack a golem core to finish the creation of a golem.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (player.hasStatusEffect(StatusEffects.GolemUpgrades1) && player.statusEffectv3(StatusEffects.GolemUpgrades1) > 0 && !player.hasItem(useables.ELSHARD, 1)) {
				outputText("You don't have the elemental shards you need to upgrade your golem.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (CampStatsAndResources.StonesResc < 10) {
				outputText("You lack high-quality stones to use as the body for your new golem.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (flags[kFLAGS.PERMANENT_GOLEMS_BAG] == maxPermanentStoneGolemsBagSize()) {
				outputText("There's no more space in your golem bag.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			if (flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] > 0) flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG]--;
			else player.destroyItems(useables.GOLCORE, 1);
			if (player.hasStatusEffect(StatusEffects.GolemUpgrades1) && player.statusEffectv3(StatusEffects.GolemUpgrades1) > 0 && player.hasItem(useables.ELSHARD, 1)) player.destroyItems(useables.ELSHARD, 1);
			CampStatsAndResources.StonesResc -= 10;
			useMana(permanentStoneGolemMakingCost());
			statScreenRefresh();
			outputText("You draw a seal on the ground around the pile of high-quality stones that will soon become your servant. Once finished, you place the golem core in the pile, step back, and begin channeling your mana into it until it forms a six-foot-tall shape. With your creation complete, you store it in your golem bag.");
			if (flags[kFLAGS.PERMANENT_GOLEMS_BAG] < 1) flags[kFLAGS.PERMANENT_GOLEMS_BAG] = 1;
			else flags[kFLAGS.PERMANENT_GOLEMS_BAG]++;
			doNext(accessMakeWinionsMainMenu);
			advanceMinutes(20);
		}
		public function makePermanentImprovedStoneGolem():void {
			clearOutput();
			if (player.mana < permanentImprovedStoneGolemMakingCost()) {
				outputText("Your mana runs dry halfway through the golem creation process. The rocks you were using crumble and fall apart as the magic binding them together fades.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (!player.hasItem(useables.GOLCORE, 3) && flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] < 3) {
				outputText("You lack golem cores.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (CampStatsAndResources.EnergyCoreResc < 1) {
				outputText("You don't have an energy core. No power, no golem.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (player.hasStatusEffect(StatusEffects.GolemUpgrades1) && player.statusEffectv3(StatusEffects.GolemUpgrades1) > 0 && !player.hasItem(useables.ELSHARD, 1)) {
				outputText("You lack the elemental shard you need.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (CampStatsAndResources.StonesResc < 50) {
				outputText("You lack high-quality stones to use as the body for your new golem.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (flags[kFLAGS.IMPROVED_PERMANENT_GOLEMS_BAG] == maxPermanentImprovedStoneGolemsBagSize()) {
				outputText("There's no more space in your golem bag.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			if (flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] > 3) flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] -= 3;
			else player.destroyItems(useables.GOLCORE, 3);
			CampStatsAndResources.EnergyCoreResc -= 1;
			if (player.hasStatusEffect(StatusEffects.GolemUpgrades1) && player.statusEffectv3(StatusEffects.GolemUpgrades1) > 0 && player.hasItem(useables.ELSHARD, 1)) player.destroyItems(useables.ELSHARD, 1);
			CampStatsAndResources.StonesResc -= 50;
			useMana(permanentImprovedStoneGolemMakingCost());
			statScreenRefresh();
			outputText("You draw a seal on the ground around the pile of high-quality stones, arranged in the form of a gigantic, four-armed shape. Once finished, you place the energy core in the upper section of the torso and the golem cores in a triangular formation at the future chest. Stepping back, you begin channeling your mana toward the stones. ");
			outputText("Slowly, the stones and cores connect with threads of magic, forming a hulking, 12-foot-tall figure. After making some final adjustments to the cores, you store the golem in your 'golem bag'.");
			if (flags[kFLAGS.IMPROVED_PERMANENT_GOLEMS_BAG] < 1) flags[kFLAGS.IMPROVED_PERMANENT_GOLEMS_BAG] = 1;
			else flags[kFLAGS.IMPROVED_PERMANENT_GOLEMS_BAG]++;
			doNext(accessMakeWinionsMainMenu);
			advanceMinutes(40);
		}
		public function makePermanentSteelGolem():void {
			clearOutput();
			if (player.mana < permanentSteelGolemMakingCost()) {
				outputText("Your mana is too low to make another golem.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (!player.hasItem(useables.GOLCORE, 1) && flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] < 1) {
				outputText("You need more golem cores.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (CampStatsAndResources.EnergyCoreResc < 2) {
				outputText("You lack energy cores.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (player.hasStatusEffect(StatusEffects.GolemUpgrades1) && player.statusEffectv3(StatusEffects.GolemUpgrades1) > 0 && !player.hasItem(useables.ELSHARD, 1)) {
				outputText("You lack the elemental shards for this work.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (CampStatsAndResources.MetalPieces < 10) {
				outputText("You don't have enough metal to make a new golem.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (CampStatsAndResources.MechanismResc < 4) {
				outputText("You lack mechanisms for your new golem body.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (flags[kFLAGS.PERMANENT_STEEL_GOLEMS_BAG] == maxPermanentSteelGolemsBagSize()) {
				outputText("Your golem bag is already full.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			if (flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] > 0) flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG]--;
			else player.destroyItems(useables.GOLCORE, 1);
			CampStatsAndResources.EnergyCoreResc -= 2;
			if (player.hasStatusEffect(StatusEffects.GolemUpgrades1) && player.statusEffectv3(StatusEffects.GolemUpgrades1) > 0 && player.hasItem(useables.ELSHARD, 1)) player.destroyItems(useables.ELSHARD, 1);
			CampStatsAndResources.MetalPieces -= 10;
			CampStatsAndResources.MechanismResc -= 4;
			useMana(permanentSteelGolemMakingCost());
			statScreenRefresh();
			outputText("You draw a seal in the ground, and inside, you carefully place a golem core, wrapping it in metal pieces. Mechanisms branch out, forming a rough torso, and you attach golem cores throughout the frame, ending with humanoid arms and legs, wrapped in solid metal. You step back, examining your handiwork for a moment before spreading your fingers over it. Mana surges through your body, tendrils of power lancing into the now clattering metal frame.");
			outputText("One by one, the cores you placed in the limbs light up, causing your creation to glow from within. A powerful humming noise fills the air as the mechanisms in the limbs begin to move. With bated breath, you watch as the lumbering figure bends its legs, levering itself onto its spiked feet. Standing over seven feet tall, with glowing red sensory units encased in blackened steel, your creation is nothing short of imposing. It marches toward you, and you store it in your golem bag");
			if (flags[kFLAGS.PERMANENT_STEEL_GOLEMS_BAG] < 1) flags[kFLAGS.PERMANENT_STEEL_GOLEMS_BAG] = 1;
			else flags[kFLAGS.PERMANENT_STEEL_GOLEMS_BAG]++;
			doNext(accessMakeWinionsMainMenu);
			advanceMinutes(20);
		}
		public function makePermanentImprovedSteelGolem():void {
			clearOutput();
			if (player.mana < permanentImprovedSteelGolemMakingCost()) {
				outputText("You don't have the mana to make another golem.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (!player.hasItem(useables.GOLCORE, 3) && flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] < 3) {
				outputText("Upon closer inspection of your supplies, you realize you don't have enough golem cores!");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (CampStatsAndResources.EnergyCoreResc < 6) {
				outputText("Your new creation will need power, and you don't have enough cores for it!");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (player.hasStatusEffect(StatusEffects.GolemUpgrades1) && player.statusEffectv3(StatusEffects.GolemUpgrades1) > 0 && !player.hasItem(useables.ELSHARD, 1)) {
				outputText("You lack elemental shard to finish golem creation.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (CampStatsAndResources.MetalPieces < 50) {
				outputText("Your metal reserves are low. You'll need to find some more before you can make more golems.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (CampStatsAndResources.MechanismResc < 12) {
				outputText("You lack the mechanisms for your new golem.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			else if (flags[kFLAGS.IMPROVED_PERMANENT_STEEL_GOLEMS_BAG] == maxPermanentImprovedSteelGolemsBagSize()) {
				outputText("Your golem bag is full. You cannot store any more.");
				doNext(accessMakeWinionsMainMenu);
				return;
			}
			if (flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] > 3) flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG] -= 3;
			else player.destroyItems(useables.GOLCORE, 3);
			CampStatsAndResources.EnergyCoreResc -= 6;
			if (player.hasStatusEffect(StatusEffects.GolemUpgrades1) && player.statusEffectv3(StatusEffects.GolemUpgrades1) > 0 && player.hasItem(useables.ELSHARD, 1)) player.destroyItems(useables.ELSHARD, 1);
			CampStatsAndResources.MetalPieces -= 50;
			CampStatsAndResources.MechanismResc -= 12;
			useMana(permanentSteelGolemMakingCost());
			statScreenRefresh();
			outputText("Every part, from the mechanisms to the energy cores hidden beneath metal plates, is placed with precision. Once finished, you position the golem cores in a triangular formation at the future chest and cover them with the final two metal plates. Stepping back, you begin channeling your mana into the parts, ");
			outputText("slowly connecting them to form the golem's body. After a few moments, the mechanisms come to life, powered by the energy cores under the control of the main cores. The golem slowly rises, towering over 14 feet tall with six arms and a body fully encased in metal plates, its red eyes glowing ominously. With your creation complete, you store it in your golem bag.");
			if (flags[kFLAGS.IMPROVED_PERMANENT_STEEL_GOLEMS_BAG] < 1) flags[kFLAGS.IMPROVED_PERMANENT_STEEL_GOLEMS_BAG] = 1;
			else flags[kFLAGS.IMPROVED_PERMANENT_STEEL_GOLEMS_BAG]++;
			doNext(accessMakeWinionsMainMenu);
			advanceMinutes(40);
		}

		public function putInGolemCoreIntoGolemBag():void {
			clearOutput();
			outputText("To free up space in your backpack, you place one of the golem cores into your bag.\n\n");
			player.destroyItems(useables.GOLCORE, 1);
			flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG]++;
			doNext(accessMakeWinionsMainMenu);
		}
		public function takeOutGolemCoreFromGolemBag():void {
			clearOutput();
			outputText("To avoid overloading your bag with reusable golem cores, you take one out and place it in your backpack.\n\n");
			flags[kFLAGS.REUSABLE_GOLEM_CORES_BAG]--;
			inventory.takeItem(useables.GOLCORE, accessMakeWinionsMainMenu);
		}

		public function upgradesForPermanentGolems():void {
			clearOutput();
			var element:String = "Inactive (not yet upgraded)";
			var poison:String = "Inactive (not yet upgraded)";
			if (player.hasStatusEffect(StatusEffects.GolemUpgrades1)) {
				if (player.statusEffectv3(StatusEffects.GolemUpgrades1) > 0) {
					if (player.statusEffectv3(StatusEffects.GolemUpgrades1) == 5) element = "Darkness";
					else if (player.statusEffectv3(StatusEffects.GolemUpgrades1) == 4) element = "Lightning";
					else if (player.statusEffectv3(StatusEffects.GolemUpgrades1) == 3) element = "Ice";
					else if (player.statusEffectv3(StatusEffects.GolemUpgrades1) == 2) element = "Fire";
					else element = "Inactive";
				}
				if (player.statusEffectv4(StatusEffects.GolemUpgrades1) > 0) {
					if (player.statusEffectv4(StatusEffects.GolemUpgrades1) == 2) poison = "Active";
					else poison = "Inactive";
				}
			}
			if (player.hasStatusEffect(StatusEffects.GolemUpgrades1)) var impMC:Number = player.statusEffectv2(StatusEffects.GolemUpgrades1);
			outputText("You take out the 'Golems, Animations, and You' manual from your bag and open it to the index. Which upgrade should you apply to your golems?\n\n");
			outputText("<b>Stones:</b> " + CampStatsAndResources.StonesResc + "\n");
			if (player.hasPerk(PerkLib.AdvancedGolemancyTheory)) outputText("<b>Metal Pieces:</b> " + CampStatsAndResources.MetalPieces + "\n");
			outputText("\n<u>Index of upgrades:</u>\n");
			outputText("\n-Multi-Attacks (Rank: "+(player.hasStatusEffect(StatusEffects.GolemUpgrades1)?""+player.statusEffectv1(StatusEffects.GolemUpgrades1)+"":"0")+") (Passive)");
			outputText("\n-Improved Mana Circuit (Rank: "+(player.hasStatusEffect(StatusEffects.GolemUpgrades1)?""+impMC+"":"0")+") (-"+(player.hasStatusEffect(StatusEffects.GolemUpgrades1)?""+impMC*15+"":"0")+"% req. mana for activation, +"+(player.hasStatusEffect(StatusEffects.GolemUpgrades1)?""+impMC*25+"":"0")+"% base dmg) (Passive)");
			outputText("\n-Elemental Weaponry ("+element+")");
			//outputText("\n-Poisoned Weaponry ("+poison+")");
			menu();
			addButton(0, "MultiAtks", upgradesForPermanentGolemsMultiAttacks);
			addButton(1, "I.M.Circ.", upgradesForPermanentGolemsImprovedManaCircuit);
			if ((player.hasStatusEffect(StatusEffects.GolemUpgrades1) && player.statusEffectv3(StatusEffects.GolemUpgrades1) == 0) || !player.hasStatusEffect(StatusEffects.GolemUpgrades1)) addButton(2, "Elem.Weapons", upgradesForPermanentGolemsElementalWeaponry);
			else addButtonDisabled(2, "Elem.Weapons", "You've already used this upgrade option on your golems.");
			//poisoned weapons
			addButton(14, "Back", accessMakeWinionsMainMenu);
		}
		public function upgradesForPermanentGolemsMultiAttacks():void {
			menu();
			if (player.statusEffectv1(StatusEffects.GolemUpgrades1) == 0) addButton(0, "MultiAtks(1)", upgradesForPermanentGolemsMultiAttacksRank1);
			else addButtonDisabled(0, "MultiAtks(1)", "You've already used this upgrade option on your golems.");
			if (player.statusEffectv1(StatusEffects.GolemUpgrades1) < 1) addButtonDisabled(1, "MultiAtks(2)", "You can't use this upgrade option without the previous one.");
			else {
				if (player.statusEffectv1(StatusEffects.GolemUpgrades1) == 1) addButton(1, "MultiAtks(2)", upgradesForPermanentGolemsMultiAttacksRank2);
				else addButtonDisabled(1, "MultiAtks(2)", "You've already used this upgrade option on your golems.");
			}
			addButton(14, "Back", upgradesForPermanentGolems);
		}
		public function upgradesForPermanentGolemsMultiAttacksRank1():void {
			clearOutput();
			outputText("You decided to work on the multi-attack upgrade for your golems.\n\n");
			outputText("Checking the page for this upgrade, you see that it requires 100 mana for each permanent golem to apply the modification.\n\n");
			if (player.mana >= (100 * counterOfPermanentGolems())) doYesNo(upgradesForPermanentGolemsMultiAttacksRank1Yes, upgradesForPermanentGolemsMultiAttacks);
			else {
				outputText("It seems you're too low on mana to proceed with this upgrade.\n\n");
				doNext(upgradesForPermanentGolemsMultiAttacks);
			}
		}
		public function upgradesForPermanentGolemsMultiAttacksRank1Yes():void {
			useMana((100 * counterOfPermanentGolems()));
			outputText("Focusing on the instructions, you take each permanent golem out of your bag and start engraving new mana pathways. It's slow work, but you know that a 2nd attack is worth the time. Each attack will drain more mana from you, but you deem the cost worth it.\n");
			player.addStatusValue(StatusEffects.GolemUpgrades1, 1, 1);
			doNext(upgradesForPermanentGolemsMultiAttacks);
			advanceMinutes(30);
		}
		public function upgradesForPermanentGolemsMultiAttacksRank2():void {
			clearOutput();
			outputText("You decided to work on the multi-attack upgrade for your golems.\n\n");
			outputText("Checking the page for this upgrade, you see that it requires 100 mana for each permanent golem to apply the modification.\n\n");
			if (player.mana >= (100 * counterOfPermanentGolems())) doYesNo(upgradesForPermanentGolemsMultiAttacksRank2Yes, upgradesForPermanentGolemsMultiAttacks);
			else {
				outputText("It seems you're too low on mana to proceed with this upgrade.\n\n");
				doNext(upgradesForPermanentGolemsMultiAttacks);
			}
		}
		public function upgradesForPermanentGolemsMultiAttacksRank2Yes():void {
			useMana((100 * counterOfPermanentGolems()));
			outputText("Focusing on the instructions, you take each permanent golem out of your bag and start engraving new mana pathways. It's slow work, but you know that a 3rd attack is worth the time. Each attack will drain more mana from you, but you deem the cost worth it.\n");
			player.addStatusValue(StatusEffects.GolemUpgrades1, 1, 1);
			doNext(upgradesForPermanentGolemsMultiAttacks);
			advanceMinutes(30);
		}
		public function upgradesForPermanentGolemsImprovedManaCircuit():void {
			menu();
			if (player.statusEffectv2(StatusEffects.GolemUpgrades1) == 0) addButton(0, "I.M.Circ.(1)", upgradesForPermanentGolemsImprovedManaCircuitRank1);
			else addButtonDisabled(0, "I.M.Circ.(1)", "You've already used this upgrade option on your golems.");
			if (player.statusEffectv2(StatusEffects.GolemUpgrades1) < 1) addButtonDisabled(1, "I.M.Circ.(2)", "You can't use this upgrade option without the previous one.");
			else {
				if (player.statusEffectv2(StatusEffects.GolemUpgrades1) == 1) addButton(1, "I.M.Circ.(2)", upgradesForPermanentGolemsImprovedManaCircuits);
				else addButtonDisabled(1, "I.M.Circ.(2)", "You've already used this upgrade option on your golems.");
			}
			if (player.hasPerk(PerkLib.EpicGolemMaker)) {
				if (player.statusEffectv2(StatusEffects.GolemUpgrades1) < 2) addButtonDisabled(2, "I.M.Circ.(3)", "You can't use this upgrade option without the previous one.");
				else {
					if (player.statusEffectv2(StatusEffects.GolemUpgrades1) == 2) addButton(2, "I.M.Circ.(3)", upgradesForPermanentGolemsImprovedManaCircuits);
					else addButtonDisabled(2, "I.M.Circ.(3)", "You've already used this upgrade option on your golems.");
				}
			}
			else addButtonDisabled(2, "I.M.Circ.(3)", "You need to reach at least Epic Golem Maker to work on this upgrade.");
			if (player.hasPerk(PerkLib.EpicGolemMaker3rdCircle)) {
				if (player.statusEffectv2(StatusEffects.GolemUpgrades1) < 3) addButtonDisabled(3, "I.M.Circ.(4)", "You can't use this upgrade option without the previous one.");
				else {
					if (player.statusEffectv2(StatusEffects.GolemUpgrades1) == 3) addButton(3, "I.M.Circ.(4)", upgradesForPermanentGolemsImprovedManaCircuits);
					else addButtonDisabled(3, "I.M.Circ.(4)", "You've already used this upgrade option on your golems.");
				}
			}
			else addButtonDisabled(3, "I.M.Circ.(4)", "You need to reach at least Epic Golem Maker (3rd circle) to work on this upgrade.");
			if (player.hasPerk(PerkLib.LegendaryGolemMaker2ndCircle)) {
				if (player.statusEffectv2(StatusEffects.GolemUpgrades1) < 4) addButtonDisabled(4, "I.M.Circ.(5)", "You can't use this upgrade option without the previous one.");
				else {
					if (player.statusEffectv2(StatusEffects.GolemUpgrades1) == 4) addButton(4, "I.M.Circ.(5)", upgradesForPermanentGolemsImprovedManaCircuits);
					else addButtonDisabled(4, "I.M.Circ.(5)", "You've already used this upgrade option on your golems.");
				}
			}
			else addButtonDisabled(4, "I.M.Circ.(5)", "You need to reach at least Legendary Golem Maker (2nd circle) to work on this upgrade.");
			addButton(14, "Back", upgradesForPermanentGolems);
		}
		public function upgradesForPermanentGolemsImprovedManaCircuitRank1():void {
			clearOutput();
			outputText("You decided to work on the mana circuit upgrades for your golems.\n\n");
			outputText("Checking the page for this upgrade, you see that it requires 150 mana for each possessed permanent golem to apply the modification.\n\n");
			if (player.mana >= (150 * counterOfPermanentGolems())) doYesNo(upgradesForPermanentGolemsImprovedManaCircuitRank1Yes, upgradesForPermanentGolemsImprovedManaCircuit);
			else {
				outputText("It seems you're too low on mana to proceed with this upgrade.\n\n");
				doNext(upgradesForPermanentGolemsImprovedManaCircuit);
			}
		}
		public function upgradesForPermanentGolemsImprovedManaCircuitRank1Yes():void {
			useMana((150 * counterOfPermanentGolems()));
			outputText("Focusing on the instructions, you take out each permanent golem out of your bag. You sit down beside each golem, removing the old mana circuits. Once that's done, you engrave new, more efficient pathways. Once you're done, these new and improved golems will not only be more effective in combat, but also be much easier on your mana reserves.\n");
			player.addStatusValue(StatusEffects.GolemUpgrades1, 2, 1);
			doNext(upgradesForPermanentGolemsImprovedManaCircuit);
			advanceMinutes(30);
		}
		private function upgradesForPermanentGolemsImprovedManaCircuits():void {
			clearOutput();
			outputText("You decided to work on the mana circuit upgrades for your golems.\n\n");
			outputText("Checking the page for this upgrade, you see that it requires 150 mana for each possessed permanent golem to apply the modification.\n\n");
			if (player.mana >= (150 * counterOfPermanentGolems())) doYesNo(upgradesForPermanentGolemsImprovedManaCircuitYes, upgradesForPermanentGolemsImprovedManaCircuit);
			else {
				outputText("It seems you're too low on mana to proceed with this upgrade.\n\n");
				doNext(upgradesForPermanentGolemsImprovedManaCircuit);
			}
		}
		public function upgradesForPermanentGolemsImprovedManaCircuitYes():void {
			useMana((150 * counterOfPermanentGolems()));
			outputText("Focusing on the instructions, you take out each permanent golem out of your bag. You sit down beside each golem, removing the old mana circuits. Once that's done, you engrave new, more efficient pathways. Once you're done, these new and improved golems will not only be more effective in combat, but also be much easier on your mana reserves.\\n");
			player.addStatusValue(StatusEffects.GolemUpgrades1, 2, 1);
			doNext(upgradesForPermanentGolemsImprovedManaCircuit);
			advanceMinutes(30);
		}
		public function upgradesForPermanentGolemsElementalWeaponry():void {
			clearOutput();
			outputText("You decided to work on the mana circuit upgrades of your golems.\n\n");
			outputText("Checking page for this upgrade you see it would req. 25 mana and 1 elemental shard per each possesed permanent golem to make that modification.\n\n");
			if (player.mana >= (25 * counterOfPermanentGolems()) && player.hasItem(useables.ELSHARD, counterOfPermanentGolems())) doYesNo(upgradesForPermanentGolemsElementalWeaponryYes, upgradesForPermanentGolems);
			else {
				outputText("It seems you're too low on mana or lacking elemental shards to proceed with this upgrade.\n\n");
				doNext(upgradesForPermanentGolems);
			}
		}
		public function upgradesForPermanentGolemsElementalWeaponryYes():void {
			useMana((25 * counterOfPermanentGolems()));
			player.destroyItems(useables.ELSHARD, counterOfPermanentGolems());
			outputText("Focusing on the instructions, you take each permanent golem out of your bag and begin the slow process of engraving pathways using elemental shards as material and mana as the medium. This allows the shards to fuse into the engravings. Once the process is complete, each golem bears new, multicolored, glowing patterns across their arms, enabling them to convert pure mana into specific elemental mana.\n");
			if (player.hasStatusEffect(StatusEffects.GolemUpgrades1)) player.addStatusValue(StatusEffects.GolemUpgrades1, 3, 1);
			else player.createStatusEffect(StatusEffects.GolemUpgrades1, 0, 0, 1, 0);
			doNext(upgradesForPermanentGolems);
			advanceMinutes(30);
		}
		public function upgradesForPermanentGolemsPoisonedWeaponry():void {
			clearOutput();

		}/*
		public function upgradesForPermanentGolems():void {
			clearOutput();

		}
		public function upgradesForPermanentGolems():void {
			clearOutput();

		}
		public function upgradesForPermanentGolems():void {
			clearOutput();

		}*/

		public function postFightGolemOptions1():void {
			clearOutput();
			outputText("What are you gonna do now?\n\n");
			menu();
			addButton(10, "Scavenge", golemScavenge1);
			addButton(14, "Leave", cleanupAfterCombat);
		}
		public function postFightGolemOptions2():void {
			clearOutput();
			if (!player.hasStatusEffect(StatusEffects.GolemScavenge)) player.createStatusEffect(StatusEffects.GolemScavenge,2 + rand(2),0,0,0);
			outputText("What are you gonna do now?\n\nAmount of golems you can scavenge: "+player.statusEffectv1(StatusEffects.GolemScavenge)+"\n\n");
			menu();
			addButton(10, "Scavenge", golemScavenge2);
			addButton(14, "Leave", cleanupAfterCombat);
		}
		public function postFightGolemOptions3():void {
			clearOutput();
			outputText("What are you gonna do now?\n\n");
			menu();
			addButton(10, "Scavenge", golemScavenge3);
			addButton(14, "Leave", cleanupAfterCombat);
		}
		public function postFightGolemOptions4():void {
			clearOutput();
			if (!player.hasStatusEffect(StatusEffects.GolemScavenge)) player.createStatusEffect(StatusEffects.GolemScavenge,2 + rand(2),1,0,0);
			outputText("What are you gonna do now?\n\nAmount of golems you can scavenge: "+player.statusEffectv1(StatusEffects.GolemScavenge)+"\n\n");
			menu();
			addButton(10, "Scavenge", golemScavenge4);
			addButton(14, "Leave", cleanupAfterCombat);
		}
		public function postFightGolemOptions5(subtype:Number):void {
			clearOutput();
			outputText("What are you gonna do now?\n\n");
			menu();
			addButton(10, "Scavenge", golemScavenge5, subtype);
			addButton(14, "Leave", cleanupAfterCombat);
		}
		private function golemScavenge1():void {
			clearOutput();
			outputText("You sit down by the golem and begin extracting the core from the big chunk that remains of its chest. ");
			if (rand(4) == 0 || player.hasPerk(PerkLib.JobGolemancer) || player.isTechSavvyPC()) {
				outputText("At first the core resists, but after a few tries you successfully manage to harvest the golem core.");
				doNext(takeCore);
			}
			else {
				outputText("Sadly, despite your best efforts, the core is damaged during the extraction and rendered useless.");
				doNext(cleanupAfterCombat);
			}
		}
		private function golemScavenge2():void {
			clearOutput();
			outputText("You sit down by the golem and begin extracting the core from the big chunk that remains of its chest. ");
			player.addStatusValue(StatusEffects.GolemScavenge, 1, -1);
			if (rand(4) == 0 || player.statusEffectv1(StatusEffects.GolemScavenge) == 0 || player.hasPerk(PerkLib.JobGolemancer) || player.isTechSavvyPC()) {
				outputText("At first the core resists, but after a few tries you successfully manage to harvest the golem core.");
				doNext(takeCore);
			}
			else {
				outputText("Sadly, despite your best efforts, the core is damaged during the extraction and rendered useless.");
				if (player.hasStatusEffect(StatusEffects.GolemScavenge)) doNext(golemScavenge2);
				else doNext(cleanupAfterCombat);
			}
		}
		private function golemScavenge3():void {
			clearOutput();
			outputText("You sit down by the golem and begin extracting the core from the big chunk that remains of its chest. ");
			if (rand(4) == 0 || player.hasPerk(PerkLib.JobGolemancer) || player.isTechSavvyPC()) {
				outputText("At first the core resist, but after a few tries you successfully manage to harvest the golem core. Not one to waste spare materials, you gather the remaining stone. (+"+(player.hasPerk(PerkLib.Deconstruct)?"4":"2")+" stones)");
				if (player.hasPerk(PerkLib.Deconstruct)) CampStatsAndResources.StonesResc += 4;
				else CampStatsAndResources.StonesResc += 2;
				doNext(takeCore);
			}
			else {
				outputText("Sadly, despite your best efforts, the core is damaged during the extraction and rendered useless. Not one to waste spare materials, you gather the remaining stone. (+"+(player.hasPerk(PerkLib.Deconstruct)?"10":"5")+" stones)");
				if (player.hasPerk(PerkLib.Deconstruct)) CampStatsAndResources.StonesResc += 10;
				else CampStatsAndResources.StonesResc += 5;
				doNext(cleanupAfterCombat);
			}
		}
		private function golemScavenge4():void {
			clearOutput();
			outputText("You sit down by the golem and begin extracting the core from the big chunk that remains of its chest. ");
			player.addStatusValue(StatusEffects.GolemScavenge, 1, -1);
			if (rand(4) == 0 || player.statusEffectv1(StatusEffects.GolemScavenge) == 0 || player.hasPerk(PerkLib.JobGolemancer) || player.isTechSavvyPC()) {
				outputText("At first the core resist, but after a few tries, you successfully manage to harvest the golem core. Not one to waste spare materials, you gather the remaining stone. (+"+(player.hasPerk(PerkLib.Deconstruct)?"4":"2")+" stones)");
				if (player.hasPerk(PerkLib.Deconstruct)) CampStatsAndResources.StonesResc += 4;
				else CampStatsAndResources.StonesResc += 2;
				doNext(takeCore);
			}
			else {
				outputText("Sadly, despite your best efforts, the core is damaged during the extraction and rendered useless. Not one to waste spare materials, you gather the remaining stone. (+"+(player.hasPerk(PerkLib.Deconstruct)?"10":"5")+" stones)");
				if (player.hasPerk(PerkLib.Deconstruct)) CampStatsAndResources.StonesResc += 10;
				else CampStatsAndResources.StonesResc += 5;
				if (player.hasStatusEffect(StatusEffects.GolemScavenge)) doNext(golemScavenge4);
				else doNext(cleanupAfterCombat);
			}
		}
		private function golemScavenge5(subtype:Number):void {
			clearOutput();
			outputText("You sit down by the golem and begin extracting the core from the big chunk that remains of its chest. ");
			if (rand(4) == 0 || player.hasPerk(PerkLib.JobGolemancer) || player.isTechSavvyPC()) {
				outputText("At first the core resist, but after a few tries you successfully manage to harvest the golem core. Not one to waste spare materials, you gather the remaining ");
				if (subtype == 0) {
					outputText("gems. (+"+(player.hasPerk(PerkLib.Deconstruct)?"400":"200")+" gems)");
					if (player.hasPerk(PerkLib.Deconstruct)) player.gems += 400;
					else player.gems += 200;
					inventory.takeItem(useables.GOLCORE, cleanupAfterCombat);
				}
				if (subtype == 1) {
					outputText("ore.");
					inventory.takeItem(useables.ADAMANT, takeCore);
				}
			}
			else {
				outputText("Sadly, despite your best efforts, the core is damaged during the extraction and rendered useless. Not one to waste spare materials, you gather the remaining ");
				if (subtype == 0) {
					outputText("gems. (+"+(player.hasPerk(PerkLib.Deconstruct)?"600":"300")+" gems)");
					if (player.hasPerk(PerkLib.Deconstruct)) player.gems += 600;
					else player.gems += 300;
					doNext(cleanupAfterCombat);
				}
				if (subtype == 1) {
					outputText("ore.");
					inventory.takeItem(useables.ADAMANT, takeCore);
				}
			}
		}
		private function takeCore():void {
			if (player.statusEffectv1(StatusEffects.GolemScavenge) > 0) {
				if (player.statusEffectv2(StatusEffects.GolemScavenge) > 0) inventory.takeItem(useables.GOLCORE, golemScavenge4);
				else inventory.takeItem(useables.GOLCORE, golemScavenge2);
			}
			else {
				player.removeStatusEffect(StatusEffects.GolemScavenge);
				inventory.takeItem(useables.GOLCORE, cleanupAfterCombat);
			}
		}

		//--------------
		//
		//  ELEMENTALS
		//
		//--------------

		public function cond1():String {
			return (player.hasPerk(PerkLib.ElementsOfTheOrtodoxPath) || player.hasPerk(PerkLib.DaoOfTheElements)) ? "" : "You need to study the ortodox elements!";
		}

		public function cond2():String {
			return (player.hasPerk(PerkLib.ElementsOfMarethBasics) || (player.hasPerk(PerkLib.DaoOfTheElements) && player.perkv1(PerkLib.DaoOfTheElements) > 1)) ? "" : "You need to study basic elements of Mareth!"
		}

		public function cond3():String {
			return (player.hasPerk(PerkLib.ElementsOfMarethAdvanced) || (player.hasPerk(PerkLib.DaoOfTheElements) && player.perkv1(PerkLib.DaoOfTheElements) > 2)) ? "" : "You need to study advanced elements of Mareth!"
			}
		// element_name,  a/an : 0/1, status effect, Summon CONDition: func->str (empty=ok, else reason)
		public const NORMAL_ELEMENTAL_TYPES:Array = [
			{name: "air",        a:1, se:StatusEffects.SummonedElementalsAir,        sCond: null,   rname: "airy"        },
			{name: "earth",      a:1, se:StatusEffects.SummonedElementalsEarth,      sCond: null,   rname: "earthen"     },
			{name: "fire",       a:0, se:StatusEffects.SummonedElementalsFire,       sCond: null,   rname: "flaming"     },
			{name: "water",      a:0, se:StatusEffects.SummonedElementalsWater,      sCond: null,   rname: "flowing"     },
			{name: "ether",      a:1, se:StatusEffects.SummonedElementalsEther,      sCond: cond1,  rname: "ethereal"    },
			{name: "wood",       a:0, se:StatusEffects.SummonedElementalsWood ,      sCond: cond1,  rname: "wooden"      },
			{name: "metal",      a:0, se:StatusEffects.SummonedElementalsMetal,      sCond: cond1,  rname: "metallic"    },
			{name: "ice",        a:1, se:StatusEffects.SummonedElementalsIce,        sCond: cond2,  rname: "icy"         },
			{name: "lightning",  a:0, se:StatusEffects.SummonedElementalsLightning,  sCond: cond2,  rname: "electrifying"},
			{name: "darkness",   a:0, se:StatusEffects.SummonedElementalsDarkness,   sCond: cond2,  rname: "shadowy"     },
			{name: "poison",     a:0, se:StatusEffects.SummonedElementalsPoison,     sCond: cond3,  rname: "poisonous"   },
			{name: "purity",     a:0, se:StatusEffects.SummonedElementalsPurity,     sCond: cond3,  rname: "pure"        },
			{name: "corruption", a:0, se:StatusEffects.SummonedElementalsCorruption, sCond: cond3,  rname: "corrupted"   }
		]
		public const ELITE_ELEMENTAL_TYPES:Array = [
			{name: "air",   a:1, se:StatusEffects.SummonedElementalsAirE,   sCond: null   },
			{name: "earth", a:1, se:StatusEffects.SummonedElementalsEarthE, sCond: null   },
			{name: "fire",  a:0, se:StatusEffects.SummonedElementalsFireE,  sCond: null   },
			{name: "water", a:0, se:StatusEffects.SummonedElementalsWaterE, sCond: null   }
		]
		public static const NORMAL_ELEMENTAL_RANKS:Array = [
			"<b>ERROR: ELEMENTAL RANK ARRAY IDX=0</b>",
			"Rank 0", // idx = 1
			"Rank 1",
			"Rank 2",
			"Rank 3",
			"Rank 4",
			"Rank 5",
			"Rank 6",
			"Rank 7",
			"Rank 8",
			"Rank 9",
			"9th Elder Rank", // idx = 11
			"8th Elder Rank",
			"7th Elder Rank",
			"6th Elder Rank",
			"5th Elder Rank",
			"4th Elder Rank",
			"3rd Elder Rank",
			"2nd Elder Rank",
			"1st Elder Rank",
			"Grand Elder Rank", // idx = 21
			"(Low) Lord Rank",
			"(Mid) Lord Rank",
			"(Advanced) Lord Rank",
			"(Peak) Lord Rank",
			"(Low) Baron Rank",
			"(Mid) Baron Rank",
			"(Advanced) Baron Rank",
			"(Peak) Baron Rank",
			"(Low) Viscount Rank",
			"(Mid) Viscount Rank", // idx = 31
			"(Advanced) Viscount Rank",
			"(Peak) Viscount Rank",
			"(Low) Earl Rank",
			"(Mid) Earl Rank",
			"(Advanced) Earl Rank",
			"(Peak) Earl Rank",
			"(Low) Marquess Rank",
			"(Mid) Marquess Rank",
			"(Advanced) Marquess Rank",
			"(Peak) Marquess Rank", // idx = 41
			"(Low) Duke Rank",// lvl = 234
			"(Mid) Duke Rank",// lvl = 240
			"(Advanced) Duke Rank",// lvl = 246
			"(Peak) Duke Rank",// lvl = 252
			"(Low) Prince Rank",// lvl = 258
			"(Mid) Prince Rank",// lvl = 264
			"(Advanced) Prince Rank",// lvl = 270
			"(Peak) Prince Rank",// lvl = 276
			"(Low) King Rank",// lvl = 282
			"(Mid) King Rank",// lvl = 288
			"(Advanced) King Rank",// lvl = 294
			"(Peak) King Rank"// lvl = 300
		];

		public const ELITE_ELEMENTAL_RANKS:Array = [
			"<b>ERROR: ELEMENTAL RANK ARRAY IDX=0</b>",
			"(Rank 1)",
			"(Rank 2)",
			"(Rank 3)",
			"(Rank 4)",
			"(Elder Rank)",
			"(Lord Rank)",
			"(Baron Rank)",
			"(Viscount Rank)",
			"(Earl Rank)",
			"(Marquess Rank)",
			"(Duke Rank)",// lvl = 252
			"(Prince Rank)",// lvl = 276
			"(King Rank)"// lvl = 300
		]

		private var elecost:Number = 0;
		private var elecostr:Boolean = false;
		private function maxSizeOfElementalsArmy():Number {
			var maxSizeOfElementalsArmyCounter:Number = 0;
			if (player.hasPerk(PerkLib.JobElementalConjurer)) maxSizeOfElementalsArmyCounter += 3;
			maxSizeOfElementalsArmyCounter += elementalContractCount();
			if (player.hasPerk(PerkLib.ElementsOfTheOrtodoxPath)) maxSizeOfElementalsArmyCounter += 2;
			if (player.hasPerk(PerkLib.ElementsOfMarethBasics)) maxSizeOfElementalsArmyCounter += 2;
			if (player.hasPerk(PerkLib.ElementsOfMarethAdvanced)) maxSizeOfElementalsArmyCounter += 2;
			if (player.hasPerk(PerkLib.DaoOfTheElements)) maxSizeOfElementalsArmyCounter += player.perkv2(PerkLib.DaoOfTheElements);
			return maxSizeOfElementalsArmyCounter;
		}

		private function elementalContractCount():int {
			var count:int = 0;
			for each(var pPerks:PerkClass in player.perks) {
				if (pPerks.perkName.indexOf("Elemental Contract Rank") >= 0) count++;
			}
			return count;
		}
		private function elementalContractRank():int {
			var count:int = 0;
			for each(var pPerks:PerkClass in player.perks) { //Cheaty way of getting value equivalences.
				var temp:String = pPerks.perkName
				if (temp.indexOf("Elemental Contract Rank") >= 0){
					temp = temp.replace("Elemental Contract Rank ", "");
					var temp2:int = parseInt(temp, 10);
					if (temp2 > count){
						count = temp2;
					}
				}
			}
			return count;
		}

		private function currentSizeOfElementalsArmy():Number {
			var currentSizeOfElementalsArmyCounter:Number = 0;
			if (player.statusEffectv1(StatusEffects.SummonedElementals) > 0) currentSizeOfElementalsArmyCounter += player.statusEffectv1(StatusEffects.SummonedElementals);
			if (player.statusEffectv2(StatusEffects.SummonedElementals) > 0) currentSizeOfElementalsArmyCounter += player.statusEffectv2(StatusEffects.SummonedElementals) * 2;
			return currentSizeOfElementalsArmyCounter;
		}

		public function accessSummonElementalsMainMenu():void {
			clearOutput();
			outputText("Which elemental would you like to summon or promote to a higher rank?\n\n");
			if (player.hasPerk(PerkLib.JobElementalConjurer)) {
				outputText("Current limit for elemental summons: " + maxSizeOfElementalsArmy() + " different types of elementals\n");
				outputText("Current summoned elementals count\n<i>");
				if (player.hasStatusEffect(StatusEffects.SummonedElementals)) {
					outputText("-Normal: " + player.statusEffectv1(StatusEffects.SummonedElementals) + " (" + player.statusEffectv1(StatusEffects.SummonedElementals) + ")\n");
					outputText("-Epic: " + player.statusEffectv2(StatusEffects.SummonedElementals) + " (" + player.statusEffectv2(StatusEffects.SummonedElementals) * 2 + ")\n");
				}
				outputText("-Unique: ? (?)</i>\n\n");
			}
			if (player.hasStatusEffect(StatusEffects.ElementalEnergyConduits)) outputText("Elemental Energy Stored in Conduits: <i>"+player.statusEffectv1(StatusEffects.ElementalEnergyConduits)+" / "+player.statusEffectv2(StatusEffects.ElementalEnergyConduits)+"</i>\n\n");
			outputText("<b>Currently summoned elementals:</b><i>");
			var idx:int = 0;
			for each(var t:Object in NORMAL_ELEMENTAL_TYPES){
				if (player.hasStatusEffect(t.se)) {
					outputText("\n"+ Utils.capitalizeFirstLetter(t.name)  +" ");
					idx = player.statusEffectv2(t.se);
					outputText("(" + NORMAL_ELEMENTAL_RANKS[idx] + ")");
				}
			}
			if (player.hasStatusEffect(StatusEffects.SummonedElementalsAirE)) {
				outputText("\nAir <b>(Elite)</b> ");
				idx = player.statusEffectv2(StatusEffects.SummonedElementalsAirE);
				outputText(ELITE_ELEMENTAL_RANKS[idx]);
			}
			if (player.hasStatusEffect(StatusEffects.SummonedElementalsEarthE)) {
				outputText("\nEarth <b>(Elite)</b> ");
				idx = player.statusEffectv2(StatusEffects.SummonedElementalsEarthE);
				outputText(ELITE_ELEMENTAL_RANKS[idx]);
			}
			if (player.hasStatusEffect(StatusEffects.SummonedElementalsFireE)) {
				outputText("\nFire <b>(Elite)</b> ");
				idx = player.statusEffectv2(StatusEffects.SummonedElementalsFireE);
				outputText(ELITE_ELEMENTAL_RANKS[idx]);
			}
			if (player.hasStatusEffect(StatusEffects.SummonedElementalsWaterE)) {
				outputText("\nWater <b>(Elite)</b> ");
				idx = player.statusEffectv2(StatusEffects.SummonedElementalsWaterE);
				outputText(ELITE_ELEMENTAL_RANKS[idx]);
			}
			outputText("</i>");
			menu();
			if (player.hasPerk(PerkLib.JobElementalConjurer) && (currentSizeOfElementalsArmy() < maxSizeOfElementalsArmy())) addButton(0, "Summon(N)", summoningElementalsSubmenu).hint("Summon a Normal-tier Elementals");
			else addButtonDisabled(0, "Summon(N)", "You have either summoned all available Normal-tier elementals or reached the limit of how many elementals you can command at once.");
			if (currentSizeOfElementalsArmy() > 0) addButton(1, "ElementUp", elementaLvlUp,-9000,-9000,-9000,"Level up your Normal Elementals!")
			else addButtonDisabled(1, "ElementUp", "You don't have any normal elementals, try summoning one!");
			if (player.hasPerk(PerkLib.JobElementalConjurer) && ((currentSizeOfElementalsArmy() + 1) < maxSizeOfElementalsArmy())) addButton(5, "Summon(E)", summoningEpicElementalsSubmenu).hint("Summon an Epic-tier Elementals");
			else addButtonDisabled(5, "Summon(E)", "You have either summoned all available Epic-tier elementals or reached the limit of how many elementals you can command at once.");
			if (player.statusEffectv2(StatusEffects.SummonedElementals) > 0) addButton(6, "ElementUp(E)", elementaLvlUpEpic);
			else addButtonDisabled(6, "ElementUp(E)", "You don't have any epic elementals, try summoning one!");
			if (canSearchForPearls()) addButton(10, "Explore", SceneLib.exploration.goSearchForPearls);
			if (player.statusEffectv3(StatusEffects.ElementalEnergyConduits) >= 1) addButton(12, "E.S.Conv.", elementalShardsConversion).hint("Conversion of Elemental Shards"+(player.hasPerk(PerkLib.ElementalConjurerKnowledgeSu)?" of Soulforce":"")+" into energy stored in arcane circle elemental conduit.");
			else addButtonDisabled(12, "E.S.Conv.", "You need to add an elemental conduit to the arcane circle in order to use this option.");
			addButton(13, "EvocationTome", evocationTome).hint("Description of various elemental powers.");
			addButton(14, "Back", camp.campWinionsArmySim);
		}
		private function canSearchForPearls():Boolean {
			return (player.hasPerk(PerkLib.ElementalConjurerResolve) && player.perkv1(PerkLib.ElementalConjurerResolve) < 2) ||
				(player.hasPerk(PerkLib.ElementalConjurerDedication) && player.perkv1(PerkLib.ElementalConjurerDedication) < 2) ||
				(player.hasPerk(PerkLib.ElementalConjurerSacrifice) && player.perkv1(PerkLib.ElementalConjurerSacrifice) < 2);
		}

		private function elementaLvlUp():void {
			var contractRankI:int = elementalContractRank();
			var buttons:ButtonDataList = new ButtonDataList();

			var arcaneCMax:int = (flags[kFLAGS.CAMP_UPGRADES_ARCANE_CIRCLE]*4);
			for each(var t:Object in NORMAL_ELEMENTAL_TYPES){
					var btnName:String = Utils.capitalizeFirstLetter(t.name);
					var pElemLvlStat:int = player.statusEffectv2(t.se);
					if (pElemLvlStat <= contractRankI && pElemLvlStat > 0){//Checks Elemental level lower than max, but not 0.
						if (pElemLvlStat < arcaneCMax){	//If lower, don't care. You have the circle and the highest level circle can support.
							buttons.add(btnName, curry(elementalLvlUpCostCheck, t.se, pElemLvlStat, t.name), "Level up your "+ t.rname +" elemental!");
						}
						else{//Outside Bracket.
							buttons.add(btnName, null, "Your Arcane Circle can't handle the elemental level up safely!").disable();
						}
					}
					else if (pElemLvlStat == 0){
						buttons.add(btnName, null, "You don't have this elemental yet!").disable();
					}
					else{
						buttons.add(btnName, null, "You can't handle this elemental if you go further!").disable();
					}
			}
			submenu(buttons, accessSummonElementalsMainMenu);
		}
		private function elementalLvlUpCostCheck(elemType:StatusEffectType, elemLvl:int, name:String):void{ //Check if player can afford to do so.
			clearOutput();
			menu();
			var btnName:String = Utils.capitalizeFirstLetter(name);
			outputText("It will cost you " + rankUpElementalManaCost() * elemLvl + " mana and " + rankUpElementalFatigueCost() * elemLvl + " fatigue. Are you sure you want to proceed?");
			if (player.hasPerk(PerkLib.ElementalConjurerKnowledgeEx)) {
				outputText("\n\nYou could also replace mana and fatigue with elemental energy ("+((rankUpElementalElementalEnergyCost()*elemLvl)/4)+") stored into energy conduits. (Elemental energy will take priority over other resources when determining which are used)\n\n");
				if (player.hasStatusEffect(StatusEffects.ElementalEnergyConduits)) outputText("Elemental Energy Stored in Conduits: <i>"+player.statusEffectv1(StatusEffects.ElementalEnergyConduits)+" / "+player.statusEffectv2(StatusEffects.ElementalEnergyConduits)+"</i>\n\n");
			}
			if (player.hasStatusEffect(StatusEffects.ElementalEnergyConduits) && player.hasPerk(PerkLib.ElementalConjurerKnowledgeEx) && ((rankUpElementalElementalEnergyCost()*elemLvl)/4) > player.statusEffectv1(StatusEffects.ElementalEnergyConduits)){
				addButtonDisabled(0, btnName,"You don't have enough Elemental energy in energy conduits. Try again when you have "+ ((rankUpElementalElementalEnergyCost()*elemLvl)/4) +" stored up!");
			}
			if (rankUpElementalManaCost()*elemLvl > player.mana){
				addButtonDisabled(0, btnName,"You don't have enough Mana within you. Try again when you have "+ rankUpElementalManaCost()*elemLvl +" stored up!");
			}
			else if(player.maxOverFatigue() <= (player.fatigue + rankUpElementalFatigueCost()*elemLvl)){
				addButtonDisabled(0, btnName,"You are too tired to attempt this. Try again when you have more energy!");
			}
			else{
				addButton(0, btnName, curry(rankUpNormalElemental, name, elemType), null, null, null, "Let's do this!")
			}
			addButton(14, "Back", elementaLvlUp);
		}
		private function elementaLvlUpEpic():void {
			menu();
			if (player.hasStatusEffect(StatusEffects.SummonedElementalsAirE) && player.statusEffectv2(StatusEffects.SummonedElementalsAirE) < 10) {
				if (player.statusEffectv1(StatusEffects.ElementalEnergyConduits) >= (player.statusEffectv2(StatusEffects.SummonedElementalsAirE) * rankUpElementalElementalEnergyCost())) {
					if (flags[kFLAGS.CAMP_UPGRADES_ARCANE_CIRCLE] > player.statusEffectv2(StatusEffects.SummonedElementalsAirE)) addButton(0, "Air", rankUpElementalAirEpic);
					else addButtonDisabled(0, "Air", "Your Arcane Circle can't handle the epic elemental level up safely!");
				}
				else addButtonDisabled(0, "Air", "Your stored elemental energy is too low. Missing: "+((player.statusEffectv2(StatusEffects.SummonedElementalsAirE) * rankUpElementalElementalEnergyCost())-player.statusEffectv1(StatusEffects.ElementalEnergyConduits))+"");
			}
			else addButtonDisabled(0, "Air", "You don't have this epic elemental yet!");
			if (player.hasStatusEffect(StatusEffects.SummonedElementalsEarthE) && player.statusEffectv2(StatusEffects.SummonedElementalsEarthE) < 10) {
				if (player.statusEffectv1(StatusEffects.ElementalEnergyConduits) >= (player.statusEffectv2(StatusEffects.SummonedElementalsEarthE) * rankUpElementalElementalEnergyCost())) {
					if (flags[kFLAGS.CAMP_UPGRADES_ARCANE_CIRCLE] > player.statusEffectv2(StatusEffects.SummonedElementalsEarthE)) addButton(1, "Earth", rankUpElementalEarthEpic);
					else addButtonDisabled(1, "Earth", "Your Arcane Circle can't handle the epic elemental level up safely!");
				}
				else addButtonDisabled(1, "Earth", "Your stored elemental energy is too low. Missing: "+((player.statusEffectv2(StatusEffects.SummonedElementalsEarthE) * rankUpElementalElementalEnergyCost())-player.statusEffectv1(StatusEffects.ElementalEnergyConduits))+"");
			}
			else addButtonDisabled(1, "Earth", "You don't have this epic elemental yet!");
			if (player.hasStatusEffect(StatusEffects.SummonedElementalsFireE) && player.statusEffectv2(StatusEffects.SummonedElementalsFireE) < 10) {
				if (player.statusEffectv1(StatusEffects.ElementalEnergyConduits) >= (player.statusEffectv2(StatusEffects.SummonedElementalsFireE) * rankUpElementalElementalEnergyCost())) {
					if (flags[kFLAGS.CAMP_UPGRADES_ARCANE_CIRCLE] > player.statusEffectv2(StatusEffects.SummonedElementalsFireE)) addButton(2, "Fire", rankUpElementalFireEpic);
					else addButtonDisabled(2, "Fire", "Your Arcane Circle can't handle the epic elemental level up safely!");
				}
				else addButtonDisabled(2, "Fire", "Your stored elemental energy is too low. Missing: "+((player.statusEffectv2(StatusEffects.SummonedElementalsFireE) * rankUpElementalElementalEnergyCost())-player.statusEffectv1(StatusEffects.ElementalEnergyConduits))+"");
			}
			else addButtonDisabled(2, "Fire", "You don't have this epic elemental yet!");
			if (player.hasStatusEffect(StatusEffects.SummonedElementalsWaterE) && player.statusEffectv2(StatusEffects.SummonedElementalsWaterE) < 10) {
				if (player.statusEffectv1(StatusEffects.ElementalEnergyConduits) >= (player.statusEffectv2(StatusEffects.SummonedElementalsWaterE) * rankUpElementalElementalEnergyCost())) {
					if (flags[kFLAGS.CAMP_UPGRADES_ARCANE_CIRCLE] > player.statusEffectv2(StatusEffects.SummonedElementalsWaterE)) addButton(3, "Water", rankUpElementalWaterEpic);
					else addButtonDisabled(3, "Water", "Your Arcane Circle can't handle the epic elemental level up safely!");
				}
				else addButtonDisabled(3, "Water", "Your stored elemental energy is too low. Missing: "+((player.statusEffectv2(StatusEffects.SummonedElementalsWaterE) * rankUpElementalElementalEnergyCost())-player.statusEffectv1(StatusEffects.ElementalEnergyConduits))+"");
			}
			else addButtonDisabled(3, "Water", "You don't have this epic elemental yet!");
			addButton(14, "Back", accessSummonElementalsMainMenu)
		}
		private function elementalShardsConversion():void {
			clearOutput();
			outputText("Elemental Energy Stored in Conduits: <i>"+player.statusEffectv1(StatusEffects.ElementalEnergyConduits)+" / "+player.statusEffectv2(StatusEffects.ElementalEnergyConduits)+"</i>\n\n");
			outputText("Would you like to convert the elemental shard into energy stored in the conduit? (Excess energy will be lost.)\n\n");
			menu();
			if (player.hasItem(useables.ELSHARD, 1)) addButton(0, "Yes", elementalShardsConversionGo, 0).hint("Use 1 Elemental Shard");
			else addButtonDisabled(0, "Yes", "You don't have any Elemental Shards to convert currently.");
			if (player.hasItem(useables.LELSHARD, 1)) addButton(1, "Yes", elementalShardsConversionGo, 1).hint("Use 1 Large Elemental Shard");
			else addButtonDisabled(1, "Yes", "You don't have any Large Elemental Shards to convert currently.");
			if (player.hasItem(useables.ELCRYST, 1)) addButton(2, "Yes", elementalShardsConversionGo, 2).hint("Use 1 Elemental Crystal");
			else addButtonDisabled(2, "Yes", "You don't have any Elemental Crystals to convert currently.");
			if (player.hasItem(useables.LELCRYST, 1)) addButton(3, "Yes", elementalShardsConversionGo, 3).hint("Use 1 Large Elemental Crystal");
			else addButtonDisabled(3, "Yes", "You don't have any Elemental Cores to convert currently.");
			if (player.hasItem(useables.EL_CORE, 1)) addButton(4, "Yes", elementalShardsConversionGo, 4).hint("Use 1 Elemental Core");
			else addButtonDisabled(4, "Yes", "You don't have any Elemental Cores to convert currently.");
			if (player.hasItem(useables.ELSHARD, 5)) addButton(5, "Yes", elementalShardsConversionGo, 10).hint("Use 5 Elemental Shards");
			else addButtonDisabled(5, "Yes", "You don't have enough Elemental Shards to convert currently.");
			if (player.hasItem(useables.LELSHARD, 5)) addButton(6, "Yes", elementalShardsConversionGo, 11).hint("Use 5 Large Elemental Shards");
			else addButtonDisabled(6, "Yes", "You don't have enough Large Elemental Shards to convert currently.");
			if (player.hasItem(useables.ELCRYST, 5)) addButton(7, "Yes", elementalShardsConversionGo, 12).hint("Use 5 Elemental Crystals");
			else addButtonDisabled(7, "Yes", "You don't have enough Elemental Crystals to convert currently.");
			if (player.hasItem(useables.LELCRYST, 5)) addButton(8, "Yes", elementalShardsConversionGo, 13).hint("Use 5 Large Elemental Crystals");
			else addButtonDisabled(8, "Yes", "You don't have enough Elemental Cores to convert currently.");
			if (player.hasItem(useables.EL_CORE, 5)) addButton(9, "Yes", elementalShardsConversionGo, 14).hint("Use 5 Elemental Cores");
			else addButtonDisabled(9, "Yes", "You don't have enough Elemental Cores to convert currently.");
			if (player.hasPerk(PerkLib.ElementalConjurerKnowledgeSu)) addButton(13, "SF to EE", elementalShardsConversion2);
			addButton(14, "Back", accessSummonElementalsMainMenu);
		}
		private function elementalShardsConversion2():void {
			menu();
			if (player.soulforce >= 5000) addButton(0, "500", soulforceConversionGo, 500).hint("Convert 5,000 SF into 500 EE");
			else addButtonDisabled(0, "500", "You not have enough (5,000) SF for conversion.");
			if (player.soulforce >= 10000) addButton(1, "1K", soulforceConversionGo, 1000).hint("Convert 10,000 SF into 1,000 EE");
			else addButtonDisabled(1, "1K", "You not have enough (10,000) SF for conversion.");
			if (player.soulforce >= 20000) addButton(2, "2K", soulforceConversionGo, 2000).hint("Convert 20,000 SF into 2,000 EE");
			else addButtonDisabled(2, "2K", "You not have enough (20,000) SF for conversion.");
			if (player.soulforce >= 50000) addButton(3, "5K", soulforceConversionGo, 5000).hint("Convert 50,000 SF into 5,000 EE");
			else addButtonDisabled(3, "5K", "You not have enough (50,000) SF for conversion.");
			if (player.soulforce >= 100000) addButton(4, "10K", soulforceConversionGo, 10000).hint("Convert 100,000 SF into 10,000 EE");
			else addButtonDisabled(4, "10K", "You not have enough (100,000) SF for conversion.");
			if (player.soulforce >= 200000) addButton(5, "20K", soulforceConversionGo, 20000).hint("Convert 200,000 SF into 20,000 EE");
			else addButtonDisabled(5, "20K", "You not have enough (200,000) SF for conversion.");
			if (player.soulforce >= 500000) addButton(6, "50K", soulforceConversionGo, 50000).hint("Convert 500,000 SF into 50,000 EE");
			else addButtonDisabled(6, "50K", "You not have enough (500,000) SF for conversion.");
			addButton(14, "Back", elementalShardsConversion);
		}
		private function elementalShardsConversionGo(shardtype:Number):void {
			clearOutput();
			outputText("You remove the elemental shard from your pack, holding it in both hands. Sitting in the center of your circle, you rest the shard in your palms and close your eyes, letting your mana seep into the crystal. As you focus your power, the crystal shatters, its fragments floating around your head. Though you can’t see them, you feel the shards liquefy, transforming into shimmering globes of energy. With a thought, you will the globes down into the leylines you've carved into the ground, flowing into the engravings of your circle. The energy settles, and you feel a magical pulse, ready to be unleashed.\n\n");
			var convertedShard:Number = 0;
			var shardEnergy:Number = 0;
			if (shardtype == 0) {
				player.destroyItems(useables.ELSHARD, 1);
				shardEnergy += 400;
			}
			if (shardtype == 1) {
				player.destroyItems(useables.LELSHARD, 1);
				shardEnergy += 1200;
			}
			if (shardtype == 2) {
				player.destroyItems(useables.ELCRYST, 1);
				shardEnergy += 4000;
			}
			if (shardtype == 3) {
				player.destroyItems(useables.LELCRYST, 1);
				shardEnergy += 8000;
			}
			if (shardtype == 4) {
				player.destroyItems(useables.EL_CORE, 1);
				shardEnergy += 20000;
			}
			if (shardtype == 10) {
				player.destroyItems(useables.ELSHARD, 5);
				shardEnergy += 2000;
			}
			if (shardtype == 11) {
				player.destroyItems(useables.LELSHARD, 5);
				shardEnergy += 6000;
			}
			if (shardtype == 12) {
				player.destroyItems(useables.ELCRYST, 5);
				shardEnergy += 20000;
			}
			if (shardtype == 13) {
				player.destroyItems(useables.LELCRYST, 5);
				shardEnergy += 40000;
			}
			if (shardtype == 14) {
				player.destroyItems(useables.EL_CORE, 5);
				shardEnergy += 100000;
			}
			if (player.statusEffectv1(StatusEffects.ElementalEnergyConduits) + shardEnergy > player.statusEffectv2(StatusEffects.ElementalEnergyConduits)) convertedShard += (player.statusEffectv2(StatusEffects.ElementalEnergyConduits) - player.statusEffectv1(StatusEffects.ElementalEnergyConduits));
			else convertedShard += shardEnergy;
			player.addStatusValue(StatusEffects.ElementalEnergyConduits,1,convertedShard);
			doNext(elementalShardsConversion);
		}
		private function soulforceConversionGo(amount:Number):void {
			clearOutput();
			outputText("Information Noona informs you about exchanging some of your soulforce for elemental energy.\n\n");
			var converted:Number = 0;
			if (player.statusEffectv1(StatusEffects.ElementalEnergyConduits) + amount > player.statusEffectv2(StatusEffects.ElementalEnergyConduits)) converted += (player.statusEffectv2(StatusEffects.ElementalEnergyConduits) - player.statusEffectv1(StatusEffects.ElementalEnergyConduits));
			else converted += amount;
			pc.SoulforceChange(-(amount * 10));
			player.addStatusValue(StatusEffects.ElementalEnergyConduits,1,converted);
			doNext(elementalShardsConversion);
		}
		private function evocationTome():void {
			clearOutput();
			menu();
			outputText("Which element would you like to read about?\n\n");
			addButton(0, "Air", evocationTomeAir).hint(" Information about the Air Elements.");
			addButton(1, "Earth", evocationTomeEarth).hint(" Information about the Earth Elements.");
			addButton(2, "Fire", evocationTomeFire).hint(" Information about the Fire Elements.");
			addButton(3, "Water", evocationTomeWater).hint(" Information about the Water Elements.");
			if (player.hasPerk(PerkLib.ElementsOfTheOrtodoxPath) || player.hasPerk(PerkLib.DaoOfTheElements)) {
				addButton(4, "Ether", evocationTomeEther).hint(" Information about the Ether Elements.");
				addButton(5, "Wood", evocationTomeWood).hint(" Information about the Wood Elements.");
				addButton(6, "Metal", evocationTomeMetal).hint(" Information about the Metal Elements.");
			}
			else {
				addButtonDisabled(4, "Ether", "Req. Elements of the orthodox Path perk.");
				addButtonDisabled(5, "Wood", "Req. Elements of the orthodox Path perk.");
				addButtonDisabled(6, "Metal", "Req. Elements of the orthodox Path perk.");
			}
			if (player.hasPerk(PerkLib.ElementsOfMarethBasics) || (player.hasPerk(PerkLib.DaoOfTheElements) && player.perkv1(PerkLib.DaoOfTheElements) > 1)) {
				addButton(7, "Ice", evocationTomeIce).hint(" Information about the Ice Elements.");
				addButton(8, "Lightning", evocationTomeLightning).hint(" Information about the Lightning Elements.");
				addButton(9, "Darkness", evocationTomeDarkness).hint(" Information about the Darkness Elements.");
			}
			else {
				addButtonDisabled(7, "Ice", "Req. Elements of Mareth: Basics perk.");
				addButtonDisabled(8, "Lightning", "Req. Elements of Mareth: Basics perk.");
				addButtonDisabled(9, "Darkness", "Req. Elements of Mareth: Basics perk.");
			}
			if (player.hasPerk(PerkLib.ElementsOfMarethAdvanced) || (player.hasPerk(PerkLib.DaoOfTheElements) && player.perkv1(PerkLib.DaoOfTheElements) > 2)) {
				addButton(10, "Poison", evocationTomePoison).hint(" Information about the Poison Elements.");
				addButton(11, "Purity", evocationTomePurity).hint(" Information about the Purity Elements.");
				addButton(12, "Corruption", evocationTomeCorruption).hint(" Information about the Corruption Elements.");
			}
			else {
				addButtonDisabled(10, "Poison", "Req. Elements of Mareth: Advanced perk.");
				addButtonDisabled(11, "Purity", "Req. Elements of Mareth: Advanced perk.");
				addButtonDisabled(12, "Corruption", "Req. Elements of Mareth: Advanced perk.");
			}
			//addButtonDisabled(13, "???", "You need to take some time to understand what you've learned. Come back later."); //Silly mode tooltip possible? "This isn't a cram school, stop forcing books into your head!"
			addButton(14, "Back", accessSummonElementalsMainMenu);
		}
		private function evocationTomeAir():void {
			clearOutput();
			outputText("<b>Air Elemental</b>\n\n");
			outputText("-When attacking, it has a 10% increased chance of dealing critical damage.\n");
			outputText("-When attacking, it has increased critical damage, multiplying from 150% to 175%.\n");
			outputText("-When attacking, it will ignore enemy damage reduction.\n");
			outputText("-When attacking, it will deal Wind type damage.\n");
			outputText("-M. Special: " + CombatAbilities.EAspectAir.description + "\n");
			doNext(evocationTome);
		}
		private function evocationTomeEarth():void {
			clearOutput();
			outputText("<b>Earth Elemental</b>\n\n");
			outputText("-When attacking, it deals 100% increased damage.\n");
			outputText("-When attacking, it will deal Earth type damage.\n");
			outputText("-M. Special: " + CombatAbilities.EAspectEarth.description + "\n");
			doNext(evocationTome);
		}
		private function evocationTomeFire():void {
			clearOutput();
			outputText("<b>Fire Elemental</b>\n\n");
			outputText("-When attacking, it will deal Fire type damage.\n");
			outputText("-M. Special: " + CombatAbilities.EAspectFire.description + "\n");
			doNext(evocationTome);
		}
		private function evocationTomeWater():void {
			clearOutput();
			outputText("<b>Water Elemental</b>\n\n");
			outputText("-When attacking, it has a 10% increased chance of dealing critical damage.\n");
			outputText("-When attacking, it will deal Water type damage.\n");
			outputText("-M. Special: " + CombatAbilities.EAspectWater.description + "\n");
			doNext(evocationTome);
		}
		private function evocationTomeEther():void {
			clearOutput();
			outputText("<b>Ether Elemental</b>\n\n");
			outputText("-When attacking, it has an increased critical damage chance by 10%.\n");
			outputText("-When attacking, it has increased critical damage, multiplying from 150% to 200%.\n");
			outputText("-When attacking, it will ignore enemy damage reduction.\n");
			outputText("-M. Special: " + CombatAbilities.EAspectEther.description + "\n");
			doNext(evocationTome);
		}
		private function evocationTomeWood():void {
			clearOutput();
			outputText("<b>Wood Elemental</b>\n\n");
			outputText("-When attacking, it deals 100% increased damage.\n");
			outputText("-M. Special: " + CombatAbilities.EAspectWood.description + "\n");
			doNext(evocationTome);
		}
		private function evocationTomeMetal():void {
			clearOutput();
			outputText("<b>Metal Elemental</b>\n\n");
			outputText("-When attacking, it has an increased critical damage chance by 10%.\n");
			outputText("-When attacking, it has increased critical damage, multiplying from 150% to 175%.\n");
			outputText("-When attacking, it has 30% increased damage.\n");
			outputText("-M. Special: " + CombatAbilities.EAspectMetal.description + "\n");
			doNext(evocationTome);
		}
		private function evocationTomeIce():void {
			clearOutput();
			outputText("<b>Ice Elemental</b>\n\n");
			outputText("-When attacking, it will deal Ice type damage.\n");
			outputText("-M. Special: " + CombatAbilities.EAspectIce.description + "\n");
			doNext(evocationTome);
		}
		private function evocationTomeLightning():void {
			clearOutput();
			outputText("<b>Lightning Elemental</b>\n\n");
			outputText("-When attacking, it will deal Lightning type damage.\n");
			outputText("-M. Special: " + CombatAbilities.EAspectLightning.description + "\n");
			doNext(evocationTome);
		}
		private function evocationTomeDarkness():void {
			clearOutput();
			outputText("<b>Darkness Elemental</b>\n\n");
			outputText("-When attacking, it will deal Darkness type damage.\n");
			outputText("-M. Special: " + CombatAbilities.EAspectDarkness.description + "\n");
			doNext(evocationTome);
		}
		private function evocationTomePoison():void {
			clearOutput();
			outputText("<b>Poison Elemental</b>\n\n");
			outputText("-When attacking, it will deal Poison type damage.\n");
			outputText("-M. Special: " + CombatAbilities.EAspectPoison.description + "\n");
			doNext(evocationTome);
		}
		private function evocationTomePurity():void {
			clearOutput();
			outputText("<b>Purity Elemental</b>\n\n");
			outputText("-When attacking, it will deal increased damage based on enemy corruption. The higher the corruption, the higher the bonus to damage. (60%-300%)\n");
			outputText("-M. Special: " + CombatAbilities.EAspectPurity.description + "\n");
			doNext(evocationTome);
		}
		private function evocationTomeCorruption():void {
			clearOutput();
			outputText("<b>Corruption Elemental</b>\n\n");
			outputText("-When attacking, it will deal increased damage based on enemy corruption. The lower the corruption, the higher the bonus to damage. (60%-300%)\n");
			outputText("-M. Special: " + CombatAbilities.EAspectCorruption.description + "\n");
			doNext(evocationTome);
		}
		private function evocationTome4():void {
			clearOutput();
			outputText("<b>1 Elemental</b>\n\n");
			outputText("-M. Special: \n");
			doNext(evocationTome);
		}
		private function evocationTome3():void {
			clearOutput();
			outputText("<b>1 Elemental</b>\n\n");
			outputText("-M. Special: \n");
			doNext(evocationTome);
		}
		private function evocationTome2():void {
			clearOutput();
			outputText("<b>1 Elemental</b>\n\n");
			outputText("-M. Special: \n");
			doNext(evocationTome);
		}
		private function evocationTome1():void {
			clearOutput();
			outputText("<b>1 Elemental</b>\n\n");
			outputText("-M. Special: \n");
			doNext(evocationTome);
		}
		private function summoningElementalsSubmenu():void {
			clearOutput();
			outputText("If you don't have enough mana (100+) and fatigue (50+) it will be impossible to summon any elementals.\n\n");
			var buttons:ButtonDataList = new ButtonDataList();
			for each(var t:Object in NORMAL_ELEMENTAL_TYPES){
				var can:Boolean = true;
				var reason:String = "";
				if (player.statusEffectv1(t.se) > 0){
					can = false;
					reason = "You already have one!";
				}
				if(!(t.sCond == null || (reason = t.sCond()) == "" )) can = false;
				if (player.mana < 100 && (player.fatigue + 50 > player.maxOverFatigue())){
					 can = false;
					 reason = "Not enough mana or fatigue!"
				}
				buttons.add(
					Utils.capitalizeFirstLetter(t.name),
					curry(summonNormalElemental, t.a, t.name, t.se),
					"You can summon "+t.name+" elemental!").disableIf(!can, reason)
			}
			submenu(buttons, accessSummonElementalsMainMenu);
		}

		private function summoningEpicElementalsSubmenu():void {
			clearOutput();
			outputText("If you don’t have the matching item, two elemental shards, and at least 200 fatigue, it will be impossible to summon any epic elementals.\n\n");
			menu();
			if (player.hasItem(useables.ELSHARD, 2) && (player.fatigue + 200 <= player.maxOverFatigue())) {
				if (player.statusEffectv1(StatusEffects.SummonedElementalsAirE) < 1) addButton(0, "Air", summonElementalAirEpic);
				if (player.statusEffectv1(StatusEffects.SummonedElementalsEarthE) < 1) addButton(1, "Earth", summonElementalEarthEpic);
				if (player.statusEffectv1(StatusEffects.SummonedElementalsFireE) < 1) addButton(2, "Fire", summonElementalFireEpic);
				if (player.statusEffectv1(StatusEffects.SummonedElementalsWaterE) < 1) addButton(3, "Water", summonElementalWaterEpic);
				/*if (player.statusEffectv1(StatusEffects.SummonedElementalsEther) < 1) addButton(4, "Ether", summonElementalEther);
				if (player.statusEffectv1(StatusEffects.SummonedElementalsWood) < 1) addButton(5, "Wood", summonElementalWood);
				if (player.statusEffectv1(StatusEffects.SummonedElementalsMetal) < 1) addButton(6, "Metal", summonElementalMetal);
				if (player.statusEffectv1(StatusEffects.SummonedElementalsIce) < 1) addButton(7, "Ice", summonElementalIce);
				if (player.statusEffectv1(StatusEffects.SummonedElementalsLightning) < 1) addButton(8, "Lightning", summonElementalLightning);
				if (player.statusEffectv1(StatusEffects.SummonedElementalsDarkness) < 1) addButton(9, "Darkness", summonElementalDarkness);
				if (player.statusEffectv1(StatusEffects.SummonedElementalsPoison) < 1) addButton(10, "Poison", summonElementalPoison);
				if (player.statusEffectv1(StatusEffects.SummonedElementalsPurity) < 1) addButton(11, "Purity", summonElementalPurity);
				if (player.statusEffectv1(StatusEffects.SummonedElementalsCorruption) < 1) addButton(12, "Corruption", summonElementalCorruption);*/
			}
			addButton(14, "Back", accessSummonElementalsMainMenu);
		}

		private function summonNormalElemental(a_or_an:Boolean, name:String, se:StatusEffectType):void {
			clearOutput();
			useMana(100);
			fatigue(50);
			statScreenRefresh();
			outputText("Since this is your first time summoning " + (a_or_an?"an":"a") + name +" elemental, you begin the ritual by drawing a small circle of runes inside the larger arcane circle you’ve already built, including runes for binding and directive. Once complete, you move on to the most dangerous part of the ritual—invoking the primal might of the elemental. The "+name+" elemental appears within the circle, huge and terrifying at first, fighting against its bindings and attempting to break free. ");
			outputText("The binding circle holds, acting as a powerful barrier that the creature cannot breach. As the restraint rune takes effect, the elemental slowly shrinks to a size you can properly control. With their duty fulfilled, the binding runes fade, disappearing into the elemental until you call upon them again. \"<b>The ritual is finally complete! Congratulations are in order, as you have successfully bound your very own "+name+" elemental!</b>\"");
			player.createStatusEffect(se, 1, 1, 0, 0);
			finishingSummoningElemental();
		}
		private function finishingSummoningElemental():void {
			if (player.hasStatusEffect(StatusEffects.SummonedElementals)) player.addStatusValue(StatusEffects.SummonedElementals, 1, 1);
			else player.createStatusEffect(StatusEffects.SummonedElementals, 1, 0, 0, 0);
			doNext(accessSummonElementalsMainMenu);
			advanceMinutes(30);
		}
		private function summonElementalAirEpic():void {
			clearOutput();
			if (player.hasKeyItem("Air Sylph Core") >= 0) {
				player.removeKeyItem("Air Sylph Core");
				player.destroyItems(useables.ELSHARD, 2);
				fatigue(200);
				statScreenRefresh();
				outputText("Since this is your first time summoning an epic air elemental, you begin the ritual by drawing a small circle of rune inside the larger arcane circle you already built, including runes for binding, and directive. In the center you place your Air Sylph Core. With that complete, you initiate the most dangerous part of the ritual—invoking the primal might of the elemental. The air elemental appears within the circle. ");
				outputText("At first huge and terrifying, it fights against its bindings, trying to break free. However, the binding circle holds, acting as a powerful barrier the creature cannot breach. As the restraint rune takes hold, it slowly shrinks to a size you can properly control. As it decreases in size, its shape also morphs into the masculine humanoid form of a sylph, rather than the generic form typical of elementals. ");
				outputText("Their duty fulfilled the binding runes fades disappearing into the elemental until you call upon them again. \"<b>The ritual is finally complete congratulation is in order as you bound your very own epic air elemental!</b>\"");
				player.createStatusEffect(StatusEffects.SummonedElementalsAirE, 1, 1, 0, 0);
				finishingSummoningEpicElemental();
			}
			else {
				outputText("It seems you're missing the most important component: the 'Air Sylph Core'. Without it, there’s no point in attempting to summon an epic air elemental.");
				doNext(accessSummonElementalsMainMenu);
			}
		}
		private function summonElementalEarthEpic():void {
			clearOutput();
			if (player.hasKeyItem("Earth Golem Core") >= 0) {
				player.removeKeyItem("Earth Golem Core");
				player.destroyItems(useables.ELSHARD, 2);
				fatigue(200);
				statScreenRefresh();
				outputText("Since this is your first time summoning an epic earth elemental, you begin the ritual by drawing a small circle of rune inside the larger arcane circle you already built, including runes for binding, and directive. In the center you place your Earth Golem Core. With that complete, you initiate the most dangerous part of the ritual—invoking the primal might of the elemental. The earth elemental appears within the circle. ");
				outputText("At first huge and terrifying, it fights against its bindings, trying to break free. However, the binding circle holds, acting as a powerful barrier the creature cannot breach. As the restraint rune takes hold, it slowly shrinks to a size you can properly control. As it decreases in size, its shape also morphs into the feminine humanoid form of a golem, rather than the generic form typical of elementals. ");
				outputText("Their duty fulfilled the binding runes fades disappearing into the elemental until you call upon them again. \"<b>The ritual is finally complete congratulation is in order as you bound your very own epic earth elemental!</b>\"");
				player.createStatusEffect(StatusEffects.SummonedElementalsEarthE, 1, 1, 0, 0);
				finishingSummoningEpicElemental();
			}
			else {
				outputText("It seems you're missing the most important component: the 'Earth Golem Core'. Without it, there’s no point in attempting to summon an epic earth elemental.");
				doNext(accessSummonElementalsMainMenu);
			}
		}
		private function summonElementalFireEpic():void {
			clearOutput();
			if (player.hasKeyItem("Fire Ifrit Core") >= 0) {
				player.removeKeyItem("Fire Ifrit Core");
				player.destroyItems(useables.ELSHARD, 2);
				fatigue(200);
				statScreenRefresh();
				outputText("Since this is your first time summoning an epic fire elemental, you begin the ritual by drawing a small circle of rune inside the larger arcane circle you already built, including runes for binding, and directive. In the center you place your Fire Ifrit Core. With that complete, you initiate the most dangerous part of the ritual—invoking the primal might of the elemental. The fire elemental appears within the circle. ");
				outputText("At first huge and terrifying, it fights against its bindings, trying to break free. However, the binding circle holds, acting as a powerful barrier the creature cannot breach. As the restraint rune takes hold, it slowly shrinks to a size you can properly control. As it decreases in size, its shape also morphs into the feminine humanoid form of an ifrit, rather than the generic form typical of elementals. ");
				outputText("Their duty fulfilled the binding runes fades disappearing into the elemental until you call upon them again. \"<b>The ritual is finally complete congratulation is in order as you bound your very own epic fire elemental!</b>\"");
				player.createStatusEffect(StatusEffects.SummonedElementalsFireE, 1, 1, 0, 0);
				finishingSummoningEpicElemental();
			}
			else {
				outputText("It seems you're missing the most important component: the 'Fire Ifrit Core'. Without it, there’s no point in attempting to summon an epic fire elemental.");
				doNext(accessSummonElementalsMainMenu);
			}
		}
		private function summonElementalWaterEpic():void {
			clearOutput();
			if (player.hasKeyItem("Water Undine Core") >= 0) {
				player.removeKeyItem("Water Undine Core");
				player.destroyItems(useables.ELSHARD, 2);
				fatigue(200);
				statScreenRefresh();
				outputText("Since this is your first time summoning an epic water elemental, you begin the ritual by drawing a small circle of rune inside the larger arcane circle you already built, including runes for binding, and directive. In the center you place your Water Undine Core. With that complete, you initiate the most dangerous part of the ritual—invoking the primal might of the elemental. The water elemental appears within the circle. ");
				outputText("At first huge and terrifying, it fights against its bindings, trying to break free. However, the binding circle holds, acting as a powerful barrier the creature cannot breach. As the restraint rune takes hold, it slowly shrinks to a size you can properly control. As it decreases in size, its shape also morphs into the masculine humanoid form of an undine, rather than the generic form typical of elementals. ");
				outputText("Their duty fulfilled the binding runes fades disappearing into the elemental until you call upon them again. \"<b>The ritual is finally complete congratulation is in order as you bound your very own epic water elemental!</b>\"");
				player.createStatusEffect(StatusEffects.SummonedElementalsWaterE, 1, 1, 0, 0);
				finishingSummoningEpicElemental();
			}
			else {
				outputText("It seems you're missing the most important component: the 'Water Undine Core'. Without it, there’s no point in attempting to summon an epic water elemental.");
				doNext(accessSummonElementalsMainMenu);
			}
		}
		private function finishingSummoningEpicElemental():void {
			if (player.hasStatusEffect(StatusEffects.SummonedElementals)) player.addStatusValue(StatusEffects.SummonedElementals, 2, 1);
			else player.createStatusEffect(StatusEffects.SummonedElementals, 0, 1, 0, 0);
			doNext(accessSummonElementalsMainMenu);
			advanceMinutes(30);
		}

		private function rankUpNormalElemental(name:String, se:StatusEffectType):void {
			clearOutput();
			elecost += ((rankUpElementalElementalEnergyCost() * player.statusEffectv2(se)) / 4);
			if (player.hasPerk(PerkLib.ElementalConjurerKnowledgeEx) && (player.statusEffectv1(StatusEffects.ElementalEnergyConduits) >= elecost)) {
				player.addStatusValue(StatusEffects.ElementalEnergyConduits, 1, -elecost);
				elecostr = true;
			}
			else {
				useMana(rankUpElementalManaCost() * player.statusEffectv2(se));
				fatigue(rankUpElementalFatigueCost() * player.statusEffectv2(se));
				statScreenRefresh();
			}
			rankUpElementalPart1();
			var summmast:Number = 0;
			if (player.wis > player.statusEffectv2(se) * 25) summmast += 25;
			else summmast += player.wis / player.statusEffectv2(se);
			if (player.hasPerk(PerkLib.ElementalConjurerKnowledgeEx)) summmast += 25;
			if (rand(summmast) > 5) {
				outputText("The outraged elemental struggles at first but is unable to break free from its bindings. It eventually gives up and stands still, awaiting your commands. With their duty fulfilled, the binding runes fade, disappearing into the elemental until you call upon them again. \"<b>The ritual is complete, and your " + name + " elemental is now empowered!</b>\"");
				player.addStatusValue(se, 2, 1);
			}
			else failToRankUpElemental(elecost, elecostr);
			doNext(accessSummonElementalsMainMenu);
			advanceMinutes(30);
		}

		private function rankUpElementalManaCost():Number {
			var rankUpElementalManaCost:Number = 100;
			if (player.hasPerk(PerkLib.ElementalConjurerKnowledge)) rankUpElementalManaCost -= 40;
			return rankUpElementalManaCost;
		}
		private function rankUpElementalFatigueCost():Number {
			var rankUpElementalFatigueCost:Number = 50;
			if (player.hasPerk(PerkLib.ElementalConjurerKnowledge)) rankUpElementalFatigueCost -= 20;
			return rankUpElementalFatigueCost;
		}
		private function rankUpElementalElementalEnergyCost():Number {
			var rankUpElementalElementalEnergyCost:Number = 1200;
			return rankUpElementalElementalEnergyCost;
		}
		private function rankUpElementalPart1():void {
			outputText("It has been a while, and your mastery of summoning has grown as a result. Now confident in your ability to contain it, you head to the arcane circle and prepare the ritual to release some of your servant's restraints. You command your pet to stand still as you release the binding rune that has been containing it. ");
			outputText("At first, it thrashes within its prison, clearly intent on breaking free to kill and consume you, but the ward holds. You quickly inscribe an additional arcane circle ");
			if (flags[kFLAGS.CAMP_UPGRADES_ARCANE_CIRCLE] == 2) outputText("around the first ");
			if (flags[kFLAGS.CAMP_UPGRADES_ARCANE_CIRCLE] == 3) outputText("around the previous one ");
			if (flags[kFLAGS.CAMP_UPGRADES_ARCANE_CIRCLE] == 4) outputText("around the previous two ");
			outputText("and add new directive and containment runes to the formula. Satisfied with the result, you utter a final word of power.");
		}
		private function failToRankUpElemental(elecost:Number, elecostr:Boolean):void {
			outputText(" The enraged elemental struggles against its containment, and to your horror, you notice a breach beginning to form. It regains its full power and strikes you with a powerful barrage of energy.\n\n");
			outputText("\"<i>You pitiful mortal... You thought you could contain me forever? I will make you regret ever summoning me by-</i>\"");
			outputText("The elemental screams in dismay as your larger arcane circle unleashes the full might of its last-resort rune. A powerful discharge of energy strikes the wayward servant, buying you enough time to rewrite its seal and force it back into servitude.\n\n");
			outputText("\"<i>Someday you will attempt this ritual again, and when you do, I will-...</i>\"");
			outputText("Its final curse is silenced as its power is sealed once more, reducing it back to its former size. \"<b>Well, this ritual is a failure. You'll have to try again once you've gained better control.</b>\"");
			if (player.hasPerk(PerkLib.ElementalConjurerKnowledgeSu) && elecostr) player.addStatusValue(StatusEffects.ElementalEnergyConduits,1,+(elecost*0.5));
			pc.HPChange(-(Math.round(player.HP * failToRankUpHPCost())), true, false);
		}
		private function failToRankUpHPCost():Number {
			var failure:Number = 0.5;
			if (player.hasPerk(PerkLib.ElementalConjurerKnowledge)) failure -= 0.2;
			return failure;
		}
		private function rankUpElementalAirEpic():void {
			clearOutput();
			player.addStatusValue(StatusEffects.ElementalEnergyConduits,1,-(player.statusEffectv2(StatusEffects.SummonedElementalsAirE) * rankUpElementalElementalEnergyCost()));
			outputText("Feeling confident that you can coax more power from your Epic Air elemental, you begin drawing intricate runes in your magic circle—far more detailed than those used in your previous, lesser rituals.\n\n");
			outputText("You begin by drawing three circles, each slightly offset from the center of the magic circle, each glowing a different shade of light blue. Every circle contains the \"Control\" rune, all of uniform size, flowing seamlessly into one another with no space in between.\n\n");
			outputText("Spiraling runes of black, white and grey come next, coming out from the center and wrapping around the group of three circles, binding them together. \"Power\" forms the majority of them, but you throw in \"flow\" and \"wind\" periodically, each of those runes forming their own miniature swirl of runes. ");
			outputText("Finally, at the edge, \"Movement\", and \"Freedom\" runes adorn the outside edge. With that last step completed, you sit, mentally calling for your Epic Air elemental.\n\n");
			outputText("A swirl of air, barely more than a breeze, forms into solid mass, your epic air elemental, its arms folded, stares at you.\n\n");
			outputText("\"<i>What is the meaning of this containment?</i>\" It looks down at the clearly magical circle. You explain that it’s time to upgrade its power.\n\n");
			outputText("\"<i>So even the most abhorrent creations serve a purpose. Very well.</i>\"\n\n");
			outputText("You call to your power, magic enfusing the runes in the middle. Your three circles shoot up, growing larger at the top, and shrinking down into the three small circles at the ground. Your waves of spiralling runes are taken with them, ");
			outputText("the trails of different colored runes bleeding into each other, lashing in dizzying, chaotic flows. In the center, in the middle of those three runic tornadoes, your epic air elemental raises its hands, calm in the eye of your storm.\n\n");
			outputText("<i>Winds howl, the sky’s fury made will. Land and Sea bow before it.</i> Lightning strikes your runes, and the wind howls, nearly picking you up off the ground. <i>Breath of life, storm of Death, the line between them ragged and torn.</i>\n\n");
			var summmast:Number = 0;
			if (player.wis > player.statusEffectv2(StatusEffects.SummonedElementalsAirE) * 100) summmast += 25;
			else summmast += player.wis / (player.statusEffectv2(StatusEffects.SummonedElementalsAirE) * 4);
			if (player.hasPerk(PerkLib.ElementalConjurerKnowledgeEx)) summmast += 25;
			if (rand(summmast) > 5) {
				outputText("Your storm, as quickly as it had formed, is drawn into the center. The three howling tornadoes shrink into one, then are pulled down, down further, back towards the ground. Your runes wrap around the wrists of your epic air elemental, and are absorbed, bit by bit, into the creature’s body.\n\n");
				outputText("\"<i>But in that uncertainty lies power, for the bold...or the foolish.</i>\" Your epic air elemental begins to fade into ethereality, a bit bigger than before. \"<i>Call upon me soon, [master].</i>\"\n\n");
				player.addStatusValue(StatusEffects.SummonedElementalsAirE, 2, 1);
			}
			else {
				outputText("Your magic circle groans, your control runes warping. You watch in horror as one of your runes is pulled in between two of the three swirling vortexes...and is promptly torn to shreds. As if a switch had been pulled, the winds explode in a howling, screaming force, throwing you away from the circle. ");
				outputText("You hit a rock back-first, and as you sit there, dazed, the figure of your epic air elemental lowers itself in front of you.\n\n");
				outputText("\"<i>The storm seems to have failed to claim you. Good. Call upon the winds once more, once you have recovered.</i>\" Your epic air elemental fades from view, a light warm breeze blowing past your face.\n\n");
				if (player.hasPerk(PerkLib.ElementalConjurerKnowledgeSu)) player.addStatusValue(StatusEffects.ElementalEnergyConduits,1,+(player.statusEffectv2(StatusEffects.SummonedElementalsAirE) * 0.5 * rankUpElementalElementalEnergyCost()));
				pc.HPChange(-(Math.round(player.HP * failToRankUpHPCost())), true, false);
			}
			doNext(elementaLvlUpEpic);
			advanceMinutes(45);
		}
		private function rankUpElementalEarthEpic():void {
			clearOutput();
			player.addStatusValue(StatusEffects.ElementalEnergyConduits,1,-(player.statusEffectv2(StatusEffects.SummonedElementalsEarthE) * rankUpElementalElementalEnergyCost()));
			outputText("Feeling confident that you can coax more power from your Epic Earth elemental, you begin drawing intricate runes in your magic circle—far more detailed than those used in your previous, lesser rituals.\n\n");
			outputText("First, you coat the outside of the circle in green ink, stenciling in \"Control\". Nodes of brown and grey runes, clumped into seemingly random spots along the summoning circle, spell \"Power\". On completion, each rune shakes a little before stopping, in a slightly different place than you drew it in.\n\n");
			outputText("\"Ground\", \"Earth\" and \"Stone\" runes line the inner layers, painted in red, blue and green. As you finish each one, it begins to shine from within, and you can see the stone you painted it on, underneath.\n\n");
			outputText("Finally, a layer of gold-colored runes in the very center, spiraling out. The runes shine, glittering as if a spotlight was shone on a gold bar.\n\n");
			outputText("Encouraged, you call out to your epic earth elemental.\n\n");
			outputText("\"<i>You called?</i>\" Rising from within the circle, your epic earth elemental pops from the ground. Her eyes are gemstones, red and green, and a simple ring of sapphires adorn what would be her ‘neck’. Other than that, your elemental looks like a well-made statue of a nubile young woman. She sits in the circle, feminine legs crossed, and tilts her head as your elemental considers you.\n\n");
			outputText("\"<i>What needs to be swallowed?</i>\" You tell your epic earth elemental that you are preparing to draw out more of its power. Its gem eyes light up, and you swear you could see a smile on its face.\n\n");
			outputText("\"<i>Let us begin, then!</i>\" Your earth elemental stands, folding her arms over her ample chest and looking down at the runes below.\n\n");
			outputText("You call out to your power, mana visibly clumping into pieces, then latching themselves onto your runes. As you pour more mana into the ritual, a gold band forms, rising from the inner circle and spinning rapidly. Your control runes shoot up, carried by crude spikes of stone that curve inwards, forming a mountainous cocoon around your circle and blocking out the light.\n\n");
			outputText("Your flickering, glowing runes in the inner circle are the next to rise, floating in midair. Despite the darkness, they shine with an inner light, almost like enchanted gemstones. The rocks around you stop shaking, and for a moment, all is still.\n\n");
			outputText("\"<i>Gold, Gems, Plant, Animal: All come from the cradle of the earth. And to Earth they all return...</i>\"\n\n");
			var summmast:Number = 0;
			if (player.wis > player.statusEffectv2(StatusEffects.SummonedElementalsEarthE) * 100) summmast += 25;
			else summmast += player.wis / (player.statusEffectv2(StatusEffects.SummonedElementalsEarthE) * 4);
			if (player.hasPerk(PerkLib.ElementalConjurerKnowledgeEx)) summmast += 25;
			if (rand(summmast) > 5) {
				outputText("\"<i>And the earth hungers.</i>\" The mountain crumbles, showering you and your elemental in stone. Your gemstone runes fade, and your epic earth elemental stands, arching its back as the last light from the runes shoot into its body. \"<i>Well done, [master].</i>\"\n\n");
				player.addStatusValue(StatusEffects.SummonedElementalsEarthE, 2, 1);
			}
			else {
				outputText("\"<i>Some sooner than most.</i>\" Your mountain caves inward, spikes of stone forming on the inside. You charge one side of your magic circle, and the thin spire of stone explodes outwards. Finally disrupted, the gemstones shatter, pelting you in painful shards. ");
				outputText("As the dust settles, cuts on your [skin] gushing blood, your elemental frowns, shaking its head. \"<i>A disappointment, to be sure.</i>\"\n\n");
				if (player.hasPerk(PerkLib.ElementalConjurerKnowledgeSu)) player.addStatusValue(StatusEffects.ElementalEnergyConduits,1,+(player.statusEffectv2(StatusEffects.SummonedElementalsEarthE) * 0.5 * rankUpElementalElementalEnergyCost()));
				pc.HPChange(-(Math.round(player.HP * failToRankUpHPCost())), true, false);
			}
			doNext(elementaLvlUpEpic);
			advanceMinutes(45);
		}
		private function rankUpElementalFireEpic():void {
			clearOutput();
			player.addStatusValue(StatusEffects.ElementalEnergyConduits,1,-(player.statusEffectv2(StatusEffects.SummonedElementalsFireE) * rankUpElementalElementalEnergyCost()));
			outputText("Feeling confident that you can coax more power from your Epic Fire elemental, you begin drawing intricate runes in your magic circle—far more detailed than those used in your previous, lesser rituals. In red ink, you stencil runes reading \"power\", in thin, curving lines inside the circle. As you complete each section of the fiery pattern, you can feel the air around you heat up slightly.\n\n");
			outputText("Inside of each line, you stencil curls of \"control\" runes in orange. Each rune flickers as you complete it, making each rune slightly harder to create.\n\n");
			outputText("Yellow ink comes next: you write \"Heat\" in waves, rising from between the orange curls towards the center of the circle. As you draw each one, the center of the circle begins to shimmer, distorting what you can see through it.\n\n");
			outputText("You draw wavy lines from the center of your circle, where the heat is, twelve in total, in a white color.\n\n");
			outputText("Upon completion, the runes shift, beginning to move, flickering like the flames their design suggests. Encouraged by this, you sit in your magic circle, and call upon your Epic Fire Elemental. At your call, you feel a stirring, rising heat in your head.\n\n");
			outputText("\"<i>What shall we turn to ash, [master]?</i>\" The womanly form of your Elemental appears in the summoning circle, her face featureless except for burning yellow eyes.\n\n");
			outputText("You tell your elemental that the time has come to draw upon more of her power.\n\n");
			outputText("\"<i>How bold...Calling so much heat into the world...Very well. So it shall be...If you can handle more of me.</i>\"\n\n");
			outputText("As your elemental settles in, the flickering runes rise from the ground, the red splitting, mixing. Your elemental leans back, womanly curves setting the runes ablaze. Strings of runic power mix with the flames, the mixture wrapping around the edges of the circle. A pillar of flame and text sear the edges of the circle, reaching skyward with hungry intent.\n\n");
			outputText("\"<i>All fires wish to grow, to consume…So it has always been...</i>\"\n\n");
			var summmast:Number = 0;
			if (player.wis > player.statusEffectv2(StatusEffects.SummonedElementalsFireE) * 100) summmast += 25;
			else summmast += player.wis / (player.statusEffectv2(StatusEffects.SummonedElementalsFireE) * 4);
			if (player.hasPerk(PerkLib.ElementalConjurerKnowledgeEx)) summmast += 25;
			if (rand(summmast) > 5) {
				outputText("Your elemental floats up, into the center of the circle. Your runes float towards her, sticking to her body, the text slowly merging with the writhing flames of her body. Quicker and quicker, the flames enter, whipping past your body. The heat rises, rises...You close your eyes as a flash of light envelops the area.\n\n");
				outputText("When you open your eyes, your epic flame elemental is lounging in midair. She seems slightly bigger than before, her flames brighter.\n\n");
				outputText("\"<i>And so it shall be. Show this world our heat. Consume what you will.</i>\" Your elemental vanishes, leaving your [skin] looking like you’d spent a week in the sun.\n\n");
				player.addStatusValue(StatusEffects.SummonedElementalsFireE, 2, 1);
			}
			else {
				outputText("The flames roar, and your elemental winces, vanishing from the circle. You watch in horror as the flames roar out of control, consuming your runes, turning them black before they vanish. The lines of your magic circle whine, barely containing the raging inferno. You wince, enduring the flames as best you can, but before it dies down, you’ve taken a lot of damage.\n\n");
				outputText("\"<i>...And it will consume those who underestimate its power. Perhaps another time, [master].</i>\"\n\n");
				if (player.hasPerk(PerkLib.ElementalConjurerKnowledgeSu)) player.addStatusValue(StatusEffects.ElementalEnergyConduits,1,+(player.statusEffectv2(StatusEffects.SummonedElementalsFireE) * 0.5 * rankUpElementalElementalEnergyCost()));
				pc.HPChange(-(Math.round(player.HP * failToRankUpHPCost())), true, false);
			}
			doNext(elementaLvlUpEpic);
			advanceMinutes(45);
		}
		private function rankUpElementalWaterEpic():void {
			clearOutput();
			player.addStatusValue(StatusEffects.ElementalEnergyConduits,1,-(player.statusEffectv2(StatusEffects.SummonedElementalsWaterE) * rankUpElementalElementalEnergyCost()));
			outputText("Feeling confident that you can coax more power from your Epic Water elemental, you begin drawing intricate runes in your magic circle—far more detailed than those used in your previous, lesser rituals. You start with rolling lines of \"control\" runes, in a dark, almost black blue, then a line of lighter blue waves of \"Power\" runes, all along the outside of the circle. ");
			outputText("In the middle, you draw a single circle of \"Tide\" runes in white, with smaller circles inside.\n\nAs you complete the last of the \"Tide\" runes, you notice your white runes in the middle start to spin, slowly at first, but quickly picking up speed. As it does, the runes along the outside begin to move, colors mixing and flowing like water. ");
			outputText("The white keeps spinning, seemingly pulling the outer ‘waves’ along with it.\n\nYou know that the time to call upon your epic water elemental has come. You feel your mana drain, and a deep, masculine voice sounds in your head.\n\n");
			outputText("\"<i>So you call me.</i>\" Very well. Water erupts from the ground below you, quickly forming into a masculine form. Your epic water elemental stands, body shifting visibly as the tide runes below him rotate. He sits, shifting with the tides below.\n\n");
			outputText("You explain to your elemental that you can draw more power, and it nods. \"<i>So it would seem. I will not attempt to stop you.</i>\"\n\n");
			outputText("You call upon your power, and a roaring sound fills your ears. Your runes whip around inside the circle, and your waves rise, spraying up around the edges. Your white moon below begins to glow, and the water moves faster, still faster.\n\n");
			outputText("\"<i>Mighty is the great flow: For none can stand forever. The rivers flow, the oceans roar...</i>\"\n\n");
			var summmast:Number = 0;
			if (player.wis > player.statusEffectv2(StatusEffects.SummonedElementalsWaterE) * 25) summmast += 25;
			else summmast += player.wis / (player.statusEffectv2(StatusEffects.SummonedElementalsWaterE) * 4);
			if (player.hasPerk(PerkLib.ElementalConjurerKnowledgeEx)) summmast += 25;
			if (rand(summmast) > 5) {
				outputText("Your epic elemental grabs hold of the white orb in the center of the circle. It begins to glow, and as it does, the spiraling flow of runic water comes in, closer and closer...and as it nears the orb, it vanishes, absorbed into the fluids of your epic elemental. The water roars, faster...Faster…It stings your everything, and keeping your eyes open is impossible.\n\n");
				outputText("The roaring stops. You open your eyes to see your masculine water elemental, arms crossed, and as you see it, the creature nods.\n\n");
				outputText("\"<i>But the water’s flow can be beneficial, to those who can bend.</i>\" The elemental closes its eyes. \"<i>We are more powerful. Wash away those who defy us.</i>\" It vanishes, leaving you soaking wet.\n\n");
				player.addStatusValue(StatusEffects.SummonedElementalsWaterE, 2, 1);
			}
			else {
				outputText("The moon-runes underneath you warp and groan, the white-whipped waters thrash harder. A single rune in the thrashing waves shudders...and shatters. This unleashes a wave of power that shatters your control runes. Stuck in the magic circle, you hunker down as the roaring water strikes you from every side. ");
				outputText("For what feels like hours, you sit in your circle, enduring the waves you unleashed until your power runes are spent.\n\n");
				outputText("\"<i>...and wash away those foolish enough to think they can weather the storm.</i>\" Your epic water elemental stands. \"<i>A pity, that more of my power cannot be unleashed in this realm.</i>\"\n\n");
				if (player.hasPerk(PerkLib.ElementalConjurerKnowledgeSu)) player.addStatusValue(StatusEffects.ElementalEnergyConduits,1,+(player.statusEffectv2(StatusEffects.SummonedElementalsWaterE) * 0.5 * rankUpElementalElementalEnergyCost()));
				pc.HPChange(-(Math.round(player.HP * failToRankUpHPCost())), true, false);
			}
			doNext(elementaLvlUpEpic);
			advanceMinutes(45);
		}

		//-------------
		//
		//  SKELETONS
		//
		//-------------

		public function maxDemonBonesStored():Number {
			var maxDemonBonesStoredCounter:Number = 100;
			if (player.hasPerk(PerkLib.BoneyBag)) maxDemonBonesStoredCounter += 100;
			if (player.hasPerk(PerkLib.BoneSoul)) maxDemonBonesStoredCounter += 150;
			if (player.hasPerk(PerkLib.Equilibrium)) {
				maxDemonBonesStoredCounter += 10;
				maxDemonBonesStoredCounter *= 1.1;
			}
			return maxDemonBonesStoredCounter;
		}
		public function maxSkeletonWarriors():Number {
			var maxSkeletonWarriorsCounter:Number = 0;
			if (player.hasPerk(PerkLib.JobHaruspex)) maxSkeletonWarriorsCounter += 3;
			if (player.hasPerk(PerkLib.SkeletonLord)) maxSkeletonWarriorsCounter += 3;
			if (player.hasPerk(PerkLib.BoneCentury)) maxSkeletonWarriorsCounter += 6;
			if (player.hasPerk(PerkLib.BoneCohort)) maxSkeletonWarriorsCounter += 12;
			if (player.hasPerk(PerkLib.BoneLegion)) maxSkeletonWarriorsCounter += 24;
			if (player.hasPerk(PerkLib.SkeletonHighLord)) maxSkeletonWarriorsCounter += 9;
			// (player.hasPerk(PerkLib.SkeletonKing)) maxSkeletonWarriorsCounter += 18;
			// (player.hasPerk(PerkLib.SkeletonOverlord))  += 30;
			if (player.weapon == weapons.NECROWA) maxSkeletonWarriorsCounter += 1;
			if (player.shield == shields.NECROSH) maxSkeletonWarriorsCounter += 1;
			if (player.necklace == necklaces.NECRONE) maxSkeletonWarriorsCounter += 1;
			if (player.hasStatusEffect(StatusEffects.BonusEffectsNecroSet)) maxSkeletonWarriorsCounter += player.statusEffectv1(StatusEffects.BonusEffectsNecroSet);
			return maxSkeletonWarriorsCounter;
		}
		public function maxSkeletonArchers():Number {
			var maxSkeletonArchersCounter:Number = 0;
			if (player.hasPerk(PerkLib.BoneyBow)) maxSkeletonArchersCounter += 3;
			if (player.hasPerk(PerkLib.SkeletonLord)) maxSkeletonArchersCounter += 3;
			if (player.hasPerk(PerkLib.BoneCentury)) maxSkeletonArchersCounter += 6;
			if (player.hasPerk(PerkLib.BoneCohort)) maxSkeletonArchersCounter += 12;
			if (player.hasPerk(PerkLib.BoneLegion)) maxSkeletonArchersCounter += 24;
			if (player.hasPerk(PerkLib.SkeletonHighLord)) maxSkeletonArchersCounter += 9;
			// (player.hasPerk(PerkLib.SkeletonKing)) maxSkeletonArchersCounter += 18;
			// (player.hasPerk(PerkLib.SkeletonOverlord)) maxSkeletonArchersCounter += 30;
			if (player.weapon == weapons.NECROWA) maxSkeletonArchersCounter += 1;
			if (player.shield == shields.NECROSH) maxSkeletonArchersCounter += 1;
			if (player.necklace == necklaces.NECRONE) maxSkeletonArchersCounter += 1;
			if (player.hasStatusEffect(StatusEffects.BonusEffectsNecroSet)) maxSkeletonArchersCounter += player.statusEffectv1(StatusEffects.BonusEffectsNecroSet);
			return maxSkeletonArchersCounter;
		}
		public function maxSkeletonMages():Number {
			var maxSkeletonMagesCounter:Number = 0;
			if (player.hasPerk(PerkLib.BoneyWand)) maxSkeletonMagesCounter += 3;
			if (player.hasPerk(PerkLib.SkeletonLord)) maxSkeletonMagesCounter += 3;
			if (player.hasPerk(PerkLib.BoneCentury)) maxSkeletonMagesCounter += 6;
			if (player.hasPerk(PerkLib.BoneCohort)) maxSkeletonMagesCounter += 12;
			if (player.hasPerk(PerkLib.BoneLegion)) maxSkeletonMagesCounter += 24;
			if (player.hasPerk(PerkLib.SkeletonHighLord)) maxSkeletonMagesCounter += 9;
			// (player.hasPerk(PerkLib.SkeletonKing)) maxSkeletonMagesCounter += 18;
			// (player.hasPerk(PerkLib.SkeletonOverlord)) maxSkeletonMagesCounter += 30;
			if (player.weapon == weapons.NECROWA) maxSkeletonMagesCounter += 1;
			if (player.shield == shields.NECROSH) maxSkeletonMagesCounter += 1;
			if (player.necklace == necklaces.NECRONE) maxSkeletonMagesCounter += 1;
			if (player.hasStatusEffect(StatusEffects.BonusEffectsNecroSet)) maxSkeletonMagesCounter += player.statusEffectv1(StatusEffects.BonusEffectsNecroSet);
			return maxSkeletonMagesCounter;
		}
		public function maxSkeletonGiants():Number {
			var maxSkeletonGiantsCounter:Number = 0;
			if (player.hasPerk(PerkLib.BoneGiants)) maxSkeletonGiantsCounter += 1;
			if (player.hasPerk(PerkLib.SkeletonLord)) maxSkeletonGiantsCounter += 1;
			if (player.hasPerk(PerkLib.SkeletonHighLord)) maxSkeletonGiantsCounter += 2;
			// (player.hasPerk(PerkLib.SkeletonKing)) maxSkeletonGiantsCounter += 3;
			// (player.hasPerk(PerkLib.SkeletonOverlord)) maxSkeletonGiantsCounter += 4;
			if (player.hasStatusEffect(StatusEffects.BonusEffectsNecroSet) && player.statusEffectv1(StatusEffects.BonusEffectsNecroSet) >= 5) maxSkeletonGiantsCounter += 1;
			return maxSkeletonGiantsCounter;
		}
		public function maxBoneBallistaSkeletons():Number {
			var maxBoneBallistaSkeletonsCounter:Number = 0;
			if (player.hasPerk(PerkLib.BoneBallistaSkelies)) maxBoneBallistaSkeletonsCounter += 1;
			if (player.hasPerk(PerkLib.SkeletonLord)) maxBoneBallistaSkeletonsCounter += 1;
			if (player.hasPerk(PerkLib.SkeletonHighLord)) maxBoneBallistaSkeletonsCounter += 2;
			// (player.hasPerk(PerkLib.SkeletonKing)) maxBoneBallistaSkeletonsCounter += 3;
			// (player.hasPerk(PerkLib.SkeletonOverlord)) maxBoneBallistaSkeletonsCounter += 4;
			if (player.hasStatusEffect(StatusEffects.BonusEffectsNecroSet) && player.statusEffectv1(StatusEffects.BonusEffectsNecroSet) >= 5) maxBoneBallistaSkeletonsCounter += 1;
			return maxBoneBallistaSkeletonsCounter;
		}
		public function maxSkeletonGigachadMages():Number {
			var maxSkeletonGigachadMagesCounter:Number = 0;
			if (player.hasPerk(PerkLib.GigachadSkeletalMages)) maxSkeletonGigachadMagesCounter += 1;
			if (player.hasPerk(PerkLib.SkeletonLord)) maxSkeletonGigachadMagesCounter += 1;
			if (player.hasPerk(PerkLib.SkeletonHighLord)) maxSkeletonGigachadMagesCounter += 2;
			// (player.hasPerk(PerkLib.SkeletonKing)) maxSkeletonGigachadMagesCounter += 3;
			// (player.hasPerk(PerkLib.SkeletonOverlord)) maxSkeletonGigachadMagesCounter += 4;
			if (player.hasStatusEffect(StatusEffects.BonusEffectsNecroSet) && player.statusEffectv1(StatusEffects.BonusEffectsNecroSet) >= 5) maxSkeletonGigachadMagesCounter += 1;
			return maxSkeletonGigachadMagesCounter;
		}
		public function bonesUsedToMakeNormalSkeleton():Number {
			var bonesUsedToMakeNormalSkely:Number = 20;
			if (player.hasPerk(PerkLib.BoneEfficiency)) bonesUsedToMakeNormalSkely -= 10;
			return bonesUsedToMakeNormalSkely;
		}
		private function resourcesUsedToMakeNormalSkeleton():Number {
			var resourcesUsedToMakeNormalSkely:Number = 200;
			var resourcesUsedToMakeNormalSkelyMulti:Number = 1;
			resourcesUsedToMakeNormalSkely += player.maxMana() * 0.2;
			if (resourcesUsedToMakeNormalSkely > 2000) resourcesUsedToMakeNormalSkely = 2000;
			//if (resourcesUsedToMakeNormalSkely > 1000 && player.hasPerk(PerkLib.)) resourcesUsedToMakeNormalSkely = 1000;
			if (player.hasPerk(PerkLib.BoneEfficiency)) resourcesUsedToMakeNormalSkelyMulti -= 0.5;
			if (player.hasPerk(PerkLib.SkeletonHighLord)) resourcesUsedToMakeNormalSkelyMulti -= 0.4;
			resourcesUsedToMakeNormalSkely = Math.round(resourcesUsedToMakeNormalSkely * resourcesUsedToMakeNormalSkelyMulti);
			return resourcesUsedToMakeNormalSkely;
		}
		public function bonesUsedToMakeLargeSkeleton():Number {
			var bonesUsedToMakeLargeSkely:Number = 50;
			if (player.hasPerk(PerkLib.BoneEfficiency)) bonesUsedToMakeLargeSkely -= 25;
			return bonesUsedToMakeLargeSkely;
		}
		private function resourcesUsedToMakeLargeSkeleton():Number {
			var resourcesUsedToMakeLargeSkely:Number = 500;
			var resourcesUsedToMakeLargeSkelyMulti:Number = 1;
			resourcesUsedToMakeLargeSkely += player.maxMana() * 0.5;
			if (resourcesUsedToMakeLargeSkely > 5000) resourcesUsedToMakeLargeSkely = 5000;
			//if (resourcesUsedToMakeLargeSkely > 2500 && player.hasPerk(PerkLib.)) resourcesUsedToMakeLargeSkely = 2500;
			if (player.hasPerk(PerkLib.BoneEfficiency)) resourcesUsedToMakeLargeSkelyMulti -= 0.5;
			if (player.hasPerk(PerkLib.SkeletonHighLord)) resourcesUsedToMakeLargeSkelyMulti -= 0.4;
			resourcesUsedToMakeLargeSkely = Math.round(resourcesUsedToMakeLargeSkely * resourcesUsedToMakeLargeSkelyMulti);
			return resourcesUsedToMakeLargeSkely;
		}
		public function maxSkeletonMulti():Number {
			var maxSkeletonMulity:Number = 1;
			if (player.hasStatusEffect(StatusEffects.PhylacteryEnchantment1)) maxSkeletonMulity *= 2;
			return maxSkeletonMulity;
		}

		public function accessMakeSkeletonWinionsMainMenu():void {
			clearOutput();
			outputText("Which type of skeleton would you like to create?\n\n");
			outputText("<b>Stored Demon Bones:</b> " + player.perkv1(PerkLib.JobHaruspex) + " / " + maxDemonBonesStored() + "\n");
			outputText("<b>Skeleton Warriors:</b> " + player.perkv2(PerkLib.JobHaruspex) + " / " + (maxSkeletonWarriors() * maxSkeletonMulti()) + "\n");
			if (player.hasPerk(PerkLib.BoneyBow)) outputText("<b>Skeleton Archers:</b> " + player.perkv1(PerkLib.BoneyBow) + " / " + (maxSkeletonArchers() * maxSkeletonMulti()) + "\n");
			if (player.hasPerk(PerkLib.BoneyWand)) outputText("<b>Skeleton Mages:</b> " + player.perkv1(PerkLib.BoneyWand) + " / " + (maxSkeletonMages() * maxSkeletonMulti()) + "\n");
			if (player.hasPerk(PerkLib.BoneGiants)) outputText("<b>Skeleton Giants:</b> " + player.perkv1(PerkLib.BoneGiants) + " / " + (maxSkeletonGiants() * maxSkeletonMulti()) + " (Ignoring enemy DR)\n");
			if (player.hasPerk(PerkLib.BoneBallistaSkelies)) outputText("<b>Bone Ballista Skeletons:</b> " + player.perkv1(PerkLib.BoneBallistaSkelies) + " / " + (maxBoneBallistaSkeletons() * maxSkeletonMulti()) + " (Extra damage to group or large sized enemies)\n");
			if (player.hasPerk(PerkLib.GigachadSkeletalMages)) outputText("<b>Skeleton Gigachad Mages:</b> " + player.perkv1(PerkLib.GigachadSkeletalMages) + " / " + (maxSkeletonGigachadMages() * maxSkeletonMulti()) + " (Can freely change elemental damage they deal)\n");
			menu();
			addButton(0, "C.Skeleton(W)", createSkeletonWarrior).hint("Create Skeleton Warrior.");
			if (player.hasPerk(PerkLib.BoneyBow)) addButton(1, "C.Skeleton(A)", createSkeletonArcher).hint("Create Skeleton Archer.");
			else addButtonDisabled(1, "???", "Req. Boney Bow perk to unlock this option.");
			if (player.hasPerk(PerkLib.BoneyWand)) addButton(2, "C.Skeleton(M)", createSkeletonMage).hint("Create Skeleton Mage.");
			else addButtonDisabled(2, "???", "Req. Boney Wand perk to unlock this option.");
			if (player.hasPerk(PerkLib.BoneGiants)) addButton(3, "C.Skeleton(G)", createSkeletonGiant).hint("Create Skeleton Giant.");
			else addButtonDisabled(3, "???", "Req. Bone Giants perk to unlock this option.");
			if (player.hasPerk(PerkLib.BoneBallistaSkelies)) addButton(4, "C.Skeleton(BB)", createBoneBallistaSkeleton).hint("Create Bone Ballista Skeleton.");
			else addButtonDisabled(4, "???", "Req. Bone Ballista perk to unlock this option.");
			if (player.hasPerk(PerkLib.GigachadSkeletalMages)) {
				addButton(5, "C.Skeleton(GM)", createGigachadSkeletalMage).hint("Create Gigachad Skeletal Mage.");
				addButton(13, "GigachadEle", chooseGigachadMagesElement).hint("Choose Element Gigachad Skeletal Mages would use.");
			}
			else {
				addButtonDisabled(5, "???", "Req. Gigachad Skeletal Mages perk to unlock this option.");
				addButtonDisabled(13, "???", "Req. Gigachad Skeletal Mages perk to unlock this option.");
			}
			addButton(14, "Back", camp.campWinionsArmySim);
		}

		public function createSkeletonWarrior():void {
			clearOutput();
			if (player.perkv2(PerkLib.JobHaruspex) >= (maxSkeletonWarriors() * maxSkeletonMulti())) {
				outputText("You already have as many Skeleton Warriors as you can realistically control.");
				doNext(accessMakeSkeletonWinionsMainMenu);
				return;
			}
			if (player.perkv1(PerkLib.JobHaruspex) < bonesUsedToMakeNormalSkeleton()) {
				outputText("You lack the required amount of demon bones ("+bonesUsedToMakeNormalSkeleton()+") to create a Skeleton Warrior.");
				doNext(accessMakeSkeletonWinionsMainMenu);
				return;
			}
			if ((player.soulforce < resourcesUsedToMakeNormalSkeleton()) && (player.mana < resourcesUsedToMakeNormalSkeleton())) {
				outputText("You lack the required amount of soulforce or mana ("+resourcesUsedToMakeNormalSkeleton()+") to create a Skeleton Warrior.");
				doNext(accessMakeSkeletonWinionsMainMenu);
				return;
			}
			player.addPerkValue(PerkLib.JobHaruspex, 1, -bonesUsedToMakeNormalSkeleton());
			if (player.hasPerk(PerkLib.Soulless) || (player.soulforce < resourcesUsedToMakeNormalSkeleton() && player.mana >= resourcesUsedToMakeNormalSkeleton())) player.mana -= resourcesUsedToMakeNormalSkeleton();
			else player.soulforce -= resourcesUsedToMakeNormalSkeleton();
			statScreenRefresh();
			outputText("You draw a seal on the ground around the pile of bones that will soon become your servant. Once complete, you step back and begin channeling your " + (player.hasPerk(PerkLib.Soulless)?"mana":"soulforce") + " into the pile, aligning the joints into a large, 10-foot-tall shape. ");
			outputText("As you finish linking your creation, you begin to feel its every movement at your fingertips. Satisfied, you admire your brand-new Skeleton Warrior, ready to fight and obey your every command.");
			player.addPerkValue(PerkLib.JobHaruspex, 2, 1);
			doNext(accessMakeSkeletonWinionsMainMenu);
			advanceMinutes(10);
		}
		public function createSkeletonArcher():void {
			clearOutput();
			if (player.perkv1(PerkLib.BoneyBow) >= (maxSkeletonArchers() * maxSkeletonMulti())) {
				outputText("You already have as many Skeleton Archers as you can realistically control.");
				doNext(accessMakeSkeletonWinionsMainMenu);
				return;
			}
			if (player.perkv1(PerkLib.JobHaruspex) < bonesUsedToMakeNormalSkeleton()) {
				outputText("You lack the required amount of demon bones ("+bonesUsedToMakeNormalSkeleton()+") to create a Skeleton Archer.");
				doNext(accessMakeSkeletonWinionsMainMenu);
				return;
			}
			if ((player.soulforce < resourcesUsedToMakeNormalSkeleton()) && (player.mana < resourcesUsedToMakeNormalSkeleton())) {
				outputText("You lack the required amount of soulforce or mana ("+resourcesUsedToMakeNormalSkeleton()+") to create a Skeleton Archer.");
				doNext(accessMakeSkeletonWinionsMainMenu);
				return;
			}
			player.addPerkValue(PerkLib.JobHaruspex, 1, -bonesUsedToMakeNormalSkeleton());
			if (player.hasPerk(PerkLib.Soulless) || (player.soulforce < resourcesUsedToMakeNormalSkeleton() && player.mana >= resourcesUsedToMakeNormalSkeleton())) player.mana -= resourcesUsedToMakeNormalSkeleton();
			else player.soulforce -= resourcesUsedToMakeNormalSkeleton();
			statScreenRefresh();
			outputText("You draw a seal on the ground around the pile of bones that will soon become your servant. Once complete, you step back and begin channeling your "+(player.hasPerk(PerkLib.Soulless)?"mana":"soulforce")+" into the pile, aligning the joints into a large, 10-foot-tall shape. ");
			outputText("As you finish linking your creation, you can feel its every movement at your fingertips. Satisfied, you admire your brand-new Skeleton Archer, ready to fight and obey your every command.");
			player.addPerkValue(PerkLib.BoneyBow, 1, 1);
			doNext(accessMakeSkeletonWinionsMainMenu);
			advanceMinutes(10);
		}
		public function createSkeletonMage():void {
			clearOutput();
			if (player.perkv1(PerkLib.BoneyWand) >= (maxSkeletonMages() * maxSkeletonMulti())) {
				outputText("You already have as many Skeleton Mages as you can realistically control.");
				doNext(accessMakeSkeletonWinionsMainMenu);
				return;
			}
			if (player.perkv1(PerkLib.JobHaruspex) < bonesUsedToMakeNormalSkeleton()) {
				outputText("You lack the required amount of demon bones ("+bonesUsedToMakeNormalSkeleton()+") to create a Skeleton Mage.");
				doNext(accessMakeSkeletonWinionsMainMenu);
				return;
			}
			if ((player.soulforce < resourcesUsedToMakeNormalSkeleton()) && (player.mana < resourcesUsedToMakeNormalSkeleton())) {
				outputText("You lack the required amount of soulforce or mana ("+resourcesUsedToMakeNormalSkeleton()+") to create a Skeleton Mage.");
				doNext(accessMakeSkeletonWinionsMainMenu);
				return;
			}
			player.addPerkValue(PerkLib.JobHaruspex, 1, -bonesUsedToMakeNormalSkeleton());
			if (player.hasPerk(PerkLib.Soulless) || (player.soulforce < resourcesUsedToMakeNormalSkeleton() && player.mana >= resourcesUsedToMakeNormalSkeleton())) player.mana -= resourcesUsedToMakeNormalSkeleton();
			else player.soulforce -= resourcesUsedToMakeNormalSkeleton();
			statScreenRefresh();
			outputText("You draw a seal on the ground around the pile of bones that will soon become your servant. Once complete, you step back and begin channeling your "+(player.hasPerk(PerkLib.Soulless)?"mana":"soulforce")+" into the pile, aligning the joints into a large, 10-foot-tall shape. ");
			outputText("As you finish linking your creation, you begin to feel its every movement at your fingertips. Satisfied, you admire your brand-new Skeleton Mage, ready to fight and obey your every command.");
			player.addPerkValue(PerkLib.BoneyWand, 1, 1);
			doNext(accessMakeSkeletonWinionsMainMenu);
			advanceMinutes(10);
		}
		public function createSkeletonGiant():void {
			clearOutput();
			if (player.perkv1(PerkLib.BoneGiants) >= (maxSkeletonGiants() * maxSkeletonMulti())) {
				outputText("You already have as many Skeleton Giants as you can realistically control.");
				doNext(accessMakeSkeletonWinionsMainMenu);
				return;
			}
			if (player.perkv1(PerkLib.JobHaruspex) < bonesUsedToMakeLargeSkeleton()) {
				outputText("You lack the required amount of demon bones ("+bonesUsedToMakeLargeSkeleton()+") to create a Skeleton Giant.");
				doNext(accessMakeSkeletonWinionsMainMenu);
				return;
			}
			if ((player.soulforce < resourcesUsedToMakeLargeSkeleton()) && (player.mana < resourcesUsedToMakeLargeSkeleton())) {
				outputText("You lack the required amount of soulforce or mana ("+resourcesUsedToMakeLargeSkeleton()+") to create a Skeleton Giant.");
				doNext(accessMakeSkeletonWinionsMainMenu);
				return;
			}
			player.addPerkValue(PerkLib.JobHaruspex, 1, -bonesUsedToMakeLargeSkeleton());
			if (player.hasPerk(PerkLib.Soulless) || (player.soulforce < resourcesUsedToMakeLargeSkeleton() && player.mana >= resourcesUsedToMakeLargeSkeleton())) player.mana -= resourcesUsedToMakeLargeSkeleton();
			else player.soulforce -= resourcesUsedToMakeLargeSkeleton();
			statScreenRefresh();
			outputText("You draw a seal on the ground around the pile of bones that will soon become your servant. Once complete, you step back and begin channeling your "+(player.hasPerk(PerkLib.Soulless)?"mana":"soulforce")+" into the pile, aligning the joints into a massive, 30-foot-tall shape. ");
			outputText("As you finish linking your creation, you begin to feel its every movement at your fingertips. Satisfied, you admire your brand-new Skeleton Giant, ready to fight and obey your every command.");
			player.addPerkValue(PerkLib.BoneGiants, 1, 1);
			doNext(accessMakeSkeletonWinionsMainMenu);
			advanceMinutes(20);
		}
		public function createBoneBallistaSkeleton():void {
			clearOutput();
			if (player.perkv1(PerkLib.BoneBallistaSkelies) >= (maxBoneBallistaSkeletons() * maxSkeletonMulti())) {
				outputText("You already have as many Bone Ballista Skeletons as you can realistically control.");
				doNext(accessMakeSkeletonWinionsMainMenu);
				return;
			}
			if (player.perkv1(PerkLib.JobHaruspex) < bonesUsedToMakeLargeSkeleton()) {
				outputText("You lack the required amount of demon bones ("+bonesUsedToMakeLargeSkeleton()+") to create a Bone Ballista Skeleton.");
				doNext(accessMakeSkeletonWinionsMainMenu);
				return;
			}
			if ((player.soulforce < resourcesUsedToMakeLargeSkeleton()) && (player.mana < resourcesUsedToMakeLargeSkeleton())) {
				outputText("You lack the required amount of soulforce or mana ("+resourcesUsedToMakeLargeSkeleton()+") to create a Bone Ballista Skeleton.");
				doNext(accessMakeSkeletonWinionsMainMenu);
				return;
			}
			player.addPerkValue(PerkLib.JobHaruspex, 1, -bonesUsedToMakeLargeSkeleton());
			if (player.hasPerk(PerkLib.Soulless) || (player.soulforce < resourcesUsedToMakeLargeSkeleton() && player.mana >= resourcesUsedToMakeLargeSkeleton())) player.mana -= resourcesUsedToMakeLargeSkeleton();
			else player.soulforce -= resourcesUsedToMakeLargeSkeleton();
			statScreenRefresh();
			outputText("You draw a seal on the ground around the pile of bones that will soon become your servant. Once complete, you step back and begin channeling your "+(player.hasPerk(PerkLib.Soulless)?"mana":"soulforce")+" into the pile, aligning the joints into a massive, 30-foot-tall shape. ");
			outputText("As you finish linking your creation, you begin to feel its every movement at your fingertips. Satisfied, you admire your brand-new Bone Ballista Skeleton, ready to fight and obey your every command.");
			player.addPerkValue(PerkLib.BoneBallistaSkelies, 1, 1);
			doNext(accessMakeSkeletonWinionsMainMenu);
			advanceMinutes(20);
		}
		public function createGigachadSkeletalMage():void {
			clearOutput();
			if (player.perkv1(PerkLib.GigachadSkeletalMages) >= (maxSkeletonGigachadMages() * maxSkeletonMulti())) {
				outputText("You already have as many Gigachad Skeletal Mages as you can realistically control.");
				doNext(accessMakeSkeletonWinionsMainMenu);
				return;
			}
			if (player.perkv1(PerkLib.JobHaruspex) < bonesUsedToMakeLargeSkeleton()) {
				outputText("You lack the required amount of demon bones ("+bonesUsedToMakeLargeSkeleton()+") to create a Gigachad Skeletal Mage.");
				doNext(accessMakeSkeletonWinionsMainMenu);
				return;
			}
			if ((player.soulforce < resourcesUsedToMakeLargeSkeleton()) && (player.mana < resourcesUsedToMakeLargeSkeleton())) {
				outputText("You lack the required amount of soulforce or mana ("+resourcesUsedToMakeLargeSkeleton()+") to create a Gigachad Skeletal Mage.");
				doNext(accessMakeSkeletonWinionsMainMenu);
				return;
			}
			player.addPerkValue(PerkLib.JobHaruspex, 1, -bonesUsedToMakeLargeSkeleton());
			if (player.hasPerk(PerkLib.Soulless) || (player.soulforce < resourcesUsedToMakeLargeSkeleton() && player.mana >= resourcesUsedToMakeLargeSkeleton())) player.mana -= resourcesUsedToMakeLargeSkeleton();
			else player.soulforce -= resourcesUsedToMakeLargeSkeleton();
			statScreenRefresh();
			outputText("You draw a seal on the ground around the pile of bones that will soon become your servant. Once complete, you step back and begin channeling your "+(player.hasPerk(PerkLib.Soulless)?"mana":"soulforce")+" into the pile, aligning the joints into a massive, 30-foot-tall shape. ");
			outputText("As you finish linking your creation, you begin to feel its every movement at your fingertips. Satisfied, you admire your brand-new Gigachad Skeletal Mage, ready to fight and obey your every command.");
			player.addPerkValue(PerkLib.GigachadSkeletalMages, 1, 1);
			doNext(accessMakeSkeletonWinionsMainMenu);
			advanceMinutes(20);
		}
		public function chooseGigachadMagesElement():void {
			clearOutput();
			outputText("Which element your Gigachad Skeletal Mage would use?\n\n");
			outputText("Currently used element: ");
			if (player.perkv2(PerkLib.GigachadSkeletalMages) == 0) outputText(" Magic (no element)");
			if (player.perkv2(PerkLib.GigachadSkeletalMages) == 1) outputText(" Fire");
			if (player.perkv2(PerkLib.GigachadSkeletalMages) == 2) outputText(" Ice");
			if (player.perkv2(PerkLib.GigachadSkeletalMages) == 3) outputText(" Lightning");
			if (player.perkv2(PerkLib.GigachadSkeletalMages) == 4) outputText(" Darkness");
			if (player.perkv2(PerkLib.GigachadSkeletalMages) == 5) outputText(" Poison");
			if (player.perkv2(PerkLib.GigachadSkeletalMages) == 6) outputText(" Wind");
			if (player.perkv2(PerkLib.GigachadSkeletalMages) == 7) outputText(" Water");
			if (player.perkv2(PerkLib.GigachadSkeletalMages) == 8) outputText(" Earth");
			if (player.perkv2(PerkLib.GigachadSkeletalMages) == 9) outputText(" Acid");
			menu();
			addButtonIfTrue(0, "None", curry(selectGigachadElement, 0), "You currently selected this option", player.perkv2(PerkLib.GigachadSkeletalMages) != 0, "Reset to just pure magic damage.");
			addButtonIfTrue(1, "Fire", curry(selectGigachadElement, 1), "You currently selected this option", player.perkv2(PerkLib.GigachadSkeletalMages) != 1, "Select Fire element.");
			addButtonIfTrue(2, "Ice", curry(selectGigachadElement, 2), "You currently selected this option", player.perkv2(PerkLib.GigachadSkeletalMages) != 2, "Select Ice element.");
			addButtonIfTrue(3, "Lightning", curry(selectGigachadElement, 3), "You currently selected this option", player.perkv2(PerkLib.GigachadSkeletalMages) != 3, "Select Lightning element.");
			addButtonIfTrue(4, "Darkness", curry(selectGigachadElement, 4), "You currently selected this option", player.perkv2(PerkLib.GigachadSkeletalMages) != 4, "Select Darkness element.");
			addButtonIfTrue(5, "Poison", curry(selectGigachadElement, 5), "You currently selected this option", player.perkv2(PerkLib.GigachadSkeletalMages) != 5, "Select Poison element.");
			addButtonIfTrue(6, "Wind", curry(selectGigachadElement, 6), "You currently selected this option", player.perkv2(PerkLib.GigachadSkeletalMages) != 6, "Select Wind element.");
			addButtonIfTrue(7, "Water", curry(selectGigachadElement, 7), "You currently selected this option", player.perkv2(PerkLib.GigachadSkeletalMages) != 7, "Select Water element.");
			addButtonIfTrue(8, "Earth", curry(selectGigachadElement, 8), "You currently selected this option", player.perkv2(PerkLib.GigachadSkeletalMages) != 8, "Select Earth element.");
			addButtonIfTrue(9, "Acid", curry(selectGigachadElement, 9), "You currently selected this option", player.perkv2(PerkLib.GigachadSkeletalMages) != 9, "Select Acid element.");
			addButton(14, "Back", camp.campWinionsArmySim);
		}
		private function selectGigachadElement(element:Number):void {
			player.setPerkValue(PerkLib.GigachadSkeletalMages, 2, element);
			doNext(chooseGigachadMagesElement);
		}
		public function fixinSkeletonGiants():void {
			player.addPerkValue(PerkLib.JobHaruspex, 1, -bonesUsedToMakeLargeSkeleton());
			player.addPerkValue(PerkLib.BoneGiants, 1, +bonesUsedToMakeLargeSkeleton());
		}
	}
}