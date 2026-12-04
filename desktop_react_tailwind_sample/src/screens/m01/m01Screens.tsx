import React, { useState } from 'react';
import { DesktopScreenSpec, US_LOCATIONS, US_STAFF } from '../../data/types';
import { EditorialBentoCard, EditorialPillTag, LiveStatusBadge } from '../../components/EditorialBentoCard';
import { EditorialMascotSVG, MascotKind } from '../../components/EditorialMascotSVG';
import { RadialShiftClockDial } from '../../components/InteractiveChartWidgets';

const ConceptDesktopView: React.FC<{
  step: string;
  headline: string;
  mascot: MascotKind;
  variant: 'coral' | 'butter' | 'mint' | 'periwinkle';
  metricLabel: string;
  metricValue: string;
  options: { tag: string; title: string; desc: string }[];
}> = ({ step, headline, mascot, variant, metricLabel, metricValue, options }) => {
  const [selected, setSelected] = useState(0);
  const [autoSync, setAutoSync] = useState(true);

  return (
    <div className="grid grid-cols-12 gap-5 p-6 h-full">
      <div className="col-span-5 flex flex-col gap-4">
        <EditorialBentoCard variant="ink" className="flex-1 flex flex-col justify-between">
          <div className="flex items-center justify-between">
            <EditorialPillTag label={step} className="bg-butter text-ink" />
            <LiveStatusBadge label="US-EAST" />
          </div>
          <div className="my-4 flex items-center gap-4">
            <EditorialMascotSVG kind={mascot} size={96} />
            <div>
              <p className="font-mono text-xs text-mint">{metricLabel}</p>
              <p className="font-display text-3xl font-bold text-alabaster tabular-nums">{metricValue}</p>
            </div>
          </div>
          <div>
            <h2 className="font-display text-3xl font-extrabold leading-tight text-alabaster">{headline}</h2>
            <p className="mt-2 text-sm text-gray-300">
              Active preset: <span className="font-bold text-butter">{options[selected].title}</span>
            </p>
          </div>
        </EditorialBentoCard>
        <EditorialBentoCard>
          <div className="flex items-center justify-between">
            <div>
              <p className="font-bold text-sm">Auto-Import Toast / Square Menu</p>
              <p className="text-xs opacity-70">Sync modifiers, NYC 8.875% tax & tip pools</p>
            </div>
            <button
              type="button"
              onClick={() => setAutoSync((v) => !v)}
              className={`px-4 py-1.5 rounded-full border-[1.5px] border-ink font-mono text-xs font-bold ${
                autoSync ? 'bg-mint text-ink' : 'bg-alabaster text-ink'
              }`}
            >
              {autoSync ? 'SYNC ON' : 'MANUAL'}
            </button>
          </div>
        </EditorialBentoCard>
      </div>
      <div className="col-span-7 flex flex-col gap-3.5 justify-center">
        {options.map((opt, idx) => (
          <EditorialBentoCard
            key={opt.tag}
            variant={idx === selected ? variant : 'default'}
            showArrow={idx === selected}
            onClick={() => setSelected(idx)}
          >
            <div className="flex items-center gap-4">
              <div className="w-12 h-12 rounded-2xl border-[1.5px] border-ink bg-alabaster text-ink font-mono font-bold flex items-center justify-center">
                {opt.tag}
              </div>
              <div>
                <h3 className="font-display text-lg font-bold">{opt.title}</h3>
                <p className="text-sm opacity-80">{opt.desc}</p>
              </div>
            </div>
          </EditorialBentoCard>
        ))}
      </div>
    </div>
  );
};

