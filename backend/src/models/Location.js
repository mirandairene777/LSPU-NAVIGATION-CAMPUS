import mongoose from "mongoose";

const locationSchema = new mongoose.Schema({
  id: {
    type: String,
    required: true,
    unique: true,
  },
  name: {
    type: String,
    required: true,
    index: true,
  },
  category: {
    type: String,
    enum: [
      "academic",
      "administrative",
      "facilities",
      "services",
      "recreational",
    ],
    required: true,
    index: true,
  },
  description: String,
  coordinates: {
    latitude: { type: Number, required: true },
    longitude: { type: Number, required: true },
  },
  details: {
    hours: String,
    contact: String,
    floor: String,
    email: String,
    website: String,
  },
  imageUrl: String,
  amenities: [String],
  visitorsToday: { type: Number, default: 0 },
  rating: { type: Number, default: 0 },
  reviews: { type: Number, default: 0 },
  createdAt: { type: Date, default: Date.now },
  updatedAt: { type: Date, default: Date.now },
});

export default mongoose.model("Location", locationSchema);
