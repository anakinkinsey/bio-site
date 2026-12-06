-- One row holding the site's visit count.
CREATE TABLE views (id INTEGER PRIMARY KEY CHECK (id = 1), n INTEGER NOT NULL);
INSERT INTO views (id, n) VALUES (1, 0);
