# Bus Ticket Reservation Management System

A comprehensive web-based bus ticket reservation system with real-time seat management, secure payments, and role-based access control.

## 🚀 Features

### For Customers
- User registration and authentication
- Search available trips by source, destination, and date
- Real-time seat selection with visual seat map
- Secure payment processing
- E-ticket generation with QR codes
- Booking cancellation with refund policy
- Email notifications

### For Administrators
- Bus and route management
- Trip scheduling and pricing
- Real-time seat inventory management
- Sales reports and analytics
- User management
- System monitoring

## 🛠️ Technology Stack

### Backend
- **Spring Boot 3.x** - RESTful APIs
- **Spring Security + JWT** - Authentication & Authorization
- **MySQL 8.0** - Database
- **JPA/Hibernate** - ORM
- **Swagger/OpenAPI** - API Documentation
- **Maven** - Dependency Management

### Frontend
- **React 18** - UI Framework
- **React Router** - Navigation
- **Axios** - HTTP Client
- **Bootstrap 5** - UI Components
- **JWT** - Token Management

## 📁 Project Structure

```
bus-ticket-reservation/
├── backend/                 # Spring Boot Application
│   ├── src/
│   │   ├── main/
│   │   │   ├── java/
│   │   │   │   └── com/busticket/
│   │   │   │       ├── controller/
│   │   │   │       ├── service/
│   │   │   │       ├── repository/
│   │   │   │       ├── model/
│   │   │   │       ├── dto/
│   │   │   │       ├── config/
│   │   │   │       ├── security/
│   │   │   │       └── exception/
│   │   │   └── resources/
│   │   └── test/
│   └── pom.xml
├── frontend/               # React Application
│   ├── public/
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   ├── services/
│   │   ├── utils/
│   │   └── styles/
│   ├── package.json
│   └── README.md
├── database/              # Database scripts
├── docs/                  # Documentation
└── README.md
```

## 🚀 Quick Start

### Prerequisites
- Java 17 or higher
- Node.js 16 or higher
- MySQL 8.0
- Maven 3.6+

### Backend Setup

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd bus-ticket-reservation/backend
   ```

2. **Configure Environment Variables**
   ```bash
   cp env.example .env
   # Edit .env file with your database credentials and other settings
   ```

3. **Configure Database**
   - Create MySQL database: `bus_ticket_db`
   - Update `.env` file with your database credentials

4. **Run the application**
   ```bash
   mvn spring-boot:run
   ```

### Environment Variables

The application uses environment variables for sensitive configuration. Create a `.env` file in the `backend` directory:

```env
# Database Configuration
DB_URL=jdbc:mysql://localhost:3306/bus_ticket_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
DB_USERNAME=your_mysql_username
DB_PASSWORD=your_mysql_password

# JWT Configuration
JWT_SECRET=your-super-secret-jwt-key-here-make-it-long-and-secure-for-production
JWT_EXPIRATION=86400000
JWT_REFRESH_EXPIRATION=604800000

# Email Configuration (optional)
MAIL_HOST=smtp.gmail.com
MAIL_PORT=587
MAIL_USERNAME=your-email@gmail.com
MAIL_PASSWORD=your-app-password

# CORS Configuration
CORS_ORIGINS=http://localhost:3000,http://localhost:3001
```

**Security Note**: Never commit `.env` files to version control!

4. **Access Swagger UI**
   - Open: http://localhost:8080/swagger-ui/

### Frontend Setup

1. **Navigate to frontend directory**
   ```bash
   cd ../frontend
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Start development server**
   ```bash
   npm start
   ```

4. **Access the application**
   - Open: http://localhost:3000

## 🔐 Authentication

The system uses JWT (JSON Web Tokens) for authentication:

- **Login**: `/api/v1/auth/login`
- **Register**: `/api/v1/auth/register`
- **Token Storage**: localStorage/sessionStorage
- **Authorization**: Bearer token in request headers

## 📊 API Endpoints

### Authentication
- `POST /api/v1/auth/login` - User login
- `POST /api/v1/auth/register` - User registration

### Bus Management (Admin)
- `POST /api/v1/buses` - Create bus
- `GET /api/v1/buses` - Get all buses
- `PUT /api/v1/buses/{id}` - Update bus
- `DELETE /api/v1/buses/{id}` - Delete bus

### Route Management (Admin)
- `POST /api/v1/routes` - Create route
- `GET /api/v1/routes` - Get all routes
- `PUT /api/v1/routes/{id}` - Update route
- `DELETE /api/v1/routes/{id}` - Delete route

### Trip Management
- `POST /api/v1/trips` - Create trip (Admin)
- `GET /api/v1/trips/search` - Search trips (Public)
- `GET /api/v1/trips/{id}/seats` - Get seat availability

### Booking & Payment
- `POST /api/v1/bookings/hold` - Hold seats
- `POST /api/v1/payments/checkout` - Process payment
- `GET /api/v1/bookings` - Get user bookings

### Ticketing
- `GET /api/v1/tickets/{id}` - Get ticket details
- `POST /api/v1/bookings/{id}/cancel` - Cancel booking

### Reports (Admin)
- `GET /api/v1/reports/sales` - Sales report
- `GET /api/v1/reports/occupancy` - Occupancy report

## 🗄️ Database Schema

### Core Entities
- **Users** - Authentication and user profiles
- **Buses** - Bus details and seat layouts
- **Routes** - Route information with stops
- **Trips** - Scheduled trips with pricing
- **Seats** - Seat inventory per trip
- **Bookings** - Reservation records
- **Payments** - Payment transactions
- **Tickets** - E-ticket information

## 🔒 Security Features

- JWT-based authentication
- Role-based access control (Admin/Customer)
- BCrypt password hashing
- Input validation and sanitization
- CORS configuration
- Rate limiting

## 📱 User Interface

### Customer Flow
1. **Login/Register** → Authentication
2. **Search Trips** → Filter by source, destination, date
3. **Select Seats** → Visual seat map with availability
4. **Payment** → Secure checkout process
5. **E-Ticket** → Download PDF with QR code

### Admin Flow
1. **Dashboard** → Overview and quick actions
2. **Bus Management** → Add/edit buses and seat layouts
3. **Route Management** → Create and manage routes
4. **Trip Scheduling** → Schedule trips with pricing
5. **Reports** → Analytics and performance metrics

## 🧪 Testing

### Backend Testing
```bash
cd backend
mvn test
```

### Frontend Testing
```bash
cd frontend
npm test
```

## 📈 Performance Considerations

- Real-time seat availability updates
- Optimized database queries
- Caching for frequently accessed data
- Asynchronous payment processing
- Efficient seat locking mechanism

## 🔄 Deployment

### Backend Deployment
- Build: `mvn clean package`
- Run: `java -jar target/bus-ticket-backend-1.0.0.jar`

### Frontend Deployment
- Build: `npm run build`
- Deploy the `build` folder to your web server

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/new-feature`
3. Commit changes: `git commit -am 'Add new feature'`
4. Push to branch: `git push origin feature/new-feature`
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 📞 Support

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check the documentation in the `docs/` folder

---

**Note**: This is a comprehensive bus ticket reservation system designed for educational and commercial use. Make sure to configure all environment variables and database connections before deployment.
