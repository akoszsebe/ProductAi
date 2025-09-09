# FastAPI Template

A simple FastAPI template with database integration using SQLAlchemy and SQLite.

## Features

- FastAPI web framework
- SQLAlchemy ORM with SQLite database, using async engine
- Pydantic models for data validation
- User management endpoints
- Environment configuration with python-dotenv
- Development dependencies for testing and code formatting

## Installation

This project uses `uv` for dependency management. Make sure you have `uv` installed:

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

Install dependencies:

```bash
uv sync
```

## Running the Application

### Development Mode (with auto-reload)

```bash
uv run uvicorn main:app --reload
```

### Production Mode

```bash
uv run uvicorn main:app --host 0.0.0.0 --port 8000
```

The application will be available at `http://localhost:8000`

## API Endpoints

- `GET /` - Welcome message
- `POST /products` - Create a new product
- `GET /products` - Get all products
- `GET /products/{id}` - Get a product by id
- `PUT /products` - Update a product
- `DELETE /products/{id}` - Delete a product by id

## Example Usage

### Create a product (POST)

```bash
curl -X POST "http://localhost:8000/products" \
     -H "Content-Type: application/json" \
     -d '{
     "name": "Wireless Mouse",
     "price": 25.99,
     "description": "Ergonomic wireless mouse with adjustable DPI.",
     "stock": 150
     }'
```

### Get all products (GET)

```bash
curl -X GET "http://localhost:8000/products"
```

### Get Product by id (GET)

```bash
curl -X GET "http://localhost:8000/products/1"
```

### Update a Product (PUT)

```bash
curl -X PUT "http://localhost:8000/products/1" \
     -H "Content-Type: application/json" \
     -d '{
     "name": "Wireless Gaming Mouse",
     "price": 35.50,
     "description": "High-performance wireless gaming mouse with RGB lighting.",
     "stock": 120
     }'
```

### Delete a Product (DELETE)

```bash
curl -X DELETE "http://localhost:8000/products/1"
```

## Configuration

Create a `.env` file in the project root to customize settings:

```env
APP_NAME=My FastAPI App
DATABASE_URL=sqlite+aiosqlite:///./app.db
DEBUG=true
```

## Database

The application uses SQLite by default, using the aiosqlite engine. The database file (`app.db`) will be created automatically when you first run the application.

## Development

Run tests:

```bash
uv run pytest
```

Format code:

```bash
uv run black .
uv run isort .
```

Lint code:

```bash
uv run flake8 .
```
