from contextlib import asynccontextmanager
from typing import List, Optional

from fastapi import Depends, FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from config import settings
from database import Product, create_tables, get_db


class ProductBase(BaseModel):
    name: str
    price: float = Field(..., gt=0)
    description: Optional[str] = None
    stock: int = Field(..., ge=0)


class ProductResponse(ProductBase):
    id: int

    class ConfigDict:
        from_attributes = True


class ProductCreate(ProductBase):
    pass


class ProductUpdate(BaseModel):
    name: Optional[str] = None
    price: Optional[float] = Field(None, gt=0)
    description: Optional[str] = None
    stock: Optional[int] = Field(None, ge=0)


class ProductStockResponse(BaseModel):
    product_id: int
    stock: int


@asynccontextmanager
async def lifespan(app: FastAPI):
    await create_tables()
    yield


app = FastAPI(title=settings.app_name, lifespan=lifespan)

# Configure CORS
app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "http://localhost:3000",     # React dev server
        "http://localhost:8080",     # Vue dev server  
        "http://localhost:63126",    # Flutter web dev server
        "http://127.0.0.1:3000",     # Alternative localhost
        "http://127.0.0.1:8080",     # Alternative localhost
        "http://127.0.0.1:63126",    # Alternative localhost
        "*",                         # Allow all origins (for development only)
    ],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.get("/")
async def root():
    return {"message": "Welcome to FastAPI Template"}


@app.get(
    "/products",
    response_model=List[ProductResponse],
    summary="Retrieve all products"
)
async def get_products(db: AsyncSession = Depends(get_db)):
    result = await db.execute(select(Product))
    products = result.scalars().all()
    return products


@app.get(
    "/products/{product_id}",
    response_model=ProductResponse,
    summary="Retrieve a single product by ID",
)
async def get_product(product_id: int, db: AsyncSession = Depends(get_db)):
    result = await db.execute(select(Product).filter_by(id=product_id))
    product = result.scalar_one_or_none()  # Get a single ORM object or None
    if product is None:
        raise HTTPException(status_code=404, detail="Product not found")
    return product


@app.get(
    "/products/{product_id}/stock",
    response_model=ProductStockResponse,
    summary="Get stock quantity for a product by ID",
)
async def get_product_stock(product_id: int, db: AsyncSession = Depends(get_db)):
    result = await db.execute(select(Product).filter_by(id=product_id))
    product = result.scalar_one_or_none()
    if product is None:
        raise HTTPException(status_code=404, detail="Product not found")
    return ProductStockResponse(product_id=product.id, stock=product.stock)


@app.post(
        "/products",
        response_model=ProductResponse
)
async def create_product(product: ProductCreate,
                         db: AsyncSession = Depends(get_db)):
    db_product = Product(**product.model_dump())
    db.add(db_product)
    await db.commit()
    await db.refresh(db_product)
    return db_product


@app.put(
    "/products/{product_id}",
    response_model=ProductResponse,
    summary="Update an existing product",
)
async def update_product(
    product_id: int, product: ProductUpdate, db: AsyncSession = Depends(get_db)
):
    result = await db.execute(select(Product).filter_by(id=product_id))
    db_product = result.scalar_one_or_none()

    if db_product is None:
        raise HTTPException(status_code=404, detail="Product not found")

    product_data = product.model_dump(exclude_unset=True)
    for key, value in product_data.items():
        setattr(db_product, key, value)

    db.add(db_product)  # Still need to add to session to mark as dirty/changed
    await db.commit()
    await db.refresh(db_product)
    return db_product


@app.delete(
        "/products/{product_id}",
        status_code=204,
        summary="Delete a product"
)
async def delete_product(product_id: int, db: AsyncSession = Depends(get_db)):
    result = await db.execute(select(Product).filter_by(id=product_id))
    db_product = result.scalar_one_or_none()

    if db_product is None:
        raise HTTPException(status_code=404, detail="Product not found")

    await db.delete(db_product)
    await db.commit()
    return {"detail": "Product deleted successfully"}


if __name__ == "__main__":
    import uvicorn

    uvicorn.run(app, host="0.0.0.0", port=8000)
