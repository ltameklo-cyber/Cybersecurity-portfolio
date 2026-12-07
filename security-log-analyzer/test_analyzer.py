
import subprocess
import sys
from pathlib import Path
import unittest


class TestSecurityLogAnalyzer(unittest.TestCase):

    def test_sample_log(self):
        analyzer = Path(__file__).parent / "analyzer.py"

        result = subprocess.run(
            [sys.executable, str(analyzer)],
            capture_output=True,
            text=True,
            check=True
        )

        output = result.stdout

        self.assertIn("Total successful logins: 3", output)
        self.assertIn("Total failed logins: 4", output)
        self.assertIn(
            "ALERT: 203.0.113.50 had 3 failed login attempts",
            output
        )


if __name__ == "__main__":
    unittest.main()
