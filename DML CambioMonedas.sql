INSERT INTO moneda (id, moneda, sigla, simbolo, emisor)
VALUES
    (2, 'Dólar estadounidense', 'USD', '$', 'Estados Unidos'),
    (3, 'Euro', 'EUR', '€', 'Unión Europea'),
    (4, 'Peso colombiano', 'COP', '$', 'Colombia'),
    (5, 'Peso mexicano', 'MXN', '$', 'México')
ON CONFLICT (id) DO NOTHING;


DO $$
DECLARE
    fecha_actual DATE := current_date - INTERVAL '2 months';
    fecha_fin DATE := current_date;
    idmon INTEGER;
    cambio NUMERIC;
BEGIN
    RAISE NOTICE 'Generando cambios entre % y %', fecha_actual, fecha_fin;

    WHILE fecha_actual <= fecha_fin LOOP
        
        FOR idmon IN (SELECT id FROM moneda WHERE id BETWEEN 2 AND 5) LOOP
        
            -- Generar cambio aleatorio entre 2000 y 6000
            cambio := round(((random() * 4000) + 2000)::numeric, 2);

            INSERT INTO cambiomoneda (idmoneda, fecha, cambio)
            VALUES (idmon, fecha_actual, cambio)
            ON CONFLICT (idmoneda, fecha)
            DO UPDATE SET cambio = EXCLUDED.cambio;

        END LOOP;

        fecha_actual := fecha_actual + INTERVAL '1 day';
    END LOOP;

END $$;
