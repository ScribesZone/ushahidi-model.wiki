### Survey (fr:Enquête)
    [doc](https://docs.ushahidi.com/ushahidi-platform-user-manual/3.-configuring-your-deployment/3.3-surveys)
    fields: {ordered} Field
    standardFields: Field*


### Publication (syn: Réponse, en: Post)
    url: https://globalpause.ushahidi.io/posts/562
    tasks: Task*  ?    // regquired or not, to create workflow
    https://cartong-test1.ushahidi.io/posts/50    (DataView)
    https://cartong-test1.ushahidi.io/posts/50/edit
    creationURL: URL   // direct url to be given to someone else

### UnkownPost 
    < Post

### StructuredPost < Post

### Champ (en: Field)

Un champ peut être optionel ou obligatoire
Rendre 
[doc](https://docs.ushahidi.com/ushahidi-platform-user-manual/3.-configuring-your-deployment/3.3-surveys#3.3.1.1-fields)

#### ChampTexteCourt < Champ
    

### Task (fr:Tâche)
    [doc](https://docs.ushahidi.com/ushahidi-platform-user-manual/3.-configuring-your-deployment/3.3-surveys#3.3.1.2-tasks)


### DataSource
    [doc](https://docs.ushahidi.com/ushahidi-platform-user-manual/3.-configuring-your-deployment/3.4-data-sources)
    Web, SMS, Twitter, Email