Interface Homme-Machine
=======================

___
### Interface
___

Interface web se décomposant en 4 vues: 
* (1) la VueCarte_, 
* (2) la VueDonnées_, 
* (3) la VueActivités_,
* (4) la VueAdmin_ (pour les administrateurs). 

___
### VueCarte
___

* **en**: MapView
* **doc**: [voir](https://docs.ushahidi.com/ushahidi-platform-user-manual/5.-modes-for-visualizing-and-managing-data-on-your-deployment/5.1-map-mode)
* *url**: https://cartong-test1.ushahidi.io/views/map


Vue montrant des Points_ sur un fond de carte OSM (quelques paramétres
pour le choix du fond de carte). ATTENTION: Ushahidi ne permet de montrer que
des Points_, pas de lignes ou de polygones. Des "clusteurs" sont créés
si plusieurs points sont une même zone.. Plusieurs points exactement au 
même endroit sont présentés en étoile: tous les points sont toujours 
accessibles au click.

[![Image](images/ui/VueCarte_.png)](https://raw.githubusercontent.com/wiki/ScribesZone/ushahidi-model/images/ui/VueCarte_.png)

___
### Point
___


Représentation graphique d'une Publication_ dans la VueCarte_.
Un seul symbole est utilisé. Il n'existe aucun moyen de paramétrisation
si ce n'est la couleur du Point_ qui est déterminée par l'Enquête 
associée à la Publication_ représentant le Point_. La légende des
couleurs est affichée dans le FiltrageEnquete_.

___
### PanneauGaucheDeCarte
___

* **en**: MapLeftPlanel

A gauche de la carte dans la VueCarte_. Contient :
* (1) le ModeCarte_
* (2) le FiltrageDesEnquetes_
* (3) le FiltrageDesSources_
* (4) le choix du Language_.

___
### ModeCarte
___



Mode d'affichage de la carte en cours dans la VueCarte_ selon l'ensemble
des Publications_ affichées. Il existe trois modes :  
* ModeCarteGénérale_, 
* ModeCarteDeCollection_, 
* ModeCarteDeRechercheSauvergardée_.

La notion de mode n'est pas très explicite, ni dans la documentation
ushahidi, ni dans l'interface. Il n'est pas très facile de reconnaître
dans quel mode se trouve l'interface à un moment donné. L'image ci-dessous
montre comment reconnaitre les trois ModeCarte_s.

[![Image](images/ui/ModeCarte_.png)](https://raw.githubusercontent.com/wiki/ScribesZone/ushahidi-model/images/ui/ModeCarte_.png)

____
#### ModeCarteGénérale

* **cas général**: ModeCarte_

Mode par défaut. Dance ce ModeCarte_ c'est l'ensemble des Publications_
qui sont affichées (après Filtrage_). C'est le mode par défaut.
La partie haute du PanneauGauche affiche la Description_ générale 
associé au Déploiement_.

____
#### ModeCarteDeCollection

* **cas général**: ModeCarte_
* **exemple**: https://globalpause.ushahidi.io/collections/6/map

Mode affiché lorsqu'une Collection_ est sélectionnée. Seuls les 
Publication_s de la Collection_ sont prises en compte.
En haut du PanneauGaucheDeCarte, Le logo "Collection_" est affiché
suivi du Titre_ et de la Description_ de la Collection_ . Un bouton
permet de revenir au ModeCarteGénérale_.

____
#### ModeCarteDeRechercheSauvergardée < ModeCarte

* **cas général**: ModeCarte_

Mode affiché lorsqu'une RechercheSauvegardée_ est sélectionnée. Seules
les Publications_ correspondantes sont prise en compte.
Le logo "RechercheSauvegardée_" [image] est affiché suivi du Titre 
de la recherche Sauvegardée. 


___
### VueDonnées
___

* **en**: DataView
* **doc**: [voir](https://docs.ushahidi.com/ushahidi-platform-user-manual/5.-modes-for-visualizing-and-managing-data-on-your-deployment/5.2-data-mode)

Vue affichant la liste des Publications sous forme d'un "blog", 
c'est à dire comme une série *ordonnée* de Publications_ avec leur 
Titre_, Description_, et éventuellement d'une Image_. Un
click sur la Publication_ à droite affiche le contenu détaillé de  (tous les Champs_)

[![Image](images/ui/VueDonnées_.png)](https://raw.githubusercontent.com/wiki/ScribesZone/ushahidi-model/images/ui/VueDonnées_.png)

___
### Filtrage
___

Mécanisme permettant de "filtrer" l'ensemble des Publication_s à
afficher dans la VueCarte_ et la VueDonnées_. Conceptuellement différents
critères de filtrage_ existent et exploitent pleinement le ModèleDeDonnées_
d'Ushahidi. Au niveau de l'interface ces critères ne sont pas 
nécessairement disponibles sous la même forme. 

* FiltrageParEnquêtes_,
* FiltrageParCatégories_, 
* FiltrageParSource_, 
* FiltrageParContenu_,
* FiltrageParLocalisation_,
* FiltrageParPériode_,
* FiltrageParRechercheSauvegardée_,
* FiltrageParCollection.

**NOTE**: D'un point de vue technique les différents critères de Filtrage_
constituent un point fort de la PlateformeUshahidi_ mais ces différents
critères sont peu accessibles pour un Internaute_. C'est le cas en
particulier du FiltrageParCatégories_ qui mériterait d'être accessible
dans le PanneauGauche à côté du FiltrageParEnquêtes_.  

___
FormulaireDeFiltrage
___

Le FormulaireDeFiltrage permettant de réaliser toutess le opération de Filtrage_.

Le FormulaireDeFiltrage_ 
regroupe tous les critères sauf le FiltrageParCollection_.
Conceptuellement les différents critères de filtrage sont les suivants :

___
#### FiltrageParEnquêtes

* **cas général**: Filtrage_

* Filtrage_ via les Enquêtes associées aux Publications.
Le FiltrageParEnquêtes_ est d'accès immédiat via le PanneauGaucheDeCarte_
mais aussi dans le FormulaireDeRecherche.

**NOTE** : Du point de vue de l'interface c'est le seul Filtrage_ d'accès immédiat
pour un Internaute_ car  il se situe dans le 
PanneauGaucheDeCarte_ (uniquement disponible dans la VueCarte). 

#### FiltrageParSources

* **cas général**: Filtrage_

Filtrage via la Source_ des Publications.
Le FiltrageParEnquetes_ est d'accès immédiat via le PanneauGaucheDeCarte_
mais aussi dans le PanneauDeRecherche.

**NOTE** :
    Pas nécessairement utiles

#### FiltrageParCatégories

* **cas général**: Filtrage_

Filtrage via les Categories associées aux Publications.
Accessible uniquement via le PanneauDeRecherche.

**NOTE**: Les Catégorie_s sont très peu visible dans l'interface.
En particulier elles n'apparaissent pas dans le XXX

[![Image](images/ui/FiltrageParCatégories_.png)](https://raw.githubusercontent.com/wiki/ScribesZone/ushahidi-model/images/ui/FiltrageParCatégories_.png)

#### FiltrageParContenu

* **cas général**: Filtrage_

Filtrage portant sur le contenu des ChampTexte_s de chaque publication.

#### FiltrageParPériode

* **cas général**: Filtrage_

[![Image](images/ui/FiltrageParPériode_.png)](https://raw.githubusercontent.com/wiki/ScribesZone/ushahidi-model/images/ui/FiltrageParPériode_.png)

### RechercheSauvegardée
* **doc**: [voir]([doc](https://docs.ushahidi.com/ushahidi-platform-user-manual/7.-analysing-data-on-your-deployment/7.1-saved-searches))
* **url carte**: https://cartong-test1.ushahidi.io/savedsearches/15/map
* **url données**: https://cartong-test1.ushahidi.io/savedsearches/15/data

### VueActivités

* [doc](https://docs.ushahidi.com/ushahidi-platform-user-manual/5.-modes-for-visualizing-and-managing-data-on-your-deployment/5.2-data-mode)
* url: https://cartong-test1.ushahidi.io/activity