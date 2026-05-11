const Food = require('../models/Food');

const getAllFoods = async (req, res) => {
  try {
    res.json(await Food.find({ isAvailable: true }).populate('cuisine', 'name'));
  } catch (e) { res.status(500).json({ message: e.message }); }
};

const getFoodsByCuisine = async (req, res) => {
  try {
    res.json(await Food.find({ cuisine: req.params.cuisineId, isAvailable: true })
      .populate('cuisine', 'name'));
  } catch (e) { res.status(500).json({ message: e.message }); }
};

const getFoodById = async (req, res) => {
  try {
    const f = await Food.findById(req.params.id).populate('cuisine', 'name');
    if (!f) return res.status(404).json({ message: 'Not found' });
    res.json(f);
  } catch (e) { res.status(500).json({ message: e.message }); }
};

module.exports = { getAllFoods, getFoodsByCuisine, getFoodById };