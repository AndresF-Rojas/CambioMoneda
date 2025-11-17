CREATE TABLE IF NOT EXISTS moneda (
    id INT PRIMARY KEY,
    moneda VARCHAR(100),
    sigla VARCHAR(5),
    simbolo VARCHAR(5),
    emisor VARCHAR(100),
    imagen BYTEA
);

CREATE TABLE IF NOT EXISTS pais (
    id INT PRIMARY KEY,
    pais VARCHAR(50),
    codigoalfa2 VARCHAR(5),
    codigoalfa3 VARCHAR(5),
    idmoneda INT,
    mapa BYTEA,
    bandera BYTEA,
    CONSTRAINT fk_pais_moneda FOREIGN KEY (idmoneda)
        REFERENCES moneda (id)
);

CREATE TABLE IF NOT EXISTS cambiomoneda (
    id SERIAL PRIMARY KEY,
    idmoneda INT NOT NULL,
    fecha DATE NOT NULL,
    cambio FLOAT,
    CONSTRAINT fk_cambio_moneda FOREIGN KEY (idmoneda)
        REFERENCES moneda (id),
    CONSTRAINT uq_cambiomoneda UNIQUE (idmoneda, fecha)
);
