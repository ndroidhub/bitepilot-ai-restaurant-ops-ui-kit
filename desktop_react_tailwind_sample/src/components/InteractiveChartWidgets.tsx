import React, { useEffect, useState } from 'react';

export const TypewriterText: React.FC<{ text: string; className?: string }> = ({
  text,
  className = '',
}) => {
  const [count, setCount] = useState(Math.min(18, text.length));

  useEffect(() => {
    setCount(Math.min(18, text.length));
    const id = setInterval(() => {
      setCount((c) => {
        if (c >= text.length) {
          clearInterval(id);
          return c;
        }
        return c + 1;
      });
    }, 16);
    return () => clearInterval(id);
  }, [text]);

  return <span className={className}>{text.slice(0, count)}</span>;
};

export const StackedRevenueBarChart: React.FC<{
  values?: number[];
  labels?: string[];
}> = ({
  values = [14200, 21150.88, 16850, 13400, 17900, 20450, 15120],
  labels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
}) => {
  const [selected, setSelected] = useState(1);
  const max = Math.max(...values);

  return (
    <div>
      <div className="flex justify-center mb-3">
        <span className="px-3 py-1 rounded-full bg-ink text-alabaster font-mono text-xs font-bold tabular-nums">
          ${values[selected].toLocaleString(undefined, { minimumFractionDigits: 2 })}
        </span>
      </div>
      <div className="flex items-end gap-2 h-36">
        {values.map((v, i) => {
          const pct = Math.max(20, Math.round((v / max) * 100));
          const isSelected = i === selected;
          return (
            <button
              key={labels[i]}
              type="button"
              onClick={() => setSelected(i)}
              className="flex-1 flex flex-col items-center justify-end h-full group"
            >
              <div className="w-full flex-1 flex items-end">
                <div
                  style={{
                    height: `${pct}%`,
                    backgroundImage:
                      'repeating-linear-gradient(-35deg, rgba(20,21,25,0.12) 0px, rgba(20,21,25,0.12) 2px, transparent 2px, transparent 7px)',
                  }}
                  className={`w-full rounded-[14px] border-[1.5px] border-ink transition-all duration-300 ${
                    isSelected ? 'bg-butter' : 'bg-coral/80'
                  }`}
                />
              </div>
              <span
                className={`mt-1.5 px-2 py-0.5 rounded-full font-mono text-[10px] font-bold ${
                  isSelected ? 'bg-ink text-alabaster' : 'opacity-80'
                }`}
              >
                {labels[i]}
              </span>
            </button>
          );
        })}
      </div>
    </div>
  );
};

export const WavyCapacityAreaChart: React.FC<{
  points?: number[];
  times?: string[];
}> = ({
  points = [0.78, 0.82, 0.91, 0.88, 0.65, 0.72, 0.7],
  times = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
}) => {
  const [active, setActive] = useState(2);
  const w = 320;
  const h = 110;
  const dx = w / (points.length - 1);
  const coords = points.map((p, i) => ({
    x: i * dx,
    y: h - p * (h - 24) - 12,
  }));

  let d = `M ${coords[0].x} ${coords[0].y}`;
  for (let i = 0; i < coords.length - 1; i++) {
    const midX = (coords[i].x + coords[i + 1].x) / 2;
    d += ` C ${midX} ${coords[i].y}, ${midX} ${coords[i + 1].y}, ${coords[i + 1].x} ${coords[i + 1].y}`;
  }
  const area = `${d} L ${w} ${h} L 0 ${h} Z`;

  return (
    <div>
      <div className="flex justify-between mb-2">
        {times.map((t, i) => (
          <button
            key={t}
            type="button"
            onClick={() => setActive(i)}
            className="flex flex-col items-center gap-1"
          >
            <span className="font-mono text-[9px] opacity-75">{t}</span>
            <span
              className={`w-7 h-7 rounded-full border border-ink flex items-center justify-center font-mono text-[9px] font-bold tabular-nums ${
                i === active ? 'bg-ink text-butter' : 'bg-alabaster text-ink'
              }`}
            >
              {Math.round(points[i] * 100)}%
            </span>
          </button>
        ))}
      </div>
      <svg viewBox={`0 0 ${w} ${h}`} className="w-full h-28 overflow-visible">
        <path d={area} fill="rgba(242, 100, 68, 0.88)" />
        <path d={d} fill="none" stroke="#141519" strokeWidth="2.2" />
        {coords.map((c, i) => (
          <circle
            key={times[i]}
            cx={c.x}
            cy={c.y}
            r={i === active ? 5.5 : 3.5}
            fill={i === active ? '#141519' : '#F7D154'}
            stroke="#F4F5F0"
            strokeWidth="1.5"
            className="cursor-pointer"
            onClick={() => setActive(i)}
          />
        ))}
      </svg>
    </div>
  );
};

export const RadialShiftClockDial: React.FC<{
  activeHours?: number[];
}> = ({ activeHours = [8, 9, 10, 11, 12, 1, 2, 3] }) => {
  const [selectedHour, setSelectedHour] = useState(12);
  const radius = 54;
  const cx = 70;
  const cy = 70;

  return (
    <button
      type="button"
      onClick={() => setSelectedHour((h) => (h % 12) + 1)}
      className="relative inline-flex items-center justify-center"
    >
      <svg width="140" height="140" viewBox="0 0 140 140">
        <circle cx={cx} cy={cy} r={radius} fill="#F4F5F0" stroke="#141519" strokeWidth="1.5" />
        <path
          d="M 48 48 A 30 30 0 1 0 92 92"
          fill="none"
          stroke="#F26444"
          strokeWidth="10"
        />
        {Array.from({ length: 12 }, (_, idx) => {
          const h = idx + 1;
          const angle = (h / 12) * Math.PI * 2 - Math.PI / 2;
          const px = cx + Math.cos(angle) * (radius - 8);
          const py = cy + Math.sin(angle) * (radius - 8);
          const isSelected = h === selectedHour;
          const isActive = activeHours.includes(h);
          return (
            <circle
              key={h}
              cx={px}
              cy={py}
              r={isSelected ? 4.5 : 2.5}
              fill={isSelected ? '#F26444' : isActive ? '#141519' : '#9CA3AF'}
            />
          );
        })}
      </svg>
      <div className="mt-1 font-mono text-xs font-bold tabular-nums">
        UTC-5 • {String(selectedHour).padStart(2, '0')}:47:33
      </div>
    </button>
  );
};
