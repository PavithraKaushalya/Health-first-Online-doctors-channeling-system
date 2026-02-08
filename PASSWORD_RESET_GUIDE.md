# Password Reset Functionality Guide

This guide explains how the password reset functionality works in the Health First Web Application.

## Overview

The password reset feature allows users to securely reset their password via email when they forget it.

## Features

1. **Forgot Password Page** (`/forgot-password`)
   - User enters their email address
   - System sends a password reset link to the email
   - Link expires in 60 minutes (configurable)

2. **Reset Password Page** (`/reset-password/{token}`)
   - User clicks the link in their email
   - User enters new password and confirmation
   - Password is securely updated

## How It Works

### Step 1: Request Password Reset

1. User navigates to `http://127.0.0.1:8000/forgot-password`
2. User enters their registered email address
3. User clicks "Email Password Reset Link"
4. System validates the email and sends a reset link

### Step 2: Receive Email

The user receives an email with:
- A link to reset their password
- Token that expires in 60 minutes
- Information about ignoring if they didn't request it

### Step 3: Reset Password

1. User clicks the link in the email
2. System validates the token
3. User enters new password (minimum 8 characters)
4. User confirms the new password
5. User clicks "Reset Password"
6. Password is updated and user is redirected to login

## Technical Details

### Routes

```php
// Display forgot password form
GET /forgot-password

// Send reset link
POST /forgot-password

// Display reset password form
GET /reset-password/{token}

// Update password
POST /reset-password
```

### Controllers

- **PasswordResetLinkController**: Handles sending reset links
- **NewPasswordController**: Handles password updates

### Database Tables

- **password_reset_tokens**: Stores reset tokens with email and expiration

### Email Configuration

The application uses Gmail SMTP for sending emails:

```env
MAIL_MAILER=smtp
MAIL_HOST=smtp.gmail.com
MAIL_PORT=587
MAIL_USERNAME=healthfirst437@gmail.com
MAIL_ENCRYPTION=tls
```

### Security Features

1. **Token Expiration**: Reset links expire after 60 minutes
2. **Unique Tokens**: Each request generates a unique token
3. **Password Hashing**: Passwords are securely hashed using bcrypt
4. **Email Validation**: Only registered emails receive reset links
5. **Token Validation**: Tokens are validated before allowing password reset

## Customization

### Change Token Expiration Time

Edit `config/auth.php`:

```php
'passwords' => [
    'users' => [
        'provider' => 'users',
        'table' => 'password_reset_tokens',
        'expire' => 60, // Change this value (in minutes)
        'throttle' => 60,
    ],
],
```

### Customize Email Template

The email template can be customized by modifying:
- `app/Notifications/ResetPasswordNotification.php`

### Change Password Requirements

Edit `app/Http/Controllers/Auth/NewPasswordController.php`:

```php
'password' => ['required', 'confirmed', Rules\Password::defaults()],
```

You can customize password rules in `app/Providers/AppServiceProvider.php`:

```php
use Illuminate\Validation\Rules\Password;

Password::defaults(function () {
    return Password::min(8)
        ->letters()
        ->mixedCase()
        ->numbers()
        ->symbols();
});
```

## Testing

### Manual Testing

1. Go to http://127.0.0.1:8000/forgot-password
2. Enter a registered email address
3. Check the email inbox for the reset link
4. Click the link and reset the password
5. Try logging in with the new password

### Common Issues

**Email not received:**
- Check spam/junk folder
- Verify email configuration in `.env`
- Check Laravel logs in `storage/logs/`

**Link expired:**
- Request a new password reset link
- Links expire after 60 minutes

**Invalid token:**
- Don't use the same link twice
- Request a new password reset link

## Files Modified/Created

1. **Created:**
   - `app/Notifications/ResetPasswordNotification.php` - Custom email notification

2. **Modified:**
   - `app/Models/User.php` - Added sendPasswordResetNotification method
   - `resources/js/Pages/Auth/ForgotPassword.jsx` - Improved UI
   - `resources/js/Pages/Auth/ResetPassword.jsx` - Improved UI

3. **Existing (No changes needed):**
   - `app/Http/Controllers/Auth/PasswordResetLinkController.php`
   - `app/Http/Controllers/Auth/NewPasswordController.php`
   - `routes/auth.php`
   - Database migration for password_reset_tokens table

## Support

For issues or questions, please check the Laravel documentation:
- [Password Reset Documentation](https://laravel.com/docs/10.x/passwords)
