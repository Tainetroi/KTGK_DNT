const mongoose = require('mongoose');
require('dotenv').config();
const Cuisine = require('./models/Cuisine');
const Food = require('./models/Food');

const cuisines = [
  { name: 'Chinese', imageUrl: 'https://img.icons8.com/color/96/noodles.png' },
  { name: 'South Indian', imageUrl: 'https://img.icons8.com/color/96/curry.png' },
  { name: 'Beverages', imageUrl: 'https://img.icons8.com/color/96/cocktail.png' },
  { name: 'North India', imageUrl: 'https://img.icons8.com/color/96/roti.png' },
  { name: 'Desserts', imageUrl: 'https://img.icons8.com/color/96/gulab-jamun.png' },
  { name: 'Fast Food', imageUrl: 'https://img.icons8.com/color/96/hamburger.png' },
];

async function seed() {
  await mongoose.connect(process.env.MONGODB_URI);
  await Cuisine.deleteMany({});
  await Food.deleteMany({});
  const inserted = await Cuisine.insertMany(cuisines);
  const map = {};
  inserted.forEach(c => map[c.name] = c._id);

  await Food.insertMany([
    { name: 'Noodles', description: 'Stir fried noodles', price: 100, imageUrl: 'https://img.icons8.com/color/96/noodles.png', cuisine: map['Chinese'] },
    { name: 'Fried Rice', description: 'Wok fried rice', price: 120, imageUrl: 'https://img.icons8.com/color/96/rice-bowl.png', cuisine: map['Chinese'] },
    { name: 'Dosa', description: 'Crispy South Indian crepe', price: 80, imageUrl: 'https://img.icons8.com/color/96/roti.png', cuisine: map['South Indian'] },
    { name: 'Idli Sambar', description: 'Steamed rice cakes', price: 60, imageUrl: 'https://img.icons8.com/color/96/curry.png', cuisine: map['South Indian'] },
    { name: 'Mango Lassi', description: 'Fresh mango yogurt', price: 70, imageUrl: 'https://img.icons8.com/color/96/cocktail.png', cuisine: map['Beverages'] },
    { name: 'Cold Coffee', description: 'Chilled coffee', price: 90, imageUrl: 'https://img.icons8.com/color/96/coffee-to-go.png', cuisine: map['Beverages'] },
    { name: 'Butter Chicken', description: 'Creamy chicken curry', price: 280, imageUrl: 'https://img.icons8.com/color/96/curry.png', cuisine: map['North India'] },
    { name: 'Fajita Chicken Burrito', description: 'Grilled chicken burrito', price: 275, imageUrl: 'https://img.icons8.com/color/96/burrito.png', cuisine: map['Fast Food'] },
    { name: 'Gulab Jamun', description: 'Sweet milk dumplings', price: 63, imageUrl: 'https://img.icons8.com/color/96/gulab-jamun.png', cuisine: map['Desserts'] },
    { name: 'Burger', description: 'Classic beef burger', price: 150, imageUrl: 'https://img.icons8.com/color/96/hamburger.png', cuisine: map['Fast Food'] },
  ]);
  console.log('✅ Seed data inserted!');
  process.exit(0);
}

seed().catch(e => { console.error(e); process.exit(1); });