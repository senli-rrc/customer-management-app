# Customer Management App

A Ruby on Rails application for managing customer information with both a public interface and an administrative backend powered by ActiveAdmin.

## 🚀 Features

### Public Interface
- **Customer List View**: Display all customers with filtering options
- **Alphabetized View**: Customers sorted alphabetically by name
- **Missing Email Filter**: View customers without email addresses
- **Image Support**: Customer profile images with Active Storage
- **Responsive Design**: Modern UI with Bulma CSS framework

### Administrative Interface (ActiveAdmin)
- **Admin Dashboard**: Comprehensive overview of system data
- **Customer Management**: Full CRUD operations for customer records
- **Admin User Management**: Manage administrative users
- **Search & Filter**: Advanced search capabilities with Ransack
- **Secure Authentication**: Devise-powered admin authentication

## 🛠 Technical Stack

- **Ruby Version**: 3.2.2
- **Rails Version**: 8.0.2
- **Database**: SQLite3 (development)
- **Authentication**: Devise
- **Admin Interface**: ActiveAdmin
- **Asset Pipeline**: Sprockets
- **Styling**: Bulma CSS Framework
- **JavaScript**: Stimulus + Turbo (Hotwire)

## 📋 System Dependencies

- Ruby 3.2.2
- Rails 8.0.2
- SQLite3
- Node.js (for asset compilation)
- ImageMagick (for image processing)

## ⚙️ Installation & Setup

### 1. Clone the Repository
```bash
git clone https://github.com/senli-rrc/customer-management-app.git
cd customer-management-app
```

### 2. Install Dependencies
```bash
bundle install
```

### 3. Database Setup
```bash
# Create and migrate the database
rails db:create
rails db:migrate

# Seed the database (creates default admin user)
rails db:seed
```

### 4. Start the Application
```bash
rails server
```

The application will be available at `http://localhost:3000`

## 🔐 Default Admin Credentials

After running `rails db:seed`, you can access the admin interface with:
- **URL**: `http://localhost:3000/admin`
- **Email**: `admin@example.com`
- **Password**: `password`

> ⚠️ **Important**: Change these default credentials in production!

## 📖 Usage

### Public Routes
- `/` - Main customer listing page
- `/customers/alphabetized` - Customers sorted alphabetically
- `/customers/missing_email` - Customers without email addresses

### Admin Routes
- `/admin` - Admin dashboard
- `/admin/customers` - Manage customers
- `/admin/admin_users` - Manage admin users
- `/admin/comments` - View system comments

## 🗃 Database Schema

### Customers Table
- `full_name` - Customer's full name
- `phone_number` - Contact phone number (optional)
- `email_address` - Email address (optional)
- `notes` - Additional notes about the customer
- `image` - Profile image (Active Storage attachment)

### Admin Users Table
- `email` - Admin user email (required)
- `encrypted_password` - Encrypted password
- Standard Devise fields for authentication