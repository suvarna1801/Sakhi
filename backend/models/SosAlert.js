const mongoose = require('mongoose');

const SosAlertSchema = new mongoose.Schema({
  user: { type: mongoose.Schema.Types.ObjectId, ref: 'User' },
  userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User' },
  message: { type: String, default: 'Emergency SOS Alert!' },
  location: {
    latitude: { type: Number },
    longitude: { type: Number },
    lat: { type: Number },
    lng: { type: Number }
  },
  status: { type: String, default: 'pending' },
  contactsNotified: [{ type: mongoose.Schema.Types.ObjectId, ref: 'Contact' }]
}, { timestamps: true });

module.exports = mongoose.model('SosAlert', SosAlertSchema);