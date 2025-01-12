# KisanAI Project Setup Guide

## Project Overview
KisanAI is a Django-based web application for farmers with features including:
- Smart Irrigation System
- E-commerce Shop
- Community Features
- Resource Management
- AI/ML capabilities (Disease Detection, etc.)

## Setup Instructions

### 1. Virtual Environment (Already Created)
The virtual environment has been created and activated in the `venv` folder.

### 2. Install Dependencies (Already Completed)
All requirements from `requirements.txt` have been installed, including:
- Django 5.1.1
- PostgreSQL support (psycopg2-binary)
- Machine Learning libraries (PyTorch, TensorFlow, Ultralytics)
- Google AI & LangChain
- And many more...

### 3. Database Configuration
The project is configured to use **SQLite** for local development.

- Local: SQLite (db.sqlite3) - Default for development
- Production: PostgreSQL (Supabase) - Configure in .env file

To switch to PostgreSQL, set `USE_SQLITE=False` in `.env` file.

### 4. Environment Variables
A `.env` file has been created with the following variables:
```
SECRET_KEY=<your-secret-key>
DEBUG=True
USE_SQLITE=True
```

### 5. Database Migrations (Already Applied)
All migrations have been applied successfully.

### 6. Static Files (Already Collected)
Static files have been collected to the `staticfiles` directory.

## Running the Project

### Start Development Server
```powershell
# Activate virtual environment (if not already active)
.\venv\Scripts\Activate.ps1

# Run the development server
python manage.py runserver
```

The application will be available at: **http://127.0.0.1:8000/**

### Create Superuser (Admin Account)
```powershell
.\venv\Scripts\Activate.ps1
python manage.py createsuperuser
```

Then access the admin panel at: **http://127.0.0.1:8000/admin/**

## Project Structure

- **api/** - Main Django project settings
- **shop/** - E-commerce functionality
- **community/** - Community features
- **resources/** - Resource management
- **smartirrigation/** - IoT irrigation system
- **example/** - Example app
- **static/** - Static assets (CSS, JS, images)
- **templates/** - HTML templates
- **media/** - User uploaded files

## Key Features

1. **Backend Admin** - Django admin with Jazzmin theme
2. **Shop** - Product listings, cart, checkout
3. **Smart Irrigation** - IoT-based irrigation monitoring
4. **AI Features** - Disease detection, ML models
5. **Community** - Farmer community platform
6. **Resources** - Educational resources and guides

## Development Tips

- Keep `DEBUG=True` for development
- Use SQLite for local development
- Static files are served from `staticfiles/` directory
- Media files will be stored in `media/` directory

## Troubleshooting

### Database Issues
If you encounter database errors, ensure `USE_SQLITE=True` in `.env` file.

### Static Files Not Loading
Run: `python manage.py collectstatic`

### Port Already in Use
Use a different port: `python manage.py runserver 8080`

## Next Steps

1. Create a superuser account
2. Access the admin panel
3. Add products, categories, etc.
4. Configure additional settings as needed
5. Start developing!

---

**Happy Coding! 🚀**
