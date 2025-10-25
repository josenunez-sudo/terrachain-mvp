from fastapi import APIRouter
router = APIRouter()
@router.post('')
def create(): return {'id':1}
@router.get('/{prop_id}')
def get(prop_id:int): return {'id':prop_id}