const AuthPinDesktopView: React.FC<{ title: string; badge: string; isPin?: boolean }> = ({
  title,
  badge,
  isPin = false,
}) => {
  const [pin, setPin] = useState('482');
  const [provider, setProvider] = useState('Google Workspace');
  const [verified, setVerified] = useState(false);

  return (
    <div className="grid grid-cols-12 gap-5 p-6 h-full">
      <div className="col-span-5 flex flex-col gap-4">
        <EditorialBentoCard variant="ink" className="flex-1 flex flex-col justify-between">
          <div className="flex items-center justify-between">
            <EditorialPillTag label={badge} className="bg-periwinkle text-white" />
            <LiveStatusBadge label={verified || pin.length === 6 ? 'UNLOCKED' : 'READY'} />
          </div>
          <div className="flex items-center gap-4 my-4">
            <EditorialMascotSVG kind={isPin ? 'cashRegisterBot' : 'chefCopilot'} size={88} />
            <div>
              <h2 className="font-display text-2xl font-extrabold text-alabaster">{title}</h2>
              <p className="font-mono text-xs text-mint mt-1">Hanna Vance • The Daily Grind, NY</p>
            </div>
          </div>
          <div className="flex flex-wrap gap-2">
            {['Google Workspace', 'Apple Passkey', 'Okta SSO', 'Toast ID'].map((p) => (
              <EditorialPillTag
                key={p}
                label={p}
                onClick={() => setProvider(p)}
                className={provider === p ? 'bg-butter text-ink' : 'bg-carbonPill text-alabaster'}
              />
            ))}
          </div>
        </EditorialBentoCard>
      </div>
      <div className="col-span-7 flex flex-col gap-4 justify-center">
        {isPin ? (
          <EditorialBentoCard>
            <div className="flex justify-center gap-3 mb-5">
              {Array.from({ length: 6 }, (_, i) => (
                <div
                  key={i}
                  className={`w-12 h-14 rounded-xl border-[1.5px] border-ink flex items-center justify-center font-mono text-2xl font-bold ${
                    i < pin.length ? 'bg-butter text-ink' : 'bg-alabaster text-ink'
                  }`}
                >
                  {i < pin.length ? '•' : ''}
                </div>
              ))}
            </div>
            <div className="grid grid-cols-3 gap-2.5 max-w-sm mx-auto">
              {'123456789'.split('').map((d) => (
                <button
                  key={d}
                  type="button"
                  onClick={() => pin.length < 6 && setPin(pin + d)}
                  className="py-3 rounded-2xl border-[1.5px] border-ink font-mono text-lg font-bold bg-alabaster text-ink hover:bg-butter"
                >
                  {d}
                </button>
              ))}
              <button
                type="button"
                onClick={() => setPin('')}
                className="py-3 rounded-2xl border-[1.5px] border-ink font-mono text-xs font-bold bg-coral text-ink"
              >
                CLR
              </button>
              <button
                type="button"
                onClick={() => pin.length < 6 && setPin(pin + '0')}
                className="py-3 rounded-2xl border-[1.5px] border-ink font-mono text-lg font-bold bg-alabaster text-ink"
              >
                0
              </button>
              <button
                type="button"
                onClick={() => setPin(pin.slice(0, -1))}
                className="py-3 rounded-2xl border-[1.5px] border-ink font-mono text-xs font-bold bg-butter text-ink"
              >
                DEL
              </button>
            </div>
          </EditorialBentoCard>
        ) : (
          <EditorialBentoCard
            variant={verified ? 'mint' : 'butter'}
            showArrow
            onClick={() => setVerified((v) => !v)}
          >
            <h3 className="font-display text-2xl font-bold">
              {verified ? `Authenticated via ${provider}` : `Authorize Session with ${provider}`}
            </h3>
            <p className="font-mono text-xs mt-2">
              FIDO2 hardware passkey + Homebase shift verification
            </p>
          </EditorialBentoCard>
        )}
      </div>
    </div>
  );
};

