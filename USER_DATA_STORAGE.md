# User Login Data Storage Guide

## Overview
User signup and login data is now being stored in **two locations** for redundancy and reliability:

## 1. JSON File Storage (Primary)
**File Name**: `users_data.json`

**Location**: Application Documents Directory
- **Windows**: `C:\Users\[YourUsername]\AppData\Local\[AppName]\`
- **macOS**: `~/Library/Application Support/[AppName]/`
- **Linux**: `~/.local/share/[AppName]/`
- **Android**: `/data/data/com.example.plant_disease_detector/files/`
- **iOS**: `~/Library/Containers/[AppName]/Documents/`
- **Web**: Browser's IndexedDB storage

### File Structure
```json
{
  "user-id-1": {
    "userId": "550e8400-e29b-41d4-a716-446655440000",
    "username": "john_doe",
    "email": "john@example.com",
    "password": "hashed_password",
    "createdAt": "2026-01-18T10:30:00.000Z",
    "lastLogin": "2026-01-18T15:45:00.000Z",
    "totalPredictions": 5
  },
  "user-id-2": {
    "userId": "550e8400-e29b-41d4-a716-446655440001",
    "username": "jane_smith",
    "email": "jane@example.com",
    "password": "hashed_password",
    "createdAt": "2026-01-17T08:20:00.000Z",
    "lastLogin": "2026-01-18T14:00:00.000Z",
    "totalPredictions": 12
  }
}
```

## 2. Hive Database Storage (Backup)
**Database Name**: Hive Boxes

**Boxes Used**:
- `users` - Stores User objects
- `predictions` - Stores PredictionHistory objects
- `plant_diseases` - Stores disease data

### Hive Storage Location
- **Web**: IndexedDB
- **Mobile/Desktop**: Local app folder (platform-specific)

## Data Flow

### Sign Up Process
1. User enters: username, email, password
2. System generates unique userId (UUID)
3. Data saved to **JSON file** via `UserDataStore`
4. Data also saved to **Hive boxes** as backup
5. User redirected to home page

### Login Process
1. User enters: email, password
2. System reads from **JSON file** first
3. Validates email and password
4. Updates `lastLogin` timestamp in JSON file
5. User session created in memory
6. User can now access the app

### Data Persistence
- Data survives app restart
- Each user has unique userId
- Email must be unique (cannot register twice with same email)
- Prediction history associated with userId

## How to Find Your Data

### Method 1: Check Console Logs
When the app initializes, it prints the file path:
```
UserDataStore initialized at [FILE_PATH]
```

### Method 2: Programmatically
In the app's settings, you can display the storage path:
```dart
final authService = AuthService();
final filePath = authService.userDataStore.getFilePath();
print('Data stored at: $filePath');
```

### Method 3: Access Raw Files
**Desktop Users:**
1. Open File Explorer
2. Navigate to: `C:\Users\[YourUsername]\AppData\Local\` (Windows)
3. Find folder with app name
4. Look for `users_data.json`

**Mobile Users:**
- Use Android Studio File Explorer or Xcode Organizer
- Navigate to app's documents folder

## Data Security

### Current Security Level
- ✅ Local device storage (no cloud upload)
- ✅ User-specific data isolation
- ✅ Password stored in file (plain text for now)
- ⚠️ No encryption at rest

### Recommended for Production
- [ ] Implement password hashing (bcrypt, argon2)
- [ ] Encrypt sensitive fields
- [ ] Implement secure session tokens
- [ ] Add biometric authentication
- [ ] Add device fingerprinting

## Troubleshooting

### Issue: "Email already registered"
- **Cause**: Email exists in `users_data.json`
- **Solution**: Use different email or delete `users_data.json` to reset

### Issue: "Login failed"
- **Cause**: Wrong email/password or file corrupted
- **Solution**: Check console logs for detailed error

### Issue: "User data lost after restart"
- **Cause**: File not properly saved
- **Solution**: Check file permissions and ensure `flush: true` is used

### Issue: Cannot find `users_data.json`
- **Solution**: It's created only after first signup. Before that, the file doesn't exist.

## File Encoding
- **Format**: JSON (text-based, human-readable)
- **Encoding**: UTF-8
- **Line Endings**: System-dependent (CRLF on Windows, LF on Unix)

## Backup & Recovery

### Manual Backup
1. Locate `users_data.json`
2. Create a copy: `users_data_backup.json`
3. Store in safe location

### Manual Recovery
1. Delete corrupted `users_data.json`
2. Rename `users_data_backup.json` to `users_data.json`
3. Restart app

### Reset All Data
```dart
// Call this in your app to clear all user data
await userDataStore.clearAllData();
```

## Data Retention Policy
- Data stored indefinitely until user manually deletes it
- No automatic cleanup or expiration
- User can export/backup data anytime

## Privacy Notice
- All data stored **locally** on your device
- No data sent to servers
- No cloud backup by default
- User has full control over their data

## Performance
- JSON file stored as single file (faster for small datasets)
- Reading all users: O(n) time complexity
- Writing new user: O(1) time complexity
- File size typically < 1 MB for 1000+ users

## Future Enhancements
- [ ] Cloud sync with backend server
- [ ] Encrypted database
- [ ] Data versioning
- [ ] Automatic backups
- [ ] Multi-device sync

---

**Last Updated**: January 18, 2026
**Version**: 1.0.0
