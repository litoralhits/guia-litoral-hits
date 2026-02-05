import './globals.css';
import type { Metadata } from 'next';

export const metadata: Metadata = {
  title: 'Guia Litoral Hits - Admin',
  description: 'Painel administrativo regional',
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="pt-BR">
      <body>{children}</body>
    </html>
  );
}
