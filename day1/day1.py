#Synchronous Execution and Asynchronous
#sync-->function waits for an operation to finish
#async-->it can suspend while waiting for an awaitable operation.
'''import time 
def task(name):
    """to illustrate basic execution"""
    time.sleep(2)
    print(name,"Completed")
task("order for durga:")
task("order for meghana:")'''
#Concurrent mechanism
'''import asyncio
async def task(name):
    await asyncio.sleep(2)
    print(name,"Completed")
async def main():
    await asyncio.gather(task("order:durga"),task("order:meghana"))
asyncio.run(main())'''
#Use async def with non-blocking,awaiting libraries..-->FASTAPI
#FASTAPI runs ordinary route functions,in a thread pool...
#Pydantic-->Python data validation and serialization library

from fastapi import FastAPI
import uvicorn
#create an object
app=FastAPI(title="Welcome")
@app.get('/')
def home():
    return {"message":"welcome to journey of FASTAPI"}
if __name__=="__main__":
    uvicorn.run(app)