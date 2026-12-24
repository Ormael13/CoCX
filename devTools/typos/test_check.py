import io
import unittest
from contextlib import redirect_stdout
from unittest.mock import patch

import check


class SpellingTests(unittest.TestCase):
    def run_diff(self, path, changes):
        diff = f'diff --git a/{path} b/{path}\n--- a/{path}\n+++ b/{path}\n{changes}'
        output = io.StringIO()
        with patch.object(check, 'git', side_effect=['tree', diff]), redirect_stdout(output):
            status = check.check('HEAD')
        return status, output.getvalue()

    def test_voice_is_local_and_does_not_hide_other_typos(self):
        changes = '@@ -0,0 +7,2 @@\n+outputText("Someting");\n+outputText("pernament");'
        status, report = self.run_diff('classes/classes/Scenes/NPCs/ZenjiScenes.as', changes)
        self.assertEqual(status, 1)
        self.assertNotIn('Someting', report)
        self.assertIn('ZenjiScenes.as:8: pernament -> permanent', report)
        _, other = self.run_diff('classes/classes/MainMenu.as', changes)
        self.assertIn('MainMenu.as:7: Someting', other)

    def test_xml_voice(self):
        status, report = self.run_diff('content/coc/NPC/teladreshops.xml',
                                       '@@ -0,0 +1 @@\n+<i>Thiss dissplay</i>')
        self.assertEqual(status, 0, report)

    def test_existing_typo_and_new_duplicate(self):
        old = '@@ -1 +1 @@\n-outputText("teh");\n+outputText("teh tree");'
        status, report = self.run_diff('scene.as', old)
        self.assertEqual(status, 0, report)
        status, report = self.run_diff('scene.as', old.replace('tree', 'teh tree'))
        self.assertEqual(status, 1)
        self.assertEqual(report.count('teh ->'), 1)

    def test_removed_word_does_not_mask_another_hunk(self):
        changes = '@@ -1 +1 @@\n-teh\n+the\n@@ -12 +12 @@\n+teh'
        status, report = self.run_diff('notes.md', changes)
        self.assertEqual(status, 1)
        self.assertIn('notes.md:12: teh', report)

    def test_internal_keys_are_not_display_text(self):
        line = 'mk("Strenght of stone", "Strength of stone"); // "teh"'
        self.assertEqual(check.prose('PerkLib.as', line), 'Strength of stone')
        self.assertEqual(check.prose('scene.as', 'images.showImage("teh");'), '')
        self.assertEqual(check.prose('scene.as', 'favbd(bd, "Evrywhere And Nowhere");'), '')

    def test_exact_exceptions_do_not_hide_standalone_typos(self):
        changes = ('@@ -0,0 +1,2 @@\n+outputText("FoM, TwFoD, Roleplay2nd, SOMEthing");'
                   '\n+outputText("predictions fo ascension");')
        status, report = self.run_diff('scene.as', changes)
        self.assertEqual(status, 1)
        self.assertNotIn('scene.as:1:', report)
        self.assertIn('scene.as:2: fo ->', report)

    def test_prose_extraction(self):
        line = r'''teh("First.\n\"Hi\" [teh] <b>next</b>", 'last'); // "teh"'''
        self.assertEqual(check.prose('scene.as', line).split(), ['First.', 'Hi', 'next', 'last'])


if __name__ == '__main__':
    unittest.main()
