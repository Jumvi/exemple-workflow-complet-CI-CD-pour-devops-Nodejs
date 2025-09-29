const request = require('supertest');
const app = require('../../server');

describe('Integration tests - API flows', () => {
  test('full create product flow', async () => {
    const res = await request(app).post('/products').send({ name: 'Notebook', price: 3.5 });
    expect(res.statusCode).toBe(201);
    expect(res.body.name).toBe('Notebook');
  });
});