const LocationOpsDesktopView: React.FC<{ title: string; showClock?: boolean; initialIdx?: number }> = ({
  title,
  showClock = false,
  initialIdx = 0,
}) => {
  const [activeLoc, setActiveLoc] = useState(initialIdx);
  const [fohSplit, setFohSplit] = useState(72);

  return (
    <div className="grid grid-cols-12 gap-5 p-6 h-full">
      <div className="col-span-6 flex flex-col gap-3">
        <EditorialBentoCard variant="ink">
          <div className="flex items-center justify-between mb-2">
            <EditorialPillTag label="NY MULTI-UNIT" className="bg-mint text-ink" />
            <LiveStatusBadge label="5 STORES" />
          </div>
          <h2 className="font-display text-2xl font-extrabold text-alabaster">{title}</h2>
          <p className="font-mono text-xs text-butter mt-1">Active: {US_LOCATIONS[activeLoc]}</p>
        </EditorialBentoCard>
        {US_LOCATIONS.map((loc, idx) => (
          <EditorialBentoCard
            key={loc}
            variant={idx === activeLoc ? 'butter' : 'default'}
            showArrow={idx === activeLoc}
            onClick={() => setActiveLoc(idx)}
            className="py-3"
          >
            <div className="flex items-center justify-between">
              <span className="font-display font-bold text-sm">{loc}</span>
              <span className="font-mono text-xs font-bold tabular-nums">
                ${(4200 + idx * 1240).toLocaleString()}
              </span>
            </div>
          </EditorialBentoCard>
        ))}
      </div>
      <div className="col-span-6 flex flex-col gap-4">
        {showClock ? (
          <EditorialBentoCard className="flex flex-col items-center justify-center py-6">
            <p className="font-display font-bold text-sm mb-3">Operating Hours Dial (Click to Cycle)</p>
            <RadialShiftClockDial />
          </EditorialBentoCard>
        ) : (
          <EditorialBentoCard variant="sage">
            <div className="flex items-center justify-between mb-2">
              <span className="font-display font-bold">FOH / BOH Tip Pool Split</span>
              <span className="font-mono text-sm font-bold tabular-nums">
                {fohSplit}% / {100 - fohSplit}%
              </span>
            </div>
            <input
              type="range"
              min={50}
              max={90}
              value={fohSplit}
              onChange={(e) => setFohSplit(Number(e.target.value))}
              className="w-full accent-ink"
            />
          </EditorialBentoCard>
        )}
        <EditorialBentoCard>
          <p className="font-display font-bold text-sm mb-2">Active Floor Roster</p>
          <div className="space-y-2">
            {US_STAFF.slice(0, 4).map((s) => (
              <div key={s.name} className="flex items-center justify-between text-xs border-b border-ink/10 pb-1.5">
                <span className="font-bold">{s.name} ({s.role})</span>
                <span className="font-mono text-coral">{s.wage}</span>
              </div>
            ))}
          </div>
        </EditorialBentoCard>
      </div>
    </div>
  );
};

const HardwareReadinessDesktopView: React.FC<{ title: string; badge: string; score: number }> = ({
  title,
  badge,
  score,
}) => {
  const [checks, setChecks] = useState([true, true, true, false]);
  const doneCount = checks.filter(Boolean).length;
  const liveScore = Math.round((doneCount / checks.length) * score);
  const labels = [
    'Toast / Square Menu & NYC 8.875% Tax Sync',
    'Hot Line & Espresso Epson TM-T88VII Ping (4ms)',
    'Homebase Payroll & Tip Pool Compliance',
    'Offline SQLite Edge-Sync Vault Armed',
  ];

  return (
    <div className="grid grid-cols-12 gap-5 p-6 h-full">
      <div className="col-span-5 flex flex-col gap-4">
        <EditorialBentoCard variant="ink" className="flex-1 flex flex-col justify-between">
          <div className="flex items-center justify-between">
            <EditorialPillTag label={badge} className="bg-butter text-ink" />
            <LiveStatusBadge label={`${liveScore}/100`} />
          </div>
          <div className="flex items-center gap-4 my-4">
            <EditorialMascotSVG kind="deliveryRocket" size={88} />
            <div>
              <p className="font-mono text-xs text-mint">SYSTEM READINESS</p>
              <p className="font-display text-4xl font-extrabold text-alabaster tabular-nums">
                {liveScore}/100
              </p>
            </div>
          </div>
          <h2 className="font-display text-2xl font-bold text-alabaster">{title}</h2>
        </EditorialBentoCard>
      </div>
      <div className="col-span-7 flex flex-col gap-3 justify-center">
        {labels.map((lbl, idx) => (
          <EditorialBentoCard
            key={lbl}
            variant={checks[idx] ? 'mint' : 'default'}
            onClick={() =>
              setChecks((prev) => prev.map((v, i) => (i === idx ? !v : v)))
            }
          >
            <div className="flex items-center justify-between">
              <span className="font-display font-bold text-sm">{lbl}</span>
              <span className="font-mono text-xs font-bold">
                {checks[idx] ? 'VERIFIED' : 'PENDING'}
              </span>
            </div>
          </EditorialBentoCard>
        ))}
      </div>
    </div>
  );
};

