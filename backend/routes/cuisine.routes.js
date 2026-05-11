const express = require('express');
const router = express.Router();
const { getAllCuisines, getCuisineById } = require('../controllers/cuisine.controller');

router.get('/', getAllCuisines);
router.get('/:id', getCuisineById);

module.exports = router;