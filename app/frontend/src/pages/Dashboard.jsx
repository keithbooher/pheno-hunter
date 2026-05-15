import React, { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { apiFetch } from '../api';

export default function Dashboard() {
  const [counts, setCounts] = useState(null);

  useEffect(() => {
    apiFetch('/dashboard').then(d => setCounts(d.counts)).catch(() => setCounts({}));
  }, []);

  if (!counts) return <div className="text-gray-400">Loading...</div>;

  const items = [
    { label: 'Strains', count: counts.strains || 0, href: '/strains' },
    { label: 'Plants', count: counts.plants || 0, href: '/plants' },
    { label: 'Grows', count: counts.grows || 0, href: '/grows' },
    { label: 'Pheno Hunts', count: counts.pheno_hunts || 0, href: '/pheno_hunts' },
    { label: 'Crosses', count: counts.crosses || 0, href: '/crosses' },
    { label: 'Keepers', count: counts.keepers || 0, href: '/plants' },
  ];

  return (
    <div>
      <h1 className="text-2xl font-bold text-green-400 mb-6">Dashboard</h1>
      <div className="grid grid-cols-2 md:grid-cols-3 gap-4">
        {items.map(item => (
          <Link key={item.label} to={item.href} className="bg-gray-900 rounded-lg p-6 hover:bg-gray-800 transition">
            <div className="text-3xl font-bold text-green-400">{item.count}</div>
            <div className="text-gray-400 mt-1">{item.label}</div>
          </Link>
        ))}
      </div>
    </div>
  );
}
