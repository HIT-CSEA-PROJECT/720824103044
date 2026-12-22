# CampusPulse — Week 2 Progress

## Week 2 focus: Authentication interface and form validation

This week builds on the Week 1 Flutter foundation and adds the first authentication screens.

### Implemented
- Login screen with email and password fields.
- Email format validation and minimum password-length validation.
- Password visibility toggle.
- Registration screen with name, email, password, and confirm-password fields.
- Confirm-password matching validation.
- Navigation from the home screen to Login and from Login to Registration.
- User feedback through SnackBar messages after successful local form validation.

### Not yet connected
Authentication is currently a UI and validation prototype. The Sign In and Create Account actions do not create or authenticate Firebase users. Firebase Authentication integration is planned for a later progress week.

### Run
```bash
flutter pub get
flutter run
```

### Week 2 evidence
![alt text](Gemini_Generated_Image.png) ![alt text](Gemini_Generated_Image_3dd8d178a8338414.png) ![alt text](Gemini_Generated_Image_08f6e8cca6c8b2f3.png)
