# Chapter 4: Data Model

Core entities:

- UserProfile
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

General rules:
- Every pet belongs to a user.
- Every record belongs to a pet.
- Use UUIDs.
- Include created_at and updated_at.
- Keep data normalized enough for Supabase.
- Do not store everything inside one giant pet object.

Important relationships:
- UserProfile has many Pets
- Pet has many Medications
- Pet has many Allergies
- Pet has many Vaccinations
- Pet has many WeightEntries
- Pet has many VetContacts
- Pet has many Documents
