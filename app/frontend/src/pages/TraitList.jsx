import React, { useEffect, useState } from 'react';
import { apiFetch } from '../api';

export default function TraitList() {
  const [traits, setTraits] = useState([]);

  useEffect(() => { apiFetch('/traits').then(setTraits).catch(() => setTraits([])); }, []);

  return (
    <div>
      <h1 className="text-2xl font-bold text-green-400 mb-6">Traits</h1>
      <div className="grid gap-3">
        {traits.map(t => (
          <div key={t.id} className="bg-gray-900 rounded-lg p-4">
            <div className="flex items-center gap-3">
              <span className="font-semibold text-white">{t.name}</span>
              {t.inheritance_type && <span className="text-xs bg-blue-900 text-blue-300 px-2 py-0.5 rounded">{t.inheritance_type}</span>}
              {t.allele_notation && <span className="font-mono text-xs text-gray-400">{t.allele_notation}</span>}
            </div>
            {t.description && <p className="text-sm text-gray-400 mt-2">{t.description}</p>}
          </div>
        ))}
      </div>
    </div>
  );
}
