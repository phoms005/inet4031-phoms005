import http from 'k6/http';
import { check } from 'k6';

export const options = {
  duration: '3m',
  vus: 25,
  thresholds: {
    http_req_failed: ['rate<0.01'],
  },
};

export default function () {
  const response = http.get('http://127.0.0.1:8090/');

  check(response, {
    'request received HTTP 200': (r) => r.status === 200,
  });
}
