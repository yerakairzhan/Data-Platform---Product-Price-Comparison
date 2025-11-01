#!/bin/bash

echo "📋 Data Platform Logs Viewer"
echo ""
echo "Select service to view logs:"
echo "  1) All services"
echo "  2) Kafka Producer"
echo "  3) Stream Processor"
echo "  4) Batch Processor"
echo "  5) API"
echo "  6) Frontend"
echo "  7) Kafka"
echo "  8) PostgreSQL"
echo "  9) Redis"
echo ""
read -p "Enter choice (1-9): " choice

case $choice in
    1)
        docker-compose logs -f
        ;;
    2)
        docker-compose logs -f kafka-producer
        ;;
    3)
        docker-compose logs -f stream-processor
        ;;
    4)
        docker-compose logs -f batch-processor
        ;;
    5)
        docker-compose logs -f api
        ;;
    6)
        docker-compose logs -f frontend
        ;;
    7)
        docker-compose logs -f kafka
        ;;
    8)
        docker-compose logs -f postgres
        ;;
    9)
        docker-compose logs -f redis
        ;;
    *)
        echo "Invalid choice"
        exit 1
        ;;
esac

