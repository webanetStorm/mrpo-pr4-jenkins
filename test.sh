#!/bin/sh
set -eu

test -s build/index.html
test -s build/styles.css
grep -Fq '<html lang="ru">' build/index.html
grep -Fq '<link rel="stylesheet" href="styles.css">' build/index.html
grep -Fq '<main id="pr4-demo">' build/index.html
grep -Fq 'main {' build/styles.css
printf '%s\n' 'PASS: HTML entry point, stylesheet link, main element and CSS'
