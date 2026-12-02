-- Add migration script here
CREATE TABLE users (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email           TEXT NOT NULL UNIQUE,
    username        TEXT NOT NULL UNIQUE,
    password_hash   TEXT NOT NULL,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE user_settings (
    user_id         UUID PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
    library_mode    TEXT NOT NULL DEFAULT 'nonlinear'
                    CHECK (library_mode IN ('linear', 'nonlinear')),
    theme           TEXT NOT NULL DEFAULT 'system'
);