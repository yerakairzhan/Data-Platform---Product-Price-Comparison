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

### Prerequisites

- Docker Desktop for Mac M1
- At least 8GB RAM available for Docker
- 10GB free disk space

### Installation

1. **Clone or create the project structure:**

```bash
mkdir data-platform && cd data-platform
```

2. **Create all directories:**

```bash
mkdir -p data kafka-producer stream-processor batch-processor api frontend
```

3. **Copy all the provided files to their respective directories**

4. **Start the platform:**

```bash
docker-compose up -d
```

5. **Check service health:**

```bash
docker-compose ps
```

6. **View logs:**

```bash
docker-compose logs -f
```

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

## 🧪 Testing the Platform

### Test Search Functionality

1. Open http://localhost:8501
2. Search for "iPhone" or "MacBook"
3. View results from multiple stores
4. Check price comparisons

### Test Watchlist

1. Search for a product
2. Click "Watch" button
3. Go to Watchlist page
4. Wait for price changes (30 seconds simulation interval)
5. Check for notifications

### Test Shopping List

1. Search for products
2. Add items to shopping list
3. View total price
4. Mark items as purchased
5. Check updated total

### Test Recommendations

1. Search for multiple products
2. Go back to search page
3. View "You Might Also Like" section
4. See products from similar categories

## 📈 Monitoring

### View Logs

```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f kafka-producer
docker-compose logs -f stream-processor
docker-compose logs -f batch-processor
```

### Check Service Health

```bash
# API health check
curl http://localhost:8000/health

# PostgreSQL
docker-compose exec postgres pg_isready

# Redis
docker-compose exec redis redis-cli ping
```

### Database Access

```bash
# Connect to PostgreSQL
docker-compose exec postgres psql -U dataplatform -d products_db

# View products
SELECT * FROM products LIMIT 10;

# View price history
SELECT * FROM price_history ORDER BY changed_at DESC LIMIT 10;
```

## 🔧 Maintenance

### Update Dataset

```bash
# Edit data/products.csv
# Then restart services
docker-compose restart kafka-producer batch-processor
```

### Backup Database

```bash
docker-compose exec postgres pg_dump -U dataplatform products_db > backup.sql
```

### Restore Database

```bash
cat backup.sql | docker-compose exec -T postgres psql -U dataplatform -d products_db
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

### Kafka Connection Issues

```bash
# Check Kafka logs
docker-compose logs kafka

# Restart Kafka
docker-compose restart zookeeper kafka
```

### Database Connection Issues

```bash
# Check PostgreSQL logs
docker-compose logs postgres

# Verify credentials in .env file
```

### Frontend Can't Connect to API

```bash
# Check API is running
curl http://localhost:8000/health

# Check frontend logs
docker-compose logs frontend
```

## 📚 API Documentation

Access interactive API docs at: http://localhost:8000/docs

### Main Endpoints

- `POST /search` - Search products
- `GET /recommendations/{session_id}` - Get recommendations
- `POST /watchlist` - Add to watchlist
- `GET /watchlist/{session_id}` - Get watchlist
- `POST /shopping-list` - Add to shopping list
- `GET /shopping-list/{session_id}` - Get shopping list
- `PUT /shopping-list/purchase` - Update purchase status
- `GET /notifications/{session_id}` - Get price notifications

## 🎯 Project Highlights

### DevOps Practices

✅ Containerization with Docker
✅ Service orchestration with docker-compose
✅ Health checks and restart policies
✅ Volume management for data persistence
✅ Network isolation
✅ Environment-based configuration
✅ Logging and monitoring

### Data Engineering

✅ Stream processing (Kafka)
✅ Batch processing (scheduled jobs)
✅ Data storage (PostgreSQL)
✅ Caching (Redis)
✅ ETL pipeline (CSV to database)
✅ Real-time analytics
✅ Data export capabilities

### Software Engineering

✅ RESTful API design
✅ Session management
✅ Error handling
✅ Data validation
✅ Database indexing
✅ Connection pooling
✅ API documentation

## 🔄 Future Enhancements

- Add authentication and user accounts
- Implement GraphQL API
- Add Elasticsearch for better search
- Grafana dashboards for monitoring
- CI/CD pipeline with GitHub Actions
- Kubernetes deployment
- Machine learning for price predictions
- Email notifications for price drops
- Mobile app with React Native

## 📝 License

This project is for educational purposes.

## 👥 Contributing

This is a learning project. Feel free to fork and modify for your needs!

## 📧 Support

For issues or questions, check the troubleshooting section or review service logs.

---

**Built with ❤️ for DevOps & Data Engineering Learning**