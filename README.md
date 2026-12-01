# Folya runtime

Compiled Linux amd64 release package for deploying Folya.

The package contains the release Rust server, compiled web interface, Chrome capture extension and onboarding media. Build provenance is recorded in release.json and file hashes in SHA256SUMS.txt.

Build with `docker build -t folya-runtime .`. Configure PostgreSQL, private S3 storage, a stable provider encryption root, setup token and HTTPS public origin in the hosting service. The container runs as a non-root user and serves `/api/health`. Application data and credentials are supplied at runtime.

The source project is maintained separately.
