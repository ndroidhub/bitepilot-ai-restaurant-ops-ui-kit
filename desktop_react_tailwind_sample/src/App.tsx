import React, { useState } from 'react';
import { m01DesktopScreens } from './screens/m01/m01Screens';
import { LiveStatusBadge } from './components/EditorialBentoCard';

export function App() {
  const [selectedId, setSelectedId] = useState('m01_01');
  const [isDark, setIsDark] = useState(false);
  const current = m01DesktopScreens.find((s) => s.id === selectedId) ?? m01DesktopScreens[0];

  return (
    <div className={isDark ? 'dark' : ''}>
      <div className="min-h-screen bg-alabaster dark:bg-carbon text-ink dark:text-alabaster flex flex-col">
        <header className="border-b-[1.5px] border-ink px-5 py-3 flex items-center justify-between bg-white dark:bg-carbonCard">
          <div className="flex items-center gap-3">
            <span className="font-display text-lg font-extrabold">BITEPILOT AI — FREE SAMPLE (50 SCREENS)</span>
            <LiveStatusBadge label="NDROIDHUB STUDIO" />
          </div>
          <div className="flex items-center gap-2">
            <button
              type="button"
              onClick={() => setIsDark((v) => !v)}
              className="px-3 py-1 rounded-full border border-ink bg-periwinkle text-white text-xs font-bold"
            >
              {isDark ? '☀️ Light' : '🌙 Dark'}
            </button>
            <select
              value={current.id}
              onChange={(e) => setSelectedId(e.target.value)}
              className="px-3 py-1 rounded-full border border-ink text-xs font-bold bg-white dark:bg-carbonPill"
            >
              {m01DesktopScreens.map((s) => (
                <option key={s.id} value={s.id}>
                  {s.id.toUpperCase()} — {s.title}
                </option>
              ))}
            </select>
          </div>
        </header>
        <main className="flex-1 flex items-center justify-center p-6">
          <div className="w-full max-w-[1440px] min-h-[760px] rounded-bento border-[2px] border-ink overflow-hidden bg-alabaster dark:bg-carbon">
            {current.render()}
          </div>
        </main>
      </div>
    </div>
  );
}

export default App;
