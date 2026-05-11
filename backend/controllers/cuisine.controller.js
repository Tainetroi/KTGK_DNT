const Cuisine = require('../models/Cuisine');

const getAllCuisines = async (req, res) => {
  try {
    res.json(await Cuisine.find());
  } catch (e) { res.status(500).json({ message: e.message }); }
};

const getCuisineById = async (req, res) => {
  try {
    const c = await Cuisine.findById(req.params.id);
    if (!c) return res.status(404).json({ message: 'Not found' });
    res.json(c);
  } catch (e) { res.status(500).json({ message: e.message }); }
};

module.exports = { getAllCuisines, getCuisineById };