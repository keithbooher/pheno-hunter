import React, { useEffect, useState } from 'react';
import { useParams } from 'react-router-dom';
import { apiFetch } from '../api';

export default function PlantShow() {
  const { id } = useParams();
  const [plant, setPlant] = useState(null);

  useEffect(() => { apiFetch(`/plants/${id}`).then(setPlant); }, [id]);

  const promoteToKeeper = async () => {
    const name = prompt('Keeper cultivar name (e.g. "Blue Pheno #3"):');
    if (!name) return;
    const updated = await apiFetch(`/plants/${id}/promote_to_keeper`, {
      method: 'POST',
      body: JSON.stringify({ keeper_name: name }),
    });
    setPlant(updated);
  };

  if (!plant) return <div className="text-gray-400">Loading...</div>;

  return (
    <div className="max-w-2xl">
      <h1 className="text-2xl font-bold text-green-400 mb-2">{plant.name || plant.plant_code}</h1>
      {plant.is_keeper && <div className="bg-yellow-900 text-yellow-300 px-4 py-2 rounded mb-4">Keeper: {plant.keeper_name}</div>}
      <div className="bg-gray-900 rounded-lg p-6 space-y-2 text-sm">
        <div><span className="text-gray-400">Status:</span> <span className="text-white">{plant.status}</span></div>
        <div><span className="text-gray-400">Sex:</span> <span className="text-white">{plant.sex}</span></div>
        <div><span className="text-gray-400">Notes:</span> <span className="text-white">{plant.notes}</span></div>
      </div>
      {!plant.is_keeper && (
        <button onClick={promoteToKeeper} className="mt-4 bg-yellow-700 hover:bg-yellow-600 text-white px-4 py-2 rounded">
          Promote to Keeper
        </button>
      )}
    </div>
  );
}
