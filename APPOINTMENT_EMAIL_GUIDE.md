# Appointment Email Notifications Guide

## Overview

This guide explains the email notification system for appointment bookings in the Health First Web Application. Patients receive automated emails at key stages of their appointment journey.

## Email Notification Types

### 1. Payment Confirmation Email
**Trigger:** Immediately after successful payment through Stripe  
**Sent to:** Patient email (specified during booking)  
**When:** After completing payment at `/appointments/success`

**Contains:**
- Appointment details (doctor, hospital, date, time)
- Payment confirmation
- Channeling fee amount
- Hospital address
- Important arrival instructions
- Status: "Pending confirmation from hospital"

### 2. Appointment Approved Email
**Trigger:** When hospital confirms the appointment  
**Sent to:** Patient email  
**When:** Hospital clicks "Confirm" on pending appointment

**Contains:**
- Confirmation that appointment is approved
- Complete appointment details
- Arrival instructions (arrive 15 minutes early)
- Required documents to bring
- Appointment reference information

### 3. Appointment Rejected Email
**Trigger:** When hospital or doctor rejects the appointment  
**Sent to:** Patient email  
**When:** Hospital/Doctor clicks "Reject" with reason

**Contains:**
- Notification of rejection
- Appointment details that were requested
- Reason for rejection (if provided)
- Refund information (5-7 business days)
- Link to book new appointment
- Support contact information

## Email Flow for Appointments

```
1. User books appointment → Redirects to Stripe payment
                ↓
2. Payment successful → Email #1: Payment Confirmation
                ↓
3. Hospital reviews → Can Approve or Reject
                ↓
        ┌───────┴───────┐
        ↓               ↓
   APPROVED        REJECTED
        ↓               ↓
  Email #2        Email #3
  (Approved)      (Rejected)
```

## Technical Implementation

### Files Created

**1. `app/Notifications/AppointmentConfirmationNotification.php`**
- Sent after payment success
- Includes all appointment details
- Sent to patient email

**2. `app/Notifications/AppointmentApprovedNotification.php`**
- Sent when hospital approves appointment
- Confirms appointment is ready
- Provides final details and instructions

**3. `app/Notifications/AppointmentRejectedNotification.php`**
- Sent when appointment is rejected
- Includes rejection reason
- Notifies about refund process

### Files Modified

**1. `routes/web.php`**
Updated routes to send emails:
- `/appointments/success` - Payment confirmation email
- `hospital.appointments.confirm` - Approval email
- `hospital.appointments.reject` - Rejection email
- `doctor.appointments.reject` - Rejection email

### Email Sending Points

#### 1. Payment Success Handler
```php
// routes/web.php - Line ~380-390
Route::get('/appointments/success', function (Request $request) {
    // ... payment verification ...
    
    // Send confirmation email
    Notification::route('mail', $appointment->patient_email)
        ->notify(new AppointmentConfirmationNotification($appointment));
}
```

#### 2. Hospital Confirm Appointment
```php
// routes/web.php - Hospital routes
Route::post('appointments/{appointment}/confirm', function ($appointment) {
    $appointment->update(['appointment_status' => 'ready_to_channel']);
    
    // Send approval email
    Notification::route('mail', $appointment->patient_email)
        ->notify(new AppointmentApprovedNotification($appointment));
}
```

#### 3. Hospital/Doctor Reject Appointment
```php
// routes/web.php - Hospital/Doctor routes
Route::post('appointments/{appointment}/reject', function ($request, $appointment) {
    $appointment->update([
        'appointment_status' => 'cancelled',
        'rejection_reason' => $request->rejection_reason,
    ]);
    
    // Send rejection email
    Notification::route('mail', $appointment->patient_email)
        ->notify(new AppointmentRejectedNotification($appointment));
}
```

## Email Configuration

Uses existing Gmail SMTP configuration from `.env`:

```env
MAIL_MAILER=smtp
MAIL_HOST=smtp.gmail.com
MAIL_PORT=587
MAIL_USERNAME=healthfirst437@gmail.com
MAIL_PASSWORD=ahwjbewbgwwibmdd
MAIL_ENCRYPTION=tls
MAIL_FROM_ADDRESS=healthfirst437@gmail.com
MAIL_FROM_NAME="Health First"
```

## Testing the Email System

### Test Payment Confirmation Email

1. **Book an appointment:**
   ```
   - Go to http://127.0.0.1:8000/dashboard
   - Select a doctor and hospital
   - Click "Book Appointment"
   - Fill in patient details
   - Use test card: 4242 4242 4242 4242
   - Complete payment
   ```

2. **Verify email received:**
   - Check patient email inbox
   - Should receive "Appointment Confirmation - Health First"
   - Verify all details are correct

### Test Approval Email

1. **Login as hospital:**
   ```
   - Go to http://127.0.0.1:8000/hospital/login
   - Login with hospital credentials
   - Go to Appointments page
   ```

2. **Approve appointment:**
   ```
   - Find pending appointment
   - Click "Confirm" button
   ```

3. **Verify email received:**
   - Check patient email inbox
   - Should receive "Appointment Approved - Health First"

### Test Rejection Email

1. **Login as hospital or doctor:**
   ```
   - Hospital: http://127.0.0.1:8000/hospital/login
   - Doctor: http://127.0.0.1:8000/doctor/login
   ```

2. **Reject appointment:**
   ```
   - Find appointment to reject
   - Click "Reject" button
   - Enter rejection reason
   - Submit
   ```

3. **Verify email received:**
   - Check patient email inbox
   - Should receive "Appointment Update - Health First"
   - Verify rejection reason is included

