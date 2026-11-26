#!/bin/bash
set -e

manifest=src/packages/backend/src/server/web/manifest.json
client=src/packages/backend/src/server/web/ClientServerService.ts
base=src/packages/backend/src/server/web/views/base.tsx
email=src/packages/backend/src/core/EmailService.ts

grep -Fqx $'\t"theme_color": "#86b300",' "$manifest"
grep -Fqx $'\t\t\t\'theme_color\': this.meta.themeColor || \'#86b300\',' "$client"
grep -Fqx $'\t\t\t\t\t<meta name="theme-color" content={props.themeColor ?? \'#86b300\'} />' "$base"
grep -Fqx $'\t\t\t\t\t<meta name="theme-color-orig" content={props.themeColor ?? \'#86b300\'} />' "$base"
grep -Fqx $'\t\t\t\tcolor: #86b300;' "$email"
grep -Fqx $'\t\t\t\t\tbackground: #86b300;' "$email"
sed -i 's/86b300/5db0da/g' "$manifest" "$client" "$base" "$email"
grep -Fqx $'\t"theme_color": "#5db0da",' "$manifest"
grep -Fqx $'\t\t\t\'theme_color\': this.meta.themeColor || \'#5db0da\',' "$client"
grep -Fqx $'\t\t\t\t\t<meta name="theme-color" content={props.themeColor ?? \'#5db0da\'} />' "$base"
grep -Fqx $'\t\t\t\t\t<meta name="theme-color-orig" content={props.themeColor ?? \'#5db0da\'} />' "$base"
grep -Fqx $'\t\t\t\tcolor: #5db0da;' "$email"
grep -Fqx $'\t\t\t\t\tbackground: #5db0da;' "$email"
