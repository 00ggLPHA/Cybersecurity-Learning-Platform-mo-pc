# 📡 API Documentation

## Base URL
```
Development: http://localhost:5000/api
Production: https://api.cyberlearn.com/api
```

## Authentication

معظم endpoints تتطلب JWT token في header:
```http
Authorization: Bearer <your_jwt_token>
```

---

## 🔐 Authentication Endpoints

### Register
```http
POST /api/auth/register
Content-Type: application/json

{
  "username": "user123",
  "email": "user@example.com",
  "password": "SecurePass123!",
  "full_name": "John Doe"
}
```

**Response:**
```json
{
  "user": {
    "id": "uuid",
    "username": "user123",
    "email": "user@example.com",
    "full_name": "John Doe",
    "role": "student"
  },
  "token": "jwt_token_here"
}
```

### Login
```http
POST /api/auth/login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "SecurePass123!"
}
```

### Demo Login
```http
POST /api/auth/demo-login
```

---

## 🔧 Tools Endpoints

### Get All Tools
```http
GET /api/tools?category=Network&difficulty=beginner&os=linux&search=nmap
```

**Query Parameters:**
- `category` (optional): فئة الأداة
- `difficulty` (optional): beginner, intermediate, advanced
- `os` (optional): linux, windows, macos
- `search` (optional): بحث في الاسم والوصف
- `lang` (optional): ar, en

**Response:**
```json
{
  "tools": [
    {
      "id": "uuid",
      "name_en": "Nmap",
      "name_ar": "إن ماب",
      "category": "Network Scanning",
      "description_en": "Network exploration tool",
      "description_ar": "أداة استكشاف الشبكات",
      "difficulty": "beginner",
      "os_support": ["linux", "windows", "macos"],
      "installation_steps_en": "sudo apt install nmap",
      "usage_examples": "nmap -sV 192.168.1.1",
      "is_sandbox_supported": true
    }
  ],
  "count": 30
}
```

### Get Single Tool
```http
GET /api/tools/:id
```

### Get Tool Categories
```http
GET /api/tools/meta/categories
```

---

## 📚 Courses Endpoints

### Get All Courses
```http
GET /api/courses?category=Web&level=beginner&tier=essential&search=security
```

**Query Parameters:**
- `category` (optional)
- `level` (optional): beginner, intermediate, advanced
- `tier` (optional): essential, intermediate, secondary, free
- `search` (optional)
- `sort` (optional): title_en, price, duration_hours

**Response:**
```json
{
  "courses": [
    {
      "id": "uuid",
      "title_en": "Complete Penetration Testing",
      "title_ar": "اختبار الاختراق الشامل",
      "description_en": "Master penetration testing",
      "description_ar": "أتقن اختبار الاختراق",
      "category": "Penetration Testing",
      "level": "beginner",
      "price": 10.00,
      "tier": "essential",
      "duration_hours": 40,
      "certificate_available": true,
      "enrollment_count": 1250,
      "rating": 4.8
    }
  ],
  "count": 30
}
```

### Get Single Course
```http
GET /api/courses/:id
```

**Response:**
```json
{
  "course": { /* course object */ },
  "modules": [
    {
      "id": "uuid",
      "title_en": "Introduction",
      "title_ar": "مقدمة",
      "order_index": 1,
      "duration_minutes": 30,
      "video_url": "https://youtube.com/..."
    }
  ]
}
```

### Get Courses by Tier
```http
GET /api/courses/tier/:tier
```

---

## 🧪 Sandbox Endpoints

### Create Session
```http
POST /api/sandbox/create
Authorization: Bearer <token>
Content-Type: application/json

{
  "userId": "uuid",
  "toolName": "nmap"
}
```

**Response:**
```json
{
  "session": {
    "id": "uuid",
    "session_token": "unique_token",
    "status": "active"
  },
  "sessionToken": "unique_token",
  "warning": "⚠️ Educational purposes only"
}
```

### Execute Command
```http
POST /api/sandbox/execute
Authorization: Bearer <token>
Content-Type: application/json

{
  "sessionToken": "unique_token",
  "command": "nmap -sV localhost"
}
```

**Response:**
```json
{
  "output": "$ nmap -sV localhost\n[Sandbox Mode] Command output...",
  "exitCode": 0
}
```

**Blocked Commands:**
```json
{
  "error": "Command blocked for security reasons",
  "output": "⚠️ This command is not allowed"
}
```

### End Session
```http
POST /api/sandbox/end
Authorization: Bearer <token>
Content-Type: application/json

{
  "sessionToken": "unique_token"
}
```

---

## 🎫 Support Endpoints

