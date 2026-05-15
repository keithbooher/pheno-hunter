import React, { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { apiFetch } from '../api';

export default function PlantList() {
  const [plants, setPlants] = useState([]);

  useEffect(() => { apiFetch('/plants').then(setPlants).catch(() => setPlants([])); }, []);

  return (
    <div>
      <h1 className="text-2xl font-bold text-green-400 mb-6">Plants</h1>
      <div className="grid gap-3">
        {plants.map(p => (
          <Link key={p.id} to={`/plants/${p.id}`} className="bg-gray-900 rounded-lg p-4 hover:bg-gray-800 flex justify-between items-center">
            <div>
              <span className="font-semibold text-white">{p.name || p.plant_code}</span>
              {p.sex && <span className="ml-2 text-gray-400 text-sm">{p.sex}</span>}
              {p.status && <span className="ml-3 text-xs bg-gray-700 text-gray-300 px-2 py-0.5 rounded">{p.status}</span>}
              {p.is_keeper && <span className="ml-2 text-xs bg-yellow-800 text-yellow-300 px-2 py-0.5 rounded">Keeper: {p.keeper_name}</span>}
            </div>
          </Link>
        ))}
      </div>
    </div>
  );
}
