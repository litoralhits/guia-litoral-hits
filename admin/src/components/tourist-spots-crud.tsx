'use client';

import { useCallback, useEffect, useMemo, useState } from 'react';
import { createClient } from '@/lib/supabase/client';

type Cidade = { id: string; nome: string };

type Spot = {
  id: string;
  nome: string;
  cidade_id: string;
  descricao: string | null;
  maps_link: string | null;
  imagem_url: string | null;
  ordem_exibicao: number;
};

type SpotForm = {
  nome: string;
  cidade_id: string;
  descricao: string;
  maps_link: string;
  imagem_url: string;
  ordem_exibicao: string;
};

const initialForm: SpotForm = {
  nome: '',
  cidade_id: '',
  descricao: '',
  maps_link: '',
  imagem_url: '',
  ordem_exibicao: '0',
};

export function TouristSpotsCrud() {
  const supabase = useMemo(() => createClient(), []);
  const [cities, setCities] = useState<Cidade[]>([]);
  const [spots, setSpots] = useState<Spot[]>([]);
  const [form, setForm] = useState<SpotForm>(initialForm);
  const [editingId, setEditingId] = useState<string | null>(null);
  const [uploading, setUploading] = useState(false);
  const [message, setMessage] = useState('');

  const fetchCities = useCallback(async () => {
    const { data } = await supabase.from('cidades').select('id,nome').order('nome');
    setCities((data ?? []) as Cidade[]);
  }, [supabase]);

  const fetchSpots = useCallback(async () => {
    const { data } = await supabase
      .from('pontos_turisticos')
      .select('*')
      .order('ordem_exibicao', { ascending: true })
      .order('created_at', { ascending: false });

    setSpots((data ?? []) as Spot[]);
  }, [supabase]);

  useEffect(() => {
    fetchCities();
    fetchSpots();
  }, [fetchCities, fetchSpots]);

  const onUploadImage = async (file: File) => {
    setUploading(true);
    setMessage('');

    const filePath = `tour/${Date.now()}-${file.name.replace(/\s+/g, '-')}`;
    const { error } = await supabase.storage.from('media').upload(filePath, file, { upsert: true });

    if (error) {
      setMessage(`Erro no upload: ${error.message}`);
      setUploading(false);
      return;
    }

    const { data } = supabase.storage.from('media').getPublicUrl(filePath);
    setForm((curr) => ({ ...curr, imagem_url: data.publicUrl }));
    setMessage('Imagem enviada com sucesso.');
    setUploading(false);
  };

  const reset = () => {
    setForm(initialForm);
    setEditingId(null);
  };

  const onSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setMessage('');

    const payload = {
      nome: form.nome,
      cidade_id: form.cidade_id,
      descricao: form.descricao || null,
      maps_link: form.maps_link || null,
      imagem_url: form.imagem_url || null,
      ordem_exibicao: Number(form.ordem_exibicao || 0),
    };

    if (editingId) {
      const { error } = await supabase.from('pontos_turisticos').update(payload).eq('id', editingId);
      if (error) {
        setMessage(`Erro ao atualizar: ${error.message}`);
        return;
      }
      setMessage('Ponto turístico atualizado.');
    } else {
      const { error } = await supabase.from('pontos_turisticos').insert(payload);
      if (error) {
        setMessage(`Erro ao criar: ${error.message}`);
        return;
      }
      setMessage('Ponto turístico criado.');
    }

    reset();
    fetchSpots();
  };

  const onEdit = (spot: Spot) => {
    setEditingId(spot.id);
    setForm({
      nome: spot.nome,
      cidade_id: spot.cidade_id,
      descricao: spot.descricao ?? '',
      maps_link: spot.maps_link ?? '',
      imagem_url: spot.imagem_url ?? '',
      ordem_exibicao: String(spot.ordem_exibicao ?? 0),
    });
  };

  const onDelete = async (id: string) => {
    const { error } = await supabase.from('pontos_turisticos').delete().eq('id', id);
    if (error) {
      setMessage(`Erro ao excluir: ${error.message}`);
      return;
    }
    setMessage('Ponto turístico excluído.');
    if (editingId === id) reset();
    fetchSpots();
  };

  return (
    <section className="section card">
      <h3>Pontos Turísticos</h3>
      <form className="grid" onSubmit={onSubmit}>
        <input
          placeholder="Nome"
          value={form.nome}
          onChange={(e) => setForm((curr) => ({ ...curr, nome: e.target.value }))}
          required
        />

        <select
          value={form.cidade_id}
          onChange={(e) => setForm((curr) => ({ ...curr, cidade_id: e.target.value }))}
          required
        >
          <option value="">Selecione a cidade</option>
          {cities.map((city) => (
            <option key={city.id} value={city.id}>
              {city.nome}
            </option>
          ))}
        </select>

        <textarea
          placeholder="Descrição"
          value={form.descricao}
          onChange={(e) => setForm((curr) => ({ ...curr, descricao: e.target.value }))}
        />

        <input
          placeholder="Link do Maps"
          value={form.maps_link}
          onChange={(e) => setForm((curr) => ({ ...curr, maps_link: e.target.value }))}
        />

        <input
          type="number"
          placeholder="Ordem de exibição"
          value={form.ordem_exibicao}
          onChange={(e) => setForm((curr) => ({ ...curr, ordem_exibicao: e.target.value }))}
        />

        <input
          placeholder="URL da imagem"
          value={form.imagem_url}
          onChange={(e) => setForm((curr) => ({ ...curr, imagem_url: e.target.value }))}
        />

        <input
          type="file"
          accept="image/*"
          onChange={(e) => {
            const file = e.target.files?.[0];
            if (file) onUploadImage(file);
          }}
        />

        <button type="submit" disabled={uploading}>
          {editingId ? 'Salvar edição' : 'Criar ponto turístico'}
        </button>

        {editingId && (
          <button type="button" onClick={reset}>
            Cancelar edição
          </button>
        )}
      </form>

      {message && <p>{message}</p>}

      <table className="table">
        <thead>
          <tr>
            <th>Nome</th>
            <th>Cidade</th>
            <th>Ordem</th>
            <th>Imagem</th>
            <th>Ações</th>
          </tr>
        </thead>
        <tbody>
          {spots.map((spot) => {
            const cityName = cities.find((city) => city.id === spot.cidade_id)?.nome ?? spot.cidade_id;
            return (
              <tr key={spot.id}>
                <td>{spot.nome}</td>
                <td>{cityName}</td>
                <td>{spot.ordem_exibicao}</td>
                <td>
                  {spot.imagem_url ? (
                    <a href={spot.imagem_url} target="_blank" rel="noreferrer">
                      Ver imagem
                    </a>
                  ) : (
                    '-'
                  )}
                </td>
                <td>
                  <div className="actions-inline">
                    <button type="button" onClick={() => onEdit(spot)}>
                      Editar
                    </button>
                    <button type="button" onClick={() => onDelete(spot.id)}>
                      Excluir
                    </button>
                  </div>
                </td>
              </tr>
            );
          })}
        </tbody>
      </table>
    </section>
  );
}
