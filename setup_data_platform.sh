#!/bin/bash
set -e

PROJECT_ROOT="data-platform"

echo "📁 Creating $PROJECT_ROOT folder structure..."

mkdir -p $PROJECT_ROOT/{data,kafka-producer,stream-processor,batch-processor,api,frontend}

# Top-level files
touch $PROJECT_ROOT/docker-compose.yml
touch $PROJECT_ROOT/.env
touch $PROJECT_ROOT/README.md

# Data folder
touch $PROJECT_ROOT/data/products.csv

# kafka-producer
touch $PROJECT_ROOT/kafka-producer/{Dockerfile,requirements.txt,producer.py}

# stream-processor
touch $PROJECT_ROOT/stream-processor/{Dockerfile,requirements.txt,stream_processor.py}

# batch-processor
touch $PROJECT_ROOT/batch-processor/{Dockerfile,requirements.txt,batch_processor.py}

# api
touch $PROJECT_ROOT/api/{Dockerfile,requirements.txt,app.py}

# frontend
touch $PROJECT_ROOT/frontend/{Dockerfile,requirements.txt,app.py}

echo "✅ Folder structure created successfully:"
tree $PROJECT_ROOT || find $PROJECT_ROOT
