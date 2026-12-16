-- Embed a fabric swatch
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.swatches (id TEXT PRIMARY KEY, colour TEXT, pattern TEXT);

INSERT INTO unishop.swatches VALUES ('Ocean', 'Blue', 'Stripes'), ('Sky', 'Blue', 'Dots'), ('Clay', 'Red', 'Plain');

SELECT id, colour
FROM unishop.swatches
ORDER BY id;

SELECT id, pattern
FROM unishop.swatches
WHERE colour = 'Blue'
ORDER BY id;
