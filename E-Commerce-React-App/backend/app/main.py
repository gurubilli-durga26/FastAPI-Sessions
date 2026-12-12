from fastapi import FastAPI
from database import Database

app=FastAPI(title="Ecommerce Project DB Check")
@app.get("/test-db")
def test_db(db:Database):
    cursor=db.cursor()
    cursor.execute("SELECT 1")
    result=cursor.fetchone()
    return {"status":"Connected to MYSQL}",
            "result":result}
if __name__=="__main__":
    import uvicorn
    uvicorn.run(app,port=8005)