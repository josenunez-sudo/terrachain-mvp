from fastapi import APIRouter
router = APIRouter()
@router.post('/wallet/nonce')
def nonce(): return {'nonce':'example'}
@router.post('/wallet/verify')
def verify(): return {'ok': True}
