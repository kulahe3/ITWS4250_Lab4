// Exercise 1
MATCH (country:Admin_1 {name: 'Brazil'})
      <-[:IS_PART_OF]-(state:Admin_2)
      <-[:IS_PART_OF]-(city:Admin_3)
RETURN state.name AS State, city.name AS City
ORDER BY State, City;

// Exercise 2

MATCH (n)
RETURN n;

// Exercise 3

MATCH p = (city:Admin_3 {name: 'Ikeja'})
          -[:IS_PART_OF*1..2]->(country:Admin_1)
RETURN p;

// Exercise 4

MATCH (city:Admin_3)-[r:HAS_CASES_OF]->(disease:Disease {name: 'Dengue'})
RETURN city.name AS City,
       r.case_count AS case_count,
       r.date_reported AS date_reported
ORDER BY City;

// Exercise 5

MATCH (city:Admin_3)-[r:HAS_CASES_OF]->(disease:Disease)
WHERE r.case_count > 750
RETURN city.name     AS city_name,
       disease.name  AS disease_name,
       r.case_count  AS case_count
ORDER BY case_count DESC;

// Exercise 6

MATCH (city:Admin_3)-[:HAS_CASES_OF]->(disease:Disease {name: 'Malaria'})
MATCH (country:Admin_1)<-[:IS_PART_OF*1..2]-(city)
RETURN DISTINCT country.name AS Country,
                disease.name AS Disease;

// 4000-Level Graded Question

MATCH (city:Admin_3)-[r:HAS_CASES_OF]->(:Disease)
MATCH (country:Admin_1)<-[:IS_PART_OF*1..2]-(city)
WITH country.name AS country, sum(r.case_count) AS total_cases
RETURN country, total_cases
ORDER BY total_cases DESC;
