import React, { useEffect, useState } from 'react';
import { useParams } from 'react-router-dom';
import { apiFetch } from '../api';

const scoreColor = (score) => {
  if (score >= 4) return 'text-green-400';
  if (score >= 3) return 'text-yellow-400';
  if (score >= 2) return 'text-orange-400';
  return 'text-red-400';
};

export default function PhenoHuntBoard() {
  const { id } = useParams();
  const [data, setData] = useState(null);

  useEffect(() => { apiFetch(`/pheno_hunts/${id}/board`).then(setData); }, [id]);

  if (!data) return <div className="text-gray-400">Loading hunt board...</div>;

  return (
    <div>
      <h1 className="text-2xl font-bold text-green-400 mb-2">{data.hunt.name}</h1>
      <p className="text-gray-400 mb-6">{data.plants.length} plants • sorted by weighted aggregate score</p>
      <div className="space-y-3">
        {data.plants.map((row, i) => (
          <div key={row.id} className="bg-gray-900 rounded-lg p-4 flex items-center gap-4">
            <div className="text-gray-500 font-bold text-lg w-6">#{i + 1}</div>
            <div className="flex-1">
              <div className="font-semibold text-white">{row.plant.name || row.plant.plant_code}</div>
              <div className="text-xs text-gray-500 mt-1">
                {row.scores.map(s => (
                  <span key={s.stage} className="mr-3">{s.stage}: {s.values.map(v => v.score).join(', ')}</span>
                ))}
              </div>
            </div>
            <div className={`text-2xl font-bold ${scoreColor(row.aggregate_score)}`}>
              {row.aggregate_score}
            </div>
            <div className={`text-xs px-2 py-1 rounded ${row.status === 'keeper' ? 'bg-yellow-800 text-yellow-300' : row.status === 'culled' ? 'bg-red-900 text-red-400' : 'bg-gray-700 text-gray-300'}`}>
              {row.status || 'active'}
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}
