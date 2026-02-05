export type Plano = 'basico' | 'destaque' | 'premium';

export type Cidade = { id: string; nome: string };
export type Categoria = { id: string; nome: string };
export type Lojista = {
  id: string;
  nome: string;
  cidade_id: string;
  categoria_id: string;
  plano: Plano;
  destaque: boolean;
  endereco?: string;
  horario?: string;
  whatsapp?: string;
  instagram?: string;
  logo_url?: string;
  prioridade?: number;
};

export type PontoTuristico = {
  id: string;
  nome: string;
  cidade_id: string;
  descricao?: string;
  imagem_url?: string;
  maps_link?: string;
};
