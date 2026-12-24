-- Seed Data Contoh: 10 Data Kos di Bali (Singaraja, Buleleng, Denpasar, Badung, Ubud)
-- Catatan: Data berikut adalah data contoh (dummy) untuk pengujian, bukan kos sungguhan.
-- Kolom mengikuti skema supabase/migrations/001_init.sql (tanpa kolom foto).

DO $$
DECLARE
    v_owner_id UUID;
BEGIN
    -- 1. Ambil ID pemilik yang sudah terdaftar di Supabase Auth
    SELECT id INTO v_owner_id
    FROM auth.users
    ORDER BY created_at ASC
    LIMIT 1;

    IF v_owner_id IS NULL THEN
        RAISE EXCEPTION 'Belum ada pengguna di auth.users. Silakan buat akun pemilik melalui Supabase Auth (Authentication > Users) terlebih dahulu.';
    END IF;

    -- 2. Pastikan profil pemilik tersedia di public.profiles (sesuai relasi FK owner_id)
    INSERT INTO public.profiles (id, full_name, phone)
    VALUES (v_owner_id, 'Pemilik Kos Contoh', '081234567890')
    ON CONFLICT (id) DO NOTHING;

    -- 3. Masukkan 10 data kos contoh secara aman (tidak menggandakan jika dijalankan ulang)
    INSERT INTO public.kos (owner_id, name, area, address, price, facilities, available_rooms, description, contact_phone)
    SELECT v_owner_id, v.name, v.area, v.address, v.price, v.facilities, v.available_rooms, v.description, v.contact_phone
    FROM (
        VALUES
            ('Kos Harmoni Singaraja', 'Singaraja', 'Jl. Ahmad Yani No. 12, Singaraja', 750000, ARRAY['WiFi', 'Kamar Mandi Dalam', 'Parkir Motor'], 4, 'Kos contoh dekat kampus di pusat kota Singaraja.', '081234567801'),
            ('Kos Melati Banyuasri', 'Singaraja', 'Jl. Dewi Sartika No. 8, Singaraja', 900000, ARRAY['WiFi', 'AC', 'Kasur', 'Lemari'], 2, 'Kos contoh nyaman dan tenang di area Banyuasri, Singaraja.', '081234567802'),
            ('Kos Lestari Buleleng', 'Buleleng', 'Jl. Raya Lovina KM 4, Buleleng', 650000, ARRAY['WiFi', 'Parkir Motor', 'Dapur Bersama'], 5, 'Kos contoh terjangkau dengan akses mudah di wilayah Buleleng.', '081234567803'),
            ('Kos Surya Seririt', 'Buleleng', 'Jl. Diponegoro No. 21, Buleleng', 700000, ARRAY['Kamar Mandi Dalam', 'Parkir Motor'], 3, 'Kos contoh strategis di jalur utama Buleleng.', '081234567804'),
            ('Kos Cempaka Denpasar', 'Denpasar', 'Jl. PB Sudirman No. 45, Denpasar', 1350000, ARRAY['WiFi', 'AC', 'Kamar Mandi Dalam', 'Parkir Motor'], 2, 'Kos contoh dekat area perkantoran dan kampus di Denpasar.', '081234567805'),
            ('Kos Anggrek Renon', 'Denpasar', 'Jl. Tukad Yeh Aya No. 19, Denpasar', 1500000, ARRAY['WiFi', 'AC', 'Kamar Mandi Dalam', 'Meja Belajar'], 1, 'Kos contoh bersih dan aman di kawasan Renon, Denpasar.', '081234567806'),
            ('Kos Jimbaran Asri', 'Badung', 'Jl. Uluwatu No. 30, Badung', 1400000, ARRAY['WiFi', 'AC', 'Kamar Mandi Dalam', 'Parkir Motor'], 3, 'Kos contoh dekat kawasan kampus Jimbaran, Badung.', '081234567807'),
            ('Kos Kuta Residence Contoh', 'Badung', 'Jl. Raya Kerobokan No. 14, Badung', 1650000, ARRAY['WiFi', 'AC', 'Kamar Mandi Dalam', 'Dapur Bersama'], 0, 'Kos contoh di area Badung dengan fasilitas lengkap.', '081234567808'),
            ('Kos Damai Ubud', 'Ubud', 'Jl. Raya Andong No. 7, Ubud', 1200000, ARRAY['WiFi', 'Kamar Mandi Dalam', 'Teras'], 2, 'Kos contoh bernuansa tenang di kawasan Ubud.', '081234567809'),
            ('Kos Taman Ubud', 'Ubud', 'Jl. Hanoman No. 25, Ubud', 1300000, ARRAY['WiFi', 'AC', 'Parkir Motor'], 4, 'Kos contoh dengan akses mudah ke pusat Ubud.', '081234567810')
    ) AS v(name, area, address, price, facilities, available_rooms, description, contact_phone)
    WHERE NOT EXISTS (
        SELECT 1
        FROM public.kos k
        WHERE k.owner_id = v_owner_id
          AND k.name = v.name
    );
END $$;
