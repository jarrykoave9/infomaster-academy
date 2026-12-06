-- InfoMaster Academy — schéma initial (PostgreSQL / Supabase)
-- Exécuter dans l'ordre : 001 → 002 → 003

create extension if not exists "pgcrypto";

create type user_role    as enum ('learner', 'instructor', 'admin');
create type course_level as enum ('beginner', 'intermediate', 'advanced');
create type content_status as enum ('draft', 'published');
create type progress_status as enum ('in_progress', 'completed');

-- Profil applicatif ; l'identité (email, mot de passe) vit dans auth.users (Supabase Auth)
create table users (
    id           uuid primary key references auth.users(id) on delete cascade,
    email        text not null unique,
    display_name text not null check (char_length(display_name) between 2 and 60),
    role         user_role not null default 'learner',
    level        course_level not null default 'beginner',
    points       integer not null default 0 check (points >= 0),
    created_at   timestamptz not null default now()
);

create table courses (
    id          uuid primary key default gen_random_uuid(),
    slug        text not null unique,
    title       text not null,
    description text not null default '',
    level       course_level not null default 'beginner',
    position    integer not null,
    status      content_status not null default 'draft',
    created_at  timestamptz not null default now()
);

create table modules (
    id        uuid primary key default gen_random_uuid(),
    course_id uuid not null references courses(id) on delete cascade,
    title     text not null,
    position  integer not null,
    unique (course_id, position)
);
create index idx_modules_course on modules(course_id);

create table lessons (
    id                uuid primary key default gen_random_uuid(),
    module_id         uuid not null references modules(id) on delete cascade,
    title             text not null,
    content_md        text not null default '',
    diagram_mermaid   text,
    estimated_minutes integer not null default 15 check (estimated_minutes > 0),
    position          integer not null,
    status            content_status not null default 'draft',
    unique (module_id, position)
);
create index idx_lessons_module on lessons(module_id);

create table exercises (
    id           uuid primary key default gen_random_uuid(),
    lesson_id    uuid not null references lessons(id) on delete cascade,
    title        text not null,
    statement_md text not null,
    solution_md  text not null,
    position     integer not null,
    unique (lesson_id, position)
);
create index idx_exercises_lesson on exercises(lesson_id);

create table quizzes (
    id            uuid primary key default gen_random_uuid(),
    lesson_id     uuid references lessons(id) on delete cascade,
    course_id     uuid references courses(id) on delete cascade,
    title         text not null,
    is_final_exam boolean not null default false,
    pass_percent  integer not null default 60 check (pass_percent between 1 and 100),
    check (lesson_id is not null or course_id is not null)
);
create index idx_quizzes_lesson on quizzes(lesson_id);
create index idx_quizzes_course on quizzes(course_id);

create table quiz_questions (
    id            uuid primary key default gen_random_uuid(),
    quiz_id       uuid not null references quizzes(id) on delete cascade,
    prompt        text not null,
    options       jsonb not null check (jsonb_typeof(options) = 'array' and jsonb_array_length(options) between 2 and 6),
    correct_index integer not null check (correct_index >= 0),
    explanation   text not null,
    position      integer not null,
    unique (quiz_id, position)
);
create index idx_questions_quiz on quiz_questions(quiz_id);

create table quiz_results (
    id         uuid primary key default gen_random_uuid(),
    user_id    uuid not null references users(id) on delete cascade,
    quiz_id    uuid not null references quizzes(id) on delete cascade,
    score      integer not null check (score >= 0),
    total      integer not null check (total > 0),
    passed     boolean not null,
    answers    jsonb not null,
    created_at timestamptz not null default now(),
    check (score <= total)
);
create index idx_results_user on quiz_results(user_id, created_at);

create table user_progress (
    user_id       uuid not null references users(id) on delete cascade,
    lesson_id     uuid not null references lessons(id) on delete cascade,
    status        progress_status not null default 'in_progress',
    scroll_offset integer not null default 0 check (scroll_offset >= 0), -- reprise exacte de la lecture
    completed_at  timestamptz,
    updated_at    timestamptz not null default now(),
    primary key (user_id, lesson_id)
);
create index idx_progress_user on user_progress(user_id, updated_at desc);

create table achievements (
    id         uuid primary key default gen_random_uuid(),
    user_id    uuid not null references users(id) on delete cascade,
    code       text not null,
    title      text not null,
    awarded_at timestamptz not null default now(),
    unique (user_id, code)
);

create table certificates (
    id        uuid primary key default gen_random_uuid(),
    user_id   uuid not null references users(id) on delete cascade,
    course_id uuid not null references courses(id) on delete cascade,
    code      text not null unique default encode(gen_random_bytes(8), 'hex'),
    issued_at timestamptz not null default now(),
    unique (user_id, course_id)
);

create table favorites (
    user_id    uuid not null references users(id) on delete cascade,
    course_id  uuid not null references courses(id) on delete cascade,
    created_at timestamptz not null default now(),
    primary key (user_id, course_id)
);

create table ai_conversations (
    id         uuid primary key default gen_random_uuid(),
    user_id    uuid not null references users(id) on delete cascade,
    lesson_id  uuid references lessons(id) on delete set null,
    role       text not null check (role in ('user', 'assistant')),
    content    text not null check (char_length(content) <= 8000),
    created_at timestamptz not null default now()
);
create index idx_ai_user on ai_conversations(user_id, created_at desc);
