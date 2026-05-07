# VetClinic

A Ruby on Rails application for managing a veterinary clinic. Built incrementally
across labs 3 to 7 of the WebTech course (ICC4103 / ICC4130).

The application supports full CRUD for owners, pets, veterinarians, appointments,
and treatments, with rich clinical notes (Action Text) and pet photo uploads
(Active Storage).

---

## Setup

### 1. System dependencies

- **Ruby** 4.0+ (project tested on 4.0.2)
- **Rails** 8.1+
- **PostgreSQL** 16+
- **libvips** — required by Active Storage for image variants (resized
  thumbnails). Install via your system's package manager:

  ```bash
  # Ubuntu / WSL
  sudo apt install libvips

  # macOS (Homebrew)
  brew install vips

  # Arch Linux
  sudo pacman -S libvips
  ```

### 2. Install gems

```bash
bundle install
```

### 3. Database setup and seed data

```bash
bin/rails db:setup
```

This creates the development and test databases, runs all migrations
(including Active Storage and Action Text tables), and seeds initial data.

### 4. Sample pet photos (optional but recommended)

The seed file looks for sample pet photos under `db/seeds/pets/`. Filenames
expected: `toby.jpg`, `luna.jpg`, `rocky.jpg`, `coco.jpg`, `mishi.jpg`. If a
file is missing, the seed simply skips that photo and continues.

A few are included with the repository. To add more, drop additional images
into that folder before re-running `bin/rails db:seed`.

### 5. Start the server

```bash
bin/rails server
```

Open <http://localhost:3000>. The root route shows the Owners index.

---

## Running the test suite

```bash
bin/rails db:test:prepare
bin/rails test
```

The suite covers model validations and controller happy/unhappy paths for
every resource.

---

## Tech stack

- Ruby on Rails 8 (MVC, Active Record, Active Storage, Action Text)
- PostgreSQL 16 with foreign-key constraints
- Bootstrap 5 + Bootstrap Icons (via CDN)
- Trix editor (bundled with Action Text) for rich clinical notes
- libvips for image processing

---

## Action Text sanitization check

As required by Lab 7, Section B.4: the Trix editor was tested with the
payload `<script>alert(1)</script>` pasted into a treatment's clinical
notes field. After saving and reloading the appointment show page, **no
alert was triggered** and the `<script>` tag was stripped from the
rendered HTML by Action Text's built-in sanitizer. This confirms Action
Text sanitizes user input safely and no additional sanitization layer is
needed.
