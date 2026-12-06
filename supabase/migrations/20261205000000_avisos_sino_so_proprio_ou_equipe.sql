-- Avisos do sino (public.notificacoes): o usuario logado cria aviso so para si;
-- a equipe (admin, vendedor, cadastro) cria para qualquer usuario.
-- Edge Functions, gatilhos e funcoes SECURITY DEFINER nao passam por esta regra.
-- O portal hoje so le e marca como lido os proprios avisos; nao cria aviso pelo navegador.
--
-- Rollback:
--   alter policy "Service can insert notifications" on public.notificacoes
--     with check (true);

alter policy "Service can insert notifications" on public.notificacoes
  with check (
    usuario_id = (select auth.uid())
    or (select public.is_staff())
  );
