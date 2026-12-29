#!/bin/sh
if grep -rIl --exclude-dir=.git --exclude-dir=.github --exclude=test.sh --exclude=lint.sh BUG . ; then echo "FAIL: found BUG marker"; exit 1; fi
if [ ! -s README.md ]; then echo "FAIL: README.md is empty"; exit 1; fi
if ! actual=$(./farewell.sh "Hà An") || [ "$actual" != "Tạm biệt, Hà An!" ]; then
  echo "FAIL: unexpected farewell: $actual"
  exit 1
fi
echo "tests ok"
