## 2.0.0pre 2026-12-26 <code at nfrastack dot com>

   ### Added
      - NFX

## 1.0.10 2026-10-25 <code at nfrastack dot com>

   ### Added
      - Pin to nfrastack/nginx-php-fpm:8.2.1


## 1.0.9 2026-10-21 <code at nfrastack dot com>

   ### Added
      - Pin to nfrastack/nginx-php-fpm:8.2.0


## 1.0.8 2026-10-21 <code at nfrastack dot com>

All users should update immediately to resolve known security issues affecting earlier versions of this image.

   ### Added
      - Pin to nfrastack/nginx-php-fpm:8.1.6


## 1.0.7 2026-09-23 <code at nfrastack dot com>

   ### Changed
      - switch to s6-setuidgid for service execution


## 1.0.6 2026-09-16 <code at nfrastack dot com>

   ### Changed
      - Harden sudo commands to be constrained to users HOME
      - Support .env writing for PGSSLCERT/PGSSLKEY/PGSSLROOTCERT/PGSSLMODE environment variables


## 1.0.5 2026-07-19 <code at nfrastack dot com>

   ### Changed
      - Fix APP_KEY generation when older laravel frameworks run on PHP 8.5 without an existing entry in .env


## 1.0.4 2026-06-02 <code at nfrastack dot com>

   ### Added
      - Add DB_SSL_CA support for selfdesigned CAs for mysql/mariadb (credit @artlogic:github)


## 1.0.3 2026-05-28 <code at nfrastack dot com>

   ### Changed
      - Add auto migration routine for ${CONFIG_PATH} when it is already a file to move to ${CONFIG_PATH}/${CONFIG_FILE}


## 1.0.2 2026-05-23 <code at nfrastack dot com>

   ### Added
      - Add new functions for reading .env environment variables

   ### Changed
      - Refine permissions ownership routines on /storage folders for continued startups


## 1.0.1 2026-05-13 <code at nfrastack dot com>

   ### Added
      - LARAVEL_ENV_PREFIX now supports dynamic value building with [env]

   ### Changed
      - Fix env_update to treat the env as a string and not get caught up with operators


## 1.0.0 2026-05-11 <code at nfrastack dot com>

   ### Added
      - Switch to nfrastack/container-nginx-php-fpm
      - See README for usage


## 0.0.11 2025-06-07 <dave at tiredofit dot ca>

   ### Changed
      - Fix build error


## 0.0.10 2025-06-06 <dave at tiredofit dot ca>

   ### Changed
      - Repair 0.0.9


## 0.0.9 2025-06-05 <dave at tiredofit dot ca>

   ### Changed
      - Fix Dockerfile


## 0.0.8 2025-06-05 <dave at tiredofit dot ca>

   ### Changed
      - Change the way laravel logs are symlinked


## 0.0.7 2025-06-04 <dave at tiredofit dot ca>

   ### Added
      - Add image optimization cli tools


## 0.0.6 2025-06-04 <dave at tiredofit dot ca>

   ### Changed
      - 0.0.5 fix


## 0.0.5 2025-06-04 <dave at tiredofit dot ca>

   ### Added
      - Add default nginx configuration for production mode


## 0.0.4 2025-06-04 <dave at tiredofit dot ca>

   ### Changed
      - Fix 0.0.3


## 0.0.3 2025-06-04 <dave at tiredofit dot ca>

   ### Added
      - Add .gitignore check and insertion routines


## 0.0.2 2025-06-04 <dave at tiredofit dot ca>

   ### Added
      - Add LARAVEL_IMAGE_MODE variable (production/develop)
      - Add examples
      - Add base laravel application if webroot doesnt exist
      - Add support for artisan serve custom port


## 0.0.1 2024-02-22 <ihorkolos at selfdesign dot org>

   ### Added
      - Initial Release
>>>>>>> 8d4c513 (Release 0.0.1 - See CHANGELOG.md)
