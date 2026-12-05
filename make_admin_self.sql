-- ============ تبديل حساب المدير من داخل التطبيق ============
-- شغّل هذا الكود مرة واحدة في SQL Editor (لا يحتاج أي كود آخر)

create or replace function public.make_admin_self(p_new_id uuid, p_name text, p_username text)
returns void language plpgsql security definer set search_path = public, auth as $$
begin
  if not is_admin() then raise exception 'forbidden'; end if;
  if p_new_id = auth.uid() then raise exception 'هذا هو الحساب نفسه'; end if;
  if not exists (select 1 from auth.users where id = p_new_id) then
    raise exception 'الحساب الجديد غير موجود';
  end if;
  -- حذف المدير الحالي نهائياً من قاعدة الدخول (يُحذف ملفه تلقائياً)
  delete from auth.users where id in (select id from profiles where role = 'admin' and id <> p_new_id);
  insert into profiles (id, name, username, role)
  values (p_new_id, p_name, p_username, 'admin')
  on conflict (id) do update set role = 'admin', name = excluded.name, username = excluded.username;
end $$;

revoke all on function public.make_admin_self(uuid, text, text) from public, anon;
grant execute on function public.make_admin_self(uuid, text, text) to authenticated;
