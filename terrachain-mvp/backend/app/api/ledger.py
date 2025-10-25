from fastapi import APIRouter, Response
router = APIRouter()
@router.get('/export')
def export(): return Response(content='date,tx,amount\n', media_type='text/csv')
