import React from 'react';

export type MascotKind =
  | 'cashRegisterBot'
  | 'chefCopilot'
  | 'foodTruckVan'
  | 'radialShiftClock'
  | 'inventoryOwl'
  | 'deliveryRocket';

interface EditorialMascotSVGProps {
  kind: MascotKind;
  size?: number;
  accentColor?: string;
  className?: string;
}

export const EditorialMascotSVG: React.FC<EditorialMascotSVGProps> = ({
  kind,
  size = 88,
  accentColor,
  className = '',
}) => {
  const stroke = '#141519';

  return (
    <svg
      width={size}
      height={size}
      viewBox="0 0 100 100"
      fill="none"
      className={className}
      aria-label={kind}
    >
      {kind === 'cashRegisterBot' && (
        <g stroke={stroke} strokeWidth="3.2" strokeLinecap="round" strokeLinejoin="round">
          <path d="M20 62 Q6 52 12 38" />
          <path d="M80 62 Q94 50 88 36" />
          <circle cx="12" cy="36" r="5.5" fill="#F4F5F0" />
          <circle cx="88" cy="34" r="5.5" fill="#F4F5F0" />
          <rect x="20" y="34" width="60" height="48" rx="12" fill={accentColor ?? '#F7D154'} />
          <rect x="28" y="16" width="44" height="22" rx="8" fill="#9BE15D" />
          <circle cx="41" cy="27" r="4.5" fill="#F4F5F0" />
          <circle cx="59" cy="27" r="4.5" fill="#F4F5F0" />
          <circle cx="42" cy="27" r="2.2" fill={stroke} stroke="none" />
          <circle cx="60" cy="27" r="2.2" fill={stroke} stroke="none" />
          <rect x="27" y="64" width="46" height="12" rx="4" fill="#F26444" />
          <circle cx="50" cy="70" r="2.5" fill={stroke} stroke="none" />
          <path d="M38 48 Q50 58 62 48" />
        </g>
      )}

      {kind === 'chefCopilot' && (
        <g stroke={stroke} strokeWidth="3.2" strokeLinecap="round" strokeLinejoin="round">
          <line x1="50" y1="12" x2="50" y2="5" />
          <circle cx="50" cy="5" r="3" fill="#F26444" />
          <path d="M30 34 C22 18 38 8 50 14 C62 8 78 18 70 34 Z" fill="#F4F5F0" />
          <rect x="28" y="32" width="44" height="34" rx="14" fill="#F7D154" />
          <circle cx="41" cy="47" r="4.5" fill="#F4F5F0" />
          <circle cx="59" cy="47" r="4.5" fill="#F4F5F0" />
          <circle cx="42" cy="47" r="2.2" fill={stroke} stroke="none" />
          <circle cx="60" cy="47" r="2.2" fill={stroke} stroke="none" />
          <path d="M40 55 Q50 62 60 55" />
          <rect x="24" y="66" width="52" height="24" rx="12" fill={accentColor ?? '#6D74F2'} />
        </g>
      )}

      {kind === 'foodTruckVan' && (
        <g stroke={stroke} strokeWidth="3.2" strokeLinecap="round" strokeLinejoin="round">
          <path d="M12 68 L12 34 Q12 24 22 24 L64 24 L82 42 L88 46 L88 68 Z" fill={accentColor ?? '#F26444'} />
          <rect x="20" y="32" width="34" height="20" rx="5" fill="#F7D154" />
          <path d="M62 29 L76 42 L62 42 Z" fill="#F4F5F0" />
          <circle cx="28" cy="72" r="9" fill="#F4F5F0" />
          <circle cx="28" cy="72" r="3.5" fill={stroke} stroke="none" />
          <circle cx="70" cy="72" r="9" fill="#F4F5F0" />
          <circle cx="70" cy="72" r="3.5" fill={stroke} stroke="none" />
        </g>
      )}

      {kind === 'radialShiftClock' && (
        <g stroke={stroke} strokeWidth="3.2" strokeLinecap="round" strokeLinejoin="round">
          <circle cx="24" cy="22" r="9" fill="#F26444" />
          <circle cx="76" cy="22" r="9" fill="#F26444" />
          <circle cx="50" cy="52" r="34" fill={accentColor ?? '#9BE15D'} />
          <circle cx="50" cy="52" r="25" fill="#F4F5F0" />
          <line x1="50" y1="52" x2="50" y2="34" />
          <line x1="50" y1="52" x2="64" y2="58" />
          <circle cx="50" cy="52" r="3.5" fill={stroke} stroke="none" />
          <line x1="34" y1="83" x2="28" y2="92" />
          <line x1="66" y1="83" x2="72" y2="92" />
        </g>
      )}

      {kind === 'inventoryOwl' && (
        <g stroke={stroke} strokeWidth="3.2" strokeLinecap="round" strokeLinejoin="round">
          <rect x="24" y="22" width="52" height="62" rx="24" fill={accentColor ?? '#6D74F2'} />
          <rect x="34" y="52" width="32" height="28" rx="14" fill="#F4F5F0" />
          <circle cx="38" cy="40" r="11" fill="#F7D154" />
          <circle cx="38" cy="40" r="4" fill={stroke} stroke="none" />
          <circle cx="62" cy="40" r="11" fill="#F7D154" />
          <circle cx="62" cy="40" r="4" fill={stroke} stroke="none" />
          <path d="M46 46 L54 46 L50 54 Z" fill="#F26444" />
        </g>
      )}

      {kind === 'deliveryRocket' && (
        <g stroke={stroke} strokeWidth="3.2" strokeLinecap="round" strokeLinejoin="round">
          <path d="M42 74 L50 92 L58 74 Z" fill="#F7D154" />
          <path d="M32 56 L18 74 L34 70 Z" fill="#6D74F2" />
          <path d="M68 56 L82 74 L66 70 Z" fill="#6D74F2" />
          <path d="M50 12 Q72 34 66 74 L34 74 Q28 34 50 12 Z" fill={accentColor ?? '#F26444'} />
          <circle cx="50" cy="44" r="10" fill="#9BE15D" />
          <circle cx="50" cy="44" r="4" fill={stroke} stroke="none" />
        </g>
      )}
    </svg>
  );
};
