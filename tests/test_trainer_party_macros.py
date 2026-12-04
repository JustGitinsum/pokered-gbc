import subprocess
import tempfile
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
MACROS = 'INCLUDE "data/trainers/macros.asm"\nSECTION "test", ROMX, BANK[1]\nTestParty:\n\ttrainer_group\n'


def assemble(source, output):
    asm = output.with_suffix(".asm")
    obj = output.with_suffix(".o")
    asm.write_text(MACROS + source, encoding="utf-8")
    result = subprocess.run(
        ["rgbasm", "-Q8", "-P", "includes.asm", "-o", str(obj), str(asm)],
        cwd=ROOT, capture_output=True, text=True,
    )
    if result.returncode == 0:
        subprocess.run(["rgblink", "-o", str(output), str(obj)], cwd=ROOT, check=True)
    return result


class TrainerPartyMacrosTest(unittest.TestCase):
    def test_custom_and_default_mon_data(self):
        source = """
	def_trainer 1
	tr_mon 50, RHYDON
		tr_moves POUND, SCRATCH
		tr_dvs 15, 1, 10, 2
		tr_stat_exp 0, 1, 16, 256, 1024, 65535
	tr_mon 10, KANGASKHAN
		tr_move 3, TACKLE
	tr_mon 9, NIDORAN_M
	end_trainer
"""
        expected = bytes([
            30,
            50 | 0x80, 1, 13, 1, 10, 0, 0, 0xf1, 0xa2,
            0, 0, 0, 1, 0, 16, 1, 0, 4, 0, 255, 255,
            10 | 0x80, 2, 2, 0, 0, 33, 0,
            9, 3,
        ])
        with tempfile.TemporaryDirectory() as tmp:
            rom = Path(tmp) / "test.gb"
            result = assemble(source, rom)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertEqual(rom.read_bytes()[0x4000:0x4000 + len(expected)], expected)

    def test_invalid_data_is_rejected(self):
        cases = [
            ("tr_mon 0, RHYDON", "Invalid trainer Pokemon level"),
            ("tr_mon 50, NO_MON", "Invalid trainer Pokemon species"),
            ("tr_mon 50, -1", "Invalid trainer Pokemon species"),
            ("tr_mon 50, $ff", "Invalid trainer Pokemon species"),
            ("tr_mon 50, NUM_POKEMON_INDEXES + 1", "Invalid trainer Pokemon species"),
            ("tr_mon 50, MON_GHOST", "Invalid trainer Pokemon species"),
            ("tr_mon 50, FOSSIL_KABUTOPS", "Invalid trainer Pokemon species"),
            ("tr_mon 50, RHYDON\n\ttr_dvs 16, 1, 1, 1", "DV must be"),
            ("tr_mon 50, RHYDON\n\ttr_dvs 1, 1, 1, -1", "DV must be"),
            ("tr_mon 50, RHYDON\n\ttr_dvs 1, 1, 1", "four DVs"),
            ("tr_mon 50, RHYDON\n\ttr_dvs 1, 1, 1, 1, 1", "four DVs"),
            ("tr_mon 50, RHYDON\n\ttr_dvs 1, 1, 1, 1, 1, 1", "four DVs"),
            ("tr_mon 50, RHYDON\n\ttr_stat_exp 0, 0, 0, 0, 0, 65536", "Stat experience must"),
            ("tr_mon 50, RHYDON\n\ttr_move 0, POUND", "Invalid move slot"),
            ("tr_mon 50, RHYDON\n\ttr_move 1, NUM_ATTACKS + 1", "Invalid trainer Pokemon move"),
            ("tr_mon 50, RHYDON\n\ttr_move 1, NO_MOVE", "Invalid trainer Pokemon move"),
            ("tr_mon 50, RHYDON\n\ttr_moves -1", "Invalid trainer Pokemon move"),
            ("tr_mon 50, RHYDON\n\ttr_moves POUND, NUM_ATTACKS + 1", "Invalid trainer Pokemon move"),
            ("tr_mon 50, RHYDON\n\ttr_moves POUND\n\ttr_move 1, SCRATCH", "Full moveset already defined"),
            ("\n".join(["tr_mon 50, RHYDON"] * 7), "too many Pokemon"),
        ]
        with tempfile.TemporaryDirectory() as tmp:
            for body, message in cases:
                with self.subTest(message=message):
                    source = "\tdef_trainer 1\n\t" + body + "\n\tend_trainer\n"
                    result = assemble(source, Path(tmp) / "invalid.gb")
                    self.assertNotEqual(result.returncode, 0)
                    self.assertIn(message, result.stderr)


if __name__ == "__main__":
    unittest.main()
