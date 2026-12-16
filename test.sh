#!/bin/sh
if grep -rIl --exclude-dir=.git --exclude-dir=.github --exclude=test.sh --exclude=lint.sh BUG . ; then echo "FAIL: found BUG marker"; exit 1; fi
echo "tests ok"
