const express = require('express');
const router = express.Router();
const { getAllFoods, getFoodsByCuisine, getFoodById } = require('../controllers/food.controller');

router.get('/', getAllFoods);
router.get('/cuisine/:cuisineId', getFoodsByCuisine);
router.get('/:id', getFoodById);

module.exports = router;