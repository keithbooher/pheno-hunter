import React from 'react';
import { Routes, Route } from 'react-router-dom';
import Nav from './components/Nav';
import Dashboard from './pages/Dashboard';
import StrainList from './pages/StrainList';
import PlantList from './pages/PlantList';
import PlantShow from './pages/PlantShow';
import GrowList from './pages/GrowList';
import GrowShow from './pages/GrowShow';
import PhenoHuntList from './pages/PhenoHuntList';
import PhenoHuntBoard from './pages/PhenoHuntBoard';
import CrossList from './pages/CrossList';
import TraitList from './pages/TraitList';
import Punnett from './pages/Punnett';

export default function App() {
  return (
    <div className="min-h-screen bg-gray-950 text-gray-100">
      <Nav />
      <main className="max-w-7xl mx-auto px-4 py-8">
        <Routes>
          <Route path="/" element={<Dashboard />} />
          <Route path="/strains" element={<StrainList />} />
          <Route path="/plants" element={<PlantList />} />
          <Route path="/plants/:id" element={<PlantShow />} />
          <Route path="/grows" element={<GrowList />} />
          <Route path="/grows/:id" element={<GrowShow />} />
          <Route path="/pheno_hunts" element={<PhenoHuntList />} />
          <Route path="/pheno_hunts/:id/board" element={<PhenoHuntBoard />} />
          <Route path="/crosses" element={<CrossList />} />
          <Route path="/traits" element={<TraitList />} />
          <Route path="/punnett" element={<Punnett />} />
        </Routes>
      </main>
    </div>
  );
}
