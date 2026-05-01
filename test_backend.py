#!/usr/bin/env python3
from http.server import HTTPServer, SimpleHTTPRequestHandler
import json
import urllib.parse

# Mock data storage
users = []
claims = []
next_user_id = 1
next_claim_id = 1

class MyHealthHandler(SimpleHTTPRequestHandler):
    def do_GET(self):
        if self.path == '/api/v1/health':
            self.send_response(200, {
                'Content-Type': 'application/json'
            }, json.dumps({
                'success': True,
                'message': 'Backend is running'
            }).encode())
        
        elif self.path == '/api/v1/auth/me':
            self.send_response(200, {
                'Content-Type': 'application/json'
            }, json.dumps({
                'success': True,
                'data': {
                    'id': '1',
                    'fullName': 'Demo User',
                    'email': 'demo@myhealth.com',
                    'phone': '+27 123 456 7890',
                    'idNumber': '9001010000000',
                    'medicalAidNumber': 'MED123456',
                    'planType': 'Premium',
                    'dateOfBirth': '1990-01-01',
                    'address': '123 Health Street, Medical City, 2000',
                    'emergencyContact': 'Jane Doe',
                    'emergencyPhone': '+27 987 654 3210'
                }
            }).encode())
        
        elif self.path == '/api/v1/claims':
            self.send_response(200, {
                'Content-Type': 'application/json'
            }, json.dumps({
                'success': True,
                'data': claims
            }).encode())
        
        else:
            self.send_response(404, {'Content-Type': 'application/json'}, b'Not Found')
    
    def do_POST(self):
        content_length = int(self.headers.get('Content-Length', 0))
        post_data = self.rfile.read(content_length).decode('utf-8')
        data = urllib.parse.parse_qs(post_data)
        
        if self.path == '/api/v1/auth/register':
            user_data = {
                'id': str(next_user_id),
                'fullName': data.get('fullName', [''])[0],
                'email': data.get('email', [''])[0],
                'phone': data.get('phone', [''])[0],
                'idNumber': data.get('idNumber', [''])[0],
                'dateOfBirth': data.get('dateOfBirth', [''])[0],
                'address': data.get('address', [''])[0],
                'emergencyContact': data.get('emergencyContact', [''])[0],
                'emergencyPhone': data.get('emergencyPhone', [''])[0],
                'medicalAidNumber': data.get('medicalAidNumber', [''])[0],
                'planType': data.get('planType', [''])[0],
                'createdAt': '2024-01-01T00:00:00.000Z'
            }
            users.append(user_data)
            next_user_id += 1
            
            self.send_response(201, {
                'Content-Type': 'application/json'
            }, json.dumps({
                'success': True,
                'data': {
                    'user': user_data,
                    'accessToken': 'mock-jwt-token-' + str(next_user_id),
                    'refreshToken': 'mock-refresh-token-' + str(next_user_id)
                }
            }).encode())
        
        elif self.path == '/api/v1/auth/login':
            email = data.get('email', [''])[0]
            password = data.get('password', [''])[0]
            
            user = next((u for u in users if u['email'] == email), None)
            
            if user:
                self.send_response(200, {
                    'Content-Type': 'application/json'
                }, json.dumps({
                    'success': True,
                    'data': {
                        'user': user,
                        'accessToken': 'mock-jwt-token-' + str(user['id']),
                        'refreshToken': 'mock-refresh-token-' + str(user['id'])
                    }
                }).encode())
            else:
                self.send_response(401, {
                    'Content-Type': 'application/json'
                }, json.dumps({
                    'success': False,
                    'message': 'Invalid credentials'
                }).encode())
        
        elif self.path == '/api/v1/claims':
            claim_data = {
                'id': str(next_claim_id),
                'userId': '1',
                'type': data.get('type', [''])[0],
                'description': data.get('description', [''])[0],
                'amount': float(data.get('amount', ['0'])[0]),
                'dateOfService': data.get('dateOfService', [''])[0],
                'submissionDate': '2024-01-01T00:00:00.000Z',
                'status': 'pending',
                'notes': data.get('notes', [''])[0],
                'supportingDocuments': [],
                'createdAt': '2024-01-01T00:00:00.000Z'
            }
            claims.append(claim_data)
            next_claim_id += 1
            
            self.send_response(201, {
                'Content-Type': 'application/json'
            }, json.dumps({
                'success': True,
                'data': claim_data
            }).encode())

def run_server():
    server = HTTPServer(('localhost', 3000), MyHealthHandler)
    print('🚀 MyHealth Backend running on http://localhost:3000')
    print('📱 API available at http://localhost:3000/api/v1')
    print('✅ Ready for Flutter app connection')
    server.serve_forever()

if __name__ == '__main__':
    run_server()
