# Watchdoge

API de supervision en Ruby on Rails. Elle interroge Elasticsearch pour fournir la disponibilité et l'usage des services d'API Entreprise. Copie d'étude d'un projet d'[Etalab](https://github.com/etalab/watchdoge_apientreprise).

> Ce dépôt ne contient pas d'interface graphique et dépend de l'infrastructure privée d'API Entreprise. Il ne fonctionne donc pas tel quel en dehors de ce contexte.

> **Ne pas mettre en ligne en l'état.** Rails 5.1 et Ruby 2.7 ne sont plus maintenus.

## Routes

Toutes commencent par `/api/watchdoge`.

| Route | Réponse |
| --- | --- |
| `dashboard/current_status` | État actuel des services |
| `dashboard/availability_history` | Historique de disponibilité |
| `dashboard/homepage_status` | Résumé pour la page d'accueil |
| `stats/jwt_usage/:jti` | Usage d'un jeton |
| `stats/last_30_days_usage`, `stats/last_year_usage` | Nombre d'appels |
| `stats/provider_availabilities` | Disponibilité d'un fournisseur (`endpoint`, `period`) |

## Installation

Il faut Ruby 2.7.6, PostgreSQL, Redis et un accès à Elasticsearch.

```bash
bundle install
sudo -u postgres psql -f db/init.sql
bundle exec rails db:create db:migrate
bundle exec rspec
```

Créer aussi `config/secrets.yml`, ignoré par Git, avec les clés `apie_base_uri`, `apie_jwt_token`, `sirene_base_uri`, `ping_email_sender` et `ping_email_recipient` pour chaque environnement.

| Variable | Rôle |
| --- | --- |
| `SIDEKIQ_USER`, `SIDEKIQ_PASSWORD` | Accès à `/sidekiq` ; fermé tant que le mot de passe n'est pas défini |
| `DATABASE_PASSWORD` | Base de données hors développement |
| `domain` | Serveur cible du déploiement, obligatoire |

## Modifications par rapport à l'original

- `/sidekiq` protégé par mot de passe
- paramètres échappés dans les requêtes Elasticsearch
- mot de passe de base partagé retiré des environnements de production
- plus de serveur de déploiement par défaut

## Crédits

Projet d'origine : Watchdoge, © 2017 Etalab, licence MIT (voir `LICENSE`). Présentation d'origine : `docs/README-original.md`.
