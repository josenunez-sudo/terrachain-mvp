from fastapi import APIRouter
router = APIRouter()
@router.post('/submit')
def submit(): return {'status':'submitted'}
@router.get('/status')
def status(): return {'status':'approved'}
