-- Allow an authenticated student to select Personal without an Academy code.
-- ORTA Academy can only be activated through activate_orta_academy(p_code).
create or replace function public.select_orta_mode(p_mode text)
returns void language plpgsql security definer set search_path = '' as $$
begin
  if p_mode <> 'personal' then raise exception 'ORTA Academy requires an activation code'; end if;
  update public.profiles set app_mode = 'personal', updated_at = now()
    where id = auth.uid() and role = 'student' and (app_mode is null or app_mode = 'personal');
  if not found then raise exception 'Student profile required'; end if;
end $$;
revoke all on function public.select_orta_mode(text) from public;
grant execute on function public.select_orta_mode(text) to authenticated;
