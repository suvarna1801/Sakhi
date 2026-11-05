const mongoose = require('mongoose');

const AlertSchema = new mongoose.Schema({
  user: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true },
  type: { type: String, default: 'general' },
  message: { type: String },
  location: {
    lat: { type: Number },
    lng: { type: Number }
  },
  status: { type: String, default: 'active' }
}, { timestamps: true });

module.exports = mongoose.model('Alert', AlertSchema);