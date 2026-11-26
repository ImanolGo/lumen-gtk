#!/bin/sh
# Regenerate po/lumen-gtk.pot from the sources and merge it into every translation.
# Run from the repository root.
set -e
xgettext --from-code=UTF-8 --language=Rust \
    --keyword=tr --keyword=n_ --keyword=tr_fmt:1 --keyword=ntr:1,2 \
    --package-name=lumen --copyright-holder="Imanol Gomez" \
    --msgid-bugs-address="https://github.com/ImanolGo/lumen-gtk/issues" \
    --add-comments=TRANSLATORS \
    --files-from=po/POTFILES.in --output=po/lumen-gtk.pot
for po in po/*.po; do
    [ -e "$po" ] && msgmerge --update --backup=none --quiet "$po" po/lumen-gtk.pot
done
echo "po/lumen-gtk.pot has $(grep -c '^msgid ' po/lumen-gtk.pot) entries"
