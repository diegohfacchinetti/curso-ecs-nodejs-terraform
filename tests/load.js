import http from 'k6/http'
import { sleep, check } from 'k6'

export const options = {
    vus: 2,
    duration: '10s',
    thresholds: {
        http_req_duration: ['p(95)<200'],
        http_req_failed: ['rate<0.01']
    }
}

export default function () {
  const base_url = 'http://localhost:8081'
  const headers = { 'Content-Type': 'application/json' }

  const res = http.get(`${base_url}/api/v1/todos`, { headers });
  check(res, {'status is 200': (r) => r.status === 200})
  sleep(1)
}