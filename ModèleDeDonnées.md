**Ce site est en cours de construction !**

`TODO: expliquer le diagramme de classes.`

[![Image](images/diagrams/Donnees.png)](https://raw.githubusercontent.com/wiki/ScribesZone/ushahidi-model/images/diagrams/Donnees.png)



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
### Catégorie
___

* `**en**: Category`
* **doc**: [voir](https://docs.ushahidi.com/ushahidi-platform-user-manual/3.-configuring-your-deployment/3.5-categories)

Etiquettes ("tags") pouvant être associées à une Publication_, soit par un Internaute_ soit par un Utilisateur_ avec un rôle spécifique (TODO: à vérifier). Les Catégorie_s sont hiérarchiques. Plusieures Catégorie_s peuvent être associées à un même article.

* *NOTE: Le système de Catégorie_s est intéressant d'un point de vue modèle de données mais l'interface ne permet pas d'exploiter de manière très utile cette fonctionalité. Tout d'abord il n'est pas possible de naviguer de Publication_s en Pubication_s car les noms de Catégorie_s ne sont pas cliquable dans les PublicationDétaillée_s ou PublicationRésumée_s. Par ailleurs le FiltrageParCatégories_ n'est pas très visible. Il se trouve uniquement dans le FormulaireDeFiltrage_.*

___
### Collection
___

* **en**: Collection
* **url vue carte**: https://cartong-test1.ushahidi.io/collections/18/map
* **url vue données**: https://cartong-test1.ushahidi.io/collections/18/data

Ensemble potentiellement hétérogène de Publications_. Les collections sont créées à la "main". Un Utilisateur_ autorisé peut créer de nouvelles collections et y ajouter, selon ses propres critères, les Publication_s de son choix. Une Publication_ peut appartenir à un nombre quelconque de Collection.

Une Collection a un titre et une description. Lors du choix d'une Collection seul le titre est affiché.

* *NOTE: Les collections permettent de réaliser le FiltrageParCollection_ ainsi que le ModeCarteParCollection_ .*


___
### Source
___

* Web, 
* SMS, 
* Twitter, 
* Email

