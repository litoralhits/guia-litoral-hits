'use client';

import { useCallback, useEffect, useMemo, useState } from 'react';
import { useRouter } from 'next/navigation';
import { EntityCrud } from '@/components/entity-crud';
import { TouristSpotsCrud } from '@/components/tourist-spots-crud';
import { createClient } from '@/lib/supabase/client';

type Metrics = { lojistas: number; destaques: number; cidades: number };

export default function AdminPage() {
  const router = useRouter();
  const supabase = useMemo(() => createClient(), []);
  const [metrics, setMetrics] = useState<Metrics>({ lojistas: 0, destaques: 0, cidades: 0 });

  const fetchMetrics = useCallback(async () => {
    const [lojistas, destaques, cidades] = await Promise.all([
      supabase.from('lojistas').select('id', { count: 'exact', head: true }),
      supabase.from('lojistas').select('id', { count: 'exact', head: true }).eq('destaque', true),
      supabase.from('cidades').select('id', { count: 'exact', head: true }),
    ]);

    setMetrics({
      lojistas: lojistas.count ?? 0,
      destaques: destaques.count ?? 0,
      cidades: cidades.count ?? 0,
    });
  }, [supabase]);

  useEffect(() => {
    fetchMetrics();
  }, [fetchMetrics]);

  const logout = async () => {
    await supabase.auth.signOut();
    router.replace('/login');
    router.refresh();
  };

  return (
    <main>
      <div className="header-row">
        <h1>Dashboard Admin</h1>
        <button onClick={logout}>Sair</button>
      </div>

      <div className="grid cards">
        <div className="card">
          <strong>Total de lojistas</strong>
          <p>{metrics.lojistas}</p>
        </div>
        <div className="card">
          <strong>Destaques ativos</strong>
          <p>{metrics.destaques}</p>
        </div>
        <div className="card">
          <strong>Cidades cadastradas</strong>
          <p>{metrics.cidades}</p>
        </div>
      </div>

      <EntityCrud title="Cidades" table="cidades" fields={['nome']} />
      <EntityCrud title="Categorias" table="categorias" fields={['nome']} />
      <EntityCrud
        title="Lojistas"
        table="lojistas"
        fields={[
          'nome',
          'cidade_id',
          'categoria_id',
          'plano',
          'destaque',
          'prioridade',
          'ordem_exibicao',
          'endereco',
          'horario',
          'whatsapp',
          'instagram',
          'logo_url',
        ]}
      />
      <TouristSpotsCrud />
    </main>
  );
}
