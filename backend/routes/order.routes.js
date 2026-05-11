const express = require('express');
const router = express.Router();
const { checkout, getMyOrders } = require('../controllers/order.controller');
const { protect } = require('../middleware/auth.middleware');

router.post('/checkout', protect, checkout);
router.get('/my-orders', protect, getMyOrders);

module.exports = router;