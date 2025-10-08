# 📝 Modern MERN Todo List

A full-stack todo list application built with the MERN stack (MongoDB, Express, React-style vanilla JS, Node.js) featuring user authentication, activity logging, and a beautiful modern UI.

## ✨ Features

- **🔐 User Authentication**: Secure registration and login with JWT tokens
- **📋 Todo Management**: Create, read, update, and delete todos
- **✅ Task Completion**: Mark tasks as complete/incomplete
- **🎯 Priority Levels**: Set task priorities (Low, Medium, High)
- **📅 Due Dates**: Assign due dates to tasks
- **📊 Activity Logging**: Complete history of all user actions
- **🎨 Modern UI**: Beautiful, responsive design with dark theme
- **⚡ Real-time Updates**: Instant feedback on all actions
- **📱 Responsive**: Works perfectly on desktop and mobile devices

## 🛠️ Tech Stack

### Backend
- **Node.js** - Runtime environment
- **Express.js** - Web framework
- **MongoDB** - Database
- **Mongoose** - ODM for MongoDB
- **JWT** - Authentication
- **bcryptjs** - Password hashing

### Frontend
- **HTML5** - Structure
- **CSS3** - Styling with modern features
- **Vanilla JavaScript** - Logic and interactivity
- **Fetch API** - HTTP requests

## 📋 Prerequisites

Before you begin, ensure you have the following installed:
- **Node.js** (v14 or higher) - [Download](https://nodejs.org/)
- **MongoDB** (v4.4 or higher) - [Download](https://www.mongodb.com/try/download/community)
- **npm** or **yarn** - Comes with Node.js

## 🚀 Installation & Setup

### 1. Clone or Navigate to the Project

```bash
cd d:/code/todolist
```

### 2. Install Dependencies

```bash
npm install
```

### 3. Set Up Environment Variables

Create a `.env` file in the root directory:

```bash
cp .env.example .env
```

Edit the `.env` file with your configuration:

```env
MONGODB_URI=mongodb://localhost:27017/todolist
JWT_SECRET=your_super_secret_jwt_key_change_this_in_production
PORT=5000
NODE_ENV=development
```

**Important**: Change the `JWT_SECRET` to a strong, random string in production!

### 4. Start MongoDB

Make sure MongoDB is running on your system:

**Windows:**
```bash
# If MongoDB is installed as a service, it should start automatically
# Otherwise, run:
mongod
```

**macOS/Linux:**
```bash
sudo systemctl start mongod
# or
brew services start mongodb-community
```

### 5. Start the Application

**Development Mode (with auto-restart):**
```bash
npm run dev
```

**Production Mode:**
```bash
npm start
```

The server will start on `http://localhost:5000`

### 6. Access the Application

Open your web browser and navigate to:
```
http://localhost:5000
```

## 📖 Usage Guide

### Getting Started

1. **Register an Account**
   - Click "Create one" on the login page
   - Enter username, email, and password (min 6 characters)
   - Click "Sign Up"

2. **Create Your First Todo**
   - Click the "+ New Task" button
   - Fill in the task details:
     - Title (required)
     - Description (optional)
     - Priority (Low/Medium/High)
     - Due Date (optional)
   - Click "Save Task"

3. **Manage Todos**
   - **Complete**: Click the checkbox next to a task
   - **Edit**: Click the pencil icon
   - **Delete**: Click the trash icon
   - **Filter**: Use the tabs (All/Active/Completed)

4. **View Activity Log**
   - Click "Activity Log" in the sidebar
   - See complete history of all your actions

## 🏗️ Project Structure

```
todolist/
├── client/                 # Frontend files
│   ├── index.html         # Main HTML file
│   ├── styles.css         # CSS styles
│   └── app.js             # JavaScript logic
├── models/                # MongoDB models
│   ├── User.js           # User model
│   ├── Todo.js           # Todo model
│   └── Activity.js       # Activity model
├── routes/               # API routes
│   ├── auth.js          # Authentication routes
│   ├── todos.js         # Todo CRUD routes
│   └── activities.js    # Activity routes
├── middleware/          # Custom middleware
│   └── auth.js         # JWT authentication
├── server.js           # Express server setup
├── package.json        # Dependencies
├── .env.example        # Environment variables template
└── README.md          # Documentation
```

## 🔌 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user (protected)

### Todos
- `GET /api/todos` - Get all todos (protected)
- `POST /api/todos` - Create new todo (protected)
- `PUT /api/todos/:id` - Update todo (protected)
- `DELETE /api/todos/:id` - Delete todo (protected)

### Activities
- `GET /api/activities` - Get activity log (protected)
- `GET /api/activities/stats` - Get activity statistics (protected)

## 🎨 Features in Detail

### Authentication System
- Secure password hashing with bcrypt
- JWT token-based authentication
- Token stored in localStorage
- Auto-login on page refresh
- Protected routes

### Todo Management
- Full CRUD operations
- Priority levels with color coding
- Due date tracking
- Task completion status
- Filter by status (All/Active/Completed)
- Real-time count updates

### Activity Logging
- Tracks all user actions:
  - Login/Logout
  - Registration
  - Todo creation
  - Todo updates
  - Todo deletion
  - Task completion
- Timestamped entries
- Detailed descriptions
- Icon-based visual indicators

### User Experience
- Modern, clean interface
- Dark theme for reduced eye strain
- Smooth animations and transitions
- Toast notifications for feedback
- Responsive design for all devices
- Intuitive navigation
- Empty states with helpful messages

## 🔒 Security Features

- Password hashing with bcrypt (10 salt rounds)
- JWT token authentication
- Protected API routes
- Input validation
- XSS prevention through HTML escaping
- CORS enabled for cross-origin requests

## 🐛 Troubleshooting

### MongoDB Connection Issues
```bash
# Check if MongoDB is running
mongod --version

# Start MongoDB service
# Windows: Start MongoDB service from Services
# macOS: brew services start mongodb-community
# Linux: sudo systemctl start mongod
```

### Port Already in Use
```bash
# Change PORT in .env file
PORT=3000
```

### Dependencies Issues
```bash
# Clear node_modules and reinstall
rm -rf node_modules package-lock.json
npm install
```

## 🚀 Deployment

### Backend Deployment (Heroku, Railway, etc.)
1. Set environment variables on your hosting platform
2. Ensure MongoDB connection string is correct
3. Set `NODE_ENV=production`
4. Deploy the application

### Database (MongoDB Atlas)
1. Create a free cluster at [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
2. Get your connection string
3. Update `MONGODB_URI` in your environment variables

## 📝 Future Enhancements

- [ ] Task categories/tags
- [ ] Collaborative todos (sharing)
- [ ] Email notifications
- [ ] Dark/Light theme toggle
- [ ] Task search functionality
- [ ] Drag-and-drop reordering
- [ ] Recurring tasks
- [ ] File attachments
- [ ] Mobile app (React Native)

## 🤝 Contributing

Contributions are welcome! Feel free to:
1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

## 📄 License

This project is open source and available under the [ISC License](LICENSE).

## 👨‍💻 Author

Built with ❤️ using the MERN stack

## 🙏 Acknowledgments

- Icons: Emoji icons for simplicity
- Fonts: Inter font family from Google Fonts
- Inspiration: Modern web design trends

---

**Happy Task Managing! 🎉**
