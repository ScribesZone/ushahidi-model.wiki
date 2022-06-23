Interface Homme-Machine
=======================

___
### InterfaceUtilisateur_
___

Interface web se décomposant en 4 vues : 
* (1) la VueCarte_, 
* (2) la VueDonnées_, 
* (3) la VueActivités_,
* (4) la VueAdmin_ (pour les administrateurs). 

ainsi que de deux types de formulaires principaux :

* (5) le FormulaireDeFiltrage_,
* (6) les FormulairesDeSoumissions_.

L'image ci-dessous montre chaque élements. La VueAdmin_ n'est pas détaillée.

[![Image](images/ui/InterfaceUtilisateur_.png)](https://raw.githubusercontent.com/wiki/ScribesZone/ushahidi-model/images/ui/InterfaceUtilisateur_.png)

___
### VueCarte
___

* **url**: https://cartong-test1.ushahidi.io/views/map

Vue utilisateur principale. Voir l'image ci-dessous. Le PanneauGaucheDeCarte_ est le principal élément d'interaction pour l'utilisateur.

La ZoneCarte_ montre des Points_ sur un fond de carte OSM (quelques paramètres pour le choix du fond de carte dans `> Paramètres > Général`.). Des "clusters" sont créés si plusieurs Point_s sont une même zone géographique. Plusieurs points exactement au même endroit sont présentés en étoile : tous les points sont toujours accessibles au click.

[![Image](images/ui/VueCarte_.png)](https://raw.githubusercontent.com/wiki/ScribesZone/ushahidi-model/images/ui/VueCarte_.png)

**NOTE**: *Ushahidi ne permet de montrer que des Points_, pas de lignes ni de polygones (confirmé par le support Ushahidi). Il est donc impossible de montrer des portions de rivières, des boisements ou autre sur la VueCarte_. Un pis-aller consisterait à ranger une copie d'écran de carte de la zone considérée dans un ChampImage_.*

L'ensemble des points montrés dans la VueCarte_ dépend du Filtrage_ courant et en particulier du ModeCarte_.


___
### Point
___

Représentation graphique d'une Publication_ dans la VueCarte_. Un seul symbole est utilisé. Il n'existe aucun moyen de paramétrisation si ce n'est la couleur du Point_ qui est déterminée par l'Enquête associée à la Publication_. La légende des couleurs est affichée dans le FiltrageParEnquête dans le PanneauGaucheDeCarte_.

___
### ModeCarte
___

Mode d'affichage de la carte en cours dans la VueCarte_. Ce mode détermine l'ensemble des Publications_ affichées. Il existe trois modes :  
* ModeCarteGénérale_, 
* ModeCarteDeCollection_, 
* ModeCarteDeRechercheSauvegardée_.

La notion de mode n'est pas très explicite, ni dans la documentation ushahidi, ni dans l'interface. Il n'est pas très facile pour un utilisateur de reconnaître dans quel mode se trouve l'interface à un moment donné. L'image ci-dessous montre comment reconnaitre les trois ModeCarte_s.

[![Image](images/ui/ModeCarte_.png)](https://raw.githubusercontent.com/wiki/ScribesZone/ushahidi-model/images/ui/ModeCarte_.png)

____
#### ModeCarteGénérale

* **cas général**: ModeCarte_

ModeCarte_ par défaut. Dans ce ModeCarte_ c'est l'ensemble des Publications_ qui sont affichées (après Filtrage_). C'est le mode par défaut. La partie haute du panneau gauche affiche la Description_ générale associée au Déploiement_.

____
#### ModeCarteDeCollection

* **cas général**: ModeCarte_
* **exemple**: https://globalpause.ushahidi.io/collections/6/map

ModeCarte_ affiché lorsqu'une Collection_ est sélectionnée. Seuls les Publication_s de la Collection_ sont prises en compte. En haut du PanneauGaucheDeCarte, Le logo "Collection_" est affiché suivi du Titre_ et de la Description_ de la Collection_. Un bouton permet de revenir au ModeCarteGénérale_.

____
#### ModeCarteDeRechercheSauvegardée

* **cas général**: ModeCarte_

ModeCarte_ affiché lorsqu'une RechercheSauvegardée_ est sélectionnée. Seules les Publication_ correspondantes sont prise en compte. Le logo "RechercheSauvegardée_" est affiché suivi du Titre de la recherche Sauvegardée. Un bouton permet de revenir au ModeCarteGénérale_.

___
### VueDonnées
___

Vue affichant la liste des Publication_s sous forme d'un "blog", c'est-à-dire comme une série *ordonnée* de Publication_s. La colonne de gauche montre toutes les Publication_s sous forme de PublicationRésumée_s. Un
click sur une PublicationRésumée_ à gauche (ou dans la VueCarte_) affiche à droite la PublicationDétaillée_.

[![Image](images/ui/VueDonnées_.png)](https://raw.githubusercontent.com/wiki/ScribesZone/ushahidi-model/images/ui/VueDonnées_.png)

*NOTE 1: Contrairement au nom de la vue "Données" im ne s'agit pas d'une vision tabulaire par exemple des données enregistrée, mais bel et bien d'un rendu style blog.

*NOTE 2: Cette vue n'est pas très pertinente si peu d'informations sont associés à la plupart des Publication_s. Ce peut être le cas lorsque la PlateformeUshahidi_ est utilisée pour visualiser principalement des points.* 

*NOTE 3: Cette vue n'est pas très pertinente non plus dans le cas de sites relativement "statiques", c'est dans dire dans le cas où des informations sont entrées à un moment donné pour peupler la VueCarte_ mais n'évoluent plus vraiment par la suite. L'affichage par ordre de création n'a probablement aucun sens et la vue sera inutilisable. Si au contraire la carte évolue avec des Publication_s plus où moins régulière cette vue "blog" sera tout à fait pertinente. Il n'est pas possible de cacher le bouton  "Données".*

___
### PublicationRésumée
___

Représentation résumée d'une Publication_ en affichant uniquement le champ Titre_, Description_ et si un ChampImage_ est disponible l'image correspondante. LesMétadonnéesDePublication_ sont systématiquement affichées. Un clic sur ce une PublicationRésumée_ ouvre la PublicationDétaillée_ dans le panneau de droite. 

*NOTE : Cette interaction n'est pas très pertinente dans le cas de Publication_s peu structurées. S'il s'agit simplement d'une titre/description/image il n'y aura pas différence entre la PublicationRésumée_ et la PublicationDétaillée_. Le clic affichera la même information (éventuellement dans un ordre différent).*  

___
### PublicationDétaillée
___

Représentation complète d'une Publication_ avec tous les Champ_s de celle-ci.

___
### MétadonnéesDePublication_
___

Métadonnées associées à une Publication: 
* EtatDePublication_,
* auteur
* date de création (TODO: à vérifier)
* Source_

*NOTE 1: Ces informations ne peuvent pas être cachées des PublicationRésumée_s et PublicationDétaillée_s (à vérifier). Leur affichage est potentiellement une surcharge inutile pour l'utilisateur. Ces le cas en particulier lorsqu'une site est créé par des Administrateur_s dont l'identité n'est pas pertinente, lorsque l'évolution du site n'est pas pertinente, lorsque la Source_ est toujours le Web, etc.*

___
### VueActivités
___

Vue (utilisateur ?) montrant des métriques sur la collection de Publications, et en particulier l'évolution du Déploiement_ dans le temps.

[![Image](images/ui/VueActivités_.png)](https://raw.githubusercontent.com/wiki/ScribesZone/ushahidi-model/images/ui/VueActivités_.png)


Trois diagrammes sont montrées :

* **"Activité au fil du temps"** : le nombre de publications en fonction du temps (éventuellement trié par Catégorie_s, Enquête_s ou Status_). 

* **"Activité par volume"** : le nombre total de Publication_s par Catégorie_s, Enquête_s ou Status_.

* **"Crowdsourced Survey Activity"**: le nombre total de publications par Enquête_s et par Source_s.

*NOTE 1: l'utilité de ces métriques pour un internaute n'est pas évidente.  Par ailleurs un site plutôt "statique", c'est dire créé à dans une période initiale donnée, vera sa courbe "stagner". En fait montrer l'évolution d'une site peut être une  information que l'on ne cherche pas à mettre en avant. Ushahidi le fait sans qu'il soit possible de cacher le bouton "Activité".*


___
### FormulairesDeSoumissions_
___

Un Internaute_ ou un Utilisateur_ peut 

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

