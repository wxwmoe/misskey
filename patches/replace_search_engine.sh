#!/bin/bash
set -e

file=src/packages/frontend/src/components/MkGoogle.vue
grep -Fqx $'\twindow.open(`https://www.google.com/search?${sp.toString()}`, \'_blank\', \'noopener\');' "$file"
sed -i 's|google\.com|bing.com|' "$file"
grep -Fqx $'\twindow.open(`https://www.bing.com/search?${sp.toString()}`, \'_blank\', \'noopener\');' "$file"
