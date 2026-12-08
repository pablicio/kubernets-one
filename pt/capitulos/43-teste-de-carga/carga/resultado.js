import http from 'k6/http';
import { check } from 'k6';

export const options = {
  scenarios: {
    f5: {
      executor: 'ramping-arrival-rate',
      startRate: 1000, timeUnit: '1s',
      preAllocatedVUs: 4000,
      stages: [
        { target: 25000, duration: '30s' },
        { target: 25000, duration: '10m' },
      ],
    },
  },
};

export default function () {
  const n = Math.floor(Math.random() * 412880);
  const r = http.get(`${__ENV.ALVO}/api/resultado/${n}`);
  check(r, { 'status 200': (x) => x.status === 200 });
}
