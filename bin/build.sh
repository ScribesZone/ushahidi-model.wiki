#!/bin/bash






FOOTER="_Footer.md"
SIDEBAR="_Sidebar.md"

function create_footer() {
    echo "Création de $FOOTER"
    cat bin/footer-prelude.md > $FOOTER
    egrep '^###' *.md \
        | sed -e 's/\(.*\) *\.md:#* \(.*\)/[\2_](\1#\2)/' \
        | sort \
        >> $FOOTER
}


function create_term_in_package() {
    PACKAGE=$1
    echo "" >> $SIDEBAR
    echo "# [$PACKAGE]($PACKAGE)" >> $SIDEBAR
    echo "" >> $SIDEBAR
    egrep '^###' $PACKAGE.md /dev/null \
        | sed -e 's/\(.*\) *\.md:#* \(.*\)/* [\2_](\1#\2)/' \
        >> $SIDEBAR
}

function create_sidebar() {
    echo "Création de $SIDEBAR"
    echo >$SIDEBAR
    create_term_in_package Contexte
    create_term_in_package ModèleDeDonnées
    create_term_in_package ModèleDInterface
    create_term_in_package ModèleDeCollaboration
}

create_footer
create_sidebar