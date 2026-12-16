from typing import Annotated
from fastapi import APIRouter,HTTPException
from mysql.connector import Error,IntegrityError,errorcode
from pydantic import BaseModel,Field,ConfigDict,EmailStr,StringConstraints
from pwdlib import PasswordHash
from database import Database
import hmac
import secrets
import logging
import os
import smtplib
import ssl
from contextlib import contextmanager
from datetime import datetime,timedelta,timezone
from email.message import EmailMessage
#Registration endpoint...

router=APIRouter(prefix="/auth",tags=["auth"])
password_hasher=PasswordHash.recommended()
logger=logging.getLogger("uvicorn.error")
#now otp validations
OTP_LIFETIME=timedelta(minutes=5)
OTP_RESEND_DELAY=timedelta(seconds=60)
OTP_MAX_ATTEMPTS=5
SEND_OTP_RESPONSE={
    "message":"if the account needs verification,a code will be sent"
}
class RegisterInput(BaseModel):
    model_config=ConfigDict(extra="forbid")
    name:Annotated[str,StringConstraints(strip_whitespace=True,min_length=2,max_length=50)]
    email:Annotated[EmailStr,Field(max_length=254)]
    password:str=Field(min_length=8,max_length=50)

class RegisteredUser(BaseModel):
    id:int
    name:str
    email:EmailStr
    is_verified:bool
class SendOTPInput(BaseModel):
    email:EmailStr
class VerifyOTPInput(BaseModel):
    email:EmailStr
    otp:str=Field(pattern=r"^[0-9]{6}$")
class UserOutput(BaseModel):
    id:int
    name:str
    email:EmailStr
    is_verified:bool
class LoginInput(BaseModel):
    email:EmailStr
    password:str=Field(min_length=1,max_length=100)

@router.post("/register",response_model=RegisteredUser,status_code=201)
def register(user:RegisterInput,db:Database):
    email=user.email.lower()
    hashed_password=hasher.hash(user.password)
    try:
        with db.cursor() as cursor:
            cursor.execute(
                """INSERT INTO USERS(name,email, password_harsh)
                VALUES(%s,%s,%s)""",
                (user.name,email,hashed_password),
            )
            result=RegisteredUser(
                id=cursor.lastrowid,
                name=user.name,
                email=email,is_verified=False,
            )
        db.commit()
    except IntegrityError as exec:
        db.rollback()
        if exec.errno==errorcode.ER_DUP_ENTRY:
            raise HTTPException(status_code=409,
                                detail="An account with this mail already exists"
                                )from exec
    except Error:
        db.rollback()
        raise
    return result
#validateinput-->hashpassword-->insertinto MYSQL-->commit
#-->return the public user fields-->react can receive