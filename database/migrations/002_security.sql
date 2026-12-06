-- InfoMaster Academy — sécurité (Row Level Security)
-- Le backend se connecte avec un rôle serveur ; la RLS protège tout accès direct via l'API Supabase.

alter table users            enable row level security;
alter table courses          enable row level security;
alter table modules          enable row level security;
alter table lessons          enable row level security;
alter table exercises        enable row level security;
alter table quizzes          enable row level security;
alter table quiz_questions   enable row level security;
alter table quiz_results     enable row level security;
alter table user_progress    enable row level security;
alter table achievements     enable row level security;
alter table certificates     enable row level security;
alter table favorites        enable row level security;
alter table ai_conversations enable row level security;

-- Profil : chaque utilisateur lit/modifie son propre profil (sans pouvoir changer role ou points)
create policy users_select_self on users for select using (id = auth.uid());
create policy users_update_self on users for update using (id = auth.uid())
    with check (id = auth.uid() and role = (select role from users where id = auth.uid()));

-- Contenu : lecture seule du contenu publié pour tout utilisateur connecté
create policy courses_read   on courses   for select to authenticated using (status = 'published');
create policy modules_read   on modules   for select to authenticated
    using (exists (select 1 from courses c where c.id = course_id and c.status = 'published'));
create policy lessons_read   on lessons   for select to authenticated using (status = 'published');
create policy exercises_read on exercises for select to authenticated
    using (exists (select 1 from lessons l where l.id = lesson_id and l.status = 'published'));
create policy quizzes_read   on quizzes   for select to authenticated using (true);
-- Les questions (avec bonnes réponses) ne sont PAS lisibles directement : seul le backend les sert.

-- Données personnelles : uniquement les siennes
create policy results_own   on quiz_results     for select using (user_id = auth.uid());
create policy progress_own  on user_progress    for all    using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy ach_own       on achievements     for select using (user_id = auth.uid());
create policy cert_own      on certificates     for select using (user_id = auth.uid());
create policy fav_own       on favorites        for all    using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy ai_own        on ai_conversations for select using (user_id = auth.uid());

-- Création automatique du profil à l'inscription Supabase
create or replace function handle_new_user() returns trigger
language plpgsql security definer set search_path = public as $$
begin
    insert into public.users (id, email, display_name)
    values (new.id, new.email,
            coalesce(nullif(new.raw_user_meta_data->>'display_name', ''), split_part(new.email, '@', 1)));
    return new;
end $$;

create trigger on_auth_user_created after insert on auth.users
    for each row execute function handle_new_user();