## Email Content Details

### Payment Confirmation Email

**Subject:** Appointment Confirmation - Health First

**Content includes:**
- Greeting with patient name
- Payment confirmation message
- Doctor name and specialization
- Hospital name and address
- Appointment date (formatted: Monday, February 03, 2026)
- Appointment time (formatted: 09:30 AM)
- Channeling fee (formatted: LKR 2,500.00)
- Payment status
- Appointment status
- Important arrival instructions
- Link to view appointments
- Cancellation/rescheduling information

### Approval Email

**Subject:** Appointment Approved - Health First

**Content includes:**
- Congratulations message
- All appointment details
- Reminder to arrive 15 minutes early
- List of documents to bring
- Appointment reference information
- Link to view appointment details

### Rejection Email

**Subject:** Appointment Update - Health First

**Content includes:**
- Regret message
- Appointment details that were requested
- Rejection reason (from hospital/doctor)
- Refund timeline (5-7 business days)
- Link to book new appointment
- Support contact option

## Duplicate Email Prevention

The system sends emails to both:
1. Patient email (entered during booking)
2. User account email (if different from patient email)

This ensures the user receives the email even if they booked for someone else.

```php
// Send to patient email
Notification::route('mail', $appointment->patient_email)
    ->notify(new AppointmentConfirmationNotification($appointment));

// Also send to user if different email
if ($appointment->user && $appointment->user->email !== $appointment->patient_email) {
    $appointment->user->notify(new AppointmentConfirmationNotification($appointment));
}
```

## Troubleshooting

### Email Not Received

**Check:**
1. Spam/junk folder
2. Email address is correct in appointment
3. Laravel logs: `storage/logs/laravel.log`
4. Gmail SMTP credentials are valid
5. Mail configuration in `.env`

**Debug:**
```bash
# Check Laravel logs
tail -f storage/logs/laravel.log

# Test email configuration
php artisan tinker
```

```php
// In tinker, test sending email
Mail::raw('Test email', function($message) {
    $message->to('test@example.com')
            ->subject('Test');
});
```

### Email Sending Errors

**Common issues:**
- Invalid Gmail app password
- SMTP port blocked by firewall
- Daily sending limit reached
- Invalid email address

**Solutions:**
1. Verify Gmail app password in `.env`
2. Check firewall allows port 587
3. Use different Gmail account if limit reached
4. Validate email addresses before sending

### Wrong Information in Email

**Check:**
1. Appointment model has correct data
2. Relationships are properly loaded
3. Date/time formatting is correct

**Fix:**
```php
// Ensure relationships are loaded
$appointment->load(['doctor', 'hospital', 'user']);

// Verify data
dd($appointment->toArray());
```

## Customization

### Change Email Template

Edit notification files in `app/Notifications/`:

**Example - Change subject:**
```php
return (new MailMessage)
    ->subject('Your Custom Subject')
    ->line('Custom content')
    // ...
```

**Example - Add more details:**
```php
return (new MailMessage)
    ->subject('Appointment Confirmation')
    ->line('Additional information here')
    ->line('**Custom Field:** ' . $appointment->custom_field)
    // ...
```

### Change Email Styling

Laravel uses default email styling. To customize:

1. **Publish email templates:**
```bash
php artisan vendor:publish --tag=laravel-mail
```

2. **Edit templates in:** `resources/views/vendor/mail/html/`

### Add CC or BCC

```php
return (new MailMessage)
    ->cc('admin@healthfirst.com')
    ->bcc('records@healthfirst.com')
    ->subject('Subject')
    // ...
```

### Add Attachments

```php
return (new MailMessage)
    ->attach(storage_path('app/appointment-guide.pdf'))
    ->subject('Subject')
    // ...
```

## Queue Email Sending (Optional)

For better performance, queue emails instead of sending immediately:

**1. Update notification to use queue:**
```php
class AppointmentConfirmationNotification extends Notification implements ShouldQueue
{
    use Queueable;
    // ...
}
```

**2. Configure queue in `.env`:**
```env
QUEUE_CONNECTION=database
```

**3. Run queue worker:**
```bash
php artisan queue:work
```

## Best Practices

1. **Always load relationships** before sending emails
2. **Test emails** in development before production
3. **Handle failures gracefully** - don't block booking if email fails
4. **Log email sending** for debugging
5. **Respect sending limits** (Gmail: 500 emails/day)
6. **Validate email addresses** before sending
7. **Use queues** for high-traffic applications

## Security Considerations

- Email addresses are not encrypted in notifications
- Emails contain sensitive appointment information
- Use HTTPS in production for form submissions
- Validate all user input before including in emails
- Don't include payment details (card numbers) in emails
- Use secure email services (Gmail with app passwords)

## Monitoring

### Track Email Sending

Add logging to routes:

```php
// Log email sending
\Log::info('Appointment confirmation email sent', [
    'appointment_id' => $appointment->id,
    'email' => $appointment->patient_email,
]);
```

### Monitor Failed Emails

Check `storage/logs/laravel.log` for errors:

```bash
grep -i "mail" storage/logs/laravel.log
grep -i "smtp" storage/logs/laravel.log
```

## Support

For issues or questions:
- Check Laravel logs: `storage/logs/laravel.log`
- Verify email configuration
- Test with different email providers
- Review notification classes for errors

## Related Documentation

- [Email OTP Guide](EMAIL_OTP_GUIDE.md)
- [Password Reset Guide](PASSWORD_RESET_GUIDE.md)
- [Laravel Notifications](https://laravel.com/docs/10.x/notifications)
- [Laravel Mail](https://laravel.com/docs/10.x/mail)
