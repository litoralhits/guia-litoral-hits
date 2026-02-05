'use client';

import { useCallback, useEffect, useMemo, useState } from 'react';
import { createClient } from '@/lib/supabase/client';

type Props = {
  title: string;
  table: string;
  fields: string[];
};

export function EntityCrud({ title, table, fields }: Props) {
  const supabase = useMemo(() => createClient(), []);
  const [rows, setRows] = useState<Record<string, unknown>[]>([]);
  const [form, setForm] = useState<Record<string, string>>({});

  const fetchRows = useCallback(async () => {
    const { data } = await supabase.from(table).select('*').limit(30);
    setRows(data ?? []);
  }, [supabase, table]);

  useEffect(() => {
    fetchRows();
  }, [fetchRows]);

  const submit = async (e: React.FormEvent) => {
    e.preventDefault();
    await supabase.from(table).insert(form);
    setForm({});
    fetchRows();
  };

  const remove = async (id: string) => {
    await supabase.from(table).delete().eq('id', id);
    fetchRows();
  };

  return (
    <section className="section card">
      <h3>{title}</h3>
      <form className="grid" onSubmit={submit}>
        {fields.map((field) => (
          <input
            key={field}
            placeholder={field}
            value={form[field] ?? ''}
            onChange={(e) => setForm((curr) => ({ ...curr, [field]: e.target.value }))}
          />
        ))}
        <button type="submit">Salvar</button>
      </form>

      <table className="table">
        <thead>
          <tr>
            {fields.map((f) => (
              <th key={f}>{f}</th>
            ))}
            <th>Ações</th>
          </tr>
        </thead>
        <tbody>
          {rows.map((row) => (
            <tr key={String(row.id)}>
              {fields.map((f) => (
                <td key={f}>{String(row[f] ?? '-')}</td>
              ))}
              <td>
                <button type="button" onClick={() => remove(String(row.id))}>
                  Excluir
                </button>
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </section>
  );
}
