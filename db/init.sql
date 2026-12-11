-- Activer PostGIS
CREATE EXTENSION IF NOT EXISTS postgis;

-- Créer une table points avec un champ géométrie
CREATE TABLE points (
    id SERIAL PRIMARY KEY,
    name TEXT,
    geom geometry(Point, 4326)
);

-- Insérer des données exemples
INSERT INTO points (name, geom) VALUES
('Paris', ST_SetSRID(ST_MakePoint(2.3522, 48.8566), 4326)),
('Lyon', ST_SetSRID(ST_MakePoint(4.8357, 45.7640), 4326)),
('Marseille', ST_SetSRID(ST_MakePoint(5.3698, 43.2965), 4326));


-- Utilisateurs :

CREATE TABLE public.users (
    pseudo character varying NOT NULL,
    mdp character varying NOT NULL
);

INSERT INTO public.users VALUES ('Yani', 'mdp54');
INSERT INTO public.users VALUES ('Nohann', 'Valpom');

-- Objets 
CREATE TABLE objets (
    id           INTEGER PRIMARY KEY,
    suivant      INTEGER[],              -- liste des id suivants
    type         TEXT NOT NULL
                 CHECK (type IN ('simple', 'bloque', 'bloqueParCode', 'code')),
    nom          TEXT NOT NULL,
    indice       TEXT,
    icon         TEXT,
    coordonnees  geometry(Point, 4326) NOT NULL,
    min_zoom     SMALLINT NOT NULL DEFAULT 0,
    code         TEXT,                   -- TEXT pour garder les zéros initiaux
    id_bloque    INTEGER REFERENCES objets (id) DEFERRABLE INITIALLY DEFERRED,
    fin          BOOLEAN NOT NULL DEFAULT FALSE
);
 
CREATE INDEX objets_coordonnees_idx ON objets USING GIST (coordonnees);
 
-- ST_MakePoint attend (longitude, latitude) : [48, 5] devient (5, 48)
BEGIN;
 
INSERT INTO objets
    (id, suivant, type, nom, indice, icon, coordonnees, min_zoom, code, id_bloque, fin)
VALUES
    (1, ARRAY[2], 'simple', 'Nom', 'Cet indice est cool', 'assets/image/test.jpg',
     ST_SetSRID(ST_MakePoint(5, 48), 4326), 0, NULL, NULL, FALSE),
 
    (2, ARRAY[4], 'bloque', 'Nom', 'Cet indice est cool', 'assets/image/test.jpg',
     ST_SetSRID(ST_MakePoint(5, 48), 4326), 0, NULL, 3, FALSE),
 
    (3, NULL, 'simple', 'Nom', 'Cet indice est cool', 'assets/image/test.jpg',
     ST_SetSRID(ST_MakePoint(5, 48), 4326), 0, '1234', NULL, FALSE),
 
    (4, NULL, 'bloqueParCode', 'Nom', 'Cet indice est cool', 'assets/image/test.jpg',
     ST_SetSRID(ST_MakePoint(5, 48), 4326), 0, '1234', 5, TRUE),
 
    (5, NULL, 'code', 'Nom', 'Cet indice est cool', 'assets/image/test.jpg',
     ST_SetSRID(ST_MakePoint(5, 48), 4326), 0, '1234', 5, FALSE);
 
COMMIT;