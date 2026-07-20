#!/usr/bin/env python3

import os
import re
import sys


VARIABLE = re.compile(r"\$(?:([A-Za-z_][A-Za-z0-9_]*)|\{([A-Za-z_][A-Za-z0-9_]*)\})")


def substitute(match):
    name = match.group(1) or match.group(2)
    return os.environ.get(name, "")


sys.stdout.write(VARIABLE.sub(substitute, sys.stdin.read()))
