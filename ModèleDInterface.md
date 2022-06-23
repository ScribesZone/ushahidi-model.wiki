Interface Homme-Machine
=======================

___
### Interface

Interface web se décomposant en 3 vues: la VueCarte_, la VueDonnées_,
la Vue

D'un point de vue interface il s'agit d'une carte 
    [[doc]()XXX]
    [[exemple](https://globalpause.ushahidi.io)]

___
### VueCarte

* en: MapView
* doc: [voir](https://docs.ushahidi.com/ushahidi-platform-user-manual/5.-modes-for-visualizing-and-managing-data-on-your-deployment/5.1-map-mode)
* url: https://cartong-test1.ushahidi.io/views/map

Vue montrant des Points_ sur un fond de carte OSM (quelques paramétres
pour le choix du fond de carte). ATTENTION: Ushahidi ne permet de montrer que
des Points_, pas de lignes ou de polygones. Des "clusteurs" sont créés
si plusieurs points sont une même zone.. Plusieurs points exactement au 
même endroit sont présentés en étoile: tous les points sont toujours 
accessibles au click.

[![Image](images/ui/VueCarte_.png)](https://raw.githubusercontent.com/wiki/ScribesZone/ushahidi-model/images/ui/VueCarte_.png)

___
### Point

Représentation graphique d'une Publication_ dans la [VueCarte_](#VueCarte_).
Un seul symbole est utilisé. Il n'existe aucun moyen de paramétrisation
si ce n'est la couleur du Point_ qui est déterminée par l'Enquête 
associée à la Publication_ représentant le Point_. La légende des
couleurs est affichée dans le FiltrageEnquete_.

___
### PanneauGaucheDeCarte (en:MapLeftPlanel)

A gauche de la carte dans la VueCarte_. Contient :
* (1) le ModeCarte_
* (2) le FiltrageDesEnquetes_
* (3) le FiltrageDesSources_
* (4) le choix de la langue

___
### ModeCarte

[![Image](images/ui/ModeCarte_.png)](https://raw.githubusercontent.com/wiki/ScribesZone/ushahidi-model/images/ui/ModeCarte_.png)

Mode d'affichage de la carte en cours dans la VueCarte selon l'ensemble
des Publications_ affichées. Il existe trois modes:  
ModeCarteGenerale_, ModeCarteDeCollection_ ou ModeCarteDeRechercheSauvergardée_.
La notion de mode n'est pas très explicite, ni dans la documention
ushahidi, ni dans l'interface. 

#### ModeCarteGenerale < ModeCarte

Mode par défaut dans laquelle c'est l'ensemble des Publications_
qui sont affichées (après Filtrage_). La partie haute du PanneauGauche 
affiche la Description_ générale associé au Déploiement.
[menu]>>>Paramètres>>>XXX

#### ModeCarteDeCollection < ModeCarte

Mode affiché lorsqu'une Collection_ est sélectionnée. Seuls les 
Publications_ de la Collection_ sont prises en compte.
Le logo "Collection_" [image] est affiché suivi du Titre_ et de la Description_ 
de la Collection_ sont affichés en haut du PanneauGaucheDeCarte.
     La selection d'un Document_ ...

#### ModeCarteDeRechercheSauvergardée < ModeCarte

Mode affiché lorsqu'une RechercheSauvegardée est sélectionnée. Seuls
les Publications_ correspondantes sont prise en compte.
Le logo "RechercheSauvegardée_" [image] est affiché suivi du Titre 
de la recherche Sauvegardée. 

___
### VueDonnees

* **en**: DataView
* **doc**: [voir](https://docs.ushahidi.com/ushahidi-platform-user-manual/5.-modes-for-visualizing-and-managing-data-on-your-deployment/5.2-data-mode)

Vue affichant la liste des Publications sous forme d'un "blog", 
c'est à dire comme une série *ordonnée* de Publications_ avec leur 
Titre_, Description_, et éventuellement d'une Image_. Un
click sur la Publication_ à droite affiche le contenu détaillé de  (tous les Champs_)

[![Image](images/ui/VueDonnées_.png)](https://raw.githubusercontent.com/wiki/ScribesZone/ushahidi-model/images/ui/VueDonnées_.png)


### Filtrage

Mécanimse permettant de "filtrer" l'ensemble des Publications à
afficher. Différents types de Filtrage_ existent: FiltrageParEnquete_,
FiltrageParCategorie_, FiltrageParSource, FiltrageParContenu,
FiltrageParLocalisation


#### FiltrageParEnquetes < Filtrage

Filtrage_ via les Enquêtes associées aux Publications.
Le FiltrageParEnquetes_ est d'accès immédiat via le PanneauGaucheDeCarte_
mais aussi dans le PanneauDeRecherche.

    NOTE:
        Du point de vue de l'interface c'est le seul Filtrage_ d'accès immédiat
        pour un Internaute_ car  il se situe dans le 
        PanneauGaucheDeCarte_ (uniquement disponible dans la VueCarte). 

#### FiltrageParSources < Filtrage

Filtrage via la Source_ des Publications.
Le FiltrageParEnquetes_ est d'accès immédiat via le PanneauGaucheDeCarte_
mais aussi dans le PanneauDeRecherche.

NOTE:
    Pas nécessairement utiles

#### FiltrageParCategorie < Filtrage
Filtrage via les Categories associées aux Publications.
Accessible uniquement via le PanneauDeRecherche.

#### FiltrageParContenu < Filtrage

Filtrage portant sur le contenu des Champs_ de chaque publication.
En particulier cela permet des recherches dans les ChampsTexte.


### RechercheSauvegardée
* **doc**: [voir]([doc](https://docs.ushahidi.com/ushahidi-platform-user-manual/7.-analysing-data-on-your-deployment/7.1-saved-searches))
* url carte: https://cartong-test1.ushahidi.io/savedsearches/15/map
* url données: https://cartong-test1.ushahidi.io/savedsearches/15/data


### VueActivités

* [doc](https://docs.ushahidi.com/ushahidi-platform-user-manual/5.-modes-for-visualizing-and-managing-data-on-your-deployment/5.2-data-mode)
* url: https://cartong-test1.ushahidi.io/activity