# Chapter 5: Supabase Architecture

Use Supabase for:
- Auth
- User profiles
- Pet records
- Medical records
- Vet contacts
- Uploaded documents
- Cloud sync

Tables likely needed:
- profiles
- pets
- pet_medications
- pet_allergies
- vaccination_records
- weight_entries
- food_routines
- treat_entries
- vet_contacts
- vet_visits
- surgery_records
- illness_records
- symptom_entries
- hydration_entries
- exercise_routines
- pet_documents

Security:
- Enable Row Level Security on all user-owned tables.
- Users can only read, insert, update, and delete their own data.
- Storage paths should include user ID and pet ID.

Example storage path:
user_id/pet_id/documents/file_name.pdf

Do not build without RLS.
