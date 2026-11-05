const express = require('express');
const router = express.Router();
const auth = require('../middleware/auth');
const Contact = require('../models/Contact');

router.post('/', auth, async (req, res) => {
  res.json(await Contact.create({ userId: req.user.id, ...req.body }));
});
router.get('/', auth, async (req, res) => {
  res.json(await Contact.find({ userId: req.user.id }));
});
module.exports = router;