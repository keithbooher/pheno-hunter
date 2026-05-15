import React, { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { apiFetch } from '../api';

export default function GrowList() {
  const [grows, setGrows] = useState([]);

  useEffect(() => { apiFetch('/grows').then(setGrows).catch(() => setGrows([])); }, []);

  return (
    <div>
      <h1 className="text-2xl font-bold text-green-400 mb-6">Grows</h1>
      <div className="grid gap-3">
        {grows.map(g => (
          <Link key={g.id} to={`/grows/${g.id}`} className="bg-gray-900 rounded-lg p-4 hover:bg-gray-800 flex justify-between items-center">
            <div>
              <span className="font-semibold text-white">{g.name}</span>
              {g.status && <span className="ml-3 text-xs bg-gray-700 text-gray-300 px-2 py-0.5 rounded">{g.status}</span>}
            </div>
            {g.started_at && <span className="text-gray-500 text-sm">Started {new Date(g.started_at).toLocaleDateString()}</span>}
          </Link>
        ))}
      </div>
    </div>
  );
}