const M01_TITLES: [string, string, string][] = [
  ['Editorial Splash & Entry', 'Chef Bot mascot + store mode selector', 'Splash & Concept'],
  ['High-Volume Concept Setup', 'Fast-casual & multi-station rush presets', 'Splash & Concept'],
  ['Local Spot & Bistro Preset', 'Neighborhood dining & patio floor routing', 'Splash & Concept'],
  ['Small Eatery (<20 Seats)', 'Compact counter POS & quick ticket flow', 'Splash & Concept'],
  ['Cloud Kitchen & Virtual Brands', 'Multi-brand DoorDash & UberEats consolidation', 'Splash & Concept'],
  ['Coffee Roastery & Bakery', 'Batch roast tracking & morning rush queue', 'Splash & Concept'],
  ['Food Truck Fleet & Franchise HQ', 'GPS commissary sync & multi-unit rollout', 'Splash & Concept'],
  ['Role-Based Welcome', 'GM, Sous Chef, Bartender & Expediter entry', 'Splash & Concept'],
  ['Manager SSO & Passkey', 'FIDO2 hardware passkey & Google Workspace SSO', 'Role Auth'],
  ['Multi-Store Owner SSO', 'Cross-location executive token sign-in', 'Role Auth'],
  ['Shift Lead Quick-Switch', 'Instant manager override without losing checks', 'Role Auth'],
  ['Payroll & QuickBooks Auth', 'OAuth2 bridge for US payroll & tip reporting', 'Role Auth'],
  ['6-Digit Kitchen PIN Pad', 'Tactile BOH line-cook terminal unlock', 'Role Auth'],
  ['Bar POS Fast PIN', 'High-speed bartender lock & tab handoff', 'Role Auth'],
  ['Expo & Runner PIN Gate', 'Quick pass-station bump authorization', 'Role Auth'],
  ['Biometric FaceID Clock-In', 'Anti-buddy-punching FaceID shift punch', 'Role Auth'],
  ['Shift Handoff Verification', 'Drawer cash count & blind-drop sign-off', 'Role Auth'],
  ['2FA Hardware Key Setup', 'YubiKey NFC pairing for refund overrides', 'Role Auth'],
  ['Multi-Location Switcher', 'Live NYC & Queens store performance switcher', 'Location & Rules'],
  ['Astoria Kitchen Hub', 'Astoria unit revenue & labor benchmark', 'Location & Rules'],
  ['Long Island City Node', 'LIC commissary & lunch rush switcher', 'Location & Rules'],
  ['Brooklyn Bistro Switcher', 'High-volume dinner & patio unit selector', 'Location & Rules'],
  ['Seating Capacity Wizard', 'Interactive dining, bar & patio seat counter', 'Location & Rules'],
  ['Patio & Sidewalk Zones', 'Seasonal NYC outdoor dining seat allocation', 'Location & Rules'],
  ['Operating Hours Radial Dial', '12-hour interactive shift & service clock', 'Location & Rules'],
  ['Brunch & Late-Night Windows', 'Daypart cutover & kitchen last-call dial', 'Location & Rules'],
  ['US Sales Tax & Tip Pool', 'NYC 8.875% tax & FOH/BOH tip split slider', 'Location & Rules'],
  ['QuickBooks Tax Mapping', 'Beverage vs prepared food GL tax buckets', 'Location & Rules'],
  ['Credit Card Surcharge Rules', 'US dual-pricing & cash discount compliance', 'Location & Rules'],
  ['Overtime & Break Compliance', 'NY State spread-of-hours & meal break rules', 'Location & Rules'],
  ['Staff Role Matrix', 'GM, Sous Chef, Line Cook, Bartender & Expo RBAC', 'Staff & Hardware'],
  ['Manager Void Approvals', 'Comp limits & dual-approval thresholds', 'Staff & Hardware'],
  ['Bar & Espresso Permissions', 'Tab transfer & liquor spill-log permissions', 'Staff & Hardware'],
  ['Homebase Roster Sync', 'Role-to-wage mapping for US payroll', 'Staff & Hardware'],
  ['POS Terminal Pairing', 'iPad Pro & Toast Flex LAN pairing', 'Staff & Hardware'],
  ['Printer IP Diagnostics', 'Epson TM-T88VII thermal & kitchen impact ping', 'Staff & Hardware'],
  ['Offline Edge-Sync Mode', 'Local SQLite queue & P2P mesh failover', 'Staff & Hardware'],
  ['Kitchen Station Routing', 'Grill, Fryer, Salad & Pastry ticket routing', 'Staff & Hardware'],
  ['DoorDash Tablet Bridge', 'Direct API injection into KDS', 'Staff & Hardware'],
  ['Cash Drawer & Scale Sync', 'APG USB cash drawer & deli tare scale', 'Staff & Hardware'],
  ['Caller ID & Waitlist SMS', 'Twilio SMS table-ready alerts for NY diners', 'Staff & Hardware'],
  ['Bump Bar & KDS Keymap', '10-key physical bump bar shortcut mapping', 'Staff & Hardware'],
  ['Onboarding Readiness List', 'Interactive pre-launch checklist', 'Go-Live'],
  ['Live Health Check Score', '98/100 system telemetry & latency audit', 'Go-Live'],
  ['First-Day Shift Briefing', 'AM huddle targets, 86s & VIP reservations', 'Go-Live'],
  ['Quick-Tour Interactive Overlay', 'Guided 4-step floor & AI co-pilot tour', 'Go-Live'],
  ['Astoria Opening Audit', 'Opening manager line-check & temp log', 'Go-Live'],
  ['Brooklyn Bistro Launch Gate', 'Dinner service readiness & bar par check', 'Go-Live'],
  ['Data Migration Verification', 'Historical 90-day Toast & Xero import check', 'Go-Live'],
  ['M01 Complete — Go Live', 'All 50 Onboarding & Auth checks passed', 'Go-Live'],
];

