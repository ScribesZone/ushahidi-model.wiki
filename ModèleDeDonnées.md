# Glossaire

___
### Enquête
___

* **en**: Survey
* **synonyme**: Sondage
* **doc**:[voir](https://docs.ushahidi.com/ushahidi-platform-user-manual/3.-configuring-your-deployment/3.3-surveys)

Collection de [Publication](#Publication). Structure de [Champs](#Champ)

___
### Publication 
___

* **en**: Post
* **synonyme** Réponse
* **url visualisation**: https://cartong-test1.ushahidi.io/posts/50
* **url d'édition**: https://cartong-test1.ushahidi.io/posts/50/edit

Une Publication_ peut être localisée ou non. Cela dépend du ou des
ChampLocalisation_ renseigné dans le formulaire. Si aucun ChampLocalisation_
n'est associé à l'Enquête_ la Publication_ ne sera pas présente sur la 
VueCarte_. Si plusieurs ChampLocalisation_s sont déclarés/renseignés
il y aura autant de Point_s dans la VueCarte_, chaque Point_ menant à
la même Publication.

___
#### PublicationNonStructurée 

* `PublicationNonStructurée < Publication`
* **en**: UnknownPost

___
#### PublicationStructurée
* `PublicationNonStructurée < Publication`
* **en**: StructuredPos


___
### Champ
___
* **doc**: [voir]([doc](https://docs.ushahidi.com/ushahidi-platform-user-manual/3.-configuring-your-deployment/3.3-surveys#3.3.1.1-fields)
)
* Un Champ_ peut être optionel ou obligatoire.

___
#### ChampTexteCourt
    
___
### Tâche
___

* **en**: Task    
* **doc**: [voir](https://docs.ushahidi.com/ushahidi-platform-user-manual/3.-configuring-your-deployment/3.3-surveys#3.3.1.2-tasks)

___
### Source
___

* **en**: DataSource
* **doc**: [doc](https://docs.ushahidi.com/ushahidi-platform-user-manual/3.-configuring-your-deployment/3.4-data-sources)

* Web, 
* SMS, 
* Twitter, 
* Email

___
### Catégorie
___

* `**en**: Category`
* **doc**: [voir](https://docs.ushahidi.com/ushahidi-platform-user-manual/3.-configuring-your-deployment/3.5-categories)

Etiquettes ("tags") pouvant être associées à une Publication_, soit par
un Internaute_ soit par un Utilisateur_ avec un rôle spécifique (TODO: à vérifier).
Les Catégorie_s sont hiérarchiques. Par exemple le doc: Categories are a way of grouping your posts based on their content within a Survey.
add certain categories to some surveys, but not others.

___
### Collection
___

* **en**: Collection
* **doc**: [voir](https://docs.ushahidi.com/ushahidi-platform-user-manual/7.-analysing-data-on-your-deployment/7.2-collections)
* **url vue carte**: https://cartong-test1.ushahidi.io/collections/18/map
* **url vue données**: https://cartong-test1.ushahidi.io/collections/18/data
