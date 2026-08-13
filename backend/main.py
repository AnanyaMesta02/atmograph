from fastapi import FastAPI
from database.neo4j_connection import get_session

app = FastAPI(title="AtmoGraph API")


@app.get("/")
def root():
    return {"message": "AtmoGraph API is running"}


@app.get("/db-test")
def db_test():
    try:
        with get_session() as session:
            result = session.run("RETURN 'Neo4j connection successful' AS message")
            record = result.single()

        return {
            "status": "connected",
            "message": record["message"]
        }

    except Exception as e:
        return {
            "status": "error",
            "message": str(e)
        }