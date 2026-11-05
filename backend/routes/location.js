const express = require('express');
const router = express.Router();
const auth = require('../middleware/auth');
const Location = require('../models/Location');

// Save / Update my live location
// POST /api/location
router.post('/', auth, async (req, res) => {
  try {
    const { latitude, longitude } = req.body;

    let loc = await Location.findOne({ userId: req.user.id });
    if (loc) {
      loc.latitude = latitude;
      loc.longitude = longitude;
      loc.timestamp = Date.now();
      await loc.save();
    } else {
      loc = new Location({
        userId: req.user.id,
        latitude,
        longitude
      });
      await loc.save();
    }

    res.json(loc);
  } catch (err) {
    res.status(500).json({ msg: 'Server error' });
  }
});

// Get my location
// GET /api/location
router.get('/', auth, async (req, res) => {
  try {
    const loc = await Location.findOne({ userId: req.user.id });
    if (!loc) return res.status(404).json({ msg: 'Location not found' });
    res.json(loc);
  } catch (err) {
    res.status(500).json({ msg: 'Server error' });
  }
});

// Get location of a specific user (for emergency contacts)
// GET /api/location/:userId
router.get('/:userId', auth, async (req, res) => {
  try {
    const loc = await Location.findOne({ userId: req.params.userId });
    if (!loc) return res.status(404).json({ msg: 'Location not found' });
    res.json(loc);
  } catch (err) {
    res.status(500).json({ msg: 'Server error' });
  }
});

module.exports = router;