# STUDY HUB (JS Static Version)

This project is now converted to **JavaScript + LocalStorage** so you can host it on **GitHub Pages** without PHP/MySQL.

## Run Locally

You can open `index.html` directly, or use any static server.

Example with VS Code Live Server or:

```bash
npx serve .
```

## GitHub Upload Ready

1. Push this project to your GitHub repository.
2. Enable **Settings → Pages**.
3. Select branch (e.g. `main`) and root folder.
4. Open the generated `https://<username>.github.io/<repo>/` URL.

## Community Data Storage

- Community members are saved in browser `localStorage` key: `studyhub_members`
- Current logged user is saved in: `studyhub_current_user`

## Single Admin Panel

- Admin panel page: `author-access.html`
- Default admin password: `admin123`
- Password is checked in browser using SHA-256 hash.

> Note: Since this is static hosting, admin security is client-side only.
