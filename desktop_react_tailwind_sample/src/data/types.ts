import React from 'react';

export interface DesktopScreenSpec {
  id: string;
  moduleId: 'M01' | 'M02' | 'M03' | 'M04' | 'M05' | 'M06' | 'M07' | 'M08' | 'M09' | 'M10';
  index: number;
  title: string;
  subtitle: string;
  category: string;
  render: () => React.ReactNode;
}

export const US_LOCATIONS = [
  'The Daily Grind, NY',
  'Astoria Kitchen',
  'Long Island City',
  'Brooklyn Bistro',
  'Rego Park Roastery',
] as const;

export const US_STAFF = [
  { name: 'Hanna Vance', role: 'General Manager', wage: '$34/hr', station: 'Floor Lead' },
  { name: 'Marcus Cole', role: 'Sous Chef', wage: '$29/hr', station: 'Hot Line' },
  { name: 'Elena Brooks', role: 'Lead Bartender', wage: '$24/hr + Tips', station: 'Bar & Espresso' },
  { name: 'Devon Reed', role: 'Line Cook', wage: '$22/hr', station: 'Grill & Fryer' },
  { name: 'Chloe Park', role: 'Expediter', wage: '$21/hr', station: 'Expo & Pass' },
] as const;

export const US_INTEGRATIONS = [
  'Toast POS',
  'Square',
  'QuickBooks',
  'Xero',
  'Homebase',
  'DoorDash',
  'UberEats',
] as const;
