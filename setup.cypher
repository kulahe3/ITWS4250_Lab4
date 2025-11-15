
// Lab 4 – Neo4j Setup Script
// Step 1: Create Disease Nodes

MERGE (d1:Disease {
  name: 'Malaria',
  pathogen: 'Plasmodium',
  vector: 'Anopheles Mosquito'
});

MERGE (d2:Disease {
  name: 'Dengue',
  pathogen: 'Dengue Virus',
  vector: 'Aedes Mosquito'
});

MERGE (d3:Disease {
  name: 'Chikungunya',
  pathogen: 'Chikungunya Virus',
  vector: 'Aedes Mosquito'
});

// Step 2: Create Administrative Hierarchy

// Countries (Admin_1)
MERGE (in:Admin_1 {name: 'India'});
MERGE (br:Admin_1 {name: 'Brazil'});
MERGE (ng:Admin_1 {name: 'Nigeria'});

// States (Admin_2) -> Countries
MERGE (tn:Admin_2 {name: 'Tamil Nadu'})       -[:IS_PART_OF]->(in);
MERGE (sp_state:Admin_2 {name: 'São Paulo'})  -[:IS_PART_OF]->(br);
MERGE (rj_state:Admin_2 {name: 'Rio de Janeiro'}) -[:IS_PART_OF]->(br);
MERGE (la_state:Admin_2 {name: 'Lagos'})      -[:IS_PART_OF]->(ng);

// Cities (Admin_3) -> States
MERGE (chennai:Admin_3 {name: 'Chennai'})       -[:IS_PART_OF]->(tn);
MERGE (coimbatore:Admin_3 {name: 'Coimbatore'}) -[:IS_PART_OF]->(tn);
MERGE (sp_city:Admin_3 {name: 'São Paulo'})     -[:IS_PART_OF]->(sp_state);
MERGE (rj_city:Admin_3 {name: 'Rio de Janeiro'})-[:IS_PART_OF]->(rj_state);
MERGE (ikeja:Admin_3 {name: 'Ikeja'})           -[:IS_PART_OF]->(la_state);

// Step 3: Create Case Data Relationships

// Chennai - Dengue
MATCH (city:Admin_3 {name: 'Chennai'}),
      (d:Disease {name: 'Dengue'})
MERGE (city)-[r:HAS_CASES_OF]->(d)
SET r.case_count = 500,
    r.date_reported = '2024-10-25';

// Coimbatore - Malaria
MATCH (city:Admin_3 {name: 'Coimbatore'}),
      (d:Disease {name: 'Malaria'})
MERGE (city)-[r:HAS_CASES_OF]->(d)
SET r.case_count = 250,
    r.date_reported = '2024-10-25';

// São Paulo - Chikungunya
MATCH (city:Admin_3 {name: 'São Paulo'}),
      (d:Disease {name: 'Chikungunya'})
MERGE (city)-[r:HAS_CASES_OF]->(d)
SET r.case_count = 120,
    r.date_reported = '2024-10-25';

// Rio de Janeiro - Dengue
MATCH (city:Admin_3 {name: 'Rio de Janeiro'}),
      (d:Disease {name: 'Dengue'})
MERGE (city)-[r:HAS_CASES_OF]->(d)
SET r.case_count = 800,
    r.date_reported = '2024-10-25';

// Ikeja - Malaria
MATCH (city:Admin_3 {name: 'Ikeja'}),
      (d:Disease {name: 'Malaria'})
MERGE (city)-[r:HAS_CASES_OF]->(d)
SET r.case_count = 1500,
    r.date_reported = '2024-10-25';
