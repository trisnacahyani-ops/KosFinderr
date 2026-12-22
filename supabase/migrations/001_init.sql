-- Migration: 001_init.sql
-- Deskripsi: Skema awal database KosFinder (profiles dan kos) beserta Row Level Security (RLS)

-- 1. Tabel profiles
CREATE TABLE IF NOT EXISTS public.profiles (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    full_name TEXT NOT NULL,
    phone TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- 2. Tabel kos
CREATE TABLE IF NOT EXISTS public.kos (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    owner_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
    name TEXT NOT NULL,
    area TEXT NOT NULL,
    address TEXT NOT NULL,
    price INTEGER NOT NULL CHECK (price >= 0),
    facilities TEXT[] NOT NULL DEFAULT '{}',
    available_rooms INTEGER NOT NULL DEFAULT 0 CHECK (available_rooms >= 0),
    description TEXT,
    contact_phone TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- 3. Index untuk performa pencarian & filter
CREATE INDEX IF NOT EXISTS idx_kos_owner_id ON public.kos(owner_id);
CREATE INDEX IF NOT EXISTS idx_kos_area ON public.kos(area);
CREATE INDEX IF NOT EXISTS idx_kos_price ON public.kos(price);

-- 4. Aktifkan Row Level Security (RLS)
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.kos ENABLE ROW LEVEL SECURITY;

-- 5. Policies untuk tabel profiles
-- Pemilik hanya dapat melihat profil miliknya sendiri
CREATE POLICY "profiles_select_own"
    ON public.profiles
    FOR SELECT
    USING (auth.uid() = id);

-- Pemilik hanya dapat membuat profil untuk dirinya sendiri
CREATE POLICY "profiles_insert_own"
    ON public.profiles
    FOR INSERT
    WITH CHECK (auth.uid() = id);

-- Pemilik hanya dapat mengubah profil miliknya sendiri
CREATE POLICY "profiles_update_own"
    ON public.profiles
    FOR UPDATE
    USING (auth.uid() = id)
    WITH CHECK (auth.uid() = id);

-- 6. Policies untuk tabel kos
-- Semua pengguna (termasuk pencari kos tanpa login) dapat membaca daftar kos
CREATE POLICY "kos_select_public"
    ON public.kos
    FOR SELECT
    USING (true);

-- Hanya pemilik kos yang login yang dapat menambahkan kos dengan owner_id miliknya
CREATE POLICY "kos_insert_own"
    ON public.kos
    FOR INSERT
    WITH CHECK (auth.uid() = owner_id);

-- Hanya pemilik kos yang bersangkutan yang dapat mengubah kos miliknya
CREATE POLICY "kos_update_own"
    ON public.kos
    FOR UPDATE
    USING (auth.uid() = owner_id)
    WITH CHECK (auth.uid() = owner_id);

-- Hanya pemilik kos yang bersangkutan yang dapat menghapus kos miliknya
CREATE POLICY "kos_delete_own"
    ON public.kos
    FOR DELETE
    USING (auth.uid() = owner_id);
