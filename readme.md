## Database Setup

1. Create database
```sql
CREATE DATABASE mindmetrics_database;

psql -d mindmetrics_database -f database/schema.sql

psql -d mindmetrics_database -f database/seed.sql

