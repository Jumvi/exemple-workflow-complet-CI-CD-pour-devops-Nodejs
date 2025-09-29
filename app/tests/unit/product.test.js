const request = require('supertest');
const app = require('../../server');

describe('Unit tests - product business logic', () => {
  test('creating product returns 201 and id', async () => {
    const res = await request(app).post('/products').send({ name: 'Pen', price: 1.2 });
    expect(res.statusCode).toBe(201);
    expect(res.body).toHaveProperty('id');
  });
});
