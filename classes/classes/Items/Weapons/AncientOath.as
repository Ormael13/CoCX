package classes.Items.Weapons
{
import classes.Items.IELib;
import classes.Items.Weapon;
import classes.PerkLib;
import classes.EventParser;
import classes.TimeAwareInterface;

	public class AncientOath extends Weapon implements TimeAwareInterface {
        //Implementation of TimeAwareInterface
        //Recalculate Wizard's multiplier every hour
		public function timeChange():Boolean
		{
			updateWizardsMult();
			return false;
		}
	
		public function timeChangeLarge():Boolean {
            updateWizardsMult();
			return false;
		}
		
        //Normal weapon stuff
		public function AncientOath() 
		{
			super("AncientOath", "AncientOath", "AncientOath", "an AncientOath", "bonk", 180, 86400,
					"A massive staff made from a bough of the goddess Marae tree. It channels green magic. Increase in potency with purity. (+500% spell cost, spellpower bonus scales with purity, increase life healed from spells and damage by 25%)",
					WT_STAFF, WSZ_MASSIVE);
			withBuff('spellpower', +2.5);
			withTags(W_MGWRATH, I_LEGENDARY, W_PURE_TYPE);
			withEffect(IELib.AttackBonus_Purity,1/10);
			withEffect(IELib.ScaleAttack_Str,60);
			EventParser.timeAwareClassAdd(this);
		}

		public function calcWizardsMult():Number {
			var multadd:Number = 2.5;
            if (game && game.player) multadd += (game.player.playerCorruption2() - game.player.playerCorruption()) * 0.0125;
			return multadd;
		}

        private static var lastCor:Number = 200;

        public function updateWizardsMult():void {
            if (game.player.playerCorruption() != lastCor) {
				_buffs['spellpower'] = calcWizardsMult();
                if (game.player.weapon == game.weapons.ANCIENTO) {
                    //re-requip to update player's perk
	                var slot:int = game.player.slotOfEquippedItem(this);
                    afterUnequip(false, slot);
                    afterEquip(false, slot);
                }
            }
            lastCor = game.player.playerCorruption();
        }

        override public function get descBase():String {
            if (game && game.player)
                return _description + (
                    game.player.cor > 50 ? "\n\nYour demonic aura almost breaks the flow of energy inside the staff, decreasing its power!\n" :
                    game.player.cor > 0 ? "\n\nYour corrupted aura interrupts your connection with the staff, decreasing its power.\n" :
                    game.player.cor > -50 ? "\n\nYour aura slightly distorts the staff's energy flow, not allowing you to use its full power.\n" :
                    "\n\nYour pure energy flows through the staff, empowering it!\n");
            else
                return _description;
        }

		override public function get description():String {
			updateWizardsMult(); //To display *correct* values
			return super.description;
		}
	}
}
