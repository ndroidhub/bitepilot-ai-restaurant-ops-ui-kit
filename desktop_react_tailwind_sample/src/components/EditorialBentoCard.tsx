import React from 'react';
import { ArrowUpRight } from 'lucide-react';

interface EditorialBentoCardProps {
  children: React.ReactNode;
  className?: string;
  showArrow?: boolean;
  onClick?: () => void;
  variant?: 'default' | 'ink' | 'coral' | 'periwinkle' | 'butter' | 'mint' | 'sage';
}

const variantClasses: Record<NonNullable<EditorialBentoCardProps['variant']>, string> = {
  default: 'bg-white dark:bg-carbonCard text-ink dark:text-alabaster border-ink dark:border-[#2E3346]',
  ink: 'bg-ink text-alabaster border-ink dark:border-[#2E3346]',
  coral: 'bg-coral text-ink border-ink',
  periwinkle: 'bg-periwinkle text-white border-ink',
  butter: 'bg-butter text-ink border-ink',
  mint: 'bg-mint text-ink border-ink',
  sage: 'bg-sage text-ink border-ink',
};

export const EditorialBentoCard: React.FC<EditorialBentoCardProps> = ({
  children,
  className = '',
  showArrow = false,
  onClick,
  variant = 'default',
}) => {
  return (
    <div
      onClick={onClick}
      className={`relative rounded-bento border-[1.5px] p-5 transition-transform ${
        onClick ? 'cursor-pointer hover:-translate-y-0.5' : ''
      } ${variantClasses[variant]} ${className}`}
    >
      {showArrow && (
        <span
          className={`absolute top-3.5 right-3.5 w-8 h-8 rounded-full border-[1.5px] border-ink flex items-center justify-center ${
            variant === 'ink' ? 'bg-alabaster text-ink' : 'bg-ink text-alabaster'
          }`}
        >
          <ArrowUpRight className="w-4 h-4" />
        </span>
      )}
      {children}
    </div>
  );
};

export const EditorialPillTag: React.FC<{
  label: string;
  className?: string;
  onClick?: () => void;
}> = ({ label, className = '', onClick }) => (
  <button
    type="button"
    onClick={onClick}
    className={`inline-flex items-center px-2.5 py-1 rounded-full border-[1.2px] border-ink dark:border-[#2E3346] text-[11px] font-bold tracking-tight ${className}`}
  >
    {label}
  </button>
);

export const LiveStatusBadge: React.FC<{ label?: string; color?: string }> = ({
  label = 'LIVE',
  color = 'bg-mint',
}) => (
  <span
    className={`inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full border-[1.2px] border-ink text-[10px] font-mono font-bold text-ink ${color}`}
  >
    <span className="w-1.5 h-1.5 rounded-full bg-ink animate-pulse" />
    {label}
  </span>
);
