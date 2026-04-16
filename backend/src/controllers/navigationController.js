import Navigation from '../models/Navigation.js';
import Location from '../models/Location.js';

export const startNavigation = async (req, res) => {
  try {
    const { userId, startLocation, endLocationId } = req.body;

    const endLocation = await Location.findOne({ id: endLocationId });
    if (!endLocation) {
      return res.status(404).json({ success: false, error: 'Destination not found' });
    }

    const navigation = new Navigation({
      userId,
      startLocation,
      endLocation: endLocation._id,
      route: [startLocation],
      status: 'active',
    });

    await navigation.save();

    res.status(201).json({
      success: true,
      data: navigation,
    });
  } catch (error) {
    res.status(500).json({ success: false, error: error.message });
  }
};

export const updateUserLocation = async (req, res) => {
  try {
    const { navigationId, latitude, longitude } = req.body;

    const navigation = await Navigation.findByIdAndUpdate(
      navigationId,
      {
        $push: {
          route: {
            latitude,
            longitude,
            timestamp: new Date(),
          },
        },
      },
      { new: true }
    );

    res.json({
      success: true,
      data: navigation,
    });
  } catch (error) {
    res.status(500).json({ success: false, error: error.message });
  }
};

export const completeNavigation = async (req, res) => {
  try {
    const { navigationId } = req.params;

    const navigation = await Navigation.findByIdAndUpdate(
      navigationId,
      {
        status: 'completed',
        completedAt: new Date(),
      },
      { new: true }
    );

    res.json({
      success: true,
      data: navigation,
    });
  } catch (error) {
    res.status(500).json({ success: false, error: error.message });
  }
};

export const getNavigationHistory = async (req, res) => {
  try {
    const { userId } = req.params;

    const history = await Navigation.find({ userId })
      .populate('endLocation')
      .sort({ startedAt: -1 })
      .limit(10);

    res.json({
      success: true,
      data: history,
    });
  } catch (error) {
    res.status(500).json({ success: false, error: error.message });
  }
};
