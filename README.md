# Data Platform Project - Product Price Comparison

A comprehensive DevOps data platform for product price comparison with real-time stream processing and batch analytics.

## 🏗️ Architecture

This platform demonstrates a complete data engineering stack with:

- **Stream Processing**: Apache Kafka for real-time price change events
- **Batch Processing**: Periodic analytics, cleanup, and CSV exports
- **Data Storage**: PostgreSQL for structured data, Redis for caching and sessions
- **API Layer**: FastAPI REST API
- **Frontend**: Streamlit web application
- **Infrastructure**: Docker containerization with docker-compose

## ✨ Features

### Functional Requirements

1. **Product Search** - Search products by name across multiple stores
2. **Smart Recommendations** - Get product suggestions based on search history
3. **Price Watchlist** - Mark products and get notifications when prices change
4. **Shopping List** - Create lists and mark items as purchased
5. **Total Calculator** - Automatic calculation of shopping list totals

### Non-Functional Requirements

- Supports 10+ concurrent users
- Easy dataset updates via CSV/JSON
- Stable operation without crashes
- Dockerized infrastructure
- Stream and batch processing capabilities

## 🚀 Quick Start

### Installation

1. **Clone the project:**

### Access Points

- **Frontend (Streamlit)**: http://localhost:8501
- **API Documentation**: http://localhost:8000/docs
- **PostgreSQL**: localhost:5433
- **Redis**: localhost:6379
- **Kafka**: localhost:9093

## 📊 Data Flow

```
CSV Data → Kafka Producer → Kafka Topics → Stream Processor → Redis/PostgreSQL
                                ↓
                          Batch Processor → Analytics & Cleanup
                                ↓
                            API Layer ← Redis Cache
                                ↓
                          Frontend (Streamlit)
```

### Stream Processing Flow

1. **Kafka Producer** reads products from CSV and simulates price changes
2. Price change events are published to Kafka topic `product-events`
3. **Stream Processor** consumes events in real-time
4. Updates watchlist notifications in Redis
5. Updates price history in PostgreSQL

### Batch Processing Flow

1. **Batch Processor** runs every 5 minutes (configurable)
2. Generates analytics reports
3. Cleans up old data (7+ days old searches, 30+ days old history)
4. Exports data to CSV files

## 🛠️ Configuration

### Environment Variables

Edit `.env` file to configure:

```bash
# Database
POSTGRES_USER=dataplatform
POSTGRES_PASSWORD=dataplatform123
POSTGRES_DB=products_db

# Kafka
KAFKA_BOOTSTRAP_SERVERS=kafka:9092

# Batch interval (seconds)
BATCH_INTERVAL=300
```

### Adding New Products

1. Edit `data/products.csv` with new products
2. Restart the kafka-producer service:

```bash
docker-compose restart kafka-producer
```

Or for automatic loading:

```bash
docker-compose down
docker-compose up -d
```

## 📦 Services

### 1. Zookeeper
- Manages Kafka cluster
- Port: 2181

### 2. Kafka Broker
- Message streaming platform
- Ports: 9092 (internal), 9093 (external)

### 3. PostgreSQL
- Primary data store
- Port: 5432
- Database: products_db

### 4. Redis
- Session storage and caching
- Port: 6379

### 5. Kafka Producer
- Loads initial data
- Simulates price changes
- Publishes events to Kafka

### 6. Stream Processor
- Consumes Kafka events
- Updates watchlists
- Sends notifications

### 7. Batch Processor
- Analytics generation
- Data cleanup
- CSV exports

### 8. API
- REST API endpoints
- Business logic
- Port: 8000

### 9. Frontend
- Streamlit web interface
- User interaction
- Port: 8501


### View Logs

```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f kafka-producer
docker-compose logs -f stream-processor
docker-compose logs -f batch-processor
```

### Database Access

```bash
# Connect to PostgreSQL
docker-compose exec postgres psql -U dataplatform -d products_db
```

## 🔧 Maintenance

### Update Dataset

```bash
# Edit data/products.csv
# Then restart services
docker-compose restart kafka-producer batch-processor
```

### Clean Everything

```bash
docker-compose down -v
rm -rf data/products_export.csv data/price_history_export.csv
docker-compose up -d
```

## 🐛 Troubleshooting

### Services Won't Start

```bash
# Check Docker resources
docker stats

# Increase memory in Docker Desktop settings
# Recommended: 6-8GB RAM
```
## 🎯 Project Highlights

## 🎯 Project Highlights
✅ Containerization with Docker
✅ Service orchestration with docker-compose
✅ Health checks and restart policies
✅ Volume management for data persistence
✅ Network isolation
✅ Environment-based configuration
✅ Logging and monitoring
✅ Stream processing (Kafka)
✅ Batch processing (scheduled jobs)
✅ Data storage (PostgreSQL)
✅ Caching (Redis)
✅ ETL pipeline (CSV to database)
✅ Real-time analytics
✅ Data export capabilities
✅ RESTful API design
✅ Session management
✅ Error handling
✅ Data validation
✅ Database indexing
✅ Connection pooling
✅ API documentation
