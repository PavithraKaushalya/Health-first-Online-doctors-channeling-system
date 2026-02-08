# Email OTP Verification for User Registration

## Overview

This guide explains the email OTP (One-Time Password) verification system implemented for user registration in the Health First Web Application. Users must verify their email address with a 6-digit code before their account is fully created.

## Features

1. **OTP Generation**: 6-digit random code generated upon registration
2. **Email Delivery**: OTP sent via email using Gmail SMTP
3. **Time-Limited**: OTP expires after 10 minutes
4. **Resend Functionality**: Users can request a new OTP with 60-second cooldown
5. **Session Management**: Registration data stored in session until verification
6. **Auto Email Verification**: Email is marked as verified upon successful OTP verification

## User Flow

### Step 1: Registration
1. User visits `http://127.0.0.1:8000/register`
2. User fills in:
   - Name
   - Email address
   - Password
   - Password confirmation
3. User clicks "Sign up"

### Step 2: OTP Sent
- System validates the registration data
- Stores registration data in session (not in database yet)
- Generates a 6-digit OTP
- Sends OTP to the provided email address
- Redirects user to OTP verification page

### Step 3: Email Verification
1. User receives email with 6-digit OTP
2. User is redirected to `http://127.0.0.1:8000/verify-email-otp`
3. User enters the 6-digit code
4. User clicks "Verify & Complete Registration"

### Step 4: Account Creation
- System verifies the OTP
- If valid:
  - Creates user account in database
  - Marks email as verified
  - Logs user in automatically
  - Redirects to dashboard
- If invalid:
  - Shows error message
  - User can try again or request new OTP

## Technical Implementation

### Database Schema

**Table: `email_otps`**
```sql
- id: bigint (primary key)
- email: string (indexed)
- otp: string(6)
- expires_at: timestamp
- is_verified: boolean (default: false)
- created_at: timestamp
- updated_at: timestamp
```

### Routes

```php
// Registration routes (guest middleware)
GET  /register                  - Show registration form
POST /register                  - Submit registration & send OTP

// OTP verification routes (guest middleware)
GET  /verify-email-otp          - Show OTP verification form
POST /verify-email-otp          - Verify OTP & create account
POST /resend-otp                - Resend new OTP
```

### Files Created/Modified

**Created:**
1. `database/migrations/2026_01_29_174127_create_email_otps_table.php` - OTP storage table
2. `app/Models/EmailOtp.php` - OTP model with helper methods
3. `app/Notifications/EmailOtpNotification.php` - Email notification for OTP
4. `resources/js/Pages/Auth/VerifyEmailOtp.jsx` - OTP verification page

**Modified:**
1. `app/Http/Controllers/Auth/RegisteredUserController.php` - Updated registration flow
2. `routes/auth.php` - Added OTP verification routes

### Key Components

#### EmailOtp Model Methods

```php
EmailOtp::generateOtp()              // Generate 6-digit OTP
EmailOtp::createOtp($email)          // Create new OTP for email
EmailOtp::verifyOtp($email, $otp)    // Verify OTP
EmailOtp::isVerified($email)         // Check if email is verified
EmailOtp::cleanupVerified($email)    // Clean up verified OTPs
```

#### Controller Methods

```php
RegisteredUserController::store()        // Handle registration, send OTP
RegisteredUserController::showVerifyOtp() // Show OTP verification page
RegisteredUserController::verifyOtp()    // Verify OTP & create account
RegisteredUserController::resendOtp()    // Resend new OTP
```

### Security Features

1. **Session-Based Storage**: Registration data stored in session, not database
2. **Time Expiration**: OTP expires after 10 minutes
3. **One-Time Use**: OTP can only be used once
4. **Email Validation**: Only valid email addresses receive OTPs
5. **Rate Limiting**: 60-second cooldown between OTP resends
6. **Automatic Cleanup**: Old OTPs are automatically removed
7. **Secure Password Hashing**: Passwords hashed using bcrypt

### Email Configuration

Uses existing Gmail SMTP configuration:

```env
MAIL_MAILER=smtp
MAIL_HOST=smtp.gmail.com
MAIL_PORT=587
MAIL_USERNAME=healthfirst437@gmail.com
MAIL_ENCRYPTION=tls
```

## Testing the Feature

### Manual Testing Steps

1. **Test Registration:**
   ```
   - Go to http://127.0.0.1:8000/register
   - Enter valid registration details
   - Click "Sign up"
   - Verify redirect to OTP page
   ```

2. **Check Email:**
   ```
   - Check inbox for email from Health First
   - Verify 6-digit OTP is visible
   - Note the OTP code
   ```

3. **Test OTP Verification:**
   ```
   - Enter the 6-digit OTP
   - Click "Verify & Complete Registration"
   - Verify successful login and redirect to dashboard
   ```

4. **Test Resend OTP:**
   ```
   - Start new registration
   - On OTP page, click "Resend Code"
   - Verify new email is received
   - Verify 60-second cooldown works
   ```

