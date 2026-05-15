import React, { useEffect, useState } from 'react';
import { apiFetch } from '../api';
import PunnettGrid from '../components/PunnettGrid';

export default function Punnett() {
  const [plants, setPlants] = useState([]);
  const [traits, setTraits] = useState([]);
  const [form, setForm] = useState({ plant_a_id: '', plant_b_id: '', trait_id: '' });
  const [result, setResult] = useState(null);
  const [error, setError] = useState(null);

  useEffect(() => {
    Promise.all([apiFetch('/plants'), apiFetch('/traits')]).then(([p, t]) => {
      setPlants(p || []);
      setTraits((t || []).filter(tr => tr.inheritance_type === 'mendelian' || !tr.inheritance_type));
    }).catch(() => {});
  }, []);

  const handleCalculate = async (e) => {
    e.preventDefault();
    setError(null);
    try {
      const r = await apiFetch('/punnett/calculate', {
        method: 'POST',
        body: JSON.stringify(form),
      });
      setResult(r);
    } catch (err) {
      setError('Could not calculate — make sure both plants have genetic profiles with this trait.');
    }
  };

  return (
    <div className="max-w-3xl">
      <h1 className="text-2xl font-bold text-green-400 mb-6">Punnett Square Calculator</h1>
      <form onSubmit={handleCalculate} className="bg-gray-900 rounded-lg p-6 space-y-4 mb-8">
        <div className="grid grid-cols-2 gap-4">
          <div>
            <label className="block text-gray-400 text-sm mb-1">Parent A</label>
            <select required value={form.plant_a_id} onChange={e => setForm({...form, plant_a_id: e.target.value})} className="w-full bg-gray-800 text-white rounded px-3 py-2">
              <option value="">Select plant…</option>
              {plants.map(p => <option key={p.id} value={p.id}>{p.name || p.plant_code}</option>)}
            </select>
          </div>
          <div>
            <label className="block text-gray-400 text-sm mb-1">Parent B</label>
            <select required value={form.plant_b_id} onChange={e => setForm({...form, plant_b_id: e.target.value})} className="w-full bg-gray-800 text-white rounded px-3 py-2">
              <option value="">Select plant…</option>
              {plants.map(p => <option key={p.id} value={p.id}>{p.name || p.plant_code}</option>)}
            </select>
          </div>
        </div>
        <div>
          <label className="block text-gray-400 text-sm mb-1">Trait (Mendelian only)</label>
          <select required value={form.trait_id} onChange={e => setForm({...form, trait_id: e.target.value})} className="w-full bg-gray-800 text-white rounded px-3 py-2">
            <option value="">Select trait…</option>
            {traits.map(t => <option key={t.id} value={t.id}>{t.name}</option>)}
          </select>
        </div>
        <button type="submit" className="bg-green-700 hover:bg-green-600 text-white px-6 py-2 rounded font-medium">
          Calculate →
        </button>
      </form>

      {error && <div className="bg-red-900 text-red-300 p-4 rounded mb-4">{error}</div>}
      {result && <PunnettGrid result={result} />}
    </div>
  );
}
