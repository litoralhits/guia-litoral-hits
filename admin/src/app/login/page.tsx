import { LoginCard } from '@/components/login-card';

export default function LoginPage() {
  return (
    <main>
      <h1>Guia Litoral Hits - Login</h1>
      <p className="info">Acesso permitido apenas para usuários com role admin.</p>
      <LoginCard />
    </main>
  );
}
