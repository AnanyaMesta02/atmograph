MERGE (s:Supplier {name: "Samsung"})
SET s.country = "South Korea",
    s.industry = "Electronics",
    s.risk = "Low";

MERGE (m:Manufacturer {name: "Dell"})
SET m.country = "India",
    m.industry = "Computer Manufacturing",
    m.risk = "Low";

MERGE (w:Warehouse {name: "Bangalore Warehouse"})
SET w.city = "Bangalore",
    w.capacity = 10000,
    w.status = "Operational";

MERGE (r:Retailer {name: "Amazon"})
SET r.country = "India",
    r.risk = "Low";

MATCH (s:Supplier {name: "Samsung"})
MATCH (m:Manufacturer {name: "Dell"})
MERGE (s)-[:SUPPLIES]->(m);

MATCH (m:Manufacturer {name: "Dell"})
MATCH (w:Warehouse {name: "Bangalore Warehouse"})
MERGE (m)-[:SHIPS_TO]->(w);

MATCH (w:Warehouse {name: "Bangalore Warehouse"})
MATCH (r:Retailer {name: "Amazon"})
MERGE (w)-[:DELIVERS_TO]->(r);

MERGE (s:Supplier {name: "Intel"})
SET s.country = "USA",
    s.industry = "Semiconductors",
    s.risk = "Low";

MERGE (s:Supplier {name: "TSMC"})
SET s.country = "Taiwan",
    s.industry = "Semiconductors",
    s.risk = "Low";

MERGE (m:Manufacturer {name: "HP"})
SET m.country = "USA",
    m.industry = "Computer Manufacturing",
    m.risk = "Low";

MERGE (w:Warehouse {name: "Mumbai Warehouse"})
SET w.city = "Mumbai",
    w.capacity = 8000,
    w.status = "Operational";

MERGE (r:Retailer {name: "Flipkart"})
SET r.country = "India",
    r.risk = "Low";

MATCH (s:Supplier {name: "Intel"})
MATCH (m:Manufacturer {name: "HP"})
MERGE (s)-[:SUPPLIES]->(m);

MATCH (s:Supplier {name: "TSMC"})
MATCH (m:Manufacturer {name: "Dell"})
MERGE (s)-[:SUPPLIES]->(m);

MATCH (m:Manufacturer {name: "HP"})
MATCH (w:Warehouse {name: "Mumbai Warehouse"})
MERGE (m)-[:SHIPS_TO]->(w);

MATCH (w:Warehouse {name: "Mumbai Warehouse"})
MATCH (r:Retailer {name: "Flipkart"})
MERGE (w)-[:DELIVERS_TO]->(r);