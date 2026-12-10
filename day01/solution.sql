CREATE TABLE IF NOT EXISTS lost_containers (
	id INTEGER
);

DELETE FROM lost_containers;

COMMIT;

@./populate.sql;

COMMIT;

DECLARE
	prod1 INTEGER := 1;
	prod2 INTEGER := 1;
BEGIN
	FOR i IN (
		SELECT id, COUNT(*) cnt
		FROM lost_containers
		GROUP BY id
		ORDER BY cnt DESC
		FETCH FIRST 3 ROW ONLY
	)
	LOOP
		prod1 := prod1 * i.id;
	END LOOP;
	FOR i IN (
		SELECT id, COUNT(*) cnt
		FROM lost_containers
		GROUP BY id
		ORDER BY cnt ASC
		FETCH FIRST 3 ROW ONLY
	)
	LOOP
		prod2 := prod2 * i.id;
	END LOOP;
	DBMS_OUTPUT.PUT_LINE('Product 1: ' || prod1);
	DBMS_OUTPUT.PUT_LINE('Product 2: ' || prod2);
END;
