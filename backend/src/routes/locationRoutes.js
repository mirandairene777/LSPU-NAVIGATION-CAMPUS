import express from 'express';
import * as locationController from '../controllers/locationController.js';

const router = express.Router();

router.get('/', locationController.getAllLocations);
router.get('/search', locationController.searchLocations);
router.get('/nearby', locationController.getNearbyLocations);
router.get('/category/:category', locationController.getLocationsByCategory);
router.get('/:id', locationController.getLocationById);
router.post('/', locationController.createLocation);

export default router;
