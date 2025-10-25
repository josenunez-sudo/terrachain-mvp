from fastapi import APIRouter
router = APIRouter()
@router.post('')
def create(): return {'id':1}
@router.post('/{lease_id}/activate')
def activate(lease_id:int): return {'id':lease_id,'status':'active'}
