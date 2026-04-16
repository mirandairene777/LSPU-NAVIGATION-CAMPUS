import Location from "../models/Location.js";

export const getAllLocations = async (req, res) => {
  try {
    const { category, search } = req.query;
    let query = {};

    if (category && category !== "all") {
      query.category = category;
    }

    if (search) {
      query.$or = [
        { name: { $regex: search, $options: "i" } },
        { description: { $regex: search, $options: "i" } },
      ];
    }

    const locations = await Location.find(query);
    res.json({
      success: true,
      data: locations,
      count: locations.length,
    });
  } catch (error) {
    res.status(500).json({ success: false, error: error.message });
  }
};

export const getLocationById = async (req, res) => {
  try {
    const { id } = req.params;
    const location = await Location.findOne({ id });

    if (!location) {
      return res
        .status(404)
        .json({ success: false, error: "Location not found" });
    }

    res.json({
      success: true,
      data: location,
    });
  } catch (error) {
    res.status(500).json({ success: false, error: error.message });
  }
};

export const searchLocations = async (req, res) => {
  try {
    const { query } = req.query;

    if (!query || query.length < 2) {
      return res.json({ success: true, data: [] });
    }

    const locations = await Location.find({
      $or: [
        { name: { $regex: query, $options: "i" } },
        { description: { $regex: query, $options: "i" } },
        { amenities: { $regex: query, $options: "i" } },
      ],
    }).limit(10);

    res.json({
      success: true,
      data: locations,
    });
  } catch (error) {
    res.status(500).json({ success: false, error: error.message });
  }
};

export const getLocationsByCategory = async (req, res) => {
  try {
    const { category } = req.params;
    const locations = await Location.find({ category });

    res.json({
      success: true,
      data: locations,
      count: locations.length,
    });
  } catch (error) {
    res.status(500).json({ success: false, error: error.message });
  }
};

export const getNearbyLocations = async (req, res) => {
  try {
    const { latitude, longitude, radius = 1000 } = req.query;

    const locations = await Location.find({
      coordinates: {
        $near: {
          $geometry: {
            type: "Point",
            coordinates: [parseFloat(longitude), parseFloat(latitude)],
          },
          $maxDistance: parseInt(radius),
        },
      },
    });

    res.json({
      success: true,
      data: locations,
    });
  } catch (error) {
    res.status(500).json({ success: false, error: error.message });
  }
};

export const createLocation = async (req, res) => {
  try {
    const { name, category, description, coordinates, details, amenities } =
      req.body;

    const newLocation = new Location({
      id: `loc_${Date.now()}`,
      name,
      category,
      description,
      coordinates,
      details,
      amenities,
    });

    await newLocation.save();
    res.status(201).json({
      success: true,
      data: newLocation,
    });
  } catch (error) {
    res.status(500).json({ success: false, error: error.message });
  }
};
