import mongoose from 'mongoose';

const userSchema = new mongoose.Schema({
  uid: {
    type: String,
    required: true,
    unique: true,
  },
  email: {
    type: String,
    required: true,
    unique: true,
  },
  displayName: String,
  userType: {
    type: String,
    enum: ['student', 'teacher', 'staff', 'visitor'],
    default: 'student',
  },
  yearLevel: {
    type: Number,
    enum: [1, 2, 3, 4, 5],
  },
  course: String,
  department: String,
  liveLocation: {
    latitude: Number,
    longitude: Number,
    timestamp: Date,
  },
  favoriteLocations: [
    {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'Location',
    },
  ],
  searchHistory: [
    {
      query: String,
      timestamp: Date,
    },
  ],
  onCampus: { type: Boolean, default: false },
  createdAt: { type: Date, default: Date.now },
  updatedAt: { type: Date, default: Date.now },
});

export default mongoose.model('User', userSchema);
