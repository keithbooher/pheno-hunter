import React, { useEffect, useState } from 'react';
import { apiFetch } from '../api';

export default function StrainList() {
  const [strains, setStrains] = useState([]);
  const [form, setForm] = useState({ name: '', breeder: '', generation: 'IBL', chemotype: 'Type I', notes: '' });
  const [showing, setShowing] = useState(false);

  useEffect(() => { apiFetch('/strains').then(setStrains).catch(() => setStrains([])); }, []);

  const handleCreate = async (e) => {
    e.preventDefault();
    const s = await apiFetch('/strains', { method: 'POST', body: JSON.stringify({ strain: form }) });
    setStrains(prev => [...prev, s]);
    setShowing(false);
    setForm({ name: '', breeder: '', generation: 'IBL', chemotype: 'Type I', notes: '' });
  };

  return (
    <div>
      <div className="flex items-center justify-between mb-6">
        <h1 className="text-2xl font-bold text-green-400">Strains</h1>
        <button onClick={() => setShowing(!showing)} className="bg-green-700 hover:bg-green-600 text-white px-4 py-2 rounded">+ New Strain</button>
      </div>
      {showing && (
        <form onSubmit={handleCreate} className="bg-gray-900 rounded-lg p-6 mb-6 grid grid-cols-2 gap-4">
          <input required placeholder="Strain name" value={form.name} onChange={e => setForm({...form, name: e.target.value})} className="bg-gray-800 text-white rounded px-3 py-2 col-span-2" />
          <input placeholder="Breeder" value={form.breeder} onChange={e => setForm({...form, breeder: e.target.value})} className="bg-gray-800 text-white rounded px-3 py-2" />
          <select value={form.generation} onChange={e => setForm({...form, generation: e.target.value})} className="bg-gray-800 text-white rounded px-3 py-2">
            {['IBL','F1','F2','F3','BX1','BX2','S1','Polyhybrid'].map(g => <option key={g}>{g}</option>)}
          </select>
          <select value={form.chemotype} onChange={e => setForm({...form, chemotype: e.target.value})} className="bg-gray-800 text-white rounded px-3 py-2">
            {['Type I','Type II','Type III','Type IV'].map(t => <option key={t}>{t}</option>)}
          </select>
          <textarea placeholder="Notes" value={form.notes} onChange={e => setForm({...form, notes: e.target.value})} className="bg-gray-800 text-white rounded px-3 py-2" />
          <div className="col-span-2 flex gap-2">
            <button type="submit" className="bg-green-700 text-white px-4 py-2 rounded">Save</button>
            <button type="button" onClick={() => setShowing(false)} className="bg-gray-700 text-white px-4 py-2 rounded">Cancel</button>
          </div>
        </form>
      )}
      <div className="grid gap-3">
        {strains.map(s => (
          <div key={s.id} className="bg-gray-900 rounded-lg p-4 flex justify-between items-center">
            <div>
              <span className="font-semibold text-white">{s.name}</span>
              {s.breeder && <span className="text-gray-400 ml-2">by {s.breeder}</span>}
              <span className="ml-3 text-xs bg-green-900 text-green-300 px-2 py-0.5 rounded">{s.generation}</span>
              <span className="ml-2 text-xs bg-blue-900 text-blue-300 px-2 py-0.5 rounded">{s.chemotype}</span>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}
