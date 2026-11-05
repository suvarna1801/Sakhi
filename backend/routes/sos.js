const express = require('express');
const router = express.Router();
const auth = require('../middleware/auth');
const SosAlert = require('../models/SosAlert');
const Contact = require('../models/Contact');

// Trigger SOS - POST /api/sos
router.post('/', auth, async (req, res) => {
  try {
    const { latitude, longitude, message } = req.body;

    const alert = new SosAlert({
      userId: req.user.id,
      latitude,
      longitude,
      message: message || 'EMERGENCY! I need help!'
    });

    await alert.save();

    // Get emergency contacts to notify
    const contacts = await Contact.find({ userId: req.user.id });

    res.json({
      msg: 'SOS Alert sent!',
      alert,
      notifiedContacts: contacts.map(c => c.phone)
    });
  } catch (err) {
    res.status(500).json({ msg: 'Server error' });
  }
});

// Get my SOS history - GET /api/sos
router.get('/', auth, async (req, res) => {
  try {
    const alerts = await SosAlert.find({ userId: req.user.id }).sort({ createdAt: -1 });
    res.json(alerts);
  } catch (err) {
    res.status(500).json({ msg: 'Server error' });
  }
});

module.exports = router;