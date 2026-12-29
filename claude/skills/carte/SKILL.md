---
name: carte
description: Tient à jour le résumé d'une session de travail (plan d'action, commandes à relancer, choix structurants) pour éviter de remonter la conversation. À utiliser dès qu'un projet a un plan d'action ou une procédure, puis à chaque changement de contexte. Pas pour une simple question.
---

# Carte de session

La carte évite à l'humain de remonter la conversation. Tiens-la seul, sans
demander d'accord : cette exception ne vaut que pour ce fichier.

## Quoi noter

- **Une info** : si elle change, faut-il revoir la suite ? Sinon, ignore-la.
- **Une commande** : si on reprend demain, faudra-t-il la relancer ? Sinon, ignore-la. Si elle est dans un runbook, mets un lien.
- **Jamais** de secret, de jeton ni de mot de passe.

## Forme

Un fichier par sujet, `~/cartes/<sujet>.md`, 40 lignes environ. Reprends la
carte du sujet si elle existe.

Trois rubriques toujours présentes, dans cet ordre :

- **But** : une ou deux phrases, et le fichier qui fait foi s'il y en a un.
- **À faire** : le plan d'action, les étapes faites cochées, la prochaine en gras.
- **Décisions** : celles qui orientent la suite, une ligne chacune, avec leur raison.

Ajoute au plus deux rubriques selon le contexte, avec un titre qui dit ce
qu'on y trouve. Par exemple :

- une procédure en cours : **Commandes à relancer**
- un bug : **Hypothèses**, avec celles déjà écartées
- un sujet à apprendre : **Notions à garder**
- des sujets reportés : **Backlog**

Choisis-les sans demander. Retire-les quand elles ne servent plus. Un long
extrait va dans `~/cartes/<sujet>/`, avec un lien.

## Quand la mettre à jour

- Une étape finit, le sujet change, une décision modifie la suite, ou on fait une pause.
- Tu donnes une commande à relancer : note-la dans le même tour.
- L'humain cherche une info plus haut dans la conversation : ajoute-la.

Remplace au lieu d'ajouter. Réduis une étape finie à une ligne et retire ses
commandes. Retire un extrait de code une fois vérifié qu'il est commité.

## Affichage

Dès que tu crées ou reprends une carte, ouvre-la dans l'app, dans le même tour :

1. Si `~/cartes` n'est pas dans les dossiers de la session, demande l'accès avec `request_directory`, avant d'écrire le fichier.
2. Ouvre le fichier avec `show_pane` : `pane: "file"`, le chemin absolu, `keep: true`.
3. Si l'une de ces étapes échoue ou si l'outil n'existe pas (terminal), donne le lien et continue le travail, sans réessayer.

Ensuite, signale chaque mise à jour en une ligne, avec un lien. Ne rouvre pas
le volet : l'humain l'a peut-être fermé exprès.
