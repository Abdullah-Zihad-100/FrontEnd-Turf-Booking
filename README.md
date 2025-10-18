# 🏟️ Turf Booking System - Full Stack Application

**Khelbi Naki BD** - Premium Turf Booking Platform

A comprehensive full-stack application for managing sports turf bookings with integrated payment processing, role-based access control, and real-time availability management.

![React](https://img.shields.io/badge/React-19.1+-61DAFB?logo=react)
![TypeScript](https://img.shields.io/badge/TypeScript-5.0+-3178C6?logo=typescript)
![Node.js](https://img.shields.io/badge/Node.js-18+-339933?logo=node.js)
![MongoDB](https://img.shields.io/badge/MongoDB-7.0+-47A248?logo=mongodb)
![Status](https://img.shields.io/badge/Status-Production%20Ready-brightgreen)

---

## 📋 Table of Contents

- [Features](#-features)
- [Tech Stack](#-tech-stack)
- [Project Structure](#-project-structure)
- [Getting Started](#-getting-started)
- [Environment Variables](#-environment-variables)
- [Scripts](#-scripts)
- [API Documentation](#-api-documentation)
- [Production Improvements](#-production-improvements)
- [Deployment](#-deployment)
- [Contributing](#-contributing)
- [License](#-license)

---

## ✨ Features

### 🔐 **Authentication & Authorization**
- JWT-based authentication with access & refresh tokens
- Email verification with OTP (6-digit codes)
- Secure password reset flow
- Role-based access control (User, Admin, Manager)
- Account activation/deactivation

### 🏟️ **Turf Management**
- Flexible pricing system (day-type & time-slot based)
- Multiple admin assignment per turf
- Image upload with Cloudinary integration
- Operating hours management
- Amenities and location tracking
- SEO-friendly URL slugs

### 📅 **Booking System**
- Real-time availability checking
- Conflict detection and prevention
- Advance payment support (20% or full)
- Bkash payment integration
- Booking status tracking (pending, confirmed, completed, cancelled)
- Booking history with filters

### 💳 **Payment Processing**
- Bkash payment gateway integration
- Advance payment (20%) or full payment options
- Transaction verification
- Payment status tracking
- Refund management

### 👥 **User Management**
- User profiles with editable information
- Profile picture upload
- Booking history
- Account settings

### 📊 **Admin Dashboard**
- Revenue analytics
- Booking statistics
- User management
- Turf management
- Real-time insights

### 🎨 **Modern UI/UX**
- Responsive design (mobile-first)
- Dark/light theme support
- Smooth animations with Framer Motion
- Loading skeletons
- Error boundaries
- Offline detection
- Toast notifications

---

## 🛠️ Tech Stack

### **Frontend**
- **Framework**: React 19.1 with TypeScript
- **Build Tool**: Vite
- **Routing**: React Router v7
- **State Management**: 
  - Zustand (global state)
  - TanStack Query (server state)
- **Styling**: Tailwind CSS 4.1
- **UI Components**: Custom components + DaisyUI
- **Animations**: Framer Motion
- **Forms**: React Hook Form + Zod
- **HTTP Client**: Axios
- **Date Handling**: date-fns
- **Icons**: Lucide React, React Icons
- **Notifications**: Sonner

### **Backend**
- **Runtime**: Node.js 18+
- **Framework**: Express.js 5.1
- **Language**: TypeScript
- **Database**: MongoDB with Mongoose
- **Authentication**: JWT (jsonwebtoken)
- **Validation**: Zod
- **File Upload**: Cloudinary
- **Email**: Nodemailer
- **Security**: bcrypt, helmet, cors
- **Logging**: Winston
- **Testing**: Vitest

### **DevOps & Tools**
- **Package Manager**: pnpm
- **Linting**: ESLint
- **Code Formatting**: Prettier (recommended)
- **Version Control**: Git
- **API Testing**: Postman (collection included)

---

## 📁 Project Structure

```
turf-booking-app/
├── frontend/                      # React frontend application
│   ├── src/
│   │   ├── api/                  # API client & services
│   │   ├── AuthPage/             # Authentication pages
│   │   ├── Components/           # Reusable components
│   │   │   ├── TurfDetails/      # Turf detail subcomponents
│   │   │   ├── ErrorBoundary.tsx
│   │   │   ├── OfflineIndicator.tsx
│   │   │   └── ...
│   │   ├── Config/               # App configuration
│   │   │   └── constants.ts      # Centralized constants
│   │   ├── Dashboard/            # Dashboard components
│   │   ├── Hooks/                # Custom React hooks
│   │   │   ├── useDebounce.ts
│   │   │   ├── useLocalStorage.ts
│   │   │   └── useNetworkStatus.ts
│   │   ├── Layouts/              # Layout components
│   │   ├── lib/                  # Core utilities
│   │   │   └── apiClient.ts      # Enhanced Axios client
│   │   ├── Pages/                # Page components
│   │   ├── Provider/             # Context providers
│   │   ├── Router/               # Route configuration
│   │   ├── Store/                # Zustand stores
│   │   ├── types/                # TypeScript types
│   │   └── utils/                # Utility functions
│   │       ├── formValidation.ts
│   │       ├── imageUtils.ts
│   │       └── logger.ts
│   ├── public/                   # Static assets
│   ├── PRODUCTION_IMPROVEMENTS.md # Production features guide
│   ├── MIGRATION_GUIDE.md        # Migration instructions
│   ├── QUICK_START.md            # Quick reference
│   └── package.json
│
├── backend/                       # Node.js backend API
│   ├── src/
│   │   ├── config/               # Configuration
│   │   ├── controllers/          # Route controllers
│   │   ├── lib/                  # Database connection
│   │   ├── middlewares/          # Express middlewares
│   │   ├── models/               # Mongoose models
│   │   ├── routes/               # API routes
│   │   ├── schemas/              # Zod validation schemas
│   │   ├── services/             # Business logic
│   │   ├── tests/                # Test files
│   │   └── utils/                # Utility functions
│   ├── logs/                     # Application logs
│   ├── postman/                  # Postman collection
│   └── package.json
│
└── README.md                      # This file
```

---

## 🚀 Getting Started

### Prerequisites

- **Node.js** 18+ ([Download](https://nodejs.org/))
- **pnpm** ([Install](https://pnpm.io/installation))
- **MongoDB** 7.0+ (Local or [MongoDB Atlas](https://www.mongodb.com/cloud/atlas))
- **Cloudinary Account** ([Sign up](https://cloudinary.com/))
- **Email SMTP** (Gmail, SendGrid, etc.)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/faisaldot/turf-booking-backend.git
   cd turf-booking-app
   ```

2. **Install dependencies**

   **Frontend:**
   ```bash
   cd frontend
   pnpm install
   ```

   **Backend:**
   ```bash
   cd ../backend
   pnpm install
   ```

3. **Set up environment variables**

   Create `.env` files in both frontend and backend directories.
   
   See [Environment Variables](#-environment-variables) section below.

4. **Start development servers**

   **Backend** (Terminal 1):
   ```bash
   cd backend
   pnpm dev
   ```
   Backend runs on: `http://localhost:5000`

   **Frontend** (Terminal 2):
   ```bash
   cd frontend
   pnpm dev
   ```
   Frontend runs on: `http://localhost:5173`

5. **Access the application**
   - Frontend: http://localhost:5173
   - Backend API: http://localhost:5000/api
   - API Docs: http://localhost:5000/api-docs (if configured)

---

## 🔐 Environment Variables

### Frontend (.env)

```env
# API Configuration
VITE_API_URL=http://localhost:5000/api

# Feature Flags (optional)
VITE_ENABLE_ANALYTICS=false
VITE_ENABLE_PWA=false
```

### Backend (.env)

```env
# Server Configuration
NODE_ENV=development
PORT=5000
CLIENT_URL=http://localhost:5173

# Database
MONGO_URI=mongodb://localhost:27017/turf-booking
# Or MongoDB Atlas:
# MONGO_URI=mongodb+srv://username:password@cluster.mongodb.net/turf-booking

# JWT Secrets (use strong random strings)
JWT_ACCESS_SECRET=your_super_secret_access_key_here
JWT_REFRESH_SECRET=your_super_secret_refresh_key_here
JWT_ACCESS_EXPIRY=15m
JWT_REFRESH_EXPIRY=7d

# Email Configuration (Gmail example)
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USER=your-email@gmail.com
EMAIL_PASSWORD=your-app-specific-password
EMAIL_FROM=Khelbi Naki <noreply@khelbanaki.com>

# Cloudinary
CLOUDINARY_CLOUD_NAME=your_cloud_name
CLOUDINARY_API_KEY=your_api_key
CLOUDINARY_API_SECRET=your_api_secret

# Payment (Bkash)
BKASH_APP_KEY=your_bkash_app_key
BKASH_APP_SECRET=your_bkash_app_secret
BKASH_USERNAME=your_bkash_username
BKASH_PASSWORD=your_bkash_password
BKASH_BASE_URL=https://tokenized.sandbox.bka.sh/v1.2.0-beta

# Security
BCRYPT_SALT_ROUNDS=10
RATE_LIMIT_WINDOW_MS=900000
RATE_LIMIT_MAX_REQUESTS=100

# Logging
LOG_LEVEL=info
LOG_FILE=logs/app.log
```

**⚠️ Security Notes:**
- Never commit `.env` files to version control
- Use strong, unique secrets for JWT tokens
- For Gmail, use [App Passwords](https://support.google.com/accounts/answer/185833)
- Rotate secrets regularly in production

---

## 📜 Scripts

### Frontend

```bash
# Development
pnpm dev              # Start dev server (http://localhost:5173)

# Build
pnpm build            # Build for production
pnpm preview          # Preview production build

# Code Quality
pnpm lint             # Run ESLint
```

### Backend

```bash
# Development
pnpm dev              # Start with nodemon (auto-reload)
pnpm start            # Start production server

# Database
pnpm seed             # Seed database with sample data

# Testing
pnpm test             # Run tests
pnpm test:watch       # Run tests in watch mode
pnpm test:coverage    # Generate coverage report

# Code Quality
pnpm lint             # Run ESLint
pnpm format           # Format code (if configured)

# Build
pnpm build            # Compile TypeScript
```

---

## 📚 API Documentation

### Base URL
```
http://localhost:5000/api
```

### Authentication Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/auth/register` | Register new user |
| POST | `/auth/login` | Login user |
| POST | `/auth/verify-email` | Verify email with OTP |
| POST | `/auth/resend-otp` | Resend OTP |
| POST | `/auth/forget-password` | Request password reset |
| POST | `/auth/reset-password` | Reset password |
| POST | `/auth/refresh-token` | Refresh access token |
| POST | `/auth/logout` | Logout user |

### Turf Endpoints

| Method | Endpoint | Description | Auth |
|--------|----------|-------------|------|
| GET | `/turfs` | Get all turfs | - |
| GET | `/turfs/:id` | Get turf by ID | - |
| POST | `/turfs` | Create turf | Admin |
| PUT | `/turfs/:id` | Update turf | Admin |
| DELETE | `/turfs/:id` | Delete turf | Admin |
| GET | `/turfs/:id/available-slots` | Get available slots | - |

### Booking Endpoints

| Method | Endpoint | Description | Auth |
|--------|----------|-------------|------|
| GET | `/bookings` | Get user bookings | User |
| GET | `/bookings/:id` | Get booking details | User |
| POST | `/bookings` | Create booking | User |
| PUT | `/bookings/:id` | Update booking | Admin |
| DELETE | `/bookings/:id` | Cancel booking | User |

### User Endpoints

| Method | Endpoint | Description | Auth |
|--------|----------|-------------|------|
| GET | `/users/profile` | Get profile | User |
| PUT | `/users/profile` | Update profile | User |
| POST | `/users/upload-avatar` | Upload avatar | User |

### Admin Endpoints

| Method | Endpoint | Description | Auth |
|--------|----------|-------------|------|
| GET | `/admin/dashboard` | Dashboard stats | Admin |
| GET | `/admin/users` | Get all users | Admin |
| PUT | `/admin/users/:id` | Update user | Admin |
| GET | `/admin/bookings` | Get all bookings | Admin |

**📖 Full API Documentation**: Import `postman/Turf-Booking-API.postman_collection.json` into Postman

---

## 🎯 Production Improvements

The frontend has been significantly enhanced with production-ready features:

### ✅ Implemented Features

1. **Error Handling**
   - ErrorBoundary component for graceful error recovery
   - Comprehensive error messages
   - Retry mechanisms

2. **Network Resilience**
   - Offline detection with visual indicator
   - Automatic API retry with exponential backoff
   - Network status monitoring

3. **Performance Optimization**
   - Debounced search/filter
   - Image compression before upload
   - Lazy loading support
   - Code splitting ready

4. **Developer Experience**
   - Centralized configuration (`constants.ts`)
   - Form validation utilities
   - Image optimization utilities
   - Request/response logger

5. **Code Quality**
   - Modular component architecture
   - Custom hooks for reusability
   - TypeScript for type safety
   - Consistent code patterns

### 📚 Documentation

- **PRODUCTION_IMPROVEMENTS.md** - Detailed guide with examples
- **QUICK_START.md** - Quick reference for common patterns
- **MIGRATION_GUIDE.md** - Step-by-step migration instructions

### 🔧 Key Utilities

```tsx
// Debounce search input
import { useDebounce } from '@/Hooks/useDebounce';
const debouncedSearch = useDebounce(search, 500);

// Validate forms
import { validateForm, VALIDATION_RULES } from '@/utils/formValidation';
const errors = validateForm(formData, {
  email: VALIDATION_RULES.email,
  password: VALIDATION_RULES.password
});

// Compress images
import { compressImage } from '@/utils/imageUtils';
const compressed = await compressImage(file, { quality: 0.8 });

// Check network status
import { useNetworkStatus } from '@/Hooks/useNetworkStatus';
const isOnline = useNetworkStatus();

// Persist state
import { useLocalStorage } from '@/Hooks/useLocalStorage';
const [theme, setTheme] = useLocalStorage('theme', 'light');
```

---

## 🚢 Deployment

### Frontend (Vercel/Netlify)

1. **Build the application**
   ```bash
   cd frontend
   pnpm build
   ```

2. **Configure environment variables** on your hosting platform:
   ```
   VITE_API_URL=https://your-api-domain.com/api
   ```

3. **Deploy**
   - **Vercel**: Connect GitHub repo and deploy
   - **Netlify**: Deploy `dist` folder

### Backend (Heroku/Railway/DigitalOcean)

1. **Build the application**
   ```bash
   cd backend
   pnpm build
   ```

2. **Set environment variables** (all variables from `.env`)

3. **Configure start command**
   ```
   node dist/index.js
   ```

4. **Deploy**
   - Follow your hosting platform's deployment guide

### Database (MongoDB Atlas)

1. Create cluster on [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
2. Whitelist IP addresses
3. Update `MONGO_URI` in backend environment variables
4. (Optional) Set up automated backups

### CDN (Cloudinary)

1. Create account on [Cloudinary](https://cloudinary.com/)
2. Get API credentials
3. Update environment variables
4. Configure upload presets

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Code Style

- Follow existing code patterns
- Use TypeScript strictly
- Write meaningful commit messages
- Add comments for complex logic
- Update documentation as needed

---

## 📝 License

This is a **private business repository**. All rights reserved.

**Khelbi Naki BD** © 2024-2025

---

## 🐛 Known Issues & Roadmap

### Known Issues
- [ ] Smooth scroll library (Lenis) is commented out - needs testing
- [ ] PWA support not yet implemented
- [ ] Analytics integration pending

### Roadmap
- [ ] Mobile app (React Native)
- [ ] Multi-language support
- [ ] Advanced booking rules (recurring bookings)
- [ ] SMS notifications
- [ ] Rating & review system
- [ ] Loyalty program
- [ ] Social media integration

---

## 📞 Support

For issues, questions, or contributions:

- **Issues**: [GitHub Issues](https://github.com/faisaldot/turf-booking-backend/issues)
- **Documentation**: Check `frontend/PRODUCTION_IMPROVEMENTS.md`
- **Email**: support@khelbanaki.com (if configured)

---

## 🙏 Acknowledgments

- [React](https://react.dev/) - UI library
- [Vite](https://vitejs.dev/) - Build tool
- [TanStack Query](https://tanstack.com/query/) - Server state management
- [Tailwind CSS](https://tailwindcss.com/) - CSS framework
- [Express.js](https://expressjs.com/) - Backend framework
- [MongoDB](https://www.mongodb.com/) - Database

---

**Built with ❤️ for Khelbi Naki BD**

*Last Updated: October 2025*
