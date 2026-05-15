import React, { useEffect, useState } from 'react';
import { useParams } from 'react-router-dom';
import { apiFetch } from '../api';

export default function GrowShow() {
  const { id } = useParams();
  const [grow, setGrow] = useState(null);

  useEffect(() => { apiFetch(`/grows/${id}`).then(setGrow); }, [id]);

  if (!grow) return <div className="text-gray-400">Loading...</div>;

  return (
    <div className="max-w-2xl">
      <h1 className="text-2xl font-bold text-green-400 mb-4">{grow.name}</h1>
      <div className="bg-gray-900 rounded-lg p-6 space-y-2 text-sm">
        <div><span className="text-gray-400">Status:</span> <span className="text-white">{grow.status}</span></div>
        <div><span className="text-gray-400">Started:</span> <span className="text-white">{grow.started_at && new Date(grow.started_at).toLocaleDateString()}</span></div>
        <div><span className="text-gray-400">Notes:</span> <span className="text-white">{grow.notes}</span></div>
      </div>
    </div>
  );
}
