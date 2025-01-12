# 🌾 KisanAI - Smart Farming Platform

AI-powered agricultural platform with IoT integration, e-commerce, and community features for modern farmers.

[![Python](https://img.shields.io/badge/Python-3.10+-blue.svg)](https://www.python.org/)
[![Django](https://img.shields.io/badge/Django-5.1.1-green.svg)](https://www.djangoproject.com/)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

---

## ✨ Features

### 🛒 E-Commerce Platform
- Product catalog with categories
- Shopping cart and checkout
- Order management
- User profiles and wishlists

### 💧 Smart Irrigation System
- IoT-based monitoring
- Real-time sensor data
- Automated irrigation controls
- Water usage optimization

### 🤖 AI & Machine Learning
- Disease detection using computer vision
- Crop recommendations
- Yield prediction
- Weather-based insights

### 👥 Community Platform
- Farmer collaboration
- Knowledge sharing
- Discussion forums
- Expert advice

### 📚 Resources & Education
- Farming guides and tutorials
- Best practices
- Market information
- Government schemes

---

## 🚀 Tech Stack

**Backend:**
- Django 5.1.1
- PostgreSQL / SQLite
- Django REST Framework

**AI/ML:**
- PyTorch 2.4.0
- TensorFlow
- Ultralytics (YOLO)
- OpenCV
- scikit-learn

**Frontend:**
- HTML5, CSS3, JavaScript
- Bootstrap
- Responsive design

**Others:**
- LangChain (AI integration)
- Google Generative AI
- Twilio (SMS notifications)
- Jazzmin (Admin theme)

---

## 📋 Prerequisites

- Python 3.10 or higher
- pip (Python package manager)
- Git

---

## ⚙️ Installation & Setup

### 1. Clone the Repository
```bash
git clone https://github.com/YOUR_USERNAME/kisanai.git
cd kisanai
```

### 2. Create Virtual Environment
```bash
python -m venv venv
```

### 3. Activate Virtual Environment

**Windows (PowerShell):**
```powershell
.\venv\Scripts\Activate.ps1
```

**Linux/Mac:**
```bash
source venv/bin/activate
```

### 4. Install Dependencies
```bash
pip install -r requirements.txt
```

### 5. Environment Configuration

Create a `.env` file in the root directory:
```env
SECRET_KEY=your-secret-key-here
DEBUG=True
USE_SQLITE=True
```

### 6. Database Setup
```bash
python manage.py migrate
python manage.py collectstatic --noinput
```

### 7. Create Admin User
```bash
python manage.py createsuperuser
```

### 8. Run Development Server
```bash
python manage.py runserver
```

Visit: `http://127.0.0.1:8000/`

---

## 📁 Project Structure

```
kisanai/
├── api/                    # Django project settings
├── shop/                   # E-commerce module
├── smartirrigation/        # IoT irrigation system
├── community/              # Community features
├── resources/              # Educational resources
├── static/                 # Static files (CSS, JS, images)
├── templates/              # HTML templates
├── media/                  # User uploads
├── manage.py              # Django management script
└── requirements.txt       # Python dependencies
```

---

## 🎯 Usage

### Admin Panel
Access at: `http://127.0.0.1:8000/admin/`
- Manage products, orders, users
- View analytics and reports
- Configure system settings

### User Features
- Browse and purchase products
- Monitor irrigation systems
- Participate in community discussions
- Access farming resources

---

## 🔧 Configuration

### Database

**For Local Development (SQLite):**
```env
USE_SQLITE=True
```

**For Production (PostgreSQL):**
```env
USE_SQLITE=False
DB_NAME=your_db_name
DB_USER=your_db_user
DB_HOST=your_db_host
DB_PASSWORD=your_db_password
DB_PORT=5432
```

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

---

## 👨‍💻 Developer

Created with ❤️ for farmers

---

## 📞 Support

For support, email support@kisanai.com or create an issue in this repository.