5. **Test Invalid OTP:**
   ```
   - Enter wrong OTP (e.g., 000000)
   - Verify error message is shown
   - Verify can retry with correct OTP
   ```

6. **Test OTP Expiration:**
   ```
   - Wait 11 minutes after registration
   - Try to verify with old OTP
   - Verify error message shown
   - Request new OTP and verify it works
   ```

### Common Issues & Solutions

**Issue: Email not received**
- Check spam/junk folder
- Verify email configuration in `.env`
- Check Laravel logs: `storage/logs/laravel.log`
- Verify Gmail app password is correct

**Issue: Session expired error**
- Registration data stored for current session only
- Don't close browser or clear cookies during registration
- If expired, start registration again

**Issue: Invalid OTP error**
- Verify you entered all 6 digits correctly
- Check if OTP expired (10-minute limit)
- Request a new OTP using "Resend Code"

**Issue: OTP page redirects to register**
- Session may have expired
- Start the registration process again
- Ensure cookies are enabled

## Customization Options

### Change OTP Length

Edit `app/Models/EmailOtp.php`:

```php
public static function generateOtp(): string
{
    // Change 6 to desired length (e.g., 4 or 8)
    return str_pad(random_int(0, 999999), 6, '0', STR_PAD_LEFT);
}
```

### Change OTP Expiration Time

Edit `app/Models/EmailOtp.php`:

```php
'expires_at' => now()->addMinutes(10), // Change 10 to desired minutes
```

### Change Resend Cooldown

Edit `resources/js/Pages/Auth/VerifyEmailOtp.jsx`:

```javascript
setCountdown(60); // Change 60 to desired seconds
```

### Customize Email Template

Edit `app/Notifications/EmailOtpNotification.php`:

```php
public function toMail($notifiable)
{
    return (new MailMessage)
        ->subject('Your Custom Subject')
        ->line('Your custom message')
        ->line('**' . $this->otp . '**')
        // Add more customization
}
```

### Add Additional Validation

Edit `app/Http/Controllers/Auth/RegisteredUserController.php`:

```php
$request->validate([
    'name' => 'required|string|max:255',
    'email' => 'required|string|lowercase|email|max:255|unique:'.User::class,
    'password' => ['required', 'confirmed', Rules\Password::defaults()],
    // Add more validation rules
]);
```

## Database Maintenance

### Clean Up Expired OTPs

Create a scheduled task in `app/Console/Kernel.php`:

```php
protected function schedule(Schedule $schedule)
{
    // Delete expired OTPs daily
    $schedule->call(function () {
        \App\Models\EmailOtp::where('expires_at', '<', now())->delete();
    })->daily();
}
```

### Manual Cleanup

```bash
php artisan tinker
```

```php
// Delete all expired OTPs
\App\Models\EmailOtp::where('expires_at', '<', now())->delete();

// Delete all OTPs for specific email
\App\Models\EmailOtp::where('email', 'user@example.com')->delete();
```

## API Reference

### Registration Endpoint

**POST /register**

Request:
```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123",
  "password_confirmation": "password123"
}
```

Response:
- Redirect to `/verify-email-otp`
- Session contains registration data

### Verify OTP Endpoint

**POST /verify-email-otp**

Request:
```json
{
  "otp": "123456"
}
```

Response (Success):
- User account created
- Auto-login
- Redirect to `/dashboard`

Response (Error):
```json
{
  "errors": {
    "otp": ["Invalid or expired OTP. Please try again."]
  }
}
```

### Resend OTP Endpoint

**POST /resend-otp**

Response:
```json
{
  "status": "A new OTP has been sent to your email."
}
```

## Best Practices

1. **Always validate user input** on both client and server side
2. **Use HTTPS in production** to protect OTP transmission
3. **Implement rate limiting** to prevent abuse
4. **Log OTP generation** for debugging (but never log actual OTP values in production)
5. **Clear expired OTPs regularly** to maintain database performance
6. **Monitor email delivery** to ensure OTPs are being sent
7. **Provide clear error messages** to help users troubleshoot issues

## Security Considerations

- OTPs are stored in plain text in database (for verification purposes)
- OTPs are sent via email (unencrypted unless using TLS)
- Session data contains unhashed password temporarily
- Consider implementing:
  - Maximum retry attempts
  - IP-based rate limiting
  - Account lockout after multiple failed attempts
  - Two-factor authentication for sensitive operations

## Support

For issues or questions:
- Check Laravel logs: `storage/logs/laravel.log`
- Review database: `email_otps` table
- Verify email configuration is correct
- Check session configuration

## Related Documentation

- [Password Reset Guide](PASSWORD_RESET_GUIDE.md)
- [Laravel Notifications](https://laravel.com/docs/10.x/notifications)
- [Laravel Sessions](https://laravel.com/docs/10.x/session)
