# Product Management App

A Flutter frontend application for managing products that connects to a FastAPI backend. This app provides a complete CRUD (Create, Read, Update, Delete) interface for product management.

## Features

- **Product List View**: Grid layout displaying all products with their basic information
- **Add Product**: Dialog form to create new products with validation
- **Edit Product**: Dialog form to modify existing product details
- **Product Details**: Detailed view showing comprehensive product information
- **Delete Product**: Confirmation dialog for safe product deletion
- **Real-time Updates**: Automatic refresh after CRUD operations
- **Error Handling**: User-friendly error messages and loading states

## UI Design

The application is built based on Figma designs with a modern, clean interface featuring:
- Blue color scheme (#2196F3 primary)
- Card-based layout for products
- Consistent iconography and typography
- Responsive grid layout
- Material Design 3 components

## Backend Integration

Connects to the FastAPI backend from the `03_python_fastapi_project` folder via HTTP API calls:
- `GET /products/` - Fetch all products
- `GET /products/{id}` - Fetch specific product
- `POST /products/` - Create new product
- `PUT /products/{id}` - Update existing product
- `DELETE /products/{id}` - Delete product

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── product.dart         # Product data model
├── services/
│   └── api_service.dart     # HTTP API service
├── screens/
│   └── product_list_screen.dart  # Main product list screen
└── widgets/
    ├── product_card.dart         # Product display card
    ├── add_product_dialog.dart   # Add product form
    ├── edit_product_dialog.dart  # Edit product form
    ├── product_details_dialog.dart  # Product details view
    └── delete_confirmation_dialog.dart  # Delete confirmation
```

## Setup Instructions

1. **Prerequisites**:
   - Flutter SDK installed
   - FastAPI backend running (from `03_python_fastapi_project`)

2. **Install Dependencies**:
   ```bash
   flutter pub get
   ```

3. **Configure API URL**:
   Update the `baseUrl` in `lib/services/api_service.dart` to match your FastAPI backend URL:
   ```dart
   static const String baseUrl = 'http://localhost:8000';
   ```

4. **Run the Application**:
   
   **For Web Browser (Chrome):**
   ```bash
   flutter run -d chrome
   ```
   
   **For Mobile/Desktop:**
   ```bash
   flutter run
   ```
   
   **Using VS Code:**
   - Ctrl+Shift+P → "Tasks: Run Task" → "Flutter Run"
   - Or use F5 to debug
   
   **Check Available Devices:**
   ```bash
   flutter devices
   ```

## Backend Setup

Make sure the FastAPI backend is running first:

1. Navigate to the backend project:
   ```bash
   cd ../03_python_fastapi_project
   ```

2. Start the FastAPI server:
   ```bash
   uvicorn main:app --reload
   ```

The backend should be accessible at `http://localhost:8000` with API documentation at `http://localhost:8000/docs`.

## Testing

The app includes comprehensive error handling for:
- Network connectivity issues
- Invalid API responses
- Form validation errors
- Loading states for all operations

## Development Notes

- Built with Flutter 3.8+ and Material Design 3
- Uses HTTP package for API communication
- Implements proper state management with StatefulWidget
- Form validation for all input fields
- Responsive design for different screen sizes

## API Configuration

If your FastAPI backend runs on a different port or host, update the `baseUrl` in `lib/services/api_service.dart`. For production deployment, replace `localhost` with your server's IP address or domain.

## Contributing

1. Ensure the FastAPI backend is running and accessible
2. Test all CRUD operations after making changes
3. Follow Flutter/Dart coding conventions
4. Update this README if adding new features
