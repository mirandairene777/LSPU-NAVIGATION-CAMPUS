#!/bin/bash

# LSPU Campus Navigator - Quick Start Script
# This script sets up and starts both backend and frontend

echo "🚀 Starting LSPU Campus Navigator..."
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo -e "${YELLOW}⚠️  Node.js is not installed. Please install Node.js 16+${NC}"
    exit 1
fi

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo -e "${YELLOW}⚠️  Flutter is not installed. Please install Flutter${NC}"
    exit 1
fi

# Start Backend
echo -e "${BLUE}📦 Starting Backend Server...${NC}"
cd backend

# Check if .env exists
if [ ! -f .env ]; then
    echo -e "${YELLOW}⚠️  .env file not found in backend/. Creating from .env.example...${NC}"
    cp .env.example .env
    echo -e "${YELLOW}⚠️  Please update backend/.env with your credentials${NC}"
fi

# Install dependencies if node_modules doesn't exist
if [ ! -d node_modules ]; then
    echo -e "${BLUE}📥 Installing backend dependencies...${NC}"
    npm install
fi

# Start the server in background
echo -e "${GREEN}✅ Backend running on http://localhost:3000${NC}"
npm run dev &
BACKEND_PID=$!

# Give server time to start
sleep 3

# Go back to root
cd ..

# Start Flutter Web
echo ""
echo -e "${BLUE}📱 Starting Flutter App...${NC}"
cd campus_navigator_flutter

# Get dependencies if pubspec.lock doesn't exist
if [ ! -f pubspec.lock ]; then
    echo -e "${BLUE}📥 Installing Flutter dependencies...${NC}"
    flutter pub get
fi

echo -e "${GREEN}✅ Flutter app building...${NC}"
echo -e "${GREEN}✅ App will open at http://localhost:5000${NC}"
flutter run -d chrome --web-renderer html &
FLUTTER_PID=$!

cd ..

echo ""
echo -e "${GREEN}✅ All services started!${NC}"
echo ""
echo "📋 Services running:"
echo "   Backend API:    http://localhost:3000"
echo "   Flutter Web:    http://localhost:5000"
echo ""
echo "Press Ctrl+C to stop all services"
echo ""

# Wait for both processes
wait $BACKEND_PID $FLUTTER_PID
