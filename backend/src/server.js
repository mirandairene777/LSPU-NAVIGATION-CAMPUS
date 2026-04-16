import express from 'express';
import cors from 'cors';
import { Server } from 'socket.io';
import http from 'http';
import dotenv from 'dotenv';
import connectDB from './config/database.js';
import locationRoutes from './routes/locationRoutes.js';
import navigationRoutes from './routes/navigationRoutes.js';
import userRoutes from './routes/userRoutes.js';

dotenv.config();

const app = express();
const server = http.createServer(app);
const io = new Server(server, {
  cors: {
    origin: '*',
    methods: ['GET', 'POST'],
  },
});

// Middleware
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Connect to Database
connectDB();

// Routes
app.use('/api/locations', locationRoutes);
app.use('/api/navigation', navigationRoutes);
app.use('/api/users', userRoutes);

// Health check
app.get('/api/health', (req, res) => {
  res.json({ status: 'OK', timestamp: new Date() });
});

// Socket.IO for real-time location tracking
io.on('connection', (socket) => {
  console.log('New user connected:', socket.id);

  // User starts navigation
  socket.on('start_navigation', (data) => {
    socket.join(`navigation_${data.navigationId}`);
    console.log(`User ${data.userId} started navigation`);
  });

  // Update live location
  socket.on('update_location', (data) => {
    io.to(`navigation_${data.navigationId}`).emit('location_update', {
      userId: data.userId,
      latitude: data.latitude,
      longitude: data.longitude,
      timestamp: new Date(),
    });
  });

  // User reaches destination
  socket.on('destination_reached', (data) => {
    io.to(`navigation_${data.navigationId}`).emit('navigation_complete', {
      userId: data.userId,
      message: 'You have arrived at your destination!',
    });
    socket.leave(`navigation_${data.navigationId}`);
  });

  // Disconnect
  socket.on('disconnect', () => {
    console.log('User disconnected:', socket.id);
  });
});

const PORT = process.env.PORT || 3000;

server.listen(PORT, () => {
  console.log(`Campus Navigator Backend running on port ${PORT}`);
  console.log(`Environment: ${process.env.NODE_ENV || 'development'}`);
});

export default app;
