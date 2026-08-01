# Furniture 3D Store

**Cross-platform Flutter e-commerce app with interactive 3D product previews.**

A mobile furniture shopping app where users can rotate and zoom into products in real-time 3D before adding them to their cart.

---

## 📱 Screenshots

<p align="center">
  <img src="screenshots/home.jpg" width="250" />
  <img src="screenshots/product-3d.png" width="250" />
  <img src="screenshots/products.jpg" width="250" />
</p>

---

## 🚀 What it does

- Browse furniture with category filters and live search
- View each product as an interactive 3D model — drag to rotate, pinch to zoom, reset view
- Add to cart, adjust quantities, swipe to remove
- Save products to favorites
- Email/password and Google sign-in via Firebase Auth
- Persistent cart and favorites synced to Firestore, so they survive logout/login
- Dark mode toggle (saved locally)
- Built-in support assistant that answers common questions about using the app (navigation, cart, 3D view, etc.)

---

## 🧱 Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter, Dart |
| 3D Rendering | flutter_3d_controller |
| Auth & DB | Firebase Auth, Cloud Firestore |
| State | Provider, StreamBuilder |
| Local Storage | shared_preferences |
| UI | Curved bottom navigation, carousel slider |

---

## 🏗️ Architecture

```
furniture_3d_store/
├── lib/
│   ├── screens/     # Home, Products, Product Details (3D), Cart, Profile, Login, Chat assistant
│   ├── services/    # Auth, Cart, Favorites — Firebase-backed
│   ├── widgets/      # Reusable UI components
│   ├── models/       # Product model
│   └── data/          # Product catalog
└── assets/
    ├── images/
    └── models3d/      # 3D model files rendered in the product viewer
```

Cart and favorites use Firestore streams (`StreamBuilder`), so changes reflect across the app instantly and persist per-user across sessions and devices.

---

## 📄 License

**All rights reserved.**

This project and its source code are proprietary. No part of this repository may be copied, modified, distributed, or used in any form without explicit written permission from the author.

© Safwen Ben Mabrouk

---

## 📬 Contact

**Safwen Ben Mabrouk** — Full-Stack Software Engineer
- Email: safwenbenmabrouk@gmail.com
- LinkedIn: [linkedin.com/in/safwen-ben-mabrouk](https://linkedin.com/in/safwen-ben-mabrouk)
- GitHub: [@Safwen-bm](https://github.com/Safwen-bm)