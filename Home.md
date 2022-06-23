# Introduction

Bienvenue sur le glossaire d'Ushahidi_ par les modèles. 

**Ce site est en construction !**

Ce glossaire interactif présente les différents les différents concepts 
présents dans la PlateformeUshahidi_. Les mots commençant par une Majuscule et se terminant par un _ (par exemple `Publication_`) correspondent à un terme du glossaire. Pour des raisons techniques les pluriels sont notés pas un _s en fin. Les diagrammes sont des diagrammes [uml](https://fr.wikipedia.org/wiki/Diagramme_de_classes). Ils mériteraient

## Domaines thémathiques

Le glossaire est décomposé en différents domaines thématiques plus où moins orthogonaux. La structure par domaine est affichées dans le panneau gauche.

* le [Contexte](Contexte) présente pour un lecteur non averti ce qu'est la PlateformeUshahidi. Le concept essentiel est :

    * les Déploiement_s.

* le [ModèleDeDonnées_](ModèleDeDonnées) présente basiquement les concepts dans la base de données indépendament de l'interface utilisateur. Les principaux concepts sont :

    * les Enquête_s et les Publication_s,
    * les Catégorie_s,
    * les Collection_s.

* le [ModèleDInterface_](ModèleDInterface) présente la manière dont les informations sont présentées à l'écran. Les principaux éléments sont :

    * la VueCarte_ et les Points,
    * la VueDonnées_, les DétailDePublication_s, les RésuméDePublication_s
    * la VueActivités_,
    * la VueAdmin_,
    * les FormulairesDeSoumission_,
    * le FormulaireDeFiltrage_.

* le [ModèleDeCollaboration_](ModèleDeCollaboration) présente la manière dont les différents types d'Utilisateur_s interagissent pour créer des Enquête_s structurées, soumettre des Publication_s, les raffiner/modérer/traduire et publier. Les principaux concepts sont :

    * les Utilisateur_

* 

## Parcours du document

Un glossaire est par nature non-séquentiel. Il devrait être cependant possible de "lire" les difféntes parties dans l'ordre indiqué dans le panneau de gauche. Un lecteur n'ayant jamais utilisé la PlateformeUshahidi pourrait peut-être commencer par le [ModèleDInterface_](ModèleDInterface) et observer les différentes copies d'écran. 

## Ushahidi en quelques mots 

**Ushahidi en une image** : l'image ci-dessous donne une vision globale de l'InterfaceUtilisateur_. Tous les principaux écrans sont présents. 

[![Image](images/ui/InterfaceUtilisateur_.png)](https://raw.githubusercontent.com/wiki/ScribesZone/ushahidi-model/images/ui/InterfaceUtilisateur_.png)

**Ushahidi en quelques phrases** : De manière très schématique la PlateformeUshahidi_ permet :
* à des administrateurs de créer des Enquête_s (via la VueAdmin_ dans l'image non détaillée ici), 
* aux Utilisateur_s de répondre à ces Enquêtes via des FormulairesDeSoumission_ (voir l'image) donnant lieu à des Publications_,
* à d'éventuels modérateurs et/ou traducteurs de raffiner ces Publications_,
* à des utilisateurs de consulter toutes les Publication_s montrées sous forme de Point_s dans la VueCarte_ (voir l'image) et sous forme de PublicationRésumée_ et PublicationDétaillée_ sur la VueDonnées (c'est un blog) (voir l'image),
* à des utilisateurs ou administrateurs d'utiliser des techniques de filtrage pour limiter les publications qui sont visibles (voir FormulaireDeFiltrage_ dans l'image) 
* à des utilisateurs ou administrateurs de visualiser des statistiques concernant l'activité dans le temps (vue VueActivités dans l'image)