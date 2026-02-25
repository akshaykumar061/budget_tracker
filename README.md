# flutter_application

- Features
  - Category-based Spending Visualization: 12 spending categories with color-coded progress indicators

  - Real-time Status Indicators:

   - Green (Under Budget)

   - Orange (Approaching Limit - 80-100%)

   - Red (Over Budget )

- Interactive Category Cards: Tap any category to view detailed spending breakdown

- Animated Bottom Sheet: Smooth slide-up animation with detailed category information

- Shimmer Loading Effect: Theme-aware skeleton loading for smooth UX

## Architecture docs

- Features: It will contain hierarchical folder structure based on the features,
  - `featureA`: 
    - `data`
      - `models`: Will have Models related to this feature
      - `repository`: Repositories is singleton class,for implementing any feature
    - `presentations`: All the UI/UX Handling will be inside `presentations` layer of the feature.
      - `widgets`: stateless reusable Widgets for specific features.
      - `Bloc`: Blocs for handling states

## Casing
- folder  name should follow **Kebab-case**,for example `/lib/features/data/repository/`
- File name should follow **lowercase_with_underscores**,for example  `/lib/features/featuresA/data/repo/patient-repo/patient_repo.dart`