export const m01DesktopScreens: DesktopScreenSpec[] = M01_TITLES.map(([title, subtitle, category], idx) => {
  const num = idx + 1;
  const id = `m01_${String(num).padStart(2, '0')}`;

  return {
    id,
    moduleId: 'M01',
    index: num,
    title,
    subtitle,
    category,
    render: () => {
      if (num <= 8) {
        const mascots: MascotKind[] = ['chefCopilot', 'cashRegisterBot', 'chefCopilot', 'inventoryOwl', 'deliveryRocket', 'radialShiftClock', 'foodTruckVan', 'cashRegisterBot'];
        const variants: ('coral' | 'butter' | 'mint' | 'periwinkle')[] = ['butter', 'coral', 'butter', 'mint', 'periwinkle', 'butter', 'coral', 'periwinkle'];
        return (
          <ConceptDesktopView
            step={`STEP 0${num} / 08`}
            headline={title.toUpperCase()}
            mascot={mascots[idx]}
            variant={variants[idx]}
            metricLabel="THE DAILY GRIND, NY"
            metricValue={`${400 + num * 45} COVERS / DAY`}
            options={[
              { tag: '01', title: `${title} — Primary`, desc: subtitle },
              { tag: '02', title: 'Astoria Kitchen Preset', desc: '48 seats • Open kitchen + UberEats' },
              { tag: '03', title: 'Brooklyn Bistro Preset', desc: 'Full bar + patio + brunch waitlist' },
            ]}
          />
        );
      }
      if (num <= 18) {
        return <AuthPinDesktopView title={title} badge={`AUTH ${String(num).padStart(2, '0')}`} isPin={num >= 13 && num <= 15} />;
      }
      if (num <= 30) {
        return <LocationOpsDesktopView title={title} showClock={num === 25 || num === 26} initialIdx={idx % 5} />;
      }
      return <HardwareReadinessDesktopView title={title} badge={`OPS ${String(num).padStart(2, '0')}`} score={num === 50 ? 100 : 98} />;
    },
  };
});
