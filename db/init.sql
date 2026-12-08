-- Développement et tests uniquement : créer les autres utilisateurs avec un mot de passe propre.
CREATE USER watchdoge_development LOGIN PASSWORD 'password' CREATEDB;
CREATE USER watchdoge_test LOGIN PASSWORD 'password' CREATEDB;