### Create Ticket
```http
POST /api/support/tickets
Authorization: Bearer <token>
Content-Type: application/json

{
  "userId": "uuid",
  "category": "technical",
  "subject": "Cannot access lab",
  "description": "Detailed description..."
}
```

**Categories:** complaint, suggestion, inquiry, technical

**Response:**
```json
{
  "ticket": {
    "id": "uuid",
    "ticket_number": "TKT-1729534800000-ABC12",
    "category": "technical",
    "subject": "Cannot access lab",
    "status": "open",
    "priority": "medium"
  }
}
```

### Get User Tickets
```http
GET /api/support/tickets?userId=uuid&status=open
```

### Get Single Ticket
```http
GET /api/support/tickets/:id
```

### Add Message to Ticket
```http
POST /api/support/tickets/:id/messages
Authorization: Bearer <token>
Content-Type: application/json

{
  "userId": "uuid",
  "message": "Additional information...",
  "isStaffReply": false
}
```

---

## ❓ FAQ Endpoints

### Get All FAQs
```http
GET /api/faq?category=installation&search=kali
```

**Response:**
```json
{
  "faqs": [
    {
      "id": "uuid",
      "category": "installation",
      "question_en": "How to install Kali?",
      "question_ar": "كيف أثبت كالي؟",
      "answer_en": "Download ISO...",
      "answer_ar": "قم بتحميل ISO...",
      "video_url": "https://youtube.com/...",
      "helpful_count": 42
    }
  ],
  "count": 15
}
```

### Get FAQ Categories
```http
GET /api/faq/categories
```

### Mark FAQ as Helpful
```http
POST /api/faq/:id/helpful
```

---

## ⚙️ Settings Endpoints

### Get User Settings
```http
GET /api/settings/:userId
Authorization: Bearer <token>
```

**Response:**
```json
{
  "settings": {
    "language": "ar",
    "theme": "dark",
    "font_size": "medium",
    "color_scheme": "default",
    "notifications_enabled": true,
    "email_notifications": true,
    "accessibility_mode": false,
    "text_to_speech": false
  }
}
```

### Update User Settings
```http
PUT /api/settings/:userId
Authorization: Bearer <token>
Content-Type: application/json

{
  "language": "en",
  "theme": "light",
  "font_size": "large"
}
```

---

## 💳 Payment Endpoints

### Create Payment Intent
```http
POST /api/payment/create-intent
Authorization: Bearer <token>
Content-Type: application/json

{
  "amount": 25.00,
  "currency": "usd",
  "courseIds": ["uuid1", "uuid2"]
}
```

**Response:**
```json
{
  "clientSecret": "pi_xxx_secret_xxx"
}
```

### Create Order
```http
POST /api/payment/orders
Authorization: Bearer <token>
Content-Type: application/json

{
  "userId": "uuid",
  "courseIds": ["uuid1", "uuid2"],
  "totalAmount": 25.00,
  "paymentMethod": "stripe",
  "paymentId": "pi_xxx"
}
```

### Get User Orders
```http
GET /api/payment/orders/:userId
Authorization: Bearer <token>
```

---

## 📊 Error Responses

### 400 Bad Request
```json
{
  "error": "Invalid input data"
}
```

### 401 Unauthorized
```json
{
  "error": "Invalid or expired token"
}
```

### 403 Forbidden
```json
{
  "error": "Command blocked for security reasons"
}
```

### 404 Not Found
```json
{
  "error": "Resource not found"
}
```

### 429 Too Many Requests
```json
{
  "error": "Too many requests, please try again later"
}
```

### 500 Internal Server Error
```json
{
  "error": "Internal server error"
}
```

---

## 🔒 Rate Limits

- **General:** 100 requests / 15 minutes
- **Sandbox:** 50 commands / 5 minutes
- **Authentication:** 10 attempts / hour

---

## 📝 Notes

- جميع التواريخ بصيغة ISO 8601
- جميع الأسعار بالدولار الأمريكي
- UUIDs بصيغة v4
- Pagination قريباً

---

## 🧪 Testing

### Postman Collection
قريباً: [Download Collection](https://postman.com/cyberlearn)

### cURL Examples

**Get Tools:**
```bash
curl -X GET "http://localhost:5000/api/tools?category=Network" \
  -H "Accept: application/json"
```

**Create Sandbox Session:**
```bash
curl -X POST "http://localhost:5000/api/sandbox/create" \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"userId":"uuid","toolName":"nmap"}'
```

---

**للمزيد من المعلومات:** support@cyberlearn.com

© 21/10/2025 - CyberLearn API Documentation
