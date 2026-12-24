/**
 * ...
 * @author Ormael
 */
package classes.Scenes.NPCs
{
import classes.*;
import classes.GlobalFlags.kFLAGS;
import classes.Items.Shield;
import classes.Items.Weapon;
import classes.Scenes.SceneLib;
import classes.internals.SaveableState;

public class AetherTwinsFollowers extends NPCAwareContent implements SaveableState
	{
		public static var AetherTwinsShape:String;
		public static var AetherTwinsCount:Number;
		public static var AetherTwinsTalkMenu:Number;
		public static var AetherTwinsFoodMenuTin:Number;
		public static var AetherTwinsFoodMenuTinCap:Number;
		public static var AetherTwinsFoodMenuCopper:Number;
		public static var AetherTwinsFoodMenuCopperCap:Number;
		public static var AetherTwinsFoodMenuIron:Number;
		public static var AetherTwinsFoodMenuIronCap:Number;
		public static var AetherTwinsFoodMenuSilver:Number;
		public static var AetherTwinsFoodMenuSilverCap:Number;
		public static var AetherTwinsFoodMenuGold:Number;
		public static var AetherTwinsFoodMenuGoldCap:Number;
		public static var AetherTwinsFoodMenuWorldTreeBranch:Number;
		public static var AetherTwinsFoodMenuWorldTreeBranchCap:Number;
		public static var AetherTwinsFoodMenuDiamond:Number;
		public static var AetherTwinsFoodMenuDiamondCap:Number;
		public static var AetherTwinsFoodMenuAmethyst:Number;
		public static var AetherTwinsFoodMenuAmethystCap:Number;
		public static var AetherTwinsFoodMenuMoonstone:Number;
		public static var AetherTwinsFoodMenuMoonstoneCap:Number;
		//Mithral
		//Mithral
		public static var AetherTwinsFoodMenuOrichalcum:Number;
		public static var AetherTwinsFoodMenuOrichalcumCap:Number;
		public static var AetherTwinsFoodMenuAdamantine:Number;
		public static var AetherTwinsFoodMenuAdamantineCap:Number;
		public static var AetherTwinsFoodMenuSkymetal:Number;
		public static var AetherTwinsFoodMenuSkymetalCap:Number;
		public static var AetherTwinsFoodMenuBronze:Number;
		public static var AetherTwinsFoodMenuBronzeCap:Number;
		public static var AetherTwinsFoodMenuEbonIngot:Number;
		public static var AetherTwinsFoodMenuEbonIngotCap:Number;
		public static var AetherTwinsFoodMenuDarksteelIngot:Number;
		public static var AetherTwinsFoodMenuDarksteelIngotCap:Number;
		public static var AetherTwinsFoodMenuSoulResidue:Number;
		public static var AetherTwinsFoodMenuSoulResidueCap:Number;
		public static var AetherTwinsFoodMenuAmethystGem:Number;
		public static var AetherTwinsFoodMenuAmethystGemCap:Number;
		public static var AetherTwinsFoodMenuTopazGem:Number;
		public static var AetherTwinsFoodMenuTopazGemCap:Number;
		public static var AetherTwinsFoodMenuRubyGem:Number;
		public static var AetherTwinsFoodMenuRubyGemCap:Number;
		public static var AetherTwinsFoodMenuEmeraldGem:Number;
		public static var AetherTwinsFoodMenuEmeraldGemCap:Number;
		public static var AetherTwinsFoodMenuSapphireGem:Number;
		public static var AetherTwinsFoodMenuSapphireGemCap:Number;
		public static var AetherTwinsFoodMenu:Boolean;
		public static var AetherTwinsFoodMenuBuckler:Boolean;
		public static var AetherTwinsFoodMenuSpikeLShield:Boolean;
		public static var AetherTwinsFoodMenuManaBracer:Boolean;
		public static var AetherTwinsFoodMenuDragonShellShield:Boolean;
		public static var AetherTwinsFoodMenuSpikeHShield:Boolean;
		public static var AetherTwinsFoodMenuSGauntlet:Boolean;
		public static var AetherTwinsFoodMenuClaws:Boolean;
		public static var AetherTwinsFoodMenuHGaunt:Boolean;
		public static var AetherTwinsFoodMenuBFGauntlets:Boolean;
		public static var AetherTwinsFoodMenuLustyClaws:Boolean;
		public static var AetherTwinsFoodMenuDualDaggers:Boolean;
		public static var AetherTwinsFoodMenuThrowingDagger:Boolean;
		public static var AetherTwinsFoodMenuTriDagger:Boolean;
		public static var AetherTwinsFoodMenuLustyDagger:Boolean;
		public static var AetherTwinsFoodMenuWitchDagger:Boolean;
		public static var AetherTwinsFoodMenuAngstDagger:Boolean;
		public static var AetherTwinsFoodMenuMace:Boolean;
		public static var AetherTwinsFoodMenuSpear:Boolean;
		public static var AetherTwinsFoodMenuWhip:Boolean;
		public static var AetherTwinsFoodMenuWardensBlade:Boolean;
		public static var AetherTwinsFoodMenuLustyRapier:Boolean;
		public static var AetherTwinsFoodMenuSoulTrainingAxe:Boolean;
		public static var AetherTwinsFoodMenuWarhammer:Boolean;
		public static var AetherTwinsFoodMenuDarksteelSpear:Boolean;
		public static var AetherTwinsFoodMenuBigFuckingWhip:Boolean;
		public static var AetherTwinsFoodMenuWardensGreatsword:Boolean;
		public static var AetherTwinsFoodMenuKatana:Boolean;
		public static var AetherTwinsFoodMenuFranciscaThrowingAxe:Boolean;
		public static var AetherTwinsFoodMenuDarksteelScythe:Boolean;
		public static var AetherTwinsFoodMenuWardensStaff:Boolean;
		public static var AetherTwinsFoodMenu1:Boolean;
		public static var AetherTwinsFoodMenu2:Boolean;
		public static var AetherTwinsFoodMenu3:Boolean;
		public static var AetherTwinsFoodMenu4:Boolean;
		public static var AetherTwinsFoodMenu5:Boolean;
		
		private var one:Number = 0;
		private var two:Number = 0;
		
		public function stateObjectName():String {
			return "AetherTwinsScenes";
		}
		
		public function resetState():void {
			AetherTwinsShape = "";
			AetherTwinsCount = 0;
			AetherTwinsTalkMenu = 0;
			AetherTwinsFoodMenuTin = 0;
			AetherTwinsFoodMenuTinCap = 0;
			AetherTwinsFoodMenuCopper = 0;
			AetherTwinsFoodMenuCopperCap = 0;
			AetherTwinsFoodMenuIron = 0;
			AetherTwinsFoodMenuIronCap = 0;
			AetherTwinsFoodMenuSilver = 0;
			AetherTwinsFoodMenuSilverCap = 0;
			AetherTwinsFoodMenuGold = 0;
			AetherTwinsFoodMenuGoldCap = 0;
			AetherTwinsFoodMenuWorldTreeBranch = 0;
			AetherTwinsFoodMenuWorldTreeBranchCap = 0;
			AetherTwinsFoodMenuDiamond = 0;
			AetherTwinsFoodMenuDiamondCap = 0;
			AetherTwinsFoodMenuAmethyst = 0;
			AetherTwinsFoodMenuAmethystCap = 0;
			AetherTwinsFoodMenuMoonstone = 0;
			AetherTwinsFoodMenuMoonstoneCap = 0;
			AetherTwinsFoodMenuOrichalcum = 0;
			AetherTwinsFoodMenuOrichalcumCap = 0;
			AetherTwinsFoodMenuAdamantine = 0;
			AetherTwinsFoodMenuAdamantineCap = 0;
			AetherTwinsFoodMenuSkymetal = 0;
			AetherTwinsFoodMenuSkymetalCap = 0;
			AetherTwinsFoodMenuBronze = 0;
			AetherTwinsFoodMenuBronzeCap = 0;
			AetherTwinsFoodMenuEbonIngot = 0;
			AetherTwinsFoodMenuEbonIngotCap = 0;
			AetherTwinsFoodMenuDarksteelIngot = 0;
			AetherTwinsFoodMenuDarksteelIngotCap = 0;
			AetherTwinsFoodMenuSoulResidue = 0;
			AetherTwinsFoodMenuSoulResidueCap = 0;
			AetherTwinsFoodMenuAmethystGem = 0;
			AetherTwinsFoodMenuAmethystGemCap = 0;
			AetherTwinsFoodMenuTopazGem = 0;
			AetherTwinsFoodMenuTopazGemCap = 0;
			AetherTwinsFoodMenuRubyGem = 0;
			AetherTwinsFoodMenuRubyGemCap = 0;
			AetherTwinsFoodMenuEmeraldGem = 0;
			AetherTwinsFoodMenuEmeraldGemCap = 0;
			AetherTwinsFoodMenuSapphireGem = 0;
			AetherTwinsFoodMenuSapphireGemCap = 0;
			AetherTwinsFoodMenu = false;
			AetherTwinsFoodMenuBuckler = false;
			AetherTwinsFoodMenuSpikeLShield = false;
			AetherTwinsFoodMenuManaBracer = false;
			AetherTwinsFoodMenuDragonShellShield = false;
			AetherTwinsFoodMenuSpikeHShield = false;
			AetherTwinsFoodMenuSGauntlet = false;
			AetherTwinsFoodMenuClaws = false;
			AetherTwinsFoodMenuHGaunt = false;
			AetherTwinsFoodMenuBFGauntlets = false;
			AetherTwinsFoodMenuLustyClaws = false;
			AetherTwinsFoodMenuDualDaggers = false;
			AetherTwinsFoodMenuThrowingDagger = false;
			AetherTwinsFoodMenuTriDagger = false;
			AetherTwinsFoodMenuLustyDagger = false;
			AetherTwinsFoodMenuWitchDagger = false;
			AetherTwinsFoodMenuAngstDagger = false;
			AetherTwinsFoodMenuMace = false;
			AetherTwinsFoodMenuSpear = false;
			AetherTwinsFoodMenuWhip = false;
			AetherTwinsFoodMenuWardensBlade = false;
			AetherTwinsFoodMenuLustyRapier = false;
			AetherTwinsFoodMenuSoulTrainingAxe = false;
			AetherTwinsFoodMenuWarhammer = false;
			AetherTwinsFoodMenuDarksteelSpear = false;
			AetherTwinsFoodMenuBigFuckingWhip = false;
			AetherTwinsFoodMenuWardensGreatsword = false;
			AetherTwinsFoodMenuKatana = false;
			AetherTwinsFoodMenuFranciscaThrowingAxe = false;
			AetherTwinsFoodMenuDarksteelScythe = false;
			AetherTwinsFoodMenuWardensStaff = false;
			AetherTwinsFoodMenu1 = false;
			AetherTwinsFoodMenu2 = false;
			AetherTwinsFoodMenu3 = false;
			AetherTwinsFoodMenu4 = false;
			AetherTwinsFoodMenu5 = false;
		}
		
		public function saveToObject():Object {
			return {
				"AetherTwinsShape": AetherTwinsShape,
				"AetherTwinsCount": AetherTwinsCount,
				"AetherTwinsTalkMenu": AetherTwinsTalkMenu,
				"AetherTwinsFoodMenuTin": AetherTwinsFoodMenuTin,
				"AetherTwinsFoodMenuTinCap": AetherTwinsFoodMenuTinCap,
				"AetherTwinsFoodMenuCopper": AetherTwinsFoodMenuCopper,
				"AetherTwinsFoodMenuCopperCap": AetherTwinsFoodMenuCopperCap,
				"AetherTwinsFoodMenuIron": AetherTwinsFoodMenuIron,
				"AetherTwinsFoodMenuIronCap": AetherTwinsFoodMenuIronCap,
				"AetherTwinsFoodMenuSilver": AetherTwinsFoodMenuSilver,
				"AetherTwinsFoodMenuSilverCap": AetherTwinsFoodMenuSilverCap,
				"AetherTwinsFoodMenuGold": AetherTwinsFoodMenuGold,
				"AetherTwinsFoodMenuGoldCap": AetherTwinsFoodMenuGoldCap,
				"AetherTwinsFoodMenuWorldTreeBranch": AetherTwinsFoodMenuWorldTreeBranch,
				"AetherTwinsFoodMenuWorldTreeBranchCap": AetherTwinsFoodMenuWorldTreeBranchCap,
				"AetherTwinsFoodMenuDiamond": AetherTwinsFoodMenuDiamond,
				"AetherTwinsFoodMenuDiamondCap": AetherTwinsFoodMenuDiamondCap,
				"AetherTwinsFoodMenuAmethyst": AetherTwinsFoodMenuAmethyst,
				"AetherTwinsFoodMenuAmethystCap": AetherTwinsFoodMenuAmethystCap,
				"AetherTwinsFoodMenuMoonstone": AetherTwinsFoodMenuMoonstone,
				"AetherTwinsFoodMenuMoonstoneCap": AetherTwinsFoodMenuMoonstoneCap,
				"AetherTwinsFoodMenuOrichalcum": AetherTwinsFoodMenuOrichalcum,
				"AetherTwinsFoodMenuOrichalcumCap": AetherTwinsFoodMenuOrichalcumCap,
				"AetherTwinsFoodMenuAdamantine": AetherTwinsFoodMenuAdamantine,
				"AetherTwinsFoodMenuAdamantineCap": AetherTwinsFoodMenuAdamantineCap,
				"AetherTwinsFoodMenuSkymetal": AetherTwinsFoodMenuSkymetal,
				"AetherTwinsFoodMenuSkymetalCap": AetherTwinsFoodMenuSkymetalCap,
				"AetherTwinsFoodMenuBronze": AetherTwinsFoodMenuBronze,
				"AetherTwinsFoodMenuBronzeCap": AetherTwinsFoodMenuBronzeCap,
				"AetherTwinsFoodMenuEbonIngot": AetherTwinsFoodMenuEbonIngot,
				"AetherTwinsFoodMenuEbonIngotCap": AetherTwinsFoodMenuEbonIngotCap,
				"AetherTwinsFoodMenuDarksteelIngot": AetherTwinsFoodMenuDarksteelIngot,
				"AetherTwinsFoodMenuDarksteelIngotCap": AetherTwinsFoodMenuDarksteelIngotCap,
				"AetherTwinsFoodMenuSoulResidue": AetherTwinsFoodMenuSoulResidue,
				"AetherTwinsFoodMenuSoulResidueCap": AetherTwinsFoodMenuSoulResidueCap,
				"AetherTwinsFoodMenuAmethystGem": AetherTwinsFoodMenuAmethystGem,
				"AetherTwinsFoodMenuAmethystGemCap": AetherTwinsFoodMenuAmethystGemCap,
				"AetherTwinsFoodMenuTopazGem": AetherTwinsFoodMenuTopazGem,
				"AetherTwinsFoodMenuTopazGemCap": AetherTwinsFoodMenuTopazGemCap,
				"AetherTwinsFoodMenuRubyGem": AetherTwinsFoodMenuRubyGem,
				"AetherTwinsFoodMenuRubyGemCap": AetherTwinsFoodMenuRubyGemCap,
				"AetherTwinsFoodMenuEmeraldGem": AetherTwinsFoodMenuEmeraldGem,
				"AetherTwinsFoodMenuEmeraldGemCap": AetherTwinsFoodMenuEmeraldGemCap,
				"AetherTwinsFoodMenuSapphireGem": AetherTwinsFoodMenuSapphireGem,
				"AetherTwinsFoodMenuSapphireGemCap": AetherTwinsFoodMenuSapphireGemCap,
				"AetherTwinsFoodMenu": AetherTwinsFoodMenu,
				"AetherTwinsFoodMenuBuckler": AetherTwinsFoodMenuBuckler,
				"AetherTwinsFoodMenuSpikeLShield": AetherTwinsFoodMenuSpikeLShield,
				"AetherTwinsFoodMenuManaBracer": AetherTwinsFoodMenuManaBracer,
				"AetherTwinsFoodMenuDragonShellShield": AetherTwinsFoodMenuDragonShellShield,
				"AetherTwinsFoodMenuSpikeHShield": AetherTwinsFoodMenuSpikeHShield,
				"AetherTwinsFoodMenuSGauntlet": AetherTwinsFoodMenuSGauntlet,
				"AetherTwinsFoodMenuClaws": AetherTwinsFoodMenuClaws,
				"AetherTwinsFoodMenuHGaunt": AetherTwinsFoodMenuHGaunt,
				"AetherTwinsFoodMenuBFGauntlets": AetherTwinsFoodMenuBFGauntlets,
				"AetherTwinsFoodMenuLustyClaws": AetherTwinsFoodMenuLustyClaws,
				"AetherTwinsFoodMenuDualDaggers": AetherTwinsFoodMenuDualDaggers,
				"AetherTwinsFoodMenuThrowingDagger": AetherTwinsFoodMenuThrowingDagger,
				"AetherTwinsFoodMenuTriDagger": AetherTwinsFoodMenuTriDagger,
				"AetherTwinsFoodMenuLustyDagger": AetherTwinsFoodMenuLustyDagger,
				"AetherTwinsFoodMenuWitchDagger": AetherTwinsFoodMenuWitchDagger,
				"AetherTwinsFoodMenuAngstDagger": AetherTwinsFoodMenuAngstDagger,
				"AetherTwinsFoodMenuMace": AetherTwinsFoodMenuMace,
				"AetherTwinsFoodMenuSpear": AetherTwinsFoodMenuSpear,
				"AetherTwinsFoodMenuWhip": AetherTwinsFoodMenuWhip,
				"AetherTwinsFoodMenuWardensBlade": AetherTwinsFoodMenuWardensBlade,
				"AetherTwinsFoodMenuLustyRapier": AetherTwinsFoodMenuLustyRapier,
				"AetherTwinsFoodMenuSoulTrainingAxe": AetherTwinsFoodMenuSoulTrainingAxe,
				"AetherTwinsFoodMenuWarhammer": AetherTwinsFoodMenuWarhammer,
				"AetherTwinsFoodMenuDarksteelSpear": AetherTwinsFoodMenuDarksteelSpear,
				"AetherTwinsFoodMenuBigFuckingWhip": AetherTwinsFoodMenuBigFuckingWhip,
				"AetherTwinsFoodMenuWardensGreatsword": AetherTwinsFoodMenuWardensGreatsword,
				"AetherTwinsFoodMenuKatana": AetherTwinsFoodMenuKatana,
				"AetherTwinsFoodMenuFranciscaThrowingAxe": AetherTwinsFoodMenuFranciscaThrowingAxe,
				"AetherTwinsFoodMenuDarksteelScythe": AetherTwinsFoodMenuDarksteelScythe,
				"AetherTwinsFoodMenuWardensStaff": AetherTwinsFoodMenuWardensStaff,
				"AetherTwinsFoodMenu1": AetherTwinsFoodMenu1,
				"AetherTwinsFoodMenu2": AetherTwinsFoodMenu2,
				"AetherTwinsFoodMenu3": AetherTwinsFoodMenu3,
				"AetherTwinsFoodMenu4": AetherTwinsFoodMenu4,
				"AetherTwinsFoodMenu5": AetherTwinsFoodMenu5
			};
		}
		
		public function loadFromObject(o:Object, ignoreErrors:Boolean):void {
			if (o) {
				AetherTwinsShape = o["AetherTwinsShape"];
				AetherTwinsCount = o["AetherTwinsCount"];
				AetherTwinsTalkMenu = o["AetherTwinsTalkMenu"];
				AetherTwinsFoodMenuTin = o["AetherTwinsFoodMenuTin"];
				AetherTwinsFoodMenuTinCap = o["AetherTwinsFoodMenuTinCap"];
				AetherTwinsFoodMenuCopper = o["AetherTwinsFoodMenuCopper"];
				AetherTwinsFoodMenuCopperCap = o["AetherTwinsFoodMenuCopperCap"];
				AetherTwinsFoodMenuIron = o["AetherTwinsFoodMenuIron"];
				AetherTwinsFoodMenuIronCap = o["AetherTwinsFoodMenuIronCap"];
				AetherTwinsFoodMenuSilver = o["AetherTwinsFoodMenuSilver"];
				AetherTwinsFoodMenuSilverCap = o["AetherTwinsFoodMenuSilverCap"];
				AetherTwinsFoodMenuGold = o["AetherTwinsFoodMenuGold"];
				AetherTwinsFoodMenuGoldCap = o["AetherTwinsFoodMenuGoldCap"];
				AetherTwinsFoodMenuWorldTreeBranch = o["AetherTwinsFoodMenuWorldTreeBranch"];
				AetherTwinsFoodMenuWorldTreeBranchCap = o["AetherTwinsFoodMenuWorldTreeBranchCap"];
				AetherTwinsFoodMenuDiamond = o["AetherTwinsFoodMenuDiamond"];
				AetherTwinsFoodMenuDiamondCap = o["AetherTwinsFoodMenuDiamondCap"];
				AetherTwinsFoodMenuAmethyst = o["AetherTwinsFoodMenuAmethyst"];
				AetherTwinsFoodMenuAmethystCap = o["AetherTwinsFoodMenuAmethystCap"];
				AetherTwinsFoodMenuMoonstone = o["AetherTwinsFoodMenuMoonstone"];
				AetherTwinsFoodMenuMoonstoneCap = o["AetherTwinsFoodMenuMoonstoneCap"];
				AetherTwinsFoodMenuOrichalcum = o["AetherTwinsFoodMenuOrichalcum"];
				AetherTwinsFoodMenuOrichalcumCap = o["AetherTwinsFoodMenuOrichalcumCap"];
				AetherTwinsFoodMenuAdamantine = o["AetherTwinsFoodMenuAdamantine"];
				AetherTwinsFoodMenuAdamantineCap = o["AetherTwinsFoodMenuAdamantineCap"];
				AetherTwinsFoodMenuSkymetal = o["AetherTwinsFoodMenuSkymetal"];
				AetherTwinsFoodMenuSkymetalCap = o["AetherTwinsFoodMenuSkymetalCap"];
				AetherTwinsFoodMenuBronze = valueOr(o["AetherTwinsFoodMenuBronze"], 0);
				AetherTwinsFoodMenuBronzeCap = valueOr(o["AetherTwinsFoodMenuBronzeCap"], 0);
				AetherTwinsFoodMenuEbonIngot = valueOr(o["AetherTwinsFoodMenuEbonIngot"], 0);
				AetherTwinsFoodMenuEbonIngotCap = valueOr(o["AetherTwinsFoodMenuEbonIngotCap"], 0);
				AetherTwinsFoodMenuDarksteelIngot = valueOr(o["AetherTwinsFoodMenuDarksteelIngot"], 0);
				AetherTwinsFoodMenuDarksteelIngotCap = valueOr(o["AetherTwinsFoodMenuDarksteelIngotCap"], 0);
				AetherTwinsFoodMenuSoulResidue = valueOr(o["AetherTwinsFoodMenuSoulResidue"], 0);
				AetherTwinsFoodMenuSoulResidueCap = valueOr(o["AetherTwinsFoodMenuSoulResidueCap"], 0);
				AetherTwinsFoodMenuAmethystGem = valueOr(o["AetherTwinsFoodMenuAmethystGem"], 0);
				AetherTwinsFoodMenuAmethystGemCap = valueOr(o["AetherTwinsFoodMenuAmethystGemCap"], 0);
				AetherTwinsFoodMenuTopazGem = valueOr(o["AetherTwinsFoodMenuTopazGem"], 0);
				AetherTwinsFoodMenuTopazGemCap = valueOr(o["AetherTwinsFoodMenuTopazGemCap"], 0);
				AetherTwinsFoodMenuRubyGem = valueOr(o["AetherTwinsFoodMenuRubyGem"], 0);
				AetherTwinsFoodMenuRubyGemCap = valueOr(o["AetherTwinsFoodMenuRubyGemCap"], 0);
				AetherTwinsFoodMenuEmeraldGem = valueOr(o["AetherTwinsFoodMenuEmeraldGem"], 0);
				AetherTwinsFoodMenuEmeraldGemCap = valueOr(o["AetherTwinsFoodMenuEmeraldGemCap"], 0);
				AetherTwinsFoodMenuSapphireGem = valueOr(o["AetherTwinsFoodMenuSapphireGem"], 0);
				AetherTwinsFoodMenuSapphireGemCap = valueOr(o["AetherTwinsFoodMenuSapphireGemCap"], 0);
				AetherTwinsFoodMenu = o["AetherTwinsFoodMenu"];
				AetherTwinsFoodMenuBuckler = o["AetherTwinsFoodMenuBuckler"];
				AetherTwinsFoodMenuSpikeLShield = o["AetherTwinsFoodMenuSpikeLShield"];
				AetherTwinsFoodMenuManaBracer = valueOr(o["AetherTwinsFoodMenuManaBracer"], false);
				AetherTwinsFoodMenuDragonShellShield = valueOr(o["AetherTwinsFoodMenuDragonShellShield"], false);
				AetherTwinsFoodMenuSpikeHShield = valueOr(o["AetherTwinsFoodMenuSpikeHShield"], false);
				AetherTwinsFoodMenuSGauntlet = o["AetherTwinsFoodMenuSGauntlet"];
				AetherTwinsFoodMenuClaws = o["AetherTwinsFoodMenuClaws"];
				AetherTwinsFoodMenuHGaunt = o["AetherTwinsFoodMenuHGaunt"];
				AetherTwinsFoodMenuBFGauntlets = o["AetherTwinsFoodMenuBFGauntlets"];
				AetherTwinsFoodMenuLustyClaws = o["AetherTwinsFoodMenuLustyClaws"];
				AetherTwinsFoodMenuDualDaggers = valueOr(o["AetherTwinsFoodMenuDualDaggers"], false);
				AetherTwinsFoodMenuThrowingDagger = valueOr(o["AetherTwinsFoodMenuThrowingDagger"], false);
				AetherTwinsFoodMenuTriDagger = valueOr(o["AetherTwinsFoodMenuTriDagger"], false);
				AetherTwinsFoodMenuLustyDagger = valueOr(o["AetherTwinsFoodMenuLustyDagger"], false);
				AetherTwinsFoodMenuWitchDagger = valueOr(o["AetherTwinsFoodMenuWitchDagger"], false);
				AetherTwinsFoodMenuAngstDagger = valueOr(o["AetherTwinsFoodMenuAngstDagger"], false);
				AetherTwinsFoodMenuMace = valueOr(o["AetherTwinsFoodMenuMace"], false);
				AetherTwinsFoodMenuSpear = valueOr(o["AetherTwinsFoodMenuSpear"], false);
				AetherTwinsFoodMenuWhip = valueOr(o["AetherTwinsFoodMenuWhip"], false);
				AetherTwinsFoodMenuWardensBlade = valueOr(o["AetherTwinsFoodMenuWardensBlade"], false);
				AetherTwinsFoodMenuLustyRapier = valueOr(o["AetherTwinsFoodMenuLustyRapier"], false);
				AetherTwinsFoodMenuSoulTrainingAxe = valueOr(o["AetherTwinsFoodMenuSoulTrainingAxe"], false);
				AetherTwinsFoodMenuWarhammer = valueOr(o["AetherTwinsFoodMenuWarhammer"], false);
				AetherTwinsFoodMenuDarksteelSpear = valueOr(o["AetherTwinsFoodMenuDarksteelSpear"], false);
				AetherTwinsFoodMenuBigFuckingWhip = valueOr(o["AetherTwinsFoodMenuBigFuckingWhip"], false);
				AetherTwinsFoodMenuWardensGreatsword = valueOr(o["AetherTwinsFoodMenuWardensGreatsword"], false);
				AetherTwinsFoodMenuKatana = valueOr(o["AetherTwinsFoodMenuKatana"], false);
				AetherTwinsFoodMenuFranciscaThrowingAxe = valueOr(o["AetherTwinsFoodMenuFranciscaThrowingAxe"], false);
				AetherTwinsFoodMenuDarksteelScythe = valueOr(o["AetherTwinsFoodMenuDarksteelScythe"], false);
				AetherTwinsFoodMenuWardensStaff = valueOr(o["AetherTwinsFoodMenuWardensStaff"], false);
				AetherTwinsFoodMenu1 = o["AetherTwinsFoodMenu1"];
				AetherTwinsFoodMenu2 = o["AetherTwinsFoodMenu2"];
				AetherTwinsFoodMenu3 = valueOr(o["AetherTwinsFoodMenu3"], false);
				AetherTwinsFoodMenu4 = valueOr(o["AetherTwinsFoodMenu4"], false);
				AetherTwinsFoodMenu5 = valueOr(o["AetherTwinsFoodMenu5"], false);
			} else {
				// loading from old save
				resetState();
			}
		}
		
		public function AetherTwinsFollowers()
		{
			Saves.registerSaveableState(this);
		}

public function aethertwinsFollowers():void {
	clearOutput();
	if (flags[kFLAGS.AETHER_DEXTER_TWIN_AT_CAMP] >= 1 || flags[kFLAGS.AETHER_SINISTER_TWIN_AT_CAMP] >= 1) AetherTwinsCount = 1;
	if (flags[kFLAGS.AETHER_DEXTER_TWIN_AT_CAMP] >= 1 && flags[kFLAGS.AETHER_SINISTER_TWIN_AT_CAMP] >= 1) AetherTwinsCount = 2;
	outputText("You walk over to the Aether Twins' resting place.  Seeing you approach, the sentient weapon"+(AetherTwinsCount > 1 ? "s turn the golem they":" turns the golem it")+" used as a temporal host in your direction.\n\n");
	outputText("\"<i>Hey there, [name]! Need anything while we're safe at camp?</i>\"\n\n");
	menu();
	if (flags[kFLAGS.AETHER_DEXTER_TWIN_AT_CAMP] == 1 || flags[kFLAGS.AETHER_SINISTER_TWIN_AT_CAMP] == 1) addButton(0, "Appearance", aethertwinsFollowersAppearance).hint("Examine Aether Twins appearance.");
	else addButtonDisabled(0, "Appearance", "You can't examine them if none of them are currently using golem as temporal host.");
	addButton(1, "Talk", aethertwinsFollowersTalk).hint("Discuss with the Aether Twins.");
	if (AetherTwinsFoodMenu) addButton(2, "Feed", aethertwinsFollowersFeed).hint("Give Aether Twins some equipment or materials to eat.");
	else addButtonDisabled(2, "???", "Maybe you should talk with them to unlock this option?");
	//if (AetherTwinsTalkMenu > 0) addButton(3, "Spar", valeriaSpar).hint("Do a quick battle with Valeria!");
	//if (player.lust >= 33) addButton(4, "Sex", followersValeriaSex).hint("Initiate sexy time with the armor-goo.");
	if (AetherTwinsFoodMenu1) addButton(5, "Morph", aethertwinsFollowersMorphMain, 1).hint("Morph Aether Twins between all their unlocked forms.");
	else addButtonDisabled(5, "???", "Maybe you should work towards their second evolution?");
	addButton(9, "Evolutions", aethertwinsFollowersEvolutionsMain);
	if (flags[kFLAGS.AETHER_DEXTER_TWIN_AT_CAMP] == 1) {
		if (player.hasPerk(PerkLib.Rigidity)) addButtonDisabled(10, "Take A.D.", "Your current rigid state does not allow you to take her with you.");
		else addButton(10, "Take A.D.", takeAetherD).hint(weapons.AETHERD.description);
	}
	if (flags[kFLAGS.AETHER_SINISTER_TWIN_AT_CAMP] == 1) {
		if (player.hasPerk(PerkLib.Rigidity)) addButtonDisabled(11, "Take A.S.", "Your current rigid state does not allow you to take her with you.");
		else addButton(11, "Take A.S.", takeAetherS).hint(shields.AETHERS.description);
	}
	addButton(14, "Back", camp.campFollowers);
}

private function aethertwinsFollowersAppearance():void {
	clearOutput();
	/*if () {
		outputText(".");
	}
	else {*/
	outputText("The Aether Twin"+(flags[kFLAGS.AETHER_DEXTER_TWIN_AT_CAMP] == 1 && flags[kFLAGS.AETHER_SINISTER_TWIN_AT_CAMP] == 1 ? "s are":" is")+" using a golem around six feet tall without any sexual characteristics, its stone body covered in cracks.\n\n");
		if (flags[kFLAGS.AETHER_DEXTER_TWIN_AT_CAMP] == 1 && flags[kFLAGS.AETHER_SINISTER_TWIN_AT_CAMP] == 1) {
			outputText("On both arms are gauntlets covering the hands and reaching "+(AetherTwinsTalkMenu > 0 ? "up":"near")+" to the elbow. Further up the arms and on the ");
			if (AetherTwinsFoodMenu1) outputText("golem's body");
			else outputText("chest area");
			if (AetherTwinsFoodMenu2) outputText(" is covered with a thin film made of");
			else outputText(" cracks are filled with");
			outputText(" goo-like substance. They emit a faint reddish glow on the right side and bluish glow on the left side.");
		}
		else if (flags[kFLAGS.AETHER_DEXTER_TWIN_AT_CAMP] == 1 && flags[kFLAGS.AETHER_SINISTER_TWIN_AT_CAMP] != 1) {
			outputText("On its right arm is a gauntlet covering the hand and reaching "+(AetherTwinsTalkMenu > 0 ? "up":"near")+" to the elbow. Further up the arm and on the right side of the ");
			if (AetherTwinsFoodMenu1) outputText("golem's body");
			else outputText("chest area");
			if (AetherTwinsFoodMenu2) outputText(" is covered with a thin film made of");
			else outputText(" cracks are filled with");
			outputText(" goo-like substance. It emits a faint reddish glow.");
		}
		else {
			outputText("On its left arm is a gauntlet covering the hand and reaching "+(AetherTwinsTalkMenu > 0 ? "up":"near")+" to the elbow. Further up the arm and on the left side of the ");
			if (AetherTwinsFoodMenu1) outputText("golem's body");
			else outputText("chest area");
			if (AetherTwinsFoodMenu2) outputText(" is covered with a thin film made of");
			else outputText(" cracks are filled with");
			outputText(" goo-like substance. It emits a faint blueish glow.");
		}
	//}
	doNext(aethertwinsFollowers);
}
public function aethertwinsFollowersTalk():void {
	clearOutput();
	outputText("\"<i>So what do you wanna talk about?</i>\" The sentient weapon"+(AetherTwinsCount > 1 ? "s ask":"asks")+". \"<i>Or do you wanna go smash someone till they're a blood pulp?</i>\"\n\n");
	menu();
	addButton(0, "Them", aethertwinsFollowersTalkThem);
	if (AetherTwinsTalkMenu > 0) {
		addButton(1, "Evolutions", aethertwinsFollowersTalkEvolutions);
		addButton(2, "Past", aethertwinsFollowersTalkPast);
	}
	else {
		addButtonDisabled(1, "???", "The Twins' memories related to this topic are still sealed.");
		addButtonDisabled(2, "???", "The Twins' memories related to this topic are still sealed.");
	}
	addButton(14, "Back", aethertwinsFollowers);
}
public function aethertwinsFollowersTalkThem():void {
	clearOutput();
	outputText("\"<i>Oh, so you're interested in "+(AetherTwinsCount > 1 ? "us":"me")+"? "+(AetherTwinsCount > 1 ? "We're just" :"I'm just an")+" ordinary sentient weapon"+(AetherTwinsCount > 1 ? "s":"")+" crafted by some gifted blacksmith. Maybe even a very 'gifted' blacksmith, if you know what "+(AetherTwinsCount > 1 ? "we":"I")+" mean.</i>\"\n\n");
	outputText("No, you don't know—or at least you react in a way that makes them think you don't. With a light reminder to return to the subject, "+(AetherTwinsCount > 1 ? "they":"she")+" continue"+(AetherTwinsCount > 1 ? "":"s")+".\n\n");
	outputText("\"<i>Maybe you think "+(AetherTwinsCount > 1 ? "we're":"I'm")+" weak, but that's all relative. Just give "+(AetherTwinsCount > 1 ? "us":"me")+" some snacks and "+(AetherTwinsCount > 1 ? "we":"I")+"'ll get stronger in no time.</i>\"\n\n");
	outputText("Giving "+(AetherTwinsCount > 1 ? "them":"her")+" snacks? Like some food? Aren't "+(AetherTwinsCount > 1 ? "they":"she")+" a weapon? How would "+(AetherTwinsCount > 1 ? "they":"she")+" eat all that food?\n\n");
	outputText("\"<i>Hella no. "+(AetherTwinsCount > 1 ? "We are":"I am")+" not interested in food your kind eats. Bring "+(AetherTwinsCount > 1 ? "us":"me")+" all those tasty metals or equipment like gloves, claws, and shields. That should be enough.</i>\"\n\n");
	outputText("That certainly would make things easier... or harder? As long as "+(AetherTwinsCount > 1 ? "their":"her")+" 'appetite' isn't bottomless.\n\n");
	outputText("\"<i>So then ummm.. did you bring us some snacks?</i>\" "+(AetherTwinsCount > 1 ? "Their":"Her")+" voice sounds like "+(AetherTwinsCount > 1 ? "they are":"she is")+" expecting to get some 'food' now. You make an excuse like 'you need to go' and bring an end to the conversation.\n\n");
	if (!AetherTwinsFoodMenu && flags[kFLAGS.AETHER_DEXTER_TWIN_AT_CAMP] >= 1 && flags[kFLAGS.AETHER_SINISTER_TWIN_AT_CAMP] >= 1) {
		outputText("<b>Feed Option has been unlocked!!!</b>\n\n");
		AetherTwinsFoodMenu = true;
	}
	doNext(aethertwinsFollowersTalk);
	cheatTime(1/4);
}
public function aethertwinsFollowersTalkEvolutions():void {
	clearOutput();
	outputText("\"<i>That's what makes "+(AetherTwinsCount > 1 ? "us":"me")+" special, right? To keep devouring and evolving, reaching our pinnacle.</i>\" Reaching your pinnacle? But why? \"<i>That's a silly question, isn't it? Because...</i>\" "+(AetherTwinsCount > 1 ? "they":"she")+" fall silent for a very long moment, as if trying to recall a reason. \"<i>... because it's the purpose of ");
	outputText((AetherTwinsCount > 1 ? "our":"my")+" existence.</i>\"\n\nJust like that? Merely existing to devour and evolve? Nothing more to "+(AetherTwinsCount > 1 ? "their":"her")+" evolutions than this?\n\n");
	outputText("\"<i>Haven't you also changed since coming to this realm? You also evolve in your own way, so why do you think "+(AetherTwinsCount > 1 ? "our":"my")+" evolutions have no purpose? Survival of the fittest, right?</i>\"\n\n");
	outputText("You fall silent, thinking that over. Yes, you changed since coming here. Before you can continue the conversation, "+(AetherTwinsCount > 1 ? "they end":"she ends")+" it, \"<i>"+(AetherTwinsCount > 1 ? "We're":"I'm")+" bored, let's find someone to beat or something to eat. Come on... talking is so boring!!!</i>\"\n\n");
	doNext(aethertwinsFollowersTalk);
	cheatTime(1/4);
}
public function aethertwinsFollowersTalkPast():void {
	clearOutput();
	outputText("\"<i>Past?</i>\" "+(AetherTwinsCount > 1 ? "They focus":"She focuses")+" for a long moment, trying to recall it. "+(AetherTwinsCount > 1 ? "They stay":"She stays")+" silent for a very long moment before "+(AetherTwinsCount > 1 ? "they speak":"she speaks")+" again.\n\n\"<i>All "+(AetherTwinsCount > 1 ? "we":"I")+" can recall is waking ");
	outputText("inside the dungeon next to the golem that "+(AetherTwinsCount > 1 ? "we":"I")+" bonded with and started controlling like "+(AetherTwinsCount > 1 ? "our":"my")+" own bod"+(AetherTwinsCount > 1 ? "ies":"y")+". Anything before that time is still veiled, like some sort of mist covering "+(AetherTwinsCount > 1 ? "our":"my")+" older memories.</i>\"\n\n");
	outputText("Well, that wasn't much. You end the conversation, assuring "+(AetherTwinsCount > 1 ? "them":"her")+" that with more evolutions, "+(AetherTwinsCount > 1 ? "they":"she")+" will recall more details about "+(AetherTwinsCount > 1 ? "their":"her")+" past.\n\n");
	doNext(aethertwinsFollowersTalk);
	cheatTime(1/4);
}

public function aethertwinsFollowersFeedSharedPart():void {
	outputText("\"<i>You brought something tasty for "+(AetherTwinsCount > 1 ? "us":"me")+" to eat?</i>\" "+(AetherTwinsCount > 1 ? "They":"She")+" ask"+(AetherTwinsCount > 1 ? "s":"")+".");
	outputText("\n\n-------");
	if (AetherTwinsTalkMenu > 0) {
		outputText("\n\nEaten materials:");
		outputText("\n-Silver ingot ("+AetherTwinsFoodMenuSilver+"/"+AetherTwinsFoodMenuSilverCap+")");
		outputText("\n-Gold ingot ("+AetherTwinsFoodMenuGold+"/"+AetherTwinsFoodMenuGoldCap+")");
		outputText("\n-Tin ore ("+AetherTwinsFoodMenuTin+"/"+AetherTwinsFoodMenuTinCap+")");
		outputText("\n-Copper ore ("+AetherTwinsFoodMenuCopper+"/"+AetherTwinsFoodMenuCopperCap+")");
		outputText("\n-Iron ore ("+AetherTwinsFoodMenuIron+"/"+AetherTwinsFoodMenuIronCap+")");
	}
	if (AetherTwinsFoodMenu1) {
		outputText("\n-Amethyst ("+AetherTwinsFoodMenuAmethyst+"/"+AetherTwinsFoodMenuAmethystCap+")");
		outputText("\n-Diamond ("+AetherTwinsFoodMenuDiamond+"/"+AetherTwinsFoodMenuDiamondCap+")");
	}
	if (AetherTwinsFoodMenu2) {
		outputText("\n-World Tree Branch ("+AetherTwinsFoodMenuWorldTreeBranch+"/"+AetherTwinsFoodMenuWorldTreeBranchCap+")");
		outputText("\n-Bronze bar ("+AetherTwinsFoodMenuBronze+"/"+AetherTwinsFoodMenuBronzeCap+")");
		outputText("\n-Moonstone ("+AetherTwinsFoodMenuMoonstone+"/"+AetherTwinsFoodMenuMoonstoneCap+")");
		outputText("\n-Ebon ingot ("+AetherTwinsFoodMenuEbonIngot+"/"+AetherTwinsFoodMenuEbonIngotCap+")");
	}
	if (AetherTwinsFoodMenu3) {
		outputText("\n-Darksteel ingot ("+AetherTwinsFoodMenuDarksteelIngot+"/"+AetherTwinsFoodMenuDarksteelIngotCap+")");
		outputText("\n-Soul Residue ("+AetherTwinsFoodMenuSoulResidue+"/"+AetherTwinsFoodMenuSoulResidueCap+")");
	}
	if (AetherTwinsFoodMenu4) {
		outputText("\n-Amethyst Gem ("+AetherTwinsFoodMenuAmethystGem+"/"+AetherTwinsFoodMenuAmethystGemCap+")");
		outputText("\n-Topaz Gem ("+AetherTwinsFoodMenuTopazGem+"/"+AetherTwinsFoodMenuTopazGemCap+")");
		outputText("\n-Ruby Gem ("+AetherTwinsFoodMenuRubyGem+"/"+AetherTwinsFoodMenuRubyGemCap+")");
		outputText("\n-Emerald Gem ("+AetherTwinsFoodMenuEmeraldGem+"/"+AetherTwinsFoodMenuEmeraldGemCap+")");
		outputText("\n-Sapphire Gem ("+AetherTwinsFoodMenuSapphireGem+"/"+AetherTwinsFoodMenuSapphireGemCap+")");
	}
	outputText("\n\nEaten equipment:");
	if (AetherTwinsFoodMenuBuckler) outputText("\n-Buckler");
	if (AetherTwinsFoodMenuSpikeLShield) outputText("\n-Spiked Light Shield");
	if (AetherTwinsFoodMenuManaBracer) outputText("\n-Mana Bracer");
	if (AetherTwinsFoodMenuDragonShellShield) outputText("\n-Dragon-shell Shield");
	if (AetherTwinsFoodMenuSpikeHShield) outputText("\n-Spiked Heavy Shield");
	if (AetherTwinsFoodMenuSGauntlet) outputText("\n-Spiked Gauntlet");
	if (AetherTwinsFoodMenuClaws) outputText("\n-Claws");
	if (AetherTwinsFoodMenuHGaunt) outputText("\n-Hooked Gauntlets");
	if (AetherTwinsFoodMenuBFGauntlets) outputText("\n-Big Fucking Gauntlets");
	if (AetherTwinsFoodMenuLustyClaws) outputText("\n-Lusty Claws");
	if (AetherTwinsFoodMenuDualDaggers) outputText("\n-Dual Daggers");
	if (AetherTwinsFoodMenuThrowingDagger) outputText("\n-Throwing Dagger");
	if (AetherTwinsFoodMenuTriDagger) outputText("\n-Tri-Dagger");
	if (AetherTwinsFoodMenuLustyDagger) outputText("\n-Lusty Dagger");
	if (AetherTwinsFoodMenuWitchDagger) outputText("\n-Witch Dagger");
	if (AetherTwinsFoodMenuAngstDagger) outputText("\n-Angst Dagger");
	if (AetherTwinsFoodMenuMace) outputText("\n-Mace");
	if (AetherTwinsFoodMenuSpear) outputText("\n-Spear");
	if (AetherTwinsFoodMenuWhip) outputText("\n-Whip");
	if (AetherTwinsFoodMenuWardensBlade) outputText("\n-Warden's Blade");
	if (AetherTwinsFoodMenuLustyRapier) outputText("\n-Lusty Rapier");
	if (AetherTwinsFoodMenuSoulTrainingAxe) outputText("\n-Soul Training Axe");
	if (AetherTwinsFoodMenuWarhammer) outputText("\n-Warhammer");
	if (AetherTwinsFoodMenuDarksteelSpear) outputText("\n-Darksteel Spear");
	if (AetherTwinsFoodMenuBigFuckingWhip) outputText("\n-Big Fucking Whip");
	if (AetherTwinsFoodMenuWardensGreatsword) outputText("\n-Warden's Greatsword");
	if (AetherTwinsFoodMenuKatana) outputText("\n-Katana");
	if (AetherTwinsFoodMenuFranciscaThrowingAxe) outputText("\n-Francisca Throwing Axe");
	if (AetherTwinsFoodMenuDarksteelScythe) outputText("\n-Darksteel Scythe");
	if (AetherTwinsFoodMenuWardensStaff) outputText("\n-Warden's Staff");
}
public function aethertwinsFollowersFeed():void {
	clearOutput();
	aethertwinsFollowersFeedSharedPart();
	menu();
	addButton(0, "Materials", aethertwinsFollowersFeedMaterials);
	addButton(2, "Equipment", aethertwinsFollowersFeedEquipments);
	addButton(4, "Back", aethertwinsFollowers);
}
public function aethertwinsFollowersFeedMaterials(page:int = 1):void {
	clearOutput();
	aethertwinsFollowersFeedSharedPart();
	menu();
	if (page == 1) {
		if (player.hasItem(useables.S_INGOT, 1)) {
			if (AetherTwinsTalkMenu > 0) {
				if (AetherTwinsFoodMenuSilver < AetherTwinsFoodMenuSilverCap) addButton(0, useables.S_INGOT.shortName, aethertwinsFollowersFeedMaterial, useables.S_INGOT, 1);
				else addButtonDisabled(0, useables.S_INGOT.shortName, "They can't eat more of this type of metal without undergoing next evolution.");
			}
			else addButtonDisabled(0, useables.S_INGOT.shortName, "They can't eat this type of metal before the first evolution.");
		}
		else addButtonDisabled(0, useables.S_INGOT.shortName, "You not have this material at hand.");
		if (player.hasItem(useables.G_INGOT, 1)) {
			if (AetherTwinsTalkMenu > 0) {
				if (AetherTwinsFoodMenuGold < AetherTwinsFoodMenuGoldCap) addButton(1, useables.G_INGOT.shortName, aethertwinsFollowersFeedMaterial, useables.G_INGOT, 1);
				else addButtonDisabled(1, useables.G_INGOT.shortName, "They can't eat more of this type of metal without undergoing next evolution.");
			}
			else addButtonDisabled(1, useables.G_INGOT.shortName, "They can't eat this type of metal before the first evolution.");
		}
		else addButtonDisabled(1, useables.G_INGOT.shortName, "You not have this material at hand.");
		if (player.hasItem(useables.TIN_ORE, 1) || SceneLib.crafting.hasMaterial(useables.TIN_ORE) > 0) {
			if (AetherTwinsTalkMenu > 0) {
				if (AetherTwinsFoodMenuTin < AetherTwinsFoodMenuTinCap) addButton(2, useables.TIN_ORE.shortName, aethertwinsFollowersFeedMaterial, useables.TIN_ORE, 1);
				else addButtonDisabled(2, useables.TIN_ORE.shortName, "They can't eat more of this type of metal without undergoing next evolution.");
			}
			else addButtonDisabled(2, useables.TIN_ORE.shortName, "They can't eat this type of metal before the first evolution.");
		}
		else addButtonDisabled(2, useables.TIN_ORE.shortName, "You not have this material at hand.");
		if (player.hasItem(useables.COP_ORE, 1) || SceneLib.crafting.hasMaterial(useables.COP_ORE) > 0) {
			if (AetherTwinsTalkMenu > 0) {
				if (AetherTwinsFoodMenuCopper < AetherTwinsFoodMenuCopperCap) addButton(3, useables.COP_ORE.shortName, aethertwinsFollowersFeedMaterial, useables.COP_ORE, 1);
				else addButtonDisabled(3, useables.COP_ORE.shortName, "They can't eat more of this type of metal without undergoing next evolution.");
			}
			else addButtonDisabled(3, useables.COP_ORE.shortName, "They can't eat this type of metal before the first evolution.");
		}
		else addButtonDisabled(3, useables.COP_ORE.shortName, "You not have this material at hand.");
		addButton(4, "Next", aethertwinsFollowersFeedMaterials, page + 1);
		if (player.hasItem(useables.IRONORE, 1) || SceneLib.crafting.hasMaterial(useables.IRONORE) > 0) {
			if (AetherTwinsTalkMenu > 0) {
				if (AetherTwinsFoodMenuIron < AetherTwinsFoodMenuIronCap) addButton(5, useables.IRONORE.shortName, aethertwinsFollowersFeedMaterial, useables.IRONORE, 1);
				else addButtonDisabled(5, useables.IRONORE.shortName, "They can't eat more of this type of metal without undergoing next evolution.");
			}
			else addButtonDisabled(5, useables.IRONORE.shortName, "They can't eat this type of metal before the first evolution.");
		}
		else addButtonDisabled(5, useables.IRONORE.shortName, "You not have this material at hand.");
		if (player.hasItem(useables.AMETIST, 1)) {
			if (AetherTwinsFoodMenu1) {
				if (AetherTwinsFoodMenuAmethyst < AetherTwinsFoodMenuAmethystCap) addButton(6, useables.AMETIST.shortName, aethertwinsFollowersFeedMaterial, useables.AMETIST, 1);
				else addButtonDisabled(6, useables.AMETIST.shortName, "They can't eat more of this type of mineral without undergoing next evolution.");
			}
			else addButtonDisabled(6, useables.AMETIST.shortName, "They can't eat this type of mineral before the second evolution.");
		}
		else addButtonDisabled(6, useables.AMETIST.shortName, "You not have this material at hand.");
		if (player.hasItem(useables.DIAMOND, 1)) {
			if (AetherTwinsFoodMenu1) {
				if (AetherTwinsFoodMenuDiamond < AetherTwinsFoodMenuDiamondCap) addButton(7, useables.DIAMOND.shortName, aethertwinsFollowersFeedMaterial, useables.DIAMOND, 1);
				else addButtonDisabled(7, useables.DIAMOND.shortName, "They can't eat more of this type of mineral without undergoing next evolution.");
			}
			else addButtonDisabled(7, useables.DIAMOND.shortName, "They can't eat this type of mineral before the second evolution.");
		}
		else addButtonDisabled(7, useables.DIAMOND.shortName, "You not have this material at hand.");
		if (player.hasItem(useables.WT_BRAN, 1)) {
			if (AetherTwinsFoodMenu2) {
				if (AetherTwinsFoodMenuWorldTreeBranch < AetherTwinsFoodMenuWorldTreeBranchCap) addButton(8, useables.WT_BRAN.shortName, aethertwinsFollowersFeedMaterial, useables.WT_BRAN, 1);
				else addButtonDisabled(8, useables.WT_BRAN.shortName, "They can't eat more of this type of mineral without undergoing next evolution.");
			}
			else addButtonDisabled(8, useables.WT_BRAN.shortName, "They can't eat this type of mineral before the third evolution.");
		}
		else addButtonDisabled(8, useables.WT_BRAN.shortName, "You not have this material at hand.");
		addButton(9, "Previous", aethertwinsFollowersFeedMaterials, page + 1);
		if (player.hasItem(useables.BRONZEB, 1) || SceneLib.crafting.hasMaterial(useables.BRONZEB) > 0) {
			if (AetherTwinsFoodMenu2) {
				if (AetherTwinsFoodMenuBronze < AetherTwinsFoodMenuBronzeCap) addButton(10, useables.BRONZEB.shortName, aethertwinsFollowersFeedMaterial, useables.BRONZEB, 1);
				else addButtonDisabled(10, useables.BRONZEB.shortName, "They can't eat more of this type of mineral without undergoing next evolution.");
			}
			else addButtonDisabled(10, useables.BRONZEB.shortName, "They can't eat this type of mineral before the third evolution.");
		}
		else addButtonDisabled(10, useables.BRONZEB.shortName, "You not have this material at hand.");
		if (player.hasItem(useables.MOONSTO, 1) || SceneLib.crafting.hasMaterial(useables.MOONSTO) > 0) {
			if (AetherTwinsFoodMenu2) {
				if (AetherTwinsFoodMenuMoonstone < AetherTwinsFoodMenuMoonstoneCap) addButton(11, useables.MOONSTO.shortName, aethertwinsFollowersFeedMaterial, useables.MOONSTO, 1);
				else addButtonDisabled(11, useables.MOONSTO.shortName, "They can't eat more of this type of mineral without undergoing next evolution.");
			}
			else addButtonDisabled(11, useables.MOONSTO.shortName, "They can't eat this type of mineral before the third evolution.");
		}
		else addButtonDisabled(11, useables.MOONSTO.shortName, "You not have this material at hand.");
		if (player.hasItem(useables.EBONING, 1) || SceneLib.crafting.hasMaterial(useables.EBONING) > 0) {
			if (AetherTwinsFoodMenu2) {
				if (AetherTwinsFoodMenuEbonIngot < AetherTwinsFoodMenuEbonIngotCap) addButton(12, useables.EBONING.shortName, aethertwinsFollowersFeedMaterial, useables.EBONING, 1);
				else addButtonDisabled(12, useables.EBONING.shortName, "They can't eat more of this type of mineral without undergoing next evolution.");
			}
			else addButtonDisabled(12, useables.EBONING.shortName, "They can't eat this type of mineral before the third evolution.");
		}
		else addButtonDisabled(12, useables.EBONING.shortName, "You not have this material at hand.");
		if (player.hasItem(useables.DARKSTI, 1)) {
			if (AetherTwinsFoodMenu3) {
				if (AetherTwinsFoodMenuDarksteelIngot < AetherTwinsFoodMenuDarksteelIngotCap) addButton(13, useables.DARKSTI.shortName, aethertwinsFollowersFeedMaterial, useables.DARKSTI, 1);
				else addButtonDisabled(13, useables.DARKSTI.shortName, "They can't eat more of this type of mineral without undergoing next evolution.");
			}
			else addButtonDisabled(13, useables.DARKSTI.shortName, "They can't eat this type of mineral before the fourth evolution.");
		}
		else addButtonDisabled(13, useables.DARKSTI.shortName, "You not have this material at hand.");
	}
	if (page == 2) {
		if (player.hasItem(useables.SRESIDUE, 1)) {
			if (AetherTwinsFoodMenu3) {
				if (AetherTwinsFoodMenuSoulResidue < AetherTwinsFoodMenuSoulResidueCap) addButton(0, useables.SRESIDUE.shortName, aethertwinsFollowersFeedMaterial, useables.SRESIDUE, 2);
				else addButtonDisabled(0, useables.SRESIDUE.shortName, "They can't eat more of this type of mineral without undergoing next evolution.");
			}
			else addButtonDisabled(0, useables.SRESIDUE.shortName, "They can't eat this type of mineral before the fourth evolution.");
		}
		else addButtonDisabled(0, useables.SRESIDUE.shortName, "You not have this material at hand.");
		if (player.hasItem(useables.AMEGEM, 1)) {
			if (AetherTwinsFoodMenu4) {
				if (AetherTwinsFoodMenuAmethystGem < AetherTwinsFoodMenuAmethystGemCap) addButton(1, useables.AMEGEM.shortName, aethertwinsFollowersFeedMaterial, useables.AMEGEM, 2);
				else addButtonDisabled(1, useables.AMEGEM.shortName, "They can't eat more of this type of mineral without undergoing next evolution.");
			}
			else addButtonDisabled(1, useables.AMEGEM.shortName, "They can't eat this type of mineral before the fifth evolution.");
		}
		else addButtonDisabled(1, useables.AMEGEM.shortName, "You not have this material at hand.");
		if (player.hasItem(useables.TPAZGEM, 1)) {
			if (AetherTwinsFoodMenu4) {
				if (AetherTwinsFoodMenuTopazGem < AetherTwinsFoodMenuTopazGemCap) addButton(2, useables.TPAZGEM.shortName, aethertwinsFollowersFeedMaterial, useables.TPAZGEM, 2);
				else addButtonDisabled(2, useables.TPAZGEM.shortName, "They can't eat more of this type of mineral without undergoing next evolution.");
			}
			else addButtonDisabled(2, useables.TPAZGEM.shortName, "They can't eat this type of mineral before the fifth evolution.");
		}
		else addButtonDisabled(2, useables.TPAZGEM.shortName, "You not have this material at hand.");
		if (player.hasItem(useables.RBYGEM, 1)) {
			if (AetherTwinsFoodMenu4) {
				if (AetherTwinsFoodMenuRubyGem < AetherTwinsFoodMenuRubyGemCap) addButton(3, useables.RBYGEM.shortName, aethertwinsFollowersFeedMaterial, useables.RBYGEM, 2);
				else addButtonDisabled(3, useables.RBYGEM.shortName, "They can't eat more of this type of mineral without undergoing next evolution.");
			}
			else addButtonDisabled(3, useables.RBYGEM.shortName, "They can't eat this type of mineral before the fifth evolution.");
		}
		else addButtonDisabled(3, useables.RBYGEM.shortName, "You not have this material at hand.");
		addButton(4, "Next", aethertwinsFollowersFeedMaterials, page - 1);
		if (player.hasItem(useables.EMDGEM, 1)) {
			if (AetherTwinsFoodMenu4) {
				if (AetherTwinsFoodMenuEmeraldGem < AetherTwinsFoodMenuEmeraldGemCap) addButton(5, useables.EMDGEM.shortName, aethertwinsFollowersFeedMaterial, useables.EMDGEM, 2);
				else addButtonDisabled(5, useables.EMDGEM.shortName, "They can't eat more of this type of mineral without undergoing next evolution.");
			}
			else addButtonDisabled(5, useables.EMDGEM.shortName, "They can't eat this type of mineral before the fifth evolution.");
		}
		else addButtonDisabled(5, useables.EMDGEM.shortName, "You not have this material at hand.");
		if (player.hasItem(useables.SAPPGEM, 1)) {
			if (AetherTwinsFoodMenu4) {
				if (AetherTwinsFoodMenuSapphireGem < AetherTwinsFoodMenuSapphireGemCap) addButton(6, useables.SAPPGEM.shortName, aethertwinsFollowersFeedMaterial, useables.SAPPGEM, 2);
				else addButtonDisabled(6, useables.SAPPGEM.shortName, "They can't eat more of this type of mineral without undergoing next evolution.");
			}
			else addButtonDisabled(6, useables.SAPPGEM.shortName, "They can't eat this type of mineral before the fifth evolution.");
		}
		else addButtonDisabled(6, useables.SAPPGEM.shortName, "You not have this material at hand.");
		//7
		//8
		addButton(9, "Previous", aethertwinsFollowersFeedMaterials, page - 1);
		//10
	}
	addButton(14, "Back", aethertwinsFollowersFeed);
}
public function aethertwinsFollowersFeedEquipments(page:int = 1):void {
	clearOutput();
	aethertwinsFollowersFeedSharedPart();
	menu();
	if (page == 1) {
		if (player.hasItem(shields.BUCKLER, 1) && !AetherTwinsFoodMenuBuckler) addButton(0, shields.BUCKLER.shortName, aethertwinsFollowersFeedEquipment, shields.BUCKLER, 1);
		else {
			if (AetherTwinsFoodMenuBuckler) addButtonDisabled(0, shields.BUCKLER.shortName, "You already feed them this equipment.");
			else addButtonDisabled(0, shields.BUCKLER.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(weapons.S_GAUNT, 1) && !AetherTwinsFoodMenuSGauntlet) addButton(1, weapons.S_GAUNT.shortName, aethertwinsFollowersFeedEquipment, weapons.S_GAUNT, 1);
		else {
			if (AetherTwinsFoodMenuSGauntlet) addButtonDisabled(1, weapons.S_GAUNT.shortName, "You already feed them this equipment.");
			else addButtonDisabled(1, weapons.S_GAUNT.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(weapons.CLAWS, 1) && !AetherTwinsFoodMenuClaws) addButton(2, weapons.CLAWS.shortName, aethertwinsFollowersFeedEquipment, weapons.CLAWS, 1);
		else {
			if (AetherTwinsFoodMenuClaws) addButtonDisabled(2, weapons.CLAWS.shortName, "You already feed them this equipment.");
			else addButtonDisabled(2, weapons.CLAWS.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(shields.SPIL_SH, 1) && !AetherTwinsFoodMenuSpikeLShield) {
			if (AetherTwinsTalkMenu > 0) addButton(3, shields.SPIL_SH.shortName, aethertwinsFollowersFeedEquipment, shields.SPIL_SH, 1);
			else addButtonDisabled(3, shields.SPIL_SH.shortName, "They can't eat this shield before the first evolution.");
		}
		else {
			if (AetherTwinsFoodMenuSpikeLShield) addButtonDisabled(3, shields.SPIL_SH.shortName, "You already feed them this equipment.");
			else addButtonDisabled(3, shields.SPIL_SH.shortName, "You not have this equipment at hand.");
		}
		addButton(4, "Next", aethertwinsFollowersFeedEquipments, page + 1);
		if (player.hasItem(weapons.H_GAUNT, 1) && !AetherTwinsFoodMenuHGaunt) {
			if (AetherTwinsTalkMenu > 0) addButton(5, weapons.H_GAUNT.shortName, aethertwinsFollowersFeedEquipment, weapons.H_GAUNT, 1);
			else addButtonDisabled(5, weapons.H_GAUNT.shortName, "They can't eat this weapon before the first evolution.");
		}
		else {
			if (AetherTwinsFoodMenuHGaunt) addButtonDisabled(5, weapons.H_GAUNT.shortName, "You already feed them this equipment.");
			else addButtonDisabled(5, weapons.H_GAUNT.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(weapons.BFGAUNT, 1) && !AetherTwinsFoodMenuBFGauntlets) {
			if (AetherTwinsTalkMenu > 0) addButton(6, weapons.BFGAUNT.shortName, aethertwinsFollowersFeedEquipment, weapons.BFGAUNT, 1);
			else addButtonDisabled(6, weapons.BFGAUNT.shortName, "They can't eat this weapon before the first evolution.");
		}
		else {
			if (AetherTwinsFoodMenuBFGauntlets) addButtonDisabled(6, weapons.BFGAUNT.shortName, "You already feed them this equipment.");
			else addButtonDisabled(6, weapons.BFGAUNT.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(weapons.L_CLAWS, 1) && !AetherTwinsFoodMenuLustyClaws) {
			if (AetherTwinsTalkMenu > 0) addButton(7, weapons.L_CLAWS.shortName, aethertwinsFollowersFeedEquipment, weapons.L_CLAWS, 1);
			else addButtonDisabled(7, weapons.L_CLAWS.shortName, "They can't eat this weapon before the first evolution.");
		}
		else {
			if (AetherTwinsFoodMenuLustyClaws) addButtonDisabled(7, weapons.L_CLAWS.shortName, "You already feed them this equipment.");
			else addButtonDisabled(7, weapons.L_CLAWS.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(shields.MABRACE, 1) && !AetherTwinsFoodMenuManaBracer) {
			if (AetherTwinsFoodMenu1) addButton(8, shields.MABRACE.shortName, aethertwinsFollowersFeedEquipment, shields.MABRACE, 1);
			else addButtonDisabled(8, shields.MABRACE.shortName, "They can't eat this weapon before the second evolution.");
		}
		else {
			if (AetherTwinsFoodMenuManaBracer) addButtonDisabled(8, shields.MABRACE.shortName, "You already feed them this equipment.");
			else addButtonDisabled(8, shields.MABRACE.shortName, "You not have this equipment at hand.");
		}
		addButton(9, "Previous", aethertwinsFollowersFeedEquipments, page + 2);
		if (player.hasItem(weapons.DDAGGER, 1) && !AetherTwinsFoodMenuDualDaggers) {
			if (AetherTwinsFoodMenu1) addButton(10, weapons.DDAGGER.shortName, aethertwinsFollowersFeedEquipment, weapons.DDAGGER, 1);
			else addButtonDisabled(10, weapons.DDAGGER.shortName, "They can't eat this weapon before the second evolution.");
		}
		else {
			if (AetherTwinsFoodMenuDualDaggers) addButtonDisabled(10, weapons.DDAGGER.shortName, "You already feed them this equipment.");
			else addButtonDisabled(10, weapons.DDAGGER.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(weapons.TDAGGER, 1) && !AetherTwinsFoodMenuThrowingDagger) {
			if (AetherTwinsFoodMenu1) addButton(11, weapons.TDAGGER.shortName, aethertwinsFollowersFeedEquipment, weapons.TDAGGER, 1);
			else addButtonDisabled(11, weapons.TDAGGER.shortName, "They can't eat this weapon before the second evolution.");
		}
		else {
			if (AetherTwinsFoodMenuThrowingDagger) addButtonDisabled(11, weapons.TDAGGER.shortName, "You already feed them this equipment.");
			else addButtonDisabled(11, weapons.TDAGGER.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(weapons.TRIDAG, 1) && !AetherTwinsFoodMenuTriDagger) {
			if (AetherTwinsFoodMenu1) addButton(12, weapons.TRIDAG.shortName, aethertwinsFollowersFeedEquipment, weapons.TRIDAG, 1);
			else addButtonDisabled(12, weapons.TRIDAG.shortName, "They can't eat this weapon before the second evolution.");
		}
		else {
			if (AetherTwinsFoodMenuTriDagger) addButtonDisabled(12, weapons.TRIDAG.shortName, "You already feed them this equipment.");
			else addButtonDisabled(12, weapons.TRIDAG.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(weapons.L_DAGGR, 1) && !AetherTwinsFoodMenuLustyDagger) {
			if (AetherTwinsFoodMenu1) addButton(13, weapons.L_DAGGR.shortName, aethertwinsFollowersFeedEquipment, weapons.L_DAGGR, 1);
			else addButtonDisabled(13, weapons.L_DAGGR.shortName, "They can't eat this weapon before the second evolution.");
		}
		else {
			if (AetherTwinsFoodMenuLustyDagger) addButtonDisabled(13, weapons.L_DAGGR.shortName, "You already feed them this equipment.");
			else addButtonDisabled(13, weapons.L_DAGGR.shortName, "You not have this equipment at hand.");
		}
	}
	if (page == 2) {
		if (player.hasItem(weapons.WDAGGER, 1) && !AetherTwinsFoodMenuWitchDagger) {
			if (AetherTwinsFoodMenu1) addButton(0, weapons.WDAGGER.shortName, aethertwinsFollowersFeedEquipment, weapons.WDAGGER, 2);
			else addButtonDisabled(0, weapons.WDAGGER.shortName, "They can't eat this weapon before the second evolution.");
		}
		else {
			if (AetherTwinsFoodMenuWitchDagger) addButtonDisabled(0, weapons.WDAGGER.shortName, "You already feed them this equipment.");
			else addButtonDisabled(0, weapons.WDAGGER.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(weapons.ANGSTD1, 1) && !AetherTwinsFoodMenuAngstDagger) {
			if (AetherTwinsFoodMenu1) addButton(1, weapons.ANGSTD1.shortName, aethertwinsFollowersFeedEquipment, weapons.ANGSTD1, 2);
			else addButtonDisabled(1, weapons.ANGSTD1.shortName, "They can't eat this weapon before the second evolution.");
		}
		else {
			if (AetherTwinsFoodMenuAngstDagger) addButtonDisabled(1, weapons.ANGSTD1.shortName, "You already feed them this equipment.");
			else addButtonDisabled(1, weapons.ANGSTD1.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(shields.DRGNSHL, 1) && !AetherTwinsFoodMenuDragonShellShield) {
			if (AetherTwinsFoodMenu2) addButton(2, shields.DRGNSHL.shortName, aethertwinsFollowersFeedEquipment, shields.DRGNSHL, 2);
			else addButtonDisabled(2, shields.DRGNSHL.shortName, "They can't eat this weapon before the third evolution.");
		}
		else {
			if (AetherTwinsFoodMenuDragonShellShield) addButtonDisabled(2, shields.DRGNSHL.shortName, "You already feed them this equipment.");
			else addButtonDisabled(2, shields.DRGNSHL.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(weapons.MACE, 1) && !AetherTwinsFoodMenuMace) {
			if (AetherTwinsFoodMenu2) addButton(3, weapons.MACE.shortName, aethertwinsFollowersFeedEquipment, weapons.MACE, 2);
			else addButtonDisabled(3, weapons.MACE.shortName, "They can't eat this weapon before the third evolution.");
		}
		else {
			if (AetherTwinsFoodMenuMace) addButtonDisabled(3, weapons.MACE.shortName, "You already feed them this equipment.");
			else addButtonDisabled(3, weapons.MACE.shortName, "You not have this equipment at hand.");
		}
		addButton(4, "Next", aethertwinsFollowersFeedEquipments, page + 1);
		if (player.hasItem(weapons.SPEAR, 1) && !AetherTwinsFoodMenuSpear) {
			if (AetherTwinsFoodMenu2) addButton(5, weapons.SPEAR.shortName, aethertwinsFollowersFeedEquipment, weapons.SPEAR, 2);
			else addButtonDisabled(5, weapons.SPEAR.shortName, "They can't eat this weapon before the third evolution.");
		}
		else {
			if (AetherTwinsFoodMenuSpear) addButtonDisabled(5, weapons.SPEAR.shortName, "You already feed them this equipment.");
			else addButtonDisabled(5, weapons.SPEAR.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(weapons.WHIP, 1) && !AetherTwinsFoodMenuWhip) {
			if (AetherTwinsFoodMenu2) addButton(6, weapons.WHIP.shortName, aethertwinsFollowersFeedEquipment, weapons.WHIP, 2);
			else addButtonDisabled(6, weapons.WHIP.shortName, "They can't eat this weapon before the third evolution.");
		}
		else {
			if (AetherTwinsFoodMenuWhip) addButtonDisabled(6, weapons.WHIP.shortName, "You already feed them this equipment.");
			else addButtonDisabled(6, weapons.WHIP.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(weapons.WDBLADE, 1) && !AetherTwinsFoodMenuWardensBlade) {
			if (AetherTwinsFoodMenu2) addButton(7, weapons.WDBLADE.shortName, aethertwinsFollowersFeedEquipment, weapons.WDBLADE, 2);
			else addButtonDisabled(7, weapons.WDBLADE.shortName, "They can't eat this weapon before the third evolution.");
		}
		else {
			if (AetherTwinsFoodMenuWardensBlade) addButtonDisabled(7, weapons.WDBLADE.shortName, "You already feed them this equipment.");
			else addButtonDisabled(7, weapons.WDBLADE.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(weapons.LRAPIER, 1) && !AetherTwinsFoodMenuLustyRapier) {
			if (AetherTwinsFoodMenu2) addButton(8, weapons.LRAPIER.shortName, aethertwinsFollowersFeedEquipment, weapons.LRAPIER, 2);
			else addButtonDisabled(8, weapons.LRAPIER.shortName, "They can't eat this weapon before the third evolution.");
		}
		else {
			if (AetherTwinsFoodMenuLustyRapier) addButtonDisabled(8, weapons.LRAPIER.shortName, "You already feed them this equipment.");
			else addButtonDisabled(8, weapons.LRAPIER.shortName, "You not have this equipment at hand.");
		}
		addButton(9, "Previous", aethertwinsFollowersFeedEquipments, page - 1);
		if (player.hasItem(weapons.TRASAXE, 1) && !AetherTwinsFoodMenuSoulTrainingAxe) {
			if (AetherTwinsFoodMenu2) addButton(10, weapons.TRASAXE.shortName, aethertwinsFollowersFeedEquipment, weapons.TRASAXE, 2);
			else addButtonDisabled(10, weapons.TRASAXE.shortName, "They can't eat this weapon before the third evolution.");
		}
		else {
			if (AetherTwinsFoodMenuSoulTrainingAxe) addButtonDisabled(10, weapons.TRASAXE.shortName, "You already feed them this equipment.");
			else addButtonDisabled(10, weapons.TRASAXE.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(shields.SPIH_SH, 1) && !AetherTwinsFoodMenuSpikeHShield) {
			if (AetherTwinsFoodMenu3) addButton(11, shields.SPIH_SH.shortName, aethertwinsFollowersFeedEquipment, shields.SPIH_SH, 2);
			else addButtonDisabled(11, shields.SPIH_SH.shortName, "They can't eat this weapon before the third evolution.");
		}
		else {
			if (AetherTwinsFoodMenuSpikeHShield) addButtonDisabled(11, shields.SPIH_SH.shortName, "You already feed them this equipment.");
			else addButtonDisabled(11, shields.SPIH_SH.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(weapons.WARHAMR, 1) && !AetherTwinsFoodMenuWarhammer) {
			if (AetherTwinsFoodMenu3) addButton(12, weapons.WARHAMR.shortName, aethertwinsFollowersFeedEquipment, weapons.WARHAMR, 2);
			else addButtonDisabled(12, weapons.WARHAMR.shortName, "They can't eat this weapon before the fourth evolution.");
		}
		else {
			if (AetherTwinsFoodMenuWarhammer) addButtonDisabled(12, weapons.WARHAMR.shortName, "You already feed them this equipment.");
			else addButtonDisabled(12, weapons.WARHAMR.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(weapons.DARKSSP, 1) && !AetherTwinsFoodMenuDarksteelSpear) {
			if (AetherTwinsFoodMenu3) addButton(13, weapons.DARKSSP.shortName, aethertwinsFollowersFeedEquipment, weapons.DARKSSP, 2);
			else addButtonDisabled(13, weapons.DARKSSP.shortName, "They can't eat this weapon before the fourth evolution.");
		}
		else {
			if (AetherTwinsFoodMenuDarksteelSpear) addButtonDisabled(13, weapons.DARKSSP.shortName, "You already feed them this equipment.");
			else addButtonDisabled(13, weapons.DARKSSP.shortName, "You not have this equipment at hand.");
		}
	}
	if (page == 3) {
		if (player.hasItem(weapons.BFWHIP, 1) && !AetherTwinsFoodMenuBigFuckingWhip) {
			if (AetherTwinsFoodMenu3) addButton(0, weapons.WGSWORD.shortName, aethertwinsFollowersFeedEquipment, weapons.BFWHIP, 3);
			else addButtonDisabled(0, weapons.BFWHIP.shortName, "They can't eat this weapon before the fourth evolution.");
		}
		else {
			if (AetherTwinsFoodMenuBigFuckingWhip) addButtonDisabled(0, weapons.BFWHIP.shortName, "You already feed them this equipment.");
			else addButtonDisabled(0, weapons.BFWHIP.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(weapons.WGSWORD, 1) && !AetherTwinsFoodMenuWardensGreatsword) {
			if (AetherTwinsFoodMenu3) addButton(1, weapons.WGSWORD.shortName, aethertwinsFollowersFeedEquipment, weapons.WGSWORD, 3);
			else addButtonDisabled(1, weapons.WGSWORD.shortName, "They can't eat this weapon before the fourth evolution.");
		}
		else {
			if (AetherTwinsFoodMenuWardensGreatsword) addButtonDisabled(1, weapons.WGSWORD.shortName, "You already feed them this equipment.");
			else addButtonDisabled(1, weapons.WGSWORD.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(weapons.KATANA, 1) && !AetherTwinsFoodMenuKatana) {
			if (AetherTwinsFoodMenu3) addButton(2, weapons.KATANA.shortName, aethertwinsFollowersFeedEquipment, weapons.KATANA, 3);
			else addButtonDisabled(2, weapons.KATANA.shortName, "They can't eat this weapon before the fourth evolution.");
		}
		else {
			if (AetherTwinsFoodMenuKatana) addButtonDisabled(2, weapons.KATANA.shortName, "You already feed them this equipment.");
			else addButtonDisabled(2, weapons.KATANA.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(weapons.FRTAXE, 1) && !AetherTwinsFoodMenuFranciscaThrowingAxe) {
			if (AetherTwinsFoodMenu3) addButton(3, weapons.FRTAXE.shortName, aethertwinsFollowersFeedEquipment, weapons.FRTAXE, 3);
			else addButtonDisabled(3, weapons.FRTAXE.shortName, "They can't eat this weapon before the fourth evolution.");
		}
		else {
			if (AetherTwinsFoodMenuFranciscaThrowingAxe) addButtonDisabled(3, weapons.FRTAXE.shortName, "You already feed them this equipment.");
			else addButtonDisabled(3, weapons.FRTAXE.shortName, "You not have this equipment at hand.");
		}
		addButton(4, "Next", aethertwinsFollowersFeedEquipments, page - 2);
		if (player.hasItem(weapons.DARKSS1, 1) && !AetherTwinsFoodMenuDarksteelScythe) {
			if (AetherTwinsFoodMenu3) addButton(5, weapons.DARKSS1.shortName, aethertwinsFollowersFeedEquipment, weapons.DARKSS1, 3);
			else addButtonDisabled(5, weapons.DARKSS1.shortName, "They can't eat this weapon before the fourth evolution.");
		}
		else {
			if (AetherTwinsFoodMenuDarksteelScythe) addButtonDisabled(5, weapons.DARKSS1.shortName, "You already feed them this equipment.");
			else addButtonDisabled(5, weapons.DARKSS1.shortName, "You not have this equipment at hand.");
		}
		if (player.hasItem(weapons.WDSTAFF, 1) && !AetherTwinsFoodMenuWardensStaff) {
			if (AetherTwinsFoodMenu3) addButton(6, weapons.WDSTAFF.shortName, aethertwinsFollowersFeedEquipment, weapons.WDSTAFF, 3);
			else addButtonDisabled(6, weapons.WDSTAFF.shortName, "They can't eat this weapon before the fourth evolution.");
		}
		else {
			if (AetherTwinsFoodMenuWardensStaff) addButtonDisabled(6, weapons.WDSTAFF.shortName, "You already feed them this equipment.");
			else addButtonDisabled(6, weapons.WDSTAFF.shortName, "You not have this equipment at hand.");
		}
		//7
		//8
		addButton(9, "Previous", aethertwinsFollowersFeedEquipments, page - 1);
		//10
		//11
		//12
		//13
	}
	addButton(14, "Back", aethertwinsFollowersFeed);
}
public function aethertwinsFollowersFeedMaterial(itype:ItemType, page:Number):void {
	clearOutput();
	outputText("You decide it's time to upgrade the twins with some new material. You grab the "+itype.shortName+" out of your bag and slowly let the twin eat it, the material turning liquid as you squeeze it between their gauntlets. ");
	outputText("Before long, the now-fluid "+itype.shortName+" is coating them entirely. A few seconds later, the "+itype.shortName+" is fully absorbed into the twins.\n\n");
	outputText("\"<i>Thank you for the meal.</i>\" they grin.\n\n");
	switch (itype) {
		case useables.TIN_ORE:	AetherTwinsFoodMenuTin += 1;				break;
		case useables.COP_ORE:	AetherTwinsFoodMenuCopper += 1;				break;
		case useables.IRONORE:	AetherTwinsFoodMenuIron += 1;				break;
		case useables.S_INGOT:	AetherTwinsFoodMenuSilver += 1;				break;
		case useables.G_INGOT:	AetherTwinsFoodMenuGold += 1;				break;
		case useables.AMETIST:	AetherTwinsFoodMenuAmethyst += 1;			break;
		case useables.DIAMOND:	AetherTwinsFoodMenuDiamond += 1;			break;
		case useables.WT_BRAN:	AetherTwinsFoodMenuWorldTreeBranch += 1;	break;
		case useables.BRONZEB:	AetherTwinsFoodMenuBronze += 1;				break;
		case useables.MOONSTO:	AetherTwinsFoodMenuMoonstone += 1;			break;
		case useables.EBONING:	AetherTwinsFoodMenuEbonIngot += 1;			break;
		case useables.DARKSTI:	AetherTwinsFoodMenuDarksteelIngot += 1;		break;
		case useables.SRESIDUE:	AetherTwinsFoodMenuSoulResidue += 1;		break;
		case useables.AMEGEM:	AetherTwinsFoodMenuAmethystGem += 1;		break;
		case useables.TPAZGEM: AetherTwinsFoodMenuTopazGem += 1;			break;
		case useables.RBYGEM:	AetherTwinsFoodMenuRubyGem += 1;			break;
		case useables.EMDGEM:	AetherTwinsFoodMenuEmeraldGem += 1;			break;
		case useables.SAPPGEM:	AetherTwinsFoodMenuSapphireGem += 1;		break;
	}
	if (SceneLib.crafting.hasMaterial(itype) > 0) SceneLib.crafting.feedAetherTwinsMaterialFromOreBag(itype);
	else player.destroyItems(itype, 1);
	doNext(aethertwinsFollowersFeedMaterials, page);
	cheatTime(1/4);
}
public function aethertwinsFollowersFeedEquipment(itype:ItemType, page:Number):void {
	clearOutput();
	outputText("You deposit the item on the ground and approach the aether twins. As expected, the item begins to melt, turning into sludge as the twins zap it with some unknown magic. They grow something resembling magical teeth and start munching on the material. Before long, the item is fully assimilated into the twins, who seem to absorb some of its powers.\n\n");
	outputText("\"<i>Thank you for the meal.</i>\" they grin.\n\n");
	switch (itype) {
		case shields.BUCKLER:	AetherTwinsFoodMenuBuckler = true;				break;
		case shields.SPIL_SH:	AetherTwinsFoodMenuSpikeLShield = true;			break;
		case shields.MABRACE:	AetherTwinsFoodMenuManaBracer = true;			break;
		case shields.DRGNSHL:	AetherTwinsFoodMenuDragonShellShield = true;	break;
		case shields.SPIH_SH:	AetherTwinsFoodMenuSpikeHShield = true;			break;
		case weapons.S_GAUNT:	AetherTwinsFoodMenuSGauntlet = true;			break;
		case weapons.CLAWS:		AetherTwinsFoodMenuClaws = true;				break;
		case weapons.H_GAUNT:	AetherTwinsFoodMenuHGaunt = true;				break;
		case weapons.BFGAUNT:	AetherTwinsFoodMenuBFGauntlets = true;			break;
		case weapons.L_CLAWS:	AetherTwinsFoodMenuLustyClaws = true;			break;
		case weapons.DDAGGER:	AetherTwinsFoodMenuDualDaggers = true;			break;
		case weapons.TDAGGER:	AetherTwinsFoodMenuThrowingDagger = true;		break;
		case weapons.TRIDAG:	AetherTwinsFoodMenuTriDagger = true;			break;
		case weapons.L_DAGGR:	AetherTwinsFoodMenuLustyDagger = true;			break;
		case weapons.WDAGGER:	AetherTwinsFoodMenuWitchDagger = true;			break;
		case weapons.ANGSTD1:	AetherTwinsFoodMenuAngstDagger = true;			break;
		case weapons.MACE:		AetherTwinsFoodMenuMace = true;					break;
		case weapons.SPEAR:		AetherTwinsFoodMenuSpear = true;				break;
		case weapons.WHIP:		AetherTwinsFoodMenuWhip = true;					break;
		case weapons.WDBLADE:	AetherTwinsFoodMenuWardensBlade = true;			break;
		case weapons.LRAPIER:	AetherTwinsFoodMenuLustyRapier = true;			break;
		case weapons.TRASAXE:	AetherTwinsFoodMenuSoulTrainingAxe = true;		break;
		case weapons.WARHAMR:	AetherTwinsFoodMenuWarhammer = true;			break;
		case weapons.DARKSSP:	AetherTwinsFoodMenuDarksteelSpear = true;		break;
		case weapons.BFWHIP:	AetherTwinsFoodMenuBigFuckingWhip = true;		break;
		case weapons.WGSWORD:	AetherTwinsFoodMenuWardensGreatsword = true;	break;
		case weapons.KATANA:	AetherTwinsFoodMenuKatana = true;				break;
		case weapons.FRTAXE:	AetherTwinsFoodMenuFranciscaThrowingAxe = true;	break;
		case weapons.DARKSS1:	AetherTwinsFoodMenuDarksteelScythe = true;		break;
		case weapons.WDSTAFF:	AetherTwinsFoodMenuWardensStaff = true;			break;
	}
	player.destroyItems(itype, 1);
	doNext(aethertwinsFollowersFeedEquipments, page);
	cheatTime(1/4);
}

public function aethertwinsFollowersMorphMain(page:Number):void {
	clearOutput();
	outputText("\"<i>You want us to change into a different form? Wasn't the one we currently have good enough? Ahh, well... what other form do you want us to assume?</i>\"\n\n");
	menu();
	if (page == 1) {
		if (AetherTwinsShape == "Human-tier Gauntlets") addButtonDisabled(0, "HtGauntl", "They are currently in Human-tier Gauntlets form.");
		else addButton(0, "HtGauntl", aethertwinsFollowersMorphMainHumanTierGauntlets);
		if (AetherTwinsShape == "Sky-tier Gauntlets") addButtonDisabled(1, "StGauntl", "They are currently in Sky-tier Gauntlets form.");
		else addButton(1, "StGauntl", aethertwinsFollowersMorphMainSkyTierGauntlets);
		if (AetherTwinsFoodMenu2) {
			if (AetherTwinsShape == "Human-tier Dagger and Shield") addButtonDisabled(2, "HtDagger&Shield", "They are currently in Human-tier Dagger and Shield form.");
			else addButton(2, "HtDagger&Shield", aethertwinsFollowersMorphMainHumanTierSmallWeapons);
			if (AetherTwinsShape == "Human-tier Dual Daggers") addButtonDisabled(3, "HtDualDaggers", "They are currently in Human-tier Dual Daggers form.");
			else {
				if (player.hasPerk(PerkLib.DualWield)) addButton(3, "HtDualDaggers", aethertwinsFollowersMorphMainHumanTierDualSmallWeapons);
				else addButtonDisabled(3, "HtDualDaggers", "Without knowing how to Dual Wield weapons, you wouldn't be able to use this form of theirs.");
			}
		}
		else {
			addButtonDisabled(2, "???", "After the twins' third evolution.");
			addButtonDisabled(3, "???", "After the twins' third evolution.");
		}
		if (AetherTwinsFoodMenu3) {
			if (AetherTwinsShape == "Human-tier Sword and Shield") addButtonDisabled(5, "HtSword&Shield", "They are currently in Human-tier Sword and Shield form.");
			else addButton(5, "HtSword&Shield", aethertwinsFollowersMorphMainHumanTierMediumWeaponAndShield, "Sword", 1);
			if (AetherTwinsShape == "Human-tier Dual Swords") addButtonDisabled(6, "HtDualSwords", "They are currently in Human-tier Dual Swords form.");
			else {
				if (player.hasPerk(PerkLib.DualWield)) addButton(6, "HtDualSwords", aethertwinsFollowersMorphMainHumanTierDualMediumWeapons, "Sword", 1);
				else addButtonDisabled(6, "HtDualSwords", "Without knowing how to Dual Wield weapons, you wouldn't be able to use this form of theirs.");
			}
			if (AetherTwinsShape == "Human-tier Axe and Shield") addButtonDisabled(7, "HtAxe&Shield", "They are currently in Human-tier Axe and Shield form.");
			else addButton(7, "HtAxe&Shield", aethertwinsFollowersMorphMainHumanTierMediumWeaponAndShield, "Axe", 1);
			if (AetherTwinsShape == "Human-tier Dual Axes") addButtonDisabled(8, "HtDualAxes", "They are currently in Human-tier Dual Axes form.");
			else {
				if (player.hasPerk(PerkLib.DualWield)) addButton(8, "HtDualAxes", aethertwinsFollowersMorphMainHumanTierDualMediumWeapons, "Axe", 1);
				else addButtonDisabled(8, "HtDualAxes", "Without knowing how to Dual Wield weapons, you wouldn't be able to use this form of theirs.");
			}
			if (AetherTwinsShape == "Human-tier Rapier and Shield") addButtonDisabled(10, "HtRapier&Shield", "They are currently in Human-tier Rapier and Shield form.");
			else addButton(10, "HtRapier&Shield", aethertwinsFollowersMorphMainHumanTierMediumWeaponAndShield, "Rapier", 1);
			if (AetherTwinsShape == "Human-tier Dual Rapiers") addButtonDisabled(11, "HtDualRapiers", "They are currently in Human-tier Dual Rapiers form.");
			else {
				if (player.hasPerk(PerkLib.DualWield)) addButton(11, "HtDualRapiers", aethertwinsFollowersMorphMainHumanTierDualMediumWeapons, "Rapier", 1);
				else addButtonDisabled(11, "HtDualRapiers", "Without knowing how to Dual Wield weapons, you wouldn't be able to use this form of theirs.");
			}
			if (AetherTwinsShape == "Human-tier Spear and Shield") addButtonDisabled(12, "HtSpear&Shield", "They are currently in Human-tier Spear and Shield form.");
			else addButton(12, "HtSpear&Shield", aethertwinsFollowersMorphMainHumanTierMediumWeaponAndShield, "Spear", 1);
			if (AetherTwinsShape == "Human-tier Dual Spears") addButtonDisabled(13, "HtDualSpears", "They are currently in Human-tier Dual Spears form.");
			else {
				if (player.hasPerk(PerkLib.DualWield)) addButton(13, "HtDualSpears", aethertwinsFollowersMorphMainHumanTierDualMediumWeapons, "Spear", 1);
				else addButtonDisabled(13, "HtDualSpears", "Without knowing how to Dual Wield weapons, you wouldn't be able to use this form of theirs.");
			}
		}
		else {
			addButtonDisabled(5, "???", "After the twins' fourth evolution.");
			addButtonDisabled(6, "???", "After the twins' fourth evolution.");
			addButtonDisabled(7, "???", "After the twins' fourth evolution.");
			addButtonDisabled(8, "???", "After the twins' fourth evolution.");
			addButtonDisabled(10, "???", "After the twins' fourth evolution.");
			addButtonDisabled(11, "???", "After the twins' fourth evolution.");
			addButtonDisabled(12, "???", "After the twins' fourth evolution.");
			addButtonDisabled(13, "???", "After the twins' fourth evolution.");
		}
		addButton(4, "Next", aethertwinsFollowersMorphMain, page + 1);
		addButton(9, "Previous", aethertwinsFollowersMorphMain, page + 2);
	}
	if (page == 2) {
		if (AetherTwinsFoodMenu3) {
			if (AetherTwinsShape == "Human-tier Mace and Shield") addButtonDisabled(0, "HtMace&Shield", "They are currently in Human-tier Mace and Shield form.");
			else addButton(0, "HtMace&Shield", aethertwinsFollowersMorphMainHumanTierMediumWeaponAndShield, "Mace", 2);
			if (AetherTwinsShape == "Human-tier Dual Maces") addButtonDisabled(1, "HtDualMaces", "They are currently in Human-tier Dual Maces form.");
			else {
				if (player.hasPerk(PerkLib.DualWield)) addButton(1, "HtDualMaces", aethertwinsFollowersMorphMainHumanTierDualMediumWeapons, "Mace", 2);
				else addButtonDisabled(1, "HtDualMaces", "Without knowing how to Dual Wield weapons, you wouldn't be able to use this form of theirs.");
			}
			if (AetherTwinsShape == "Human-tier Whip and Shield") addButtonDisabled(2, "HtWhip&Shield", "They are currently in Human-tier Whip and Shield form.");
			else addButton(2, "HtWhip&Shield", aethertwinsFollowersMorphMainHumanTierMediumWeaponAndShield, "Whip", 2);
			if (AetherTwinsShape == "Human-tier Dual Whips") addButtonDisabled(3, "HtDualWhips", "They are currently in Human-tier Dual Whips form.");
			else {
				if (player.hasPerk(PerkLib.DualWield)) addButton(3, "HtDualWhips", aethertwinsFollowersMorphMainHumanTierDualMediumWeapons, "Whip", 2);
				else addButtonDisabled(3, "HtDualWhips", "Without knowing how to Dual Wield weapons, you wouldn't be able to use this form of theirs.");
			}
		}
		else {
			addButtonDisabled(0, "???", "After the twins' fourth evolution.");
			addButtonDisabled(1, "???", "After the twins' fourth evolution.");
			addButtonDisabled(2, "???", "After the twins' fourth evolution.");
			addButtonDisabled(3, "???", "After the twins' fourth evolution.");
		}
		if (AetherTwinsFoodMenu4) {
			if (AetherTwinsShape == "Human-tier Greatsword and Large Shield") addButtonDisabled(5, "HtGSword&LShield", "They are currently in Human-tier Greatsword and Large Shield form.");
			else addButton(5, "HtGSword&LShield", aethertwinsFollowersMorphMainHumanTierLargeWeaponAndShield, "Greatsword", 2);
			if (AetherTwinsShape == "Human-tier Dual Greatswords") addButtonDisabled(6, "HtDualGSwords", "They are currently in Human-tier Dual Greatswords form.");
			else {
				if (player.hasPerk(PerkLib.DualWield)) addButton(6, "HtDualGSwords", aethertwinsFollowersMorphMainHumanTierDualLargeWeapons, "Greatsword", 2);
				else addButtonDisabled(6, "HtDualGSwords", "Without knowing how to Dual Wield weapons, you wouldn't be able to use this form of theirs.");
			}
			if (AetherTwinsShape == "Human-tier Large Axe and Large Shield") addButtonDisabled(7, "HtLAxe&LShield", "They are currently in Human-tier Large Axe and Large Shield form.");
			else addButton(7, "HtLAxe&LShield", aethertwinsFollowersMorphMainHumanTierLargeWeaponAndShield, "Large Axe", 2);
			if (AetherTwinsShape == "Human-tier Dual Large Axes") addButtonDisabled(8, "HtDualLAxes", "They are currently in Human-tier Dual Large Axes form.");
			else {
				if (player.hasPerk(PerkLib.DualWield)) addButton(8, "HtDualLAxes", aethertwinsFollowersMorphMainHumanTierDualLargeWeapons, "Large Axe", 2);
				else addButtonDisabled(8, "HtDualLAxes", "Without knowing how to Dual Wield weapons, you wouldn't be able to use this form of theirs.");
			}
			if (AetherTwinsShape == "Human-tier Katana and Large Shield") addButtonDisabled(10, "HtKatana&LShield", "They are currently in Human-tier Katana and Large Shield form.");
			else addButton(10, "HtKatana&LShield", aethertwinsFollowersMorphMainHumanTierLargeWeaponAndShield, "Katana", 2);
			if (AetherTwinsShape == "Human-tier Dual Katanas") addButtonDisabled(11, "HtDualKatanas", "They are currently in Human-tier Dual Katanas form.");
			else {
				if (player.hasPerk(PerkLib.DualWield)) addButton(11, "HtDualKatanas", aethertwinsFollowersMorphMainHumanTierDualLargeWeapons, "Katana", 2);
				else addButtonDisabled(11, "HtDualKatanas", "Without knowing how to Dual Wield weapons, you wouldn't be able to use this form of theirs.");
			}
			if (AetherTwinsShape == "Human-tier Large Spear and Large Shield") addButtonDisabled(12, "HtLSpear&LShield", "They are currently in Human-tier Large Spear and Large Shield form.");
			else addButton(12, "HtLSpear&LShield", aethertwinsFollowersMorphMainHumanTierLargeWeaponAndShield, "Large Spear", 2);
			if (AetherTwinsShape == "Human-tier Dual Large Spears") addButtonDisabled(13, "HtDualLSpears", "They are currently in Human-tier Dual Large Spears form.");
			else {
				if (player.hasPerk(PerkLib.DualWield)) addButton(13, "HtDualLSpears", aethertwinsFollowersMorphMainHumanTierDualLargeWeapons, "Large Spear", 2);
				else addButtonDisabled(13, "HtDualLSpears", "Without knowing how to Dual Wield weapons, you wouldn't be able to use this form of theirs.");
			}
		}
		else {
			addButtonDisabled(5, "???", "After the twins' fifth evolution.");
			addButtonDisabled(6, "???", "After the twins' fifth evolution.");
			addButtonDisabled(7, "???", "After the twins' fifth evolution.");
			addButtonDisabled(8, "???", "After the twins' fifth evolution.");
			addButtonDisabled(10, "???", "After the twins' fifth evolution.");
			addButtonDisabled(11, "???", "After the twins' fifth evolution.");
			addButtonDisabled(12, "???", "After the twins' fifth evolution.");
			addButtonDisabled(13, "???", "After the twins' fifth evolution.");
		}
		addButton(4, "Next", aethertwinsFollowersMorphMain, page + 1);
		addButton(9, "Previous", aethertwinsFollowersMorphMain, page - 1);
	}
	if (page == 3) {
		if (AetherTwinsFoodMenu4) {
			if (AetherTwinsShape == "Human-tier Huge Warhammer and Large Shield") addButtonDisabled(0, "HtHWHam&LShield", "They are currently in Human-tier Huge Warhammer and Large Shield form.");
			else addButton(0, "HtHWHam&LShield", aethertwinsFollowersMorphMainHumanTierLargeWeaponAndShield, "Huge Warhammer", 2);
			if (AetherTwinsShape == "Human-tier Dual Huge Warhammers") addButtonDisabled(1, "HtDualHWHams", "They are currently in Human-tier Dual Huge Warhammers form.");
			else {
				if (player.hasPerk(PerkLib.DualWield)) addButton(1, "HtDualHWHams", aethertwinsFollowersMorphMainHumanTierDualLargeWeapons, "Huge Warhammer", 2);
				else addButtonDisabled(1, "HtDualHWHams", "Without knowing how to Dual Wield weapons, you wouldn't be able to use this form of theirs.");
			}
			if (AetherTwinsShape == "Human-tier Large Whip and Large Shield") addButtonDisabled(2, "HtLWhip&LShield", "They are currently in Human-tier Large Whip and Large Shield form.");
			else addButton(2, "HtLWhip&LShield", aethertwinsFollowersMorphMainHumanTierLargeWeaponAndShield, "Large Whip", 2);
			if (AetherTwinsShape == "Human-tier Dual Large Whips") addButtonDisabled(3, "HtDualLWhips", "They are currently in Human-tier Dual Large Whips form.");
			else {
				if (player.hasPerk(PerkLib.DualWield)) addButton(3, "HtDualLWhips", aethertwinsFollowersMorphMainHumanTierDualLargeWeapons, "Large Whip", 2);
				else addButtonDisabled(3, "HtDualLWhips", "Without knowing how to Dual Wield weapons, you wouldn't be able to use this form of theirs.");
			}
			if (AetherTwinsShape == "Human-tier Large Scythe and Large Shield") addButtonDisabled(5, "HtLScythe&LShield", "They are currently in Human-tier Large Scythe and Large Shield form.");
			else addButton(5, "HtLScythe&LShield", aethertwinsFollowersMorphMainHumanTierLargeWeaponAndShield, "Large Scythe", 2);
			if (AetherTwinsShape == "Human-tier Dual Large Scythes") addButtonDisabled(6, "HtDualLScythes", "They are currently in Human-tier Dual Large Scythes form.");
			else {
				if (player.hasPerk(PerkLib.DualWield)) addButton(6, "HtDualLScythes", aethertwinsFollowersMorphMainHumanTierDualLargeWeapons, "Large Scythe", 2);
				else addButtonDisabled(6, "HtDualLScythes", "Without knowing how to Dual Wield weapons, you wouldn't be able to use this form of theirs.");
			}
			if (AetherTwinsShape == "Human-tier Large Staff and Large Shield") addButtonDisabled(7, "HtLStaff&LShield", "They are currently in Human-tier Large Staff and Large Shield form.");
			else addButton(7, "HtLStaff&LShield", aethertwinsFollowersMorphMainHumanTierLargeWeaponAndShield, "Large Staff", 2);
			if (AetherTwinsShape == "Human-tier Dual Large Staffs") addButtonDisabled(8, "HtDualLStaffs", "They are currently in Human-tier Dual Large Staffs form.");
			else {
				if (player.hasPerk(PerkLib.DualWield)) addButton(8, "HtDualLStaffs", aethertwinsFollowersMorphMainHumanTierDualLargeWeapons, "Large Staff", 2);
				else addButtonDisabled(8, "HtDualLStaffs", "Without knowing how to Dual Wield weapons, you wouldn't be able to use this form of theirs.");
			}
		}
		else {
			addButtonDisabled(0, "???", "After the twins' fifth evolution.");
			addButtonDisabled(1, "???", "After the twins' fifth evolution.");
			addButtonDisabled(2, "???", "After the twins' fifth evolution.");
			addButtonDisabled(3, "???", "After the twins' fifth evolution.");
			addButtonDisabled(5, "???", "After the twins' fifth evolution.");
			addButtonDisabled(6, "???", "After the twins' fifth evolution.");
			addButtonDisabled(7, "???", "After the twins' fifth evolution.");
			addButtonDisabled(8, "???", "After the twins' fifth evolution.");
		}
		addButton(4, "Next", aethertwinsFollowersMorphMain, page - 2);
		addButton(9, "Previous", aethertwinsFollowersMorphMain, page - 1);
	}
	addButton(14, "Back", aethertwinsFollowers);
}
public function aethertwinsFollowersMorphMainHumanTierGauntlets():void {
	clearOutput();
	outputText("\"<i>So, you like our Human-tier gauntlets form? It may not be as much fun as the other forms, but we can assume this one,</i>\" they reply. After a moment, both of their shapes become less defined and more fluid. Slowly, they reform into a pair of medium-sized gauntlets that cover your hands and forearms, complete with sharp claws.");
	AetherTwinsShape = "Human-tier Gauntlets";
	if (player.statusEffectv1(StatusEffects.AetherTwins1) != 0) player.changeStatusValue(StatusEffects.AetherTwins1, 1, 0);
	if (player.statusEffectv2(StatusEffects.AetherTwins1) != 5) player.changeStatusValue(StatusEffects.AetherTwins1, 2, 5);
	doNext(aethertwinsFollowersMorphMain, 1);
	cheatTime(1/6);
}
public function aethertwinsFollowersMorphMainSkyTierGauntlets():void {
	clearOutput();
	outputText("\"<i>So, you like our Sky-tier gauntlets form? It may not be as much fun as the other forms, but we can assume this one,</i>\" they reply. After a moment, both of their shapes become less defined and more fluid. Slowly, they reform into a larger version of BF gauntlets, with much sharper claws and spikes similar to those on a spiked shield growing all over the upper sections of the gauntlets.\n\n");
	AetherTwinsShape = "Sky-tier Gauntlets";
	if (player.statusEffectv1(StatusEffects.AetherTwins1) != 0) player.changeStatusValue(StatusEffects.AetherTwins1, 1, 0);
	if (player.statusEffectv2(StatusEffects.AetherTwins1) != 15) player.changeStatusValue(StatusEffects.AetherTwins1, 2, 15);
	doNext(aethertwinsFollowersMorphMain, 1);
	cheatTime(1/6);
}
public function aethertwinsFollowersMorphMainHumanTierSmallWeapons():void {
	clearOutput();
	outputText("\"<i>So, you liked our Human-tier Dagger and Shield form? It may not be as much fun as other forms, but we can assume this one,</i>\" they reply. After a moment, both of their shapes become less defined and more fluid. Slowly, they reform into a Medium-sized Dagger and Small Shield.\n\n");
	AetherTwinsShape = "Human-tier Dagger and Shield";
	if (player.statusEffectv1(StatusEffects.AetherTwins1) != 20) player.changeStatusValue(StatusEffects.AetherTwins1, 1, 20);
	if (player.statusEffectv2(StatusEffects.AetherTwins1) != 17) player.changeStatusValue(StatusEffects.AetherTwins1, 2, 17);
	doNext(aethertwinsFollowersMorphMain, 1);
	cheatTime(1/6);
}
public function aethertwinsFollowersMorphMainHumanTierDualSmallWeapons():void {
	clearOutput();
	outputText("\"<i>So, you liked our Human-tier Dual Daggers form? It may not be as much fun as other forms, but we can assume this one,</i>\" they reply. After a moment, both of their shapes become less defined and more fluid. Slowly, they reform into a pair of Medium-sized Daggers.\n\n");
	AetherTwinsShape = "Human-tier Dual Daggers";
	if (player.statusEffectv1(StatusEffects.AetherTwins1) != 20) player.changeStatusValue(StatusEffects.AetherTwins1, 1, 20);
	if (player.statusEffectv2(StatusEffects.AetherTwins1) != 7) player.changeStatusValue(StatusEffects.AetherTwins1, 2, 7);
	doNext(aethertwinsFollowersMorphMain, 1);
	cheatTime(1/6);
}
public function aethertwinsFollowersMorphMainHumanTierMediumWeaponAndShield(type:String, page:Number):void {
	clearOutput();
	outputText("\"<i>So, you liked our Human-tier "+type+" and Shield form? It may not be as much fun as other forms, but we can assume this one,</i>\" they reply. After a moment, both of their shapes become less defined and more fluid. Slowly, they reform into a Medium-sized "+type+" and Medium Shield.\n\n");
	AetherTwinsShape = "Human-tier "+type+" and Shield";
	if (player.statusEffectv1(StatusEffects.AetherTwins1) != 45) player.changeStatusValue(StatusEffects.AetherTwins1, 1, 45);
	if (player.statusEffectv2(StatusEffects.AetherTwins1) != 34) player.changeStatusValue(StatusEffects.AetherTwins1, 2, 34);
	doNext(aethertwinsFollowersMorphMain, page);
	cheatTime(1/6);
}
public function aethertwinsFollowersMorphMainHumanTierDualMediumWeapons(type:String, page:Number):void {
	clearOutput();
	outputText("\"<i>So, you liked our Human-tier Dual "+type+"s form? It may not be as much fun as other forms, but we can assume this one,</i>\" they reply. After a moment, both of their shapes become less defined and more fluid. Slowly, they reform into a pair of Medium-sized "+type+"s.\n\n");
	AetherTwinsShape = "Human-tier Dual "+type+"s";
	if (player.statusEffectv1(StatusEffects.AetherTwins1) != 45) player.changeStatusValue(StatusEffects.AetherTwins1, 1, 45);
	if (player.statusEffectv2(StatusEffects.AetherTwins1) != 7) player.changeStatusValue(StatusEffects.AetherTwins1, 2, 7);
	doNext(aethertwinsFollowersMorphMain, page);
	cheatTime(1/6);
}
public function aethertwinsFollowersMorphMainHumanTierLargeWeaponAndShield(type:String, page:Number):void {
	clearOutput();
	outputText("\"<i>So, you liked our Human-tier "+type+" and Large Shield form? It may not be as much fun as other forms, but we can assume this one,</i>\" they reply. After a moment, both of their shapes become less defined and more fluid. Slowly, they reform into a Medium-sized "+type+" and Large Shield.\n\n");
	AetherTwinsShape = "Human-tier "+type+" and Shield";
	if (player.statusEffectv1(StatusEffects.AetherTwins1) != 45) player.changeStatusValue(StatusEffects.AetherTwins1, 1, 151);
	if (player.statusEffectv2(StatusEffects.AetherTwins1) != 58) player.changeStatusValue(StatusEffects.AetherTwins1, 2, 58);
	doNext(aethertwinsFollowersMorphMain, page);
	cheatTime(1/6);
}
public function aethertwinsFollowersMorphMainHumanTierDualLargeWeapons(type:String, page:Number):void {
	clearOutput();
	outputText("\"<i>So, you liked our Human-tier Dual "+type+"s form? It may not be as much fun as other forms, but we can assume this one,</i>\" they reply. After a moment, both of their shapes become less defined and more fluid. Slowly, they reform into a pair of Medium-sized "+type+"s.\n\n");
	AetherTwinsShape = "Human-tier Dual "+type+"s";
	if (player.statusEffectv1(StatusEffects.AetherTwins1) != 45) player.changeStatusValue(StatusEffects.AetherTwins1, 1, 151);
	if (player.statusEffectv2(StatusEffects.AetherTwins1) != 7) player.changeStatusValue(StatusEffects.AetherTwins1, 2, 7);
	doNext(aethertwinsFollowersMorphMain, page);
	cheatTime(1/6);
}

public function aethertwinsFollowersEvolutionsMain():void {
	menu();
	if (AetherTwinsFoodMenuBuckler && AetherTwinsFoodMenuSGauntlet && AetherTwinsFoodMenuClaws && AetherTwinsTalkMenu < 1) addButton(0, "HtGauntl", aethertwinsFollowersEvolutionsToHumanTierGauntlets);
	else if (AetherTwinsTalkMenu > 0) addButtonDisabled(0, "HtGauntl", "They have already unlocked the Human-tier Gauntlets form.");
	else addButtonDisabled(0, "HtGauntl", "They haven't consumed enough materials to evolve into this form yet.");
	if (AetherTwinsFoodMenuSpikeLShield && AetherTwinsFoodMenuHGaunt && AetherTwinsFoodMenuBFGauntlets && AetherTwinsFoodMenuLustyClaws && AetherTwinsFoodMenuTin == 2 && AetherTwinsFoodMenuCopper == 2 && AetherTwinsFoodMenuIron == 2 && AetherTwinsFoodMenuSilver == 2 && AetherTwinsFoodMenuGold == 2 && !AetherTwinsFoodMenu1) addButton(1, "StGauntl", aethertwinsFollowersEvolutionsToSkyTierGauntlets);
	else if (AetherTwinsFoodMenu1) addButtonDisabled(1, "StGauntl", "They have already unlocked the Sky-tier Gauntlets form.");
	else addButtonDisabled(1, "StGauntl", "They haven't consumed enough materials to evolve into this form yet.");
	if (AetherTwinsFoodMenuManaBracer && AetherTwinsFoodMenuDualDaggers && AetherTwinsFoodMenuThrowingDagger && AetherTwinsFoodMenuTriDagger && AetherTwinsFoodMenuLustyDagger && AetherTwinsFoodMenuWitchDagger && AetherTwinsFoodMenuAngstDagger
	&& AetherTwinsFoodMenuTin == 4 && AetherTwinsFoodMenuCopper == 4 && AetherTwinsFoodMenuIron == 4 && AetherTwinsFoodMenuSilver == 4 && AetherTwinsFoodMenuGold == 4 && AetherTwinsFoodMenuAmethyst == 2 && AetherTwinsFoodMenuDiamond == 2 && !AetherTwinsFoodMenu2) addButton(2, "HtDagger&Shield", aethertwinsFollowersEvolutionsToHumanTierSmallWeapons);
	else if (AetherTwinsFoodMenu2) addButtonDisabled(2, "HtDagger&Shield", "They have already unlocked the Human-tier Dagger and Shield form.");
	else addButtonDisabled(2, "HtDagger&Shield", "They haven't consumed enough materials to evolve into this form yet.");
	if (AetherTwinsFoodMenuDragonShellShield && AetherTwinsFoodMenuMace && AetherTwinsFoodMenuSpear && AetherTwinsFoodMenuWhip && AetherTwinsFoodMenuWardensBlade && AetherTwinsFoodMenuLustyRapier && AetherTwinsFoodMenuSoulTrainingAxe
	&& AetherTwinsFoodMenuTin == 12 && AetherTwinsFoodMenuCopper == 12 && AetherTwinsFoodMenuIron == 12 && AetherTwinsFoodMenuSilver == 12 && AetherTwinsFoodMenuGold == 12
	&& AetherTwinsFoodMenuAmethyst == 4 && AetherTwinsFoodMenuDiamond == 4 && AetherTwinsFoodMenuWorldTreeBranch == 4 && AetherTwinsFoodMenuBronze == 4 && !AetherTwinsFoodMenu3) addButton(3, "HtSword&Shield", aethertwinsFollowersEvolutionsToHumanTierMediumWeapons);
	else if (AetherTwinsFoodMenu3) addButtonDisabled(3, "HtSword&Shield", "They have already unlocked the Human-tier Sword and Shield form.");
	else addButtonDisabled(3, "HtSword&Shield", "They haven't consumed enough materials to evolve into this form yet.");
	if (AetherTwinsFoodMenuSpikeHShield && AetherTwinsFoodMenuWarhammer && AetherTwinsFoodMenuDarksteelSpear && AetherTwinsFoodMenuBigFuckingWhip && AetherTwinsFoodMenuWardensGreatsword && AetherTwinsFoodMenuKatana && AetherTwinsFoodMenuFranciscaThrowingAxe && AetherTwinsFoodMenuDarksteelScythe && AetherTwinsFoodMenuWardensStaff
	&& AetherTwinsFoodMenuTin == 20 && AetherTwinsFoodMenuCopper == 20 && AetherTwinsFoodMenuIron == 20 && AetherTwinsFoodMenuSilver == 20 && AetherTwinsFoodMenuGold == 20
	&& AetherTwinsFoodMenuAmethyst == 6 && AetherTwinsFoodMenuDiamond == 6 && AetherTwinsFoodMenuWorldTreeBranch == 6 && AetherTwinsFoodMenuBronze == 6 && AetherTwinsFoodMenuDarksteelIngot == 4 && AetherTwinsFoodMenuSoulResidue == 4 && !AetherTwinsFoodMenu4) addButton(5, "HtLSword&LShield", aethertwinsFollowersEvolutionsToHumanTierLargeWeapons);
	else if (AetherTwinsFoodMenu4) addButtonDisabled(5, "HtLSword&LShield", "They have already unlocked the Human-tier Greatsword and Large Shield form.");
	else addButtonDisabled(5, "HtLSword&LShield", "They haven't consumed enough materials to evolve into this form yet.");
	addButton(14, "Back", aethertwinsFollowers);
}
private function aethertwinsFollowersEvolutionsToHumanTierGauntlets():void {
	clearOutput();
	outputText("\"<i>Woohoo, we're evolving!</i>\" they exclaim. \"<i>We're going Faster, Harder, Better, Stronger... Curvier!!!</i>\"\n\n");
	outputText("<b>The Aether Twins' base form has evolved, unlocking some of their sealed memories.</b>\n\n");
	player.createStatusEffect(StatusEffects.AetherTwins1, 0, 5, 0, 0);
	AetherTwinsShape = "Human-tier Gauntlets";
	AetherTwinsFoodMenuTin = 0;
	AetherTwinsFoodMenuTinCap = 2;
	AetherTwinsFoodMenuCopper = 0;
	AetherTwinsFoodMenuCopperCap = 2;
	AetherTwinsFoodMenuIron = 0;
	AetherTwinsFoodMenuIronCap = 2;
	AetherTwinsFoodMenuSilver = 0;
	AetherTwinsFoodMenuSilverCap = 2;
	AetherTwinsFoodMenuGold = 0;
	AetherTwinsFoodMenuGoldCap = 2;
	AetherTwinsTalkMenu = 1;
	doNext(aethertwinsFollowers);
	cheatTime(1/6);
}
private function aethertwinsFollowersEvolutionsToSkyTierGauntlets():void {
	clearOutput();
	outputText("\"<i>Woohoo, it's that feeling again... We're evolving again...</i>\" they exclaim. \"<i>We're going Faster, Harder, Better, Stronger!!!</i>\"\n\n");
	outputText("<b>The Aether Twins' base form has evolved a second time, unlocking the option to switch between their current form and their pre-evolution form.</b>\n\n");
	player.addStatusValue(StatusEffects.AetherTwins1, 2, 10);
	AetherTwinsShape = "Sky-tier Gauntlets";
	AetherTwinsFoodMenu1 = true;
	AetherTwinsFoodMenuTin -= 2;
	AetherTwinsFoodMenuTinCap += 2;
	AetherTwinsFoodMenuCopper -= 2;
	AetherTwinsFoodMenuCopperCap += 2;
	AetherTwinsFoodMenuIron -= 2;
	AetherTwinsFoodMenuIronCap += 2;
	AetherTwinsFoodMenuSilver -= 2;
	AetherTwinsFoodMenuSilverCap += 2;
	AetherTwinsFoodMenuGold -= 2;
	AetherTwinsFoodMenuGoldCap += 2;
	AetherTwinsFoodMenuAmethyst = 0;
	AetherTwinsFoodMenuAmethystCap = 2;
	AetherTwinsFoodMenuDiamond = 0;
	AetherTwinsFoodMenuDiamondCap = 2;
	doNext(aethertwinsFollowersMorphMain, 1);
	cheatTime(1/6);
}
private function aethertwinsFollowersEvolutionsToHumanTierSmallWeapons():void {
	clearOutput();
	outputText("\"<i>Woohoo, it's that feeling again... We're evolving once more...</i>\" they exclaim. \"<i>We're going Faster, Harder, Better, Stronger, Sharper!!!</i>\"\n\n");
	player.addStatusValue(StatusEffects.AetherTwins1, 1, 19);
	player.addStatusValue(StatusEffects.AetherTwins1, 2, 2);
	AetherTwinsShape = "Human-tier Dagger and Shield";
	AetherTwinsFoodMenu2 = true;
	AetherTwinsFoodMenuTin -= 4;
	AetherTwinsFoodMenuTinCap += 8;
	AetherTwinsFoodMenuCopper -= 4;
	AetherTwinsFoodMenuCopperCap += 8;
	AetherTwinsFoodMenuIron -= 4;
	AetherTwinsFoodMenuIronCap += 8;
	AetherTwinsFoodMenuSilver -= 4;
	AetherTwinsFoodMenuSilverCap += 8;
	AetherTwinsFoodMenuGold -= 4;
	AetherTwinsFoodMenuGoldCap += 8;
	AetherTwinsFoodMenuAmethyst -= 2;
	AetherTwinsFoodMenuAmethystCap += 2;
	AetherTwinsFoodMenuDiamond -= 2;
	AetherTwinsFoodMenuDiamondCap += 2;
	AetherTwinsFoodMenuWorldTreeBranch = 0;
	AetherTwinsFoodMenuWorldTreeBranchCap = 4;
	AetherTwinsFoodMenuBronze = 0;
	AetherTwinsFoodMenuBronzeCap = 4;
	AetherTwinsFoodMenuMoonstone = 0;
	AetherTwinsFoodMenuMoonstoneCap = 4;
	AetherTwinsFoodMenuEbonIngot = 0;
	AetherTwinsFoodMenuEbonIngotCap = 4;
	doNext(aethertwinsFollowersMorphMain, 1);
	cheatTime(1/6);
}
private function aethertwinsFollowersEvolutionsToHumanTierMediumWeapons():void {
	clearOutput();
	outputText("\"<i>Woohoo it's happening feeling again... We're evolving once more...</i>\" they exclaim. \"<i>We're going Faster Harder Better Stronger Sharper Bigger!!!</i>\"\n\n");
	player.addStatusValue(StatusEffects.AetherTwins1, 1, 25);
	player.addStatusValue(StatusEffects.AetherTwins1, 2, 17);
	AetherTwinsShape = "Human-tier Sword and Shield";
	AetherTwinsFoodMenu3 = true;
	AetherTwinsFoodMenuTin -= 12;
	AetherTwinsFoodMenuTinCap += 8;
	AetherTwinsFoodMenuCopper -= 12;
	AetherTwinsFoodMenuCopperCap += 8;
	AetherTwinsFoodMenuIron -= 12;
	AetherTwinsFoodMenuIronCap += 8;
	AetherTwinsFoodMenuSilver -= 12;
	AetherTwinsFoodMenuSilverCap += 8;
	AetherTwinsFoodMenuGold -= 12;
	AetherTwinsFoodMenuGoldCap += 8;
	AetherTwinsFoodMenuAmethyst -= 4;
	AetherTwinsFoodMenuAmethystCap += 2;
	AetherTwinsFoodMenuDiamond -= 4;
	AetherTwinsFoodMenuDiamondCap += 2;
	AetherTwinsFoodMenuWorldTreeBranch -= 4;
	AetherTwinsFoodMenuWorldTreeBranchCap += 2;
	AetherTwinsFoodMenuBronze -= 4;
	AetherTwinsFoodMenuBronzeCap += 2;
	AetherTwinsFoodMenuDarksteelIngot = 0;
	AetherTwinsFoodMenuDarksteelIngotCap = 4;
	AetherTwinsFoodMenuSoulResidue = 0;
	AetherTwinsFoodMenuSoulResidueCap = 4;
	doNext(aethertwinsFollowersMorphMain, 1);
	cheatTime(1/6);
}
private function aethertwinsFollowersEvolutionsToHumanTierLargeWeapons():void {
	clearOutput();
	outputText("\"<i>Woohoo it's happening feeling again... We're evolving once more...</i>\" they exclaim. \"<i>We're going Faster Harder Better Stronger Sharper Bigger Curvier!!!</i>\"\n\n");
	player.addStatusValue(StatusEffects.AetherTwins1, 1, 0);
	player.addStatusValue(StatusEffects.AetherTwins1, 2, 24);
	AetherTwinsShape = "Human-tier Greatsword and Large Shield";
	AetherTwinsFoodMenu4 = true;
	AetherTwinsFoodMenuTin -= 20;
	AetherTwinsFoodMenuTinCap += 10;
	AetherTwinsFoodMenuCopper -= 20;
	AetherTwinsFoodMenuCopperCap += 10;
	AetherTwinsFoodMenuIron -= 20;
	AetherTwinsFoodMenuIronCap += 10;
	AetherTwinsFoodMenuSilver -= 20;
	AetherTwinsFoodMenuSilverCap += 10;
	AetherTwinsFoodMenuGold -= 20;
	AetherTwinsFoodMenuGoldCap += 10;
	AetherTwinsFoodMenuAmethyst -= 6;
	AetherTwinsFoodMenuAmethystCap += 4;
	AetherTwinsFoodMenuDiamond -= 6;
	AetherTwinsFoodMenuDiamondCap += 4;
	AetherTwinsFoodMenuWorldTreeBranch -= 6;
	AetherTwinsFoodMenuWorldTreeBranchCap += 4;
	AetherTwinsFoodMenuBronze -= 6;
	AetherTwinsFoodMenuBronzeCap += 4;
	AetherTwinsFoodMenuMoonstone -= 4;
	AetherTwinsFoodMenuMoonstoneCap += 6;
	AetherTwinsFoodMenuEbonIngot -= 4;
	AetherTwinsFoodMenuEbonIngotCap += 6;
	AetherTwinsFoodMenuDarksteelIngot -= 4;
	AetherTwinsFoodMenuDarksteelIngotCap += 6;
	AetherTwinsFoodMenuSoulResidue -= 4;
	AetherTwinsFoodMenuSoulResidueCap += 6;
	AetherTwinsFoodMenuAmethystGem = 0;
	AetherTwinsFoodMenuAmethystGemCap = 4;
	AetherTwinsFoodMenuTopazGem = 0;
	AetherTwinsFoodMenuTopazGemCap = 4;
	AetherTwinsFoodMenuRubyGem = 0;
	AetherTwinsFoodMenuRubyGemCap = 4;
	AetherTwinsFoodMenuEmeraldGem = 0;
	AetherTwinsFoodMenuEmeraldGemCap = 4;
	AetherTwinsFoodMenuSapphireGem = 0;
	AetherTwinsFoodMenuSapphireGemCap = 4;
	doNext(aethertwinsFollowersMorphMain, 2);
	cheatTime(1/6);
}/*
private function aethertwinsFollowersEvolutionsToSkyTierGauntlets():void {
	clearOutput();
	outputText("\"<i>Woohoo it's happening feeling again... We're evolving once more...</i>\" they exclaim. \"<i>We're going Faster Harder Better Stronger Sharper Bigger Curvier Sexier!!!</i>\"\n\n");
	evo to massive sized weapon(s) form(s)
	doNext(aethertwinsFollowersMorphMain, 1);
	cheatTime(1/6);
}*/

private function takeAetherD():void {
	clearOutput();
	var item:Weapon = player.setWeapon(weapons.AETHERD); //Item is now the player's old weapon
	if (item == null) {
		// failed to equip
		doNext(aethertwinsFollowers);
		return
	}
	if (flags[kFLAGS.AETHER_DEXTER_TWIN_AT_CAMP] < 2) flags[kFLAGS.AETHER_DEXTER_TWIN_AT_CAMP] = 2;
	inventory.takeItem(item, aethertwinsFollowers);
}
private function takeAetherS():void {
	clearOutput();
	var item:Shield = player.setShield(shields.AETHERS); //Item is now the player's old shield
	if (item == null) {
		// failed to equip
		doNext(aethertwinsFollowers);
		return
	}
	if (flags[kFLAGS.AETHER_SINISTER_TWIN_AT_CAMP] < 2) flags[kFLAGS.AETHER_SINISTER_TWIN_AT_CAMP] = 2;
	inventory.takeItem(item, aethertwinsFollowers);
}
	}
}