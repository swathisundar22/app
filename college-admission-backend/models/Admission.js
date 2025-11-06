// models/Admission.js
const mongoose = require('mongoose');

const AdmissionSchema = new mongoose.Schema({
  studentName: String,
  fatherName: String,
  dateOfBirth: Date,
  gender: String,
  phoneNumber: String,
  educationalQualification: String,
  address: {
    doorNo: String,
    streetName: String,
    village: String,
    post: String,
    taluk: String,
    district: String,
    pincode: String
  },
  courseName: String,
  duration: String,
  batch: String,
  timing: String,
}, { timestamps: true });

module.exports = mongoose.model('Admission', AdmissionSchema);
