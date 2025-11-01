#!/bin/bash

echo "🚀 Starting Data Platform..."
echo ""

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Error: Docker is not running. Please start Docker Desktop."
    exit 1
fi

# Check for port conflicts
echo "🔍 Checking for port conflicts..."

check_port() {
    if lsof -Pi :$1 -sTCP:LISTEN -t >/dev/null 2>&1 ; then
        echo "⚠️  Warning: Port $1 is already in use"
        lsof -Pi :$1 -sTCP:LISTEN
        return 1
    else
        echo "✅ Port $1 is available"
        return 0
    fi
}

# Check required ports (external ports only)
PORTS_OK=true
check_port 2181 || PORTS_OK=false
check_port 9093 || PORTS_OK=false
check_port 5433 || PORTS_OK=false
check_port 6380 || PORTS_OK=false
check_port 8000 || PORTS_OK=false
check_port 8501 || PORTS_OK=false

echo ""

if [ "$PORTS_OK" = false ]; then
    echo "⚠️  Some ports are in use. You may need to:"
    echo "   1. Stop services using those ports"
    echo "   2. Or modify docker-compose.yml to use different ports"
    echo ""
    read -p "Continue anyway? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# Stop any existing containers
echo "🛑 Stopping any existing containers..."
docker-compose down 2>/dev/null

# Start services
echo "🏗️  Building and starting services..."
docker-compose up -d --build

# Wait for services to be ready
echo ""
echo "⏳ Waiting for services to start..."
sleep 10

# Check service health
echo ""
echo "🏥 Checking service health..."

HEALTHY=true

# Check PostgreSQL
if docker-compose exec -T postgres pg_isready -U dataplatform > /dev/null 2>&1; then
    echo "✅ PostgreSQL is healthy"
else
    echo "❌ PostgreSQL is not ready"
    HEALTHY=false
fi

# Check Redis
if docker-compose exec -T redis redis-cli ping > /dev/null 2>&1; then
    echo "✅ Redis is healthy"
else
    echo "❌ Redis is not ready"
    HEALTHY=false
fi

# Check API
sleep 5
if curl -s http://localhost:8000/health > /dev/null 2>&1; then
    echo "✅ API is healthy"
else
    echo "⚠️  API is starting up (may take a moment)"
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🎉 Data Platform is starting!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "📍 Access Points:"
echo "   Frontend:  http://localhost:8501"
echo "   API Docs:  http://localhost:8000/docs"
echo "   API:       http://localhost:8000"
echo ""
echo "🗄️  Database Connections:"
echo "   PostgreSQL: localhost:5433"
echo "   Redis:      localhost:6380"
echo "   Kafka:      localhost:9093"
echo ""
echo "📊 Useful Commands:"
echo "   View logs:     docker-compose logs -f"
echo "   Stop:          docker-compose down"
echo "   Restart:       docker-compose restart"
echo "   Status:        docker-compose ps"
echo ""
echo "⏰ Please wait 30-60 seconds for all services to fully initialize..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Open browser (optional)
read -p "Open frontend in browser? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    sleep 5
    if [[ "$OSTYPE" == "darwin"* ]]; then
        open http://localhost:8501
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
        xdg-open http://localhost:8501 2>/dev/null
    fi
fi

