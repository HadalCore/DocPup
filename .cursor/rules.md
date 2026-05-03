# Project Rules

## App Identity

This is an iOS-only SwiftUI app for pet parents to manage pet health, care, documents, reminders, and vet-ready exports.

The app should feel:
- Cute
- Friendly
- Calm
- Organized
- Simple
- Trustworthy
- Premium but approachable

The app should not feel:
- Clinical
- Overwhelming
- Cheap
- Cluttered
- Like a spreadsheet
- Like a veterinary diagnosis app

## Technical Stack

Use:
- SwiftUI
- Supabase
- RevenueCat
- Sentry
- Xcode
- GitHub

iOS only. No Android. No web app for MVP.

## Development Style

Build slowly and safely.

Before implementing a feature:
- Identify the screen
- Identify the data model
- Identify whether it requires Supabase
- Identify whether it requires local-only state first
- Keep the first implementation simple

Prefer:
- Clear models
- Clear view models
- Small reusable components
- Simple navigation
- Clean folder structure
- Readable code

Avoid:
- Huge files
- Overly abstract systems
- Premature optimization
- Fake complexity
- Mixing unrelated features in one file

## UI Rules

Use card-based design.

The home screen should show pet ID cards.

Each pet profile should be organized into sections:
- Overview
- Medical
- Tracking
- Care Team
- Documents
- Export

Use progressive disclosure. Show summaries first, then detail pages.

Important medical alerts like allergies and medications should be visible without digging too deep.

## Safety Rules

This app is a recordkeeping and organization tool, not a veterinary diagnosis tool.

Do not position the app as replacing a veterinarian.

For symptoms and illness tracking, use language like:
- Track symptoms
- Prepare for vet visits
- Share accurate history with your vet

Avoid language like:
- Diagnose
- Treat without vet care
- Avoid vet visits
- Emergency replacement

## Monetization Rules

This app has no permanent free tier.

Users get:
- 3-day free trial
- Monthly subscription option
- Yearly subscription option

After the trial, users must subscribe to continue using the app.

RevenueCat controls access using a premium entitlement.

The app should show the paywall early, either:
- immediately after onboarding, or
- after the user creates their first pet profile

Do not build free-tier limitations like “1 pet only.”
Do not build freemium logic.

Subscription includes:
- Unlimited pets
- Medical records
- Vaccine reminders
- Medication reminders
- Vet contacts
- Document uploads
- PDF export
- Tracking tools
- Cloud sync

Use RevenueCat entitlement state as the source of truth.
Never hardcode premium access.

## Data Rules

Every record should belong to a user.

Every pet should belong to a user.

Most records should belong to a pet.

Use UUIDs for database records.

Track created_at and updated_at where appropriate.

Support multiple pets per user.

## Supabase Rules

Use Supabase for:
- Auth
- Pet data
- Medical records
- Vet contacts
- Documents
- User-owned storage

Use Row Level Security.

Users must only access their own pets and records.

Document uploads should be stored in user/pet-specific paths.

## Sentry Rules

Use Sentry for error monitoring.

Capture meaningful errors from:
- Supabase failures
- RevenueCat failures
- PDF export failures
- File upload failures
- Notification scheduling failures

Do not capture sensitive pet medical notes directly in error messages.

## PDF Export Rules

PDF export should be clean, organized, and vet-friendly.

The PDF should include:
- Pet overview
- Allergies
- Current medications
- Vaccines
- Vet contacts
- Recent symptoms
- Weight history
- Food/treat info
- Surgeries
- Past illnesses
- Attached document summary

Do not make the PDF cute at the expense of readability.

## Naming Rules

Use clear naming.

Examples:
- Pet
- PetMedication
- PetAllergy
- VaccinationRecord
- WeightEntry
- FoodRoutine
- TreatEntry
- VetContact
- VetVisit
- SurgeryRecord
- IllnessRecord
- SymptomEntry
- HydrationEntry
- ExerciseRoutine
- PetDocument

## MVP Rule

Do not build everything at once.

MVP order:
1. App shell and navigation
2. Onboarding
3. RevenueCat paywall with 3-day trial
4. Local pet cards
5. Add/edit pet profile
6. Pet detail sections
7. Supabase auth
8. Supabase pet storage
9. Medications
10. Allergies
11. Vaccines
12. Vet contacts
13. PDF export
14. Reminders
15. Documents
16. Advanced tracking
