const express = require('express');
const router = express.Router();
const auth = require('../middleware/auth');
const Alert = require('../models/Alert');

router.post('/', auth, async (req, res) => {
  const alert = await Alert.create({ userId: req.user.id, ...req.body });
  res.json(alert);
});
router.get('/', auth, async (req, res) => {
  const alerts = await Alert.find({ userId: req.user.id }).sort({ createdAt: -1 });
  res.json(alerts);
});
module.exports = router;