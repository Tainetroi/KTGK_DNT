const Order = require('../models/Order');
const Food = require('../models/Food');

const checkout = async (req, res) => {
  try {
    const { items } = req.body;
    if (!items || items.length === 0)
      return res.status(400).json({ message: 'Cart is empty' });
    let orderItems = [], itemsTotal = 0;
    for (const item of items) {
      const food = await Food.findById(item.foodId);
      if (!food) continue;
      itemsTotal += food.price * item.quantity;
      orderItems.push({ food: food._id, name: food.name, price: food.price, quantity: item.quantity });
    }
    const discount = Math.floor(itemsTotal * 0.017);
    const tax = parseFloat((itemsTotal * 0.08).toFixed(2));
    const deliveryCharges = 30;
    const totalPay = parseFloat((itemsTotal - discount + tax + deliveryCharges).toFixed(2));
    const order = await Order.create({
      user: req.user._id, items: orderItems,
      itemsTotal, discount, tax, deliveryCharges, totalPay,
    });
    res.status(201).json({ message: 'Payment successful', order });
  } catch (e) { res.status(500).json({ message: e.message }); }
};

const getMyOrders = async (req, res) => {
  try {
    res.json(await Order.find({ user: req.user._id })
      .populate('items.food', 'name imageUrl').sort({ createdAt: -1 }));
  } catch (e) { res.status(500).json({ message: e.message }); }
};

module.exports = { checkout, getMyOrders };