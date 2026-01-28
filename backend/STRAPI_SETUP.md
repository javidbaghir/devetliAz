# Strapi v4 Setup Guide for Wedding Invitation Platform

## PREREQUISITES

**IMPORTANT**: Strapi v4 requires **Node.js 18-20**

If you have Node 22+, switch using nvm:
```bash
nvm install 20
nvm use 20
node -v  # Should show v20.x.x
```

---

## STEP 1 — STRAPI INSTALL & RUN

### Option A: Use Automated Setup Script (Recommended)

```bash
cd /Users/javidbaghirov/Desktop/invite/backend
./setup-strapi.sh
```

### Option B: Manual Setup

```bash
cd /Users/javidbaghirov/Desktop/invite/backend

# Create Strapi v4 project with SQLite (for development)
npx create-strapi-app@4.25.0 strapi --quickstart --no-run

# OR with PostgreSQL (for production)
npx create-strapi-app@4.25.0 strapi --dbclient=postgres --dbhost=localhost --dbport=5432 --dbname=invite_db --dbusername=postgres --dbpassword=yourpassword --no-run
```

### Start Strapi

```bash
cd strapi
npm run develop
```

### Access Admin Panel

Open: http://localhost:1337/admin

Create your first admin user when prompted.

---

## STEP 2 — CONTENT-TYPE SCHEMAS

After Strapi is running, copy the schema files to:
`strapi/src/api/[content-type]/content-types/[content-type]/schema.json`

### Directory Structure:
```
strapi/
├── src/
│   ├── api/
│   │   ├── site-content/
│   │   │   └── content-types/
│   │   │       └── site-content/
│   │   │           └── schema.json
│   │   ├── wedding/
│   │   │   └── content-types/
│   │   │       └── wedding/
│   │   │           └── schema.json
│   │   ├── package/
│   │   │   └── content-types/
│   │   │       └── package/
│   │   │           └── schema.json
│   │   ├── order/
│   │   │   └── content-types/
│   │   │       └── order/
│   │   │           └── schema.json
│   │   └── demo/
│   │       └── content-types/
│   │           └── demo/
│   │               └── schema.json
│   └── components/
│       └── shared/
│           ├── faq.json
│           ├── feature.json
│           ├── step.json
│           └── testimonial.json
```

---

## STEP 3 — IMPORT INSTRUCTIONS

1. Stop Strapi if running (Ctrl+C)
2. Create the directory structure shown above
3. Copy each schema.json to its correct location
4. Copy component JSON files to `src/components/shared/`
5. Restart Strapi: `npm run develop`
6. Schemas will auto-appear in Admin Panel > Content-Type Builder

---

## STEP 4 — I18N CONFIGURATION

### Enable i18n Plugin

Edit `strapi/config/plugins.js`:

```javascript
module.exports = ({ env }) => ({
  i18n: {
    enabled: true,
    config: {
      defaultLocale: 'az',
      locales: ['az', 'en', 'ru'],
    },
  },
});
```

### Add Locales via Admin Panel

1. Go to Settings > Internationalization
2. Add locales:
   - az (Azerbaijani) — set as default
   - en (English)
   - ru (Russian)

---

## STEP 5 — API TOKEN

1. Go to Settings > API Tokens
2. Create new token with "Full access" or custom permissions
3. Add to frontend `.env.local`:

```env
NEXT_PUBLIC_STRAPI_URL=http://localhost:1337
STRAPI_API_TOKEN=your-token-here
```

---

## STEP 6 — PERMISSIONS

1. Go to Settings > Roles > Public
2. Enable find/findOne for:
   - site-content
   - wedding
   - package
   - demo
3. Save

---

## Quick Commands Reference

```bash
# Development
npm run develop

# Production build
npm run build
npm run start

# Strapi console
npm run strapi console
```
