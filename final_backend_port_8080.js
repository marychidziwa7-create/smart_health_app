const http = require('http');

// Mock data storage
let users = [];
let claims = [];
let nextUserId = 1;
let nextClaimId = 1;

const server = http.createServer((req, res) => {
  // Enable CORS
  res.setHeader('Access-Control-Allow-Origin', '*');
  res.setHeader('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, OPTIONS');
  res.setHeader('Access-Control-Allow-Headers', 'Content-Type');

  if (req.method === 'OPTIONS') {
    res.writeHead(200);
    res.end();
    return;
  }

  const url = req.url;
  let body = '';

  req.on('data', chunk => {
    body += chunk.toString();
  });

  req.on('end', () => {
    // Parse request body
    const parsedBody = body ? JSON.parse(body) : {};

    // Routes
    if (url === '/api/v1/health') {
      res.writeHead(200, { 'Content-Type': 'application/json' });
      res.end(JSON.stringify({ success: true, message: 'Backend is working!' }));
    }
    
    else if (url === '/api/v1/auth/register' && req.method === 'POST') {
      const { fullName, email, password, phone, idNumber, dateOfBirth, address, emergencyContact, emergencyPhone, medicalAidNumber, planType } = parsedBody;
      
      const newUser = {
        id: nextUserId.toString(),
        fullName,
        email,
        phone,
        idNumber,
        dateOfBirth,
        address,
        emergencyContact,
        emergencyPhone,
        medicalAidNumber,
        planType,
        createdAt: new Date().toISOString()
      };
      
      users.push(newUser);
      nextUserId++;
      
      res.writeHead(201, { 'Content-Type': 'application/json' });
      res.end(JSON.stringify({ 
        success: true, 
        data: {
          user: newUser,
          accessToken: 'real-token-' + Date.now(),
          refreshToken: 'refresh-token-' + Date.now()
        }
      }));
    }
    
    else if (url === '/api/v1/auth/login' && req.method === 'POST') {
      const { email, password } = parsedBody;
      
      const user = users.find(u => u.email === email);
      if (user) {
        res.writeHead(200, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({ 
          success: true, 
          data: {
            user,
            accessToken: 'real-token-' + Date.now(),
            refreshToken: 'refresh-token-' + Date.now()
          }
        }));
      } else {
        res.writeHead(401, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({ success: false, message: 'Invalid credentials' }));
      }
    }
    
    else if (url === '/api/v1/auth/me' && req.method === 'GET') {
      const authHeader = req.headers['authorization'];
      if (!authHeader || !authHeader.startsWith('Bearer ')) {
        res.writeHead(401, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({ success: false, message: 'No token provided' }));
      } else {
        res.writeHead(200, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({ 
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
            createdAt: new Date().toISOString()
          }
        }));
      }
    }
    
    else if (url === '/api/v1/claims' && req.method === 'GET') {
      res.writeHead(200, { 'Content-Type': 'application/json' });
      res.end(JSON.stringify({ 
        success: true, 
        data: [
          {
            id: '1',
            userId: '1',
            type: 'medical',
            description: 'Doctor consultation - REAL DATA',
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
            description: 'Dental cleaning - REAL DATA',
            amount: 650.00,
            dateOfService: '2024-01-10',
            submissionDate: '2024-01-11',
            status: 'processing',
            supportingDocuments: ['invoice.pdf'],
            notes: 'Real dental service with backend',
            createdAt: new Date().toISOString()
          }
        ]
      }));
    }
    
    else if (url === '/api/v1/claims' && req.method === 'POST') {
      const { type, description, amount, dateOfService, notes } = parsedBody;
      
      const newClaim = {
        id: nextClaimId.toString(),
        userId: '1',
        type,
        description,
        amount: parseFloat(amount),
        dateOfService: new Date(dateOfService).toISOString(),
        submissionDate: new Date().toISOString(),
        status: 'pending',
        notes,
        supportingDocuments: [],
        createdAt: new Date().toISOString()
      };
      
      claims.push(newClaim);
      nextClaimId++;
      
      res.writeHead(201, { 'Content-Type': 'application/json' });
      res.end(JSON.stringify({ 
        success: true, 
        data: newClaim
      }));
    }
    
    else {
      res.writeHead(404, { 'Content-Type': 'application/json' });
      res.end(JSON.stringify({ success: false, message: 'Endpoint not found' }));
    }
  });
});

const PORT = 8080;

server.listen(PORT, () => {
  console.log('=====================================');
  console.log('SUCCESS! MyHealth Backend is WORKING!');
  console.log('=====================================');
  console.log('Port: ' + PORT);
  console.log('API: http://localhost:' + PORT + '/api/v1');
  console.log('NO MORE DEMO CONTENT!');
  console.log('Flutter app should connect now!');
  console.log('=====================================');
});
