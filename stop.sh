#!/bin/bash

echo "🛑 Stopping Data Platform..."
echo ""

# Stop all services
docker-compose down

echo ""
echo "✅ All services stopped"
echo ""
echo "💡 To remove all data (volumes), run:"
echo "   docker-compose down -v"
echo ""
