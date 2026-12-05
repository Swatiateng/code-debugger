# Supabase project directory

This is the repository's Supabase CLI working directory. In the CLI's
directory prompt, enter `supabase` from the repository root.

The Spring Boot service currently owns database migrations through Flyway in
`system/src/main/resources/db/migration/postgresql`. Do not apply a second,
separate set of schema migrations from this directory unless migration
ownership is intentionally moved from Flyway to the Supabase CLI.
