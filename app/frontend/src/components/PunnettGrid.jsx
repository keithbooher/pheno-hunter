import React from 'react';

const genotypeColor = (genotype) => {
  if (genotype.includes('B_T/B_T')) return 'bg-purple-900 text-purple-200 border-purple-700';
  if (genotype.includes('B_T/B_D') || genotype.includes('B_D/B_T')) return 'bg-blue-900 text-blue-200 border-blue-700';
  if (genotype.includes('B_D/B_D')) return 'bg-teal-900 text-teal-200 border-teal-700';
  if (genotype.includes('af/af')) return 'bg-orange-900 text-orange-200 border-orange-700';
  // Generic dominant/recessive coloring
  const alleles = genotype.split('/');
  const isDominant = alleles.some(a => a === a.toUpperCase() && a !== a.toLowerCase());
  return isDominant ? 'bg-green-900 text-green-200 border-green-700' : 'bg-gray-700 text-gray-200 border-gray-600';
};

export default function PunnettGrid({ result }) {
  const { frequency, alleles_a, alleles_b, annotations, trait, plant_a, plant_b } = result;

  return (
    <div>
      <h2 className="text-xl font-bold text-white mb-1">{trait.name}</h2>
      <p className="text-gray-400 text-sm mb-4">
        {plant_a.name} ({alleles_a.join('/')}) × {plant_b.name} ({alleles_b.join('/')})
      </p>

      {/* Punnett grid */}
      <div className="mb-6">
        <table className="border-collapse">
          <thead>
            <tr>
              <th className="w-16 h-12"></th>
              {alleles_b.map((a, i) => (
                <th key={i} className="w-24 h-12 text-center text-green-400 font-mono text-lg">{a}</th>
              ))}
            </tr>
          </thead>
          <tbody>
            {alleles_a.map((rowAllele, ri) => (
              <tr key={ri}>
                <th className="text-center text-green-400 font-mono text-lg">{rowAllele}</th>
                {alleles_b.map((colAllele, ci) => {
                  const genotype = [rowAllele, colAllele].sort().join('/');
                  return (
                    <td key={ci} className={`w-24 h-16 text-center font-mono text-sm border-2 rounded ${genotypeColor(genotype)}`}>
                      {genotype}
                    </td>
                  );
                })}
              </tr>
            ))}
          </tbody>
        </table>
      </div>

      {/* Frequency breakdown */}
      <div className="bg-gray-900 rounded-lg p-4 mb-4">
        <h3 className="text-sm font-semibold text-gray-400 uppercase mb-3">Expected offspring ratios</h3>
        <div className="space-y-2">
          {Object.entries(frequency).map(([genotype, freq]) => (
            <div key={genotype} className="flex items-center gap-3">
              <span className={`font-mono text-sm px-2 py-0.5 rounded border ${genotypeColor(genotype)}`}>{genotype}</span>
              <div className="flex-1 bg-gray-700 rounded-full h-2">
                <div className="bg-green-500 h-2 rounded-full" style={{ width: `${freq * 100}%` }} />
              </div>
              <span className="text-white font-bold text-sm w-12 text-right">{(freq * 100).toFixed(0)}%</span>
            </div>
          ))}
        </div>
      </div>

      {/* Educational annotations */}
      {annotations && annotations.length > 0 && (
        <div className="bg-green-950 border border-green-800 rounded-lg p-4">
          <h3 className="text-sm font-semibold text-green-400 mb-2">What this means</h3>
          <ul className="space-y-1">
            {annotations.map((a, i) => (
              <li key={i} className="text-green-200 text-sm">• {a}</li>
            ))}
          </ul>
        </div>
      )}
    </div>
  );
}
