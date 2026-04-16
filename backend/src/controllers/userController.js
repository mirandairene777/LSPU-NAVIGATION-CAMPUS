import User from '../models/User.js';
import { db } from '../config/firebase.js';

export const createOrUpdateUser = async (req, res) => {
  try {
    const { uid, email, displayName, userType, yearLevel, course, department } = req.body;

    let user = await User.findOne({ uid });

    if (user) {
      user = await User.findOneAndUpdate(
        { uid },
        {
          displayName,
          userType,
          yearLevel,
          course,
          department,
          updatedAt: new Date(),
        },
        { new: true }
      );
    } else {
      user = new User({
        uid,
        email,
        displayName,
        userType,
        yearLevel,
        course,
        department,
      });
      await user.save();
    }

    res.json({
      success: true,
      data: user,
    });
  } catch (error) {
    res.status(500).json({ success: false, error: error.message });
  }
};

export const getUserProfile = async (req, res) => {
  try {
    const { uid } = req.params;

    const user = await User.findOne({ uid }).populate('favoriteLocations');

    if (!user) {
      return res.status(404).json({ success: false, error: 'User not found' });
    }

    res.json({
      success: true,
      data: user,
    });
  } catch (error) {
    res.status(500).json({ success: false, error: error.message });
  }
};

export const updateUserLocation = async (req, res) => {
  try {
    const { uid } = req.params;
    const { latitude, longitude } = req.body;

    const user = await User.findOneAndUpdate(
      { uid },
      {
        liveLocation: {
          latitude,
          longitude,
          timestamp: new Date(),
        },
        onCampus: true,
      },
      { new: true }
    );

    // Also update in Realtime Database for live tracking
    await db.ref(`users/${uid}/location`).set({
      latitude,
      longitude,
      timestamp: new Date().toISOString(),
    });

    res.json({
      success: true,
      data: user,
    });
  } catch (error) {
    res.status(500).json({ success: false, error: error.message });
  }
};

export const addFavoriteLocation = async (req, res) => {
  try {
    const { uid, locationId } = req.body;

    const user = await User.findOneAndUpdate(
      { uid },
      { $addToSet: { favoriteLocations: locationId } },
      { new: true }
    ).populate('favoriteLocations');

    res.json({
      success: true,
      data: user,
    });
  } catch (error) {
    res.status(500).json({ success: false, error: error.message });
  }
};

export const removeFavoriteLocation = async (req, res) => {
  try {
    const { uid, locationId } = req.body;

    const user = await User.findOneAndUpdate(
      { uid },
      { $pull: { favoriteLocations: locationId } },
      { new: true }
    ).populate('favoriteLocations');

    res.json({
      success: true,
      data: user,
    });
  } catch (error) {
    res.status(500).json({ success: false, error: error.message });
  }
};

export const addSearchHistory = async (req, res) => {
  try {
    const { uid, query } = req.body;

    await User.findOneAndUpdate(
      { uid },
      {
        $push: {
          searchHistory: {
            query,
            timestamp: new Date(),
          },
        },
      }
    );

    res.json({ success: true });
  } catch (error) {
    res.status(500).json({ success: false, error: error.message });
  }
};
