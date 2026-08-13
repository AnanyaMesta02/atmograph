from database.neo4j_connection import driver

try:
    driver.verify_connectivity()
    print("Neo4j connection successful")
except Exception as e:
    print("Neo4j connection failed")
    print(type(e).__name__)
    print(e)
finally:
    driver.close()