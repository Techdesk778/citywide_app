# Implementation Plan - Auth Fixes and Forgot Password

This plan addresses the "Create Account" routing issue, performs a security audit of the BLoC implementation, and adds a "Forgot Password" feature integrated with Firebase and BLoC.

## User Review Required

> [!IMPORTANT]
> The "Create Account" button failed to route because it was targeting `/dashboard` while the router defines the home path as `/home`. I will update this to `/home`.

> [!NOTE]
> I will implement the "Forgot Password" feature within the existing `AuthCubit` to maintain consistency, adding a new state `AuthPasswordResetSent`.

## Proposed Changes

### [Auth Feature]

#### [MODIFY] [AuthRepository](file:///Users/macbookair/StudioProjects/citywide_dev/lib/features/auth/domain/repo/auth_repository.dart)
- Add `sendPasswordResetEmail(String email)` method definition.

#### [MODIFY] [AuthRepositoryImpl](file:///Users/macbookair/StudioProjects/citywide_dev/lib/features/auth/data/repositories/auth_repository_impl.dart)
- Implement `sendPasswordResetEmail` using Firebase Auth.
- Improve error handling in `signUp` and `login` to catch specific `FirebaseAuthException` codes (e.g., `email-already-in-use`, `user-not-found`, `wrong-password`).

#### [MODIFY] [AuthState](file:///Users/macbookair/StudioProjects/citywide_dev/lib/features/auth/presentation/cubits/auth_state.dart)
- Add `AuthPasswordResetSent` state.

#### [MODIFY] [AuthCubit](file:///Users/macbookair/StudioProjects/citywide_dev/lib/features/auth/presentation/cubits/auth_cubit.dart)
- Add `sendPasswordResetEmail(String email)` method.

#### [NEW] [ForgotPasswordPage](file:///Users/macbookair/StudioProjects/citywide_dev/lib/features/auth/presentation/pages/forgot_password_page.dart)
- Create a new page for password reset requests.
- UI consistent with Login/SignUp pages.

#### [MODIFY] [LoginPage](file:///Users/macbookair/StudioProjects/citywide_dev/lib/features/auth/presentation/pages/login_page.dart)
- Add a "Forgot Password?" link that routes to the new page.

#### [MODIFY] [SignUpPage](file:///Users/macbookair/StudioProjects/citywide_dev/lib/features/auth/presentation/pages/sign_up_page.dart)
- Fix the routing from `/dashboard` to `/home`.

### [App Configuration]

#### [MODIFY] [AppRouter](file:///Users/macbookair/StudioProjects/citywide_dev/lib/app/routes/app_router.dart)
- Add the `/forgot-password` route.

## Security Audit & Recommendations

### BLoC Security Analysis
- **Current State:** The app uses `flutter_secure_storage` for user data persistence, which is a strong practice for fintech/high-security apps. BLoC states clearly separate loading, success, and error states.
- **Improvements:**
    - Ensure `AuthError` doesn't leak raw Firebase exception details to the user in production (masking sensitive technical errors).
    - Implement `email-already-in-use` specific handling to prevent account enumeration if desired, though standard UX usually informs the user.

## Verification Plan

### Automated Tests
- N/A (Manual verification on device/emulator suggested).

### Manual Verification
1. **Fix Routing:** Register a new account and verify it redirects to the Dashboard (`/home`).
2. **Forgot Password:**
    - Navigate to Forgot Password page from Login.
    - Enter a valid email and click reset.
    - Verify the "Reset email sent" message appears.
    - Test with an invalid/non-existent email and verify error handling.
3. **Security:** Attempt to register with an existing email and verify the "Email already in use" error is caught.
