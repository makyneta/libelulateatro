DROP POLICY IF EXISTS "public read site identity" ON public.site_settings;
CREATE POLICY "public read site identity" ON public.site_settings FOR SELECT TO anon, authenticated USING (id = 1);
REVOKE SELECT ON public.site_settings FROM anon, authenticated;
GRANT SELECT (id, logo_url, logo_dark_url, hero_title, hero_subtitle, sobre_titulo, sobre_texto, hero_images, diretores, updated_at) ON public.site_settings TO anon, authenticated;