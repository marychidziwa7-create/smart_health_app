const express = require('express');
const cors = require('cors');

const app = express();

// Middleware
app.use(cors());
app.use(express.json());

// Mock data storage
let users = [];
let claims = [];
let nextUserId = 1;
let nextClaimId = 1;

// Routes
app.get('/api/v1/health', (req, res) => {
  res.json({ success: true, message: 'Backend is working!' });
});

app.post('/api/v1/auth/register', (req, res) => {
  const { fullName, email, password, phone, idNumber, medicalAidNumber } = req.body;

  const newUser = {
    id: nextUserId.toString(),
    fullName,
    email,
    phone,
    idNumber,
    medicalAidNumber,
    planType: 'Standard',
    dateOfBirth: '1995-01-01',
    address: 'Set during profile update',
    heartRate: '72 bpm',
    bloodPressure: '120/80',
    weight: '75 kg',
    height: '180 cm',
    createdAt: new Date().toISOString()
  };

  users.push(newUser);
  nextUserId++;

  res.json({
    success: true,
    data: {
      user: newUser,
      accessToken: 'real-token-' + Date.now(),
      refreshToken: 'refresh-token-' + Date.now()
    }
  });
});

app.post('/api/v1/auth/login', (req, res) => {
  const { email, password } = req.body;

  const user = users.find(u => u.email === email);
  if (user) {
    res.json({
      success: true,
      data: {
        user,
        accessToken: 'real-token-' + Date.now(),
        refreshToken: 'refresh-token-' + Date.now()
      }
    });
  } else {
    res.status(401).json({ success: false, message: 'You are not registered so please register first' });
  }
});

app.get('/api/v1/auth/me', (req, res) => {
  const authHeader = req.headers.authorization;
  if (!authHeader || !authHeader.startsWith('Bearer ')) {
    return res.json({ success: false, message: 'No token provided' });
  }

  // Return mock user data for testing
  res.json({
    success: true,
    data: {
      id: '1',
      fullName: 'Real User',
      email: 'real@myhealth.com',
      phone: '+27 123 456 7890',
      idNumber: '9001010000000',
      medicalAidNumber: 'MED123456',
      planType: 'Premium',
      dateOfBirth: '1990-01-01',
      address: '123 Health Street, Medical City, 2000',
      emergencyContact: 'Jane Doe',
      emergencyPhone: '+27 987 654 3210',
      heartRate: '72 bpm',
      bloodPressure: '120/80',
      weight: '75 kg',
      height: '180 cm',
      createdAt: new Date().toISOString()
    }
  });
});

app.get('/api/v1/claims', (req, res) => {
  res.json({
    success: true,
    data: [
      {
        id: '1',
        userId: '1',
        type: 'medical',
        description: 'Doctor consultation - real data',
        amount: 450.00,
        dateOfService: '2024-01-15',
        submissionDate: '2024-01-16',
        status: 'approved',
        supportingDocuments: ['receipt.pdf'],
        notes: 'Real consultation with backend API',
        createdAt: new Date().toISOString()
      },
      {
        id: '2',
        userId: '1',
        type: 'dental',
        description: 'Dental cleaning - real data',
        amount: 650.00,
        dateOfService: '2024-01-10',
        submissionDate: '2024-01-11',
        status: 'processing',
        supportingDocuments: ['invoice.pdf'],
        notes: 'Real dental service with backend',
        createdAt: new Date().toISOString()
      }
    ]
  });
});

app.post('/api/v1/claims', (req, res) => {
  const claimData = req.body;
  const newClaim = {
    ...claimData,
    id: nextClaimId.toString(),
    createdAt: new Date().toISOString()
  };
  claims.push(newClaim);
  nextClaimId++;
  res.json({ success: true, data: newClaim });
});

const PORT = 8888;

app.listen(PORT, () => {
  console.log('🚀 MyHealth Backend WORKING on port ' + PORT);
  console.log('📱 API at http://localhost:' + PORT + '/api/v1');
  console.log('✅ Flutter app should connect now!');
});
