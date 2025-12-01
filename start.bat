@echo off
echo Starting Backend...
start "KingMind Backend" .venv\Scripts\python -m uvicorn backend.main:app --reload --port 8001

echo Starting Frontend...
cd frontend
start "KingMind Frontend" npm run dev
cd ..

echo App started!
