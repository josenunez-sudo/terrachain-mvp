from fastapi import APIRouter
router = APIRouter()
@router.post('/onramp/callback')
def cb(): return {'received': True}
