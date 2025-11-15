SHOW Tables;
SELECT * FROM location LIMIT 5;
SELECT * FROM visits LIMIT 5;
SELECT * FROM water_source LIMIT 5;
SELECT DISTINCT type_of_water_source FROM water_source;
SELECT * FROM md_water_services.visits WHERE time_in_queue >=500;
SELECT * FROM md_water_services.visits WHERE time_in_queue = 0;
SELECT
    water_quality.record_id,
    water_quality.subjective_quality_score,
    water_source.type_of_water_source,
    visits.visit_count,
    visits.source_id
FROM
    water_quality
JOIN
    visits ON water_quality.record_id = visits.record_id
JOIN
    water_source ON visits.source_id = water_source.source_id
WHERE
    water_quality.subjective_quality_score = 10
    AND visits.visit_count = 2
    AND water_source.type_of_water_source IN ('tap_in_home', 'tap_in_home_broken');
SELECT * FROM md_water_services.well_pollution WHERE results = "Clean" AND biological > 0.01;
SELECT * FROM md_water_services.well_pollution WHERE description like "Clean%" AND biological > 0.01;
SET SQL_SAFE_UPDATES = 0;
UPDATE well_pollution SET description = 'Bacteria: E. coli' WHERE description = 'Clean Bacteria: E. coli';
UPDATE well_pollution SET description = 'Bacteria: Giardia Lamblia' WHERE description = 'Clean Bacteria: Giardia Lamblia';
SET SQL_SAFE_UPDATES = 1;
-- CREATE TABLE md_water_services.well_pollution_copy AS (SELECT * FROM md_water_services.well_pollution);
SET SQL_SAFE_UPDATES = 0;
UPDATE well_pollution_copy SET description = 'Bacteria: E. coli' WHERE description = 'Clean Bacteria: E. coli';
UPDATE well_pollution_copy SET description = 'Bacteria: Giardia Lamblia' WHERE description = 'Clean Bacteria: Giardia Lamblia';
UPDATE well_pollution_copy SET results = 'Contaminated: Biological' WHERE biological > 0.01 AND results = 'Clean';
SET SQL_SAFE_UPDATES = 1;
SELECT * FROM well_pollution_copy WHERE description LIKE "Clean_%" OR (results = "Clean" AND biological > 0.01);
SET SQL_SAFE_UPDATES = 0;
UPDATE well_pollution_copy SET description = 'Bacteria: E. coli' WHERE description = 'Clean Bacteria: E. coli'; 
UPDATE well_pollution_copy SET description = 'Bacteria: Giardia Lamblia' WHERE description = 'Clean Bacteria: Giardia Lamblia'; 
UPDATE well_pollution_copy SET results = 'Contaminated: Biological'  WHERE biological > 0.01 AND results = 'Clean';
DROP TABLE md_water_services.well_pollution_copy; 
