"""Install pi through a fake pnpm; nothing touches a registry."""

import os
from pathlib import Path
import subprocess
import tempfile
import unittest


REPO = Path(__file__).resolve().parents[1]


class PiInstallTest(unittest.TestCase):
    def test_installs_once_without_scripts_and_with_global_bin_on_path(self):
        with tempfile.TemporaryDirectory() as directory:
            home = Path(directory)
            tools = home / 'bin'
            tools.mkdir()
            pnpm = tools / 'pnpm'
            pnpm.write_text('''#!/bin/bash
echo "$*|$PNPM_HOME|$PATH" >> "$HOME/calls"
case "$1" in
  list) [ -f "$HOME/installed" ] && echo "@earendil-works/pi-coding-agent 1.7.0"; exit 0 ;;
  add) touch "$HOME/installed" ;;
esac
''')
            pnpm.chmod(0o755)
            env = dict(os.environ, HOME=directory, PNPM_HOME=str(home / 'pnpm'),
                       PATH=str(tools) + os.pathsep + os.environ['PATH'])
            command = ['bash', str(REPO / 'scripts/pi.sh')]
            for _ in range(2):
                subprocess.run(command, env=env, check=True, capture_output=True)
            calls = (home / 'calls').read_text().splitlines()
            self.assertEqual([c.split('|')[0] for c in calls],
                             ['list -g --depth=0', 'add -g --ignore-scripts @earendil-works/pi-coding-agent',
                              'list -g --depth=0'])
            self.assertTrue(calls[1].split('|', 2)[2].startswith(str(home / 'pnpm/bin') + os.pathsep))


if __name__ == '__main__':
    unittest.main()
