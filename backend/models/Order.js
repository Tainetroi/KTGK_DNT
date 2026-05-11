const mongoose = require('mongoose');

const orderSchema = new mongoose.Schema({
  user: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true },
  items: [{
    food: { type: mongoose.Schema.Types.ObjectId, ref: 'Food' },
    name: String,
    price: Number,
    quantity: { type: Number, required: true, min: 1 },
  }],
  itemsTotal: { type: Number, required: true },
  discount: { type: Number, default: 0 },
  tax: { type: Number, default: 0 },
  deliveryCharges: { type: Number, default: 30 },
  totalPay: { type: Number, required: true },
  status: { type: String, enum: ['pending','confirmed','delivered','cancelled'], default: 'confirmed' },
}, { timestamps: true });

module.exports = mongoose.model('Order', orderSchema);