#!/usr/bin/env bash
# Re-download the full upstream archives (incl. the files excluded by .gitignore) into ./_upstream
# and verify checksums. Usage: ./fetch.sh
set -euo pipefail
cd "$(dirname "$0")"; mkdir -p _upstream; cd _upstream
get() { # url sha256 file
  [ -f "$3" ] || curl -fL -o "$3" "$1"
  echo "$2  $3" | sha256sum -c -
}
get https://ddd.fit.cvut.cz/www/prj/Benchmarks/ISCAS.7z 398f9c8c59e14f342f2257284a96273a6cde0b0a7b064d22966b4e6aed4a3b47 ISCAS.7z
get https://ddd.fit.cvut.cz/www/prj/Benchmarks/ITC99.7z ad8fbd3c708e8aa4d039d2854f432d30539203c775f89a8004c77ba49aa128e2 ITC99.7z
get https://www.ispd.cc/contests/12/benchmarks/ispd2012.tar.gz 4be812c452275db61652b703d346b2dcde5e5e0e6f3551bc274ead48596aa600 ispd2012.tar.gz
echo "Archives verified in $(pwd). Extract with 7z x / tar xzf."
