from fastapi import APIRouter
from app.api import leases, payments, properties, tickets, auth, kyc, ledger
router = APIRouter()
router.include_router(auth.router, prefix="/auth", tags=["auth"])
router.include_router(kyc.router, prefix="/kyc", tags=["kyc"])
router.include_router(properties.router, prefix="/properties", tags=["properties"])
router.include_router(leases.router, prefix="/leases", tags=["leases"])
router.include_router(payments.router, prefix="/payments", tags=["payments"])
router.include_router(tickets.router, prefix="/tickets", tags=["tickets"])
router.include_router(ledger.router, prefix="/ledger", tags=["ledger"])
