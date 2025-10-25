from fastapi import APIRouter
router = APIRouter()
@router.post('')
def open(): return {'id':1}
@router.post('/{ticket_id}/approve')
def approve(ticket_id:int): return {'id':ticket_id,'paid':True}
