# Data Platform Project - Product Price Comparison

A comprehensive DevOps data platform for product price comparison with real-time stream processing and batch analytics.

## Architecture

This platform demonstrates a complete data engineering stack with:

- **Stream Processing**: Apache Kafka for real-time price change events
- **Batch Processing**: Periodic analytics, cleanup, and CSV exports
- **Data Storage**: PostgreSQL for structured data, Redis for caching and sessions
- **API Layer**: FastAPI REST API
- **Frontend**: Streamlit web application
- **Infrastructure**: Docker containerization with docker-compose

## 🚀 Quick Start

### Installation

**Clone the project:** 
```bash
git clone https://github.com/yerakairzhan/devops-data-platform**
```
**The Data Platform consists of 13 microservices organized into 4 layers:**

1. Infrastructure Layer (5 services) - Core data infrastructure
2. Platform Layer (4 services) - Data platform capabilities
3. Processing Layer (2 services) - Data processing
4. Application Layer (3 services) - User-facing services


# Infrastructure Layer

## Zookeeper

**Purpose:** Coordinates Kafka brokers
**Port:** 2181

**Responsibilities:**

* Manages Kafka metadata
* Handles leader election
* Tracks broker health

---

## Kafka Broker

**Purpose:** Distributed event streaming
**Ports:** 9092 (internal), 9093 (external)

**Responsibilities:**

* Publishes and consumes messages
* Stores and replays events
* Powers real-time pipelines

**Main Topics:**

* `product-events`
* `ingestion-events`

---

## PostgreSQL

**Purpose:** Primary relational database
**Port:** 5433 → 5432

**Stores:**

* Product catalog
* Search history
* Watchlists
* Shopping lists
* Price history
* Dataset metadata
* Data lineage
* Data quality metrics

---

## Redis

**Purpose:** In-memory cache and session store
**Port:** 6380 → 6379

**Used for:**

* Cached product data
* User sessions
* Notifications

---

## MinIO (Data Lake)

**Purpose:** S3-compatible object storage
**Ports:** 9000 (API), 9001 (Console)

**Data Lake Zones:**

* `raw/` – Original ingested files
* `clean/` – Validated datasets
* `curated/` – Business-ready outputs
* `analytics/` – Batch reports
* `events/` – Archived Kafka events

---

# Platform Layer

## Data Lake Manager

**Purpose:** Internal module for interacting with MinIO

**Responsibilities:**

* Upload/download objects
* Parquet conversions
* Standardized lake operations

---

## Metadata Service

**Purpose:** Lightweight data catalog
**Port:** 8001

**Features:**

* Dataset registry
* Schema and version tracking
* Lineage tracking
* Data quality metrics
* REST API for discovery

---

## Ingestion Orchestrator

**Purpose:** Multi-source ingestion pipeline

**Responsibilities:**

* Load CSV/JSON/API data
* Upload raw data to MinIO
* Register metadata
* Insert validated data into PostgreSQL
* Publish ingestion events to Kafka

---

## Kafka Producer (Simulation)

**Purpose:** Generates synthetic price-change events
**Used for:**

* Stream processing testing
* Real-time notifications

---

# Processing Layer

## Stream Processor

**Purpose:** Real-time event consumer

**Responsibilities:**

* Update Redis cache
* Detect price changes
* Generate notifications
* Archive events to MinIO

---

## Batch Processor

**Purpose:** Scheduled analytics engine

**Responsibilities:**

* Periodic analytics generation
* Export reports to MinIO
* Cleanup historical data

---

# Application Layer

## Main API

**Purpose:** REST API for application features
**Port:** 8000

**Capabilities:**

* Product search
* Recommendations
* Watchlist management
* Shopping list operations
* Notification retrieval

---

## Frontend

**Purpose:** User-facing application
**Port:** 8501

**Pages:**

* Search
* Watchlist
* Shopping List

---

## Analytics Dashboard

**Purpose:** Visualization and business insights
**Port:** 8502

**Includes:**

* Product analytics
* Price trends
* User behavior
* Data quality metrics

### Adding New Products

1. Edit `data/products.csv` with new products
2. Restart the kafka-producer service:

```bash
docker-compose restart kafka-producer
```


### View Logs

```bash
# All services
make logs
```

### Database Access

```bash
# Connect to PostgreSQL
docker-compose exec postgres psql -U dataplatform -d products_db
```

## 🔧 Maintenance

### Update Dataset

```bash
# Edit data
# Then restart services
docker-compose restart kafka-producer batch-processor
```

## 🎯 Project Highlights

1. Containerization with Docker
2. Service orchestration with docker-compose
3. Health checks and restart policies
4. Volume management for data persistence
5. Network isolation
6. Environment-based configuration
7. Logging and monitoring
8. Stream processing (Kafka)
9. Batch processing (scheduled jobs)
10. Data storage (PostgreSQL)
11. Caching (Redis)
12. ETL pipeline (CSV to database)
13. Real-time analytics
14. Data export capabilities
15. RESTful API design
16. Session management
17. Error handling
18. Data validation
19. Database indexing
20. Connection pooling
21. API documentation

## Next update:
1. Grafana
2. CI/CD for testing
3. Kubernetes
4. Authorization
5. Nomad
