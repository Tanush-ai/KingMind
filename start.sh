#!/bin/bash

# Start Backend
echo "Starting Backend..."
.venv/Scripts/python -m uvicorn backend.main:app --reload --port 8001 &
BACKEND_PID=$!

# Start Frontend
echo "Starting Frontend..."
cd frontend
npm run dev &
FRONTEND_PID=$!

# Wait for both
wait $BACKEND_PID $FRONTEND_PID
