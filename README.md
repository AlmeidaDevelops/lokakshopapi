# Lokay Shop API

This is the backend API for Lokay Shop, a platform designed to connect local stores with customers. It provides a complete set of RESTful endpoints to manage users, stores, products, orders, and reviews.

## API Resources

The API provides endpoints for the following resources:

*   **Users (`/api/usuarios`):** Manage user accounts, profiles, and authentication.
*   **Stores (`/api/tiendas`):** Create and manage stores, including details and ownership.
*   **Store Categories (`/api/categoria_tiendas`):** Categorize stores (e.g., "food", "clothing").
*   **Products (`/api/productos`):** Manage products for each store, including pricing and inventory.
*   **Product Categories (`/api/categoria_productos`):** Categorize products within stores.
*   **Orders (`/api/pedidos`):** Create and manage orders between customers and stores.
*   **Reviews (`/api/resenas`):** Allow users to leave reviews and ratings for stores.

## Technologies Used

*   **Backend:** Ruby on Rails
*   **Database:** PostgreSQL
*   **Deployment:** Kamal

## Getting Started

To get a local copy of the API up and running, follow these steps.

### Prerequisites

*   Ruby 3.3.0 (as defined in `.ruby-version`)
*   Bundler
*   PostgreSQL

### Installation

1.  **Clone the repository:**
    ```sh
    git clone <your-repo-url>
    ```

2.  **Navigate to the project directory:**
    ```sh
    cd lokayshopapi
    ```

3.  **Install dependencies:**
    ```sh
    bundle install
    ```

4.  **Create and set up the database:**
    ```sh
    rails db:create
    rails db:migrate
    rails db:seed # Optional: to populate the database with initial data
    ```

5.  **Start the server:**
    ```sh
    rails server
    ```
    The API will be available at `http://localhost:3000`.

## API Usage Example

You can interact with the API using any HTTP client, like `curl` or Postman.

**Example: Get all users**
```sh
curl -X GET http://localhost:3000/api/usuarios
```

**Example: Create a new user**
```sh
curl -X POST -H "Content-Type: application/json" \
-d '{"usuario": {"nombre": "Ana", "apellido": "Gomez", "correo": "ana.gomez@example.com", "telefono": "123456789", "contrasena": "supersecret"}}' \
http://localhost:3000/api/usuarios
```

## How to Run the Test Suite

This project uses Minitest for testing. To run the test suite, execute the following command:
```sh
rails test
```

## Database Schema

The database schema is defined in `db/schema.rb`. It consists of the following tables:

*   `usuarios`
*   `tiendas`
*   `categoria_tiendas`
*   `productos`
*   `categoria_productos`
*   `pedidos`
*   `resenas`

## Contributing

Contributions are what make the open-source community such an amazing place to learn, inspire, and create. Any contributions you make are **greatly appreciated**.

If you have a suggestion that would make this better, please fork the repo and create a pull request. You can also simply open an issue with the tag "enhancement".

1.  Fork the Project
2.  Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3.  Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4.  Push to the Branch (`git push origin feature/AmazingFeature`)
5.  Open a Pull Request

## License

This project is licensed under the MIT License.