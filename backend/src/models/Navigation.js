import mongoose from 'mongoose';

const navigationSchema = new mongoose.Schema({
  userId: {
    type: String,
    required: true,
    index: true,
  },
  startLocation: {
    latitude: Number,
    longitude: Number,
    name: String,
  },
  endLocation: {
    type: mongoose.Schema.Types.ObjectId,
    ref: 'Location',
    required: true,
  },
  route: [
    {
      latitude: Number,
      longitude: Number,
      timestamp: Date,
    },
  ],
  distance: Number,
  estimatedTime: Number,
  actualTime: Number,
  status: {
    type: String,
    enum: ['active', 'completed', 'cancelled'],
    default: 'active',
  },
  startedAt: { type: Date, default: Date.now },
  completedAt: Date,
});

export default mongoose.model('Navigation', navigationSchema);
