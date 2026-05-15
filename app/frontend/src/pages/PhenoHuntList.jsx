import React, { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { apiFetch } from '../api';

export default function PhenoHuntList() {
  const [hunts, setHunts] = useState([]);

  useEffect(() => { apiFetch('/pheno_hunts').then(setHunts).catch(() => setHunts([])); }, []);

  return (
    <div>
      <h1 className="text-2xl font-bold text-green-400 mb-6">Pheno Hunts</h1>
      <div className="grid gap-3">
        {hunts.map(h => (
          <Link key={h.id} to={`/pheno_hunts/${h.id}/board`} className="bg-gray-900 rounded-lg p-4 hover:bg-gray-800 flex justify-between items-center">
            <div>
              <span className="font-semibold text-white">{h.name}</span>
              {h.status && <span className="ml-3 text-xs bg-gray-700 text-gray-300 px-2 py-0.5 rounded">{h.status}</span>}
            </div>
            <span className="text-gray-500 text-sm">View board →</span>
          </Link>
        ))}
      </div>
    </div>
  );
}
