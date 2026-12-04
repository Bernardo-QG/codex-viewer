-- =========================================================
-- Migración: regresa la escritura con la llave publicable (anon)
-- Fecha: 2026-12-03
--
-- Revierte 2026-11-24_quita_escritura_anon.sql. El panel todavía no tiene
-- login y con esa migración dejó de poder guardar ("new row violates
-- row-level security policy").
--
-- TEMPORAL: la llave publicable está en el JS del sitio, así que cualquiera
-- puede modificar o borrar el contenido. Quitar al agregar login al panel.
-- Ver docs/adr/0007-seguridad-con-llave-publicable-y-rls.md
--
-- Es idempotente: se puede ejecutar más de una vez.
-- =========================================================

BEGIN;

DROP POLICY IF EXISTS "documents_escritura_autenticados" ON documents;
DROP POLICY IF EXISTS "documents_escritura_temporal" ON documents;
CREATE POLICY "documents_escritura_temporal" ON documents
    FOR ALL TO anon, authenticated
    USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "categories_escritura_autenticados" ON categories;
DROP POLICY IF EXISTS "categories_escritura_temporal" ON categories;
CREATE POLICY "categories_escritura_temporal" ON categories
    FOR ALL TO anon, authenticated
    USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "tags_escritura_autenticados" ON tags;
DROP POLICY IF EXISTS "tags_escritura_temporal" ON tags;
CREATE POLICY "tags_escritura_temporal" ON tags
    FOR ALL TO anon, authenticated
    USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "document_tags_escritura_autenticados" ON document_tags;
DROP POLICY IF EXISTS "document_tags_escritura_temporal" ON document_tags;
CREATE POLICY "document_tags_escritura_temporal" ON document_tags
    FOR ALL TO anon, authenticated
    USING (true) WITH CHECK (true);

COMMIT;
