# Shop

The Flutter front end of the shop: categories and their products, built alongside the back-end course.

## Run it

```bash
flutter run -d chrome                       # stub data (the default)
flutter run -d chrome \
  --dart-define=USE_STUB=false \
  --dart-define=API_URL=http://localhost:3000/api/   # your Express API
flutter test
```

## How it's laid out

```
lib/
  common/          theme (MainTheme light/dark), shared widgets, animation
  config/env/      Env: app name, USE_STUB, API_URL
  cubit/           one folder per feature: <name>_cubit.dart + <name>_state.dart
  data/
    interface/     ICategory, IProduct: what the app needs
    stub/          CategoryStub, ProductStub + the sample catalogue
    implementation/ CategoryProvider, ProductProvider: the real API (yours to write)
  model/           CategoryModel, ProductModel + their JSON factories
  ui/home/         the home screen and its widgets
  utils/           dependency_injection/di.dart, constants, formatters
```

`registerDependencies()` in `utils/dependency_injection/di.dart` picks the stub or the real
provider for each interface; the cubits ask the injector for the interface, so they never know which.

## The API the real providers expect

- `GET /api/categories` → `[{ "id", "name", "productCount" }]`
- `GET /api/products?categoryId=<id>` → `[{ "id", "name", "description", "price", "categoryIds": [..], "imageUrl", "rating" }]`

A product can sit in several categories (`categoryIds`), so on the server it's a many-to-many
(`products`, `categories`, and a `product_categories` table joining them).

Sample photos: see `assets/stub/CREDITS.md`.
