import React, { useEffect, useState } from 'react';
import { apiFetch } from '../api';

export default function CrossList() {
  const [crosses, setCrosses] = useState([]);

  useEffect(() => { apiFetch('/crosses').then(setCrosses).catch(() => setCrosses([])); }, []);

  return (
    <div>
      <h1 className="text-2xl font-bold text-green-400 mb-6">Crosses</h1>
      <div className="grid gap-3">
        {crosses.map(c => (
          <div key={c.id} className="bg-gray-900 rounded-lg p-4">
            <div className="font-semibold text-white">{c.name || `Cross #${c.id}`}</div>
            {c.cross_type && <span className="text-xs bg-green-900 text-green-300 px-2 py-0.5 rounded mr-2">{c.cross_type}</span>}
            {c.notes && <div className="text-sm text-gray-400 mt-1">{c.notes}</div>}
          </div>
        ))}
      </div>
    </div>
  );
}
