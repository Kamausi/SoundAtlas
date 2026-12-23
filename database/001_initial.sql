CREATE EXTENSION IF NOT EXISTS postgis;
CREATE TABLE artists (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    name text NOT NULL,
    independent_status text NOT NULL DEFAULT 'unknown'
);
CREATE TABLE provider_profiles (
    artist_id uuid NOT NULL REFERENCES artists(id),
    provider text NOT NULL,
    external_id text NOT NULL,
    source_url text,
    PRIMARY KEY (provider, external_id)
);
CREATE TABLE location_claims (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    artist_id uuid NOT NULL REFERENCES artists(id),
    city text,
    region text,
    country_code char(2),
    location_type text NOT NULL,
    status text NOT NULL DEFAULT 'unknown',
    point geography(Point,4326),
    source_url text NOT NULL,
    observed_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX location_point_idx ON location_claims USING gist(point);
