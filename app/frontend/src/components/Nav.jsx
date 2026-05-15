import React from 'react';
import { Link, useLocation } from 'react-router-dom';

const links = [
  { to: '/', label: 'Dashboard' },
  { to: '/strains', label: 'Strains' },
  { to: '/plants', label: 'Plants' },
  { to: '/grows', label: 'Grows' },
  { to: '/pheno_hunts', label: 'Pheno Hunts' },
  { to: '/crosses', label: 'Crosses' },
  { to: '/traits', label: 'Traits' },
  { to: '/punnett', label: 'Punnett' },
];

export default function Nav() {
  const { pathname } = useLocation();
  return (
    <nav className="bg-green-950 border-b border-green-800 px-4 py-3">
      <div className="max-w-7xl mx-auto flex items-center gap-6 flex-wrap">
        <span className="text-green-400 font-bold text-lg">Pheno Hunter</span>
        {links.map(l => (
          <Link
            key={l.to}
            to={l.to}
            className={`text-sm font-medium ${pathname === l.to ? 'text-green-300' : 'text-gray-300 hover:text-white'}`}
          >
            {l.label}
          </Link>
        ))}
        <a href="/users/sign_out" data-method="delete" className="ml-auto text-sm text-gray-400 hover:text-white">
          Sign out
        </a>
      </div>
    </nav>
  );
}
