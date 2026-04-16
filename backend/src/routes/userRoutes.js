import express from 'express';
import * as userController from '../controllers/userController.js';

const router = express.Router();

router.post('/', userController.createOrUpdateUser);
router.get('/:uid', userController.getUserProfile);
router.post('/:uid/location', userController.updateUserLocation);
router.post('/:uid/favorites', userController.addFavoriteLocation);
router.delete('/:uid/favorites', userController.removeFavoriteLocation);
router.post('/:uid/search-history', userController.addSearchHistory);

export default router;
