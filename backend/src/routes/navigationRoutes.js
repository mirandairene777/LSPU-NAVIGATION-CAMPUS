import express from 'express';
import * as navigationController from '../controllers/navigationController.js';

const router = express.Router();

router.post('/start', navigationController.startNavigation);
router.post('/update-location', navigationController.updateUserLocation);
router.post('/complete/:navigationId', navigationController.completeNavigation);
router.get('/history/:userId', navigationController.getNavigationHistory);

export default router;
