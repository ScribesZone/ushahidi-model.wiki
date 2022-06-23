#!/bin/bash






FOOTER="_Footer.md"
FOOTER_PRELUDE="bin/footer-prelude.md"

SIDEBAR="_Sidebar.md"
SIDEBAR_PRELUDE="bin/sidebar-prelude.md"

function create_footer() {
    echo "Création de $FOOTER"
    cat $FOOTER_PRELUDE > $FOOTER
    egrep '^###' *.md \
        | sed -e 's/\(.*\) *\.md:#* \(.*\)/[\2_](\1#\2)/' \
        | sort \
        >> $FOOTER
}

function create_term_in_package() {
    PACKAGE=$1
    echo "# [$PACKAGE]($PACKAGE)" >> $SIDEBAR
    echo "" >> $SIDEBAR
    egrep '^###' $PACKAGE.md /dev/null \
        | sed -e 's/\(.*\) *\.md:#* \(.*\)/* [\2_](\1#\2)/' \
        >> $SIDEBAR
}

function create_sidebar() {
    echo "Création de $SIDEBAR"
    cat $SIDEBAR_PRELUDE > $SIDEBAR
    create_term_in_package Contexte
    create_term_in_package ModèleDeDonnées
    create_term_in_package ModèleDInterface
    create_term_in_package ModèleDeCollaboration
    create_term_in_package ModèleDInternationalisation
}

create_footer
create_sidebar