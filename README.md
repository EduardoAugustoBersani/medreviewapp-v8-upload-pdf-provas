# MedReview V4 - Gemini corrigido

Versão completa corrigida para usar Gemini sem SDK externo.

## Variáveis obrigatórias na Vercel

```env
NEXT_PUBLIC_SUPABASE_URL=sua_url_supabase
NEXT_PUBLIC_SUPABASE_ANON_KEY=sua_chave_publica_supabase
GEMINI_API_KEY=sua_chave_do_google_ai_studio
```

## Deploy

```bash
npm install
npm run build
git add .
git commit -m "MedReview V4 corrigido"
git push
```

Na Vercel, faça deploy normalmente.

## Importante

Esta versão não usa `@google/generative-ai`.
A rota `app/api/ia/route.ts` chama a API Gemini por `fetch`, evitando o erro:

`Cannot read properties of undefined (reading 'contents')`


## V5 - Revisão inteligente

Novidades:
- Botão para apagar provas.
- Cadastro de questão/erro por força da memória.
- Calendário automático conforme:
  - Nível 0: 1, 3, 7, 15 e 30 dias
  - Nível 1: 3, 7 e 21 dias
  - Nível 2: 7, 21 e 60 dias
  - Nível 3: 21 e 60 dias
- Revisões de questões aparecem no calendário.
- Lista de revisões de questões pendentes.

Execute no Supabase:

```text
supabase/schema_v5_revisao_inteligente.sql
```


## V6 - Calendário automático por áreas e subáreas com mais erro

Novidades:
- Campo de subárea/tema no cadastro de provas.
- Análise de desempenho por subárea.
- Botão para gerar calendário automaticamente pelas áreas/subáreas com mais erros.
- O calendário prioriza subáreas preenchidas. Se não houver subárea, usa a área geral.

Execute no Supabase:

```text
supabase/schema_v6_subareas.sql
```


## V7 - Editar e apagar revisões agendadas

Novidades:
- Substituir uma revisão de questão já agendada.
- Alterar data, nível e status da revisão.
- Apagar revisão individual.
- Manter botão de concluir revisão.
- As revisões automáticas continuam aparecendo no calendário.


## V8 - Upload de PDF de provas

Novidades:
- Upload de provas em PDF.
- PDFs salvos no Supabase Storage.
- Registro dos PDFs no banco.
- Lista de PDFs enviados.
- Botão para apagar PDF enviado.

Execute no Supabase:

```text
supabase/schema_v8_upload_pdf.sql
```

Depois crie no Supabase Storage um bucket chamado:

```text
provas-pdf
```

Recomendado: bucket privado.

Próxima etapa:
- extrair texto do PDF
- IA identificar questões, gabarito, áreas e subáreas
- gerar estatísticas, revisões e flashcards automaticamente.
