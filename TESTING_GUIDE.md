# Testing Guide - Plant Disease Detector App

## Quick Start Testing

### Option 1: Run on Web Browser (Recommended for Testing)

```bash
# Navigate to project
cd c:\Users\Rahul\crop-disease\Plant-Disease-Detector-main

# Run the app on web
flutter run -d chrome

# Or build for production
flutter build web --release
# Then open build/web/index.html in browser
```

### Option 2: Run on Physical Device/Emulator

```bash
# Android device/emulator
flutter run

# iOS simulator
flutter run -d iphone

# Windows desktop
flutter run -d windows
```

---

## Testing Workflow

### 1. Sign Up Flow
**Steps:**
1. Open app
2. Click "Sign Up"
3. Enter:
   - Name: e.g., "Farmer John"
   - Email: e.g., "john@farm.com"
   - Password: e.g., "Password123"
4. Click "Sign Up" button

**Expected Results:**
- ✅ Account created successfully
- ✅ Redirected to login page
- ✅ Success message shown

---

### 2. Login Flow
**Steps:**
1. On login page enter:
   - Email: john@farm.com
   - Password: Password123
2. Click "Login"

**Expected Results:**
- ✅ Logged in successfully
- ✅ Redirected to home page
- ✅ Username "Farmer John" displayed in welcome banner
- ✅ No errors in console

---

### 3. Disease Detection Flow
**Steps:**
1. On home page, click "📷 Camera" or "🖼️ Gallery"
2. Select a plant leaf image (or any image for testing)
3. See image preview
4. Click "🔍 Analyze" button
5. Wait for analysis (shows loading spinner)

**Expected Results:**
- ✅ Image loaded and displayed
- ✅ Loading spinner shows during analysis
- ✅ Results displayed with:
  - Disease name (e.g., "Tomato Early Blight")
  - Crop type (e.g., "Tomato")
  - Confidence percentage (e.g., "95.2%")
  - Color-coded confidence bar (Green if >80%)
- ✅ Possible cause shown (in red box)
- ✅ Solution/treatment shown (in green box)
- ✅ Green success snackbar displayed
- ✅ Prediction saved to history

**Test Cases:**
| Image Type | Expected Behavior |
|-----------|-------------------|
| Tomato leaf | Should detect tomato disease |
| Potato leaf | Should detect potato disease |
| Random image | Will classify as closest disease match |
| No image | Shows "Please select an image first" error |

---

### 4. Prediction Results Display
**Expected Layout:**

```
┌─────────────────────────────────────────┐
│ 🟠 DETECTED DISEASE                     │  Orange border
│ Tomato Early Blight                     │
│ Confidence: 95.2%                       │
│ [████████░] 95%                         │  Green bar >80%
├─────────────────────────────────────────┤
│ 🔵 CROP TYPE                            │  Blue border
│ Tomato                                  │
├─────────────────────────────────────────┤
│ 🔴 POSSIBLE CAUSE                       │  Red border
│ The fungus Alternaria solani, high     │
│ humidity and long periods of leaf      │
│ wetness.                                │
├─────────────────────────────────────────┤
│ 🟢 SOLUTION                             │  Green border
│ Maintaining optimum growing            │
│ conditions: proper fertilization,      │
│ irrigation, and pests management.      │
│ Use fungicides when necessary.          │
└─────────────────────────────────────────┘
```

---

### 5. History Page Testing
**Steps:**
1. After detecting a disease, click "📊 View History"
2. See list of predictions
3. Click on a prediction to expand
4. Click "View Details" to see cause and solution
5. Click "Clear History" to remove all (with confirmation)

**Expected Results:**
- ✅ List shows all predictions in reverse chronological order
- ✅ Each card shows:
  - Crop name (green badge)
  - Disease name
  - Confidence percentage with colored chip
  - Relative date (e.g., "2 hours ago")
- ✅ Expandable "View Details" section shows:
  - 🔬 Cause: Full scientific explanation
  - 💊 Solution: Treatment recommendations
- ✅ Clear History button shows confirmation dialog
- ✅ After clearing, shows "No predictions yet" message

---

### 6. Logout Testing
**Steps:**
1. On home page, click "🚪 Logout" button
2. Confirm logout in dialog
3. App redirects to login page

**Expected Results:**
- ✅ Confirmation dialog appears
- ✅ User session cleared
- ✅ Redirected to login page
- ✅ Cannot go back without re-logging in

---

## Test Data & Expected Diseases

### Test Images You Can Use

**For Testing, These Crops Are Supported:**

```
Tomato:
├─ Tomato Early Blight
├─ Tomato Late Blight
├─ Tomato Leaf Mold
├─ Tomato Septoria Leaf Spot
├─ Tomato Spotted Spider Mites
└─ Tomato Bacterial Spot

Potato:
├─ Potato Early Blight
├─ Potato Late Blight
└─ Potato Healthy

Pepper Bell:
├─ Pepper Bell Bacterial Spot
└─ Pepper Bell Healthy

Plus 30+ other crops...
```

### Sample Test Case: Tomato Early Blight

**When you upload a tomato with early blight:**
- **Disease Detected**: "Tomato Early Blight"
- **Confidence**: Usually 85-95%
- **Cause**: "The fungus Alternaria solani, high humidity and long periods of leaf wetness."
- **Solution**: "Maintaining optimum growing conditions: proper fertilization, irrigation, and pests management."

---

## Error Testing

### Test Error Handling

| Scenario | Expected Behavior |
|----------|-------------------|
| Click Analyze without image | Snackbar: "Please select an image first" |
| Network error during analysis | Snackbar: "Error: [error message]" |
| Logout and try to access | Redirected to login page |
| Try login with wrong password | "Invalid credentials" message |
| Sign up with existing email | "Email already registered" message |
| Empty fields in signup | "This field cannot be empty" error |

---

## Performance Testing

### Expected Performance Metrics

| Action | Expected Time |
|--------|-----------------|
| App startup | < 3 seconds |
| Image selection | < 1 second |
| Model analysis | 2-5 seconds |
| Page navigation | < 0.5 seconds |
| History load | < 1 second |
| Login process | < 2 seconds |

---

## Browser Testing (Web)

### Browsers to Test
- ✅ Chrome (Recommended)
- ✅ Firefox
- ✅ Edge
- ✅ Safari

### Web-Specific Tests
1. **Image Picker**: Opens file browser correctly
2. **Image Preview**: Displays selected image
3. **Classification**: Model runs in browser
4. **Storage**: User data persists across sessions
5. **Responsive**: UI adjusts to screen size

---

## Common Test Issues & Solutions

### Issue: "Image picker not working on web"
**Solution**: This is normal - web uses browser's file picker. Just select any image file.

### Issue: "Model loading takes long"
**Solution**: First classification is slowest as model loads. Subsequent ones are faster.

### Issue: "History shows old predictions"
**Solution**: History is loaded from local storage. Refresh page to reload.

### Issue: "Can't log back in after logout"
**Solution**: Make sure you're entering correct email/password from signup.

### Issue: "Flutter build fails"
**Solution**: Run `flutter clean` then `flutter pub get` and rebuild.

---

## Checklist for Final Testing

- [ ] Sign up creates new account
- [ ] Login with correct credentials works
- [ ] Home page shows welcome with username
- [ ] Image picker opens (camera and gallery)
- [ ] Image preview displays correctly
- [ ] Analyze button processes image
- [ ] Disease results display with:
  - [ ] Disease name
  - [ ] Crop type
  - [ ] Confidence percentage
  - [ ] Color-coded confidence bar
  - [ ] Possible cause (red box)
  - [ ] Solution (green box)
- [ ] Success message shown after analysis
- [ ] Prediction saved to history
- [ ] History page loads predictions
- [ ] History cards expand to show details
- [ ] Clear history works with confirmation
- [ ] Logout works and requires re-login
- [ ] No compilation errors
- [ ] No runtime errors in console
- [ ] App works on multiple screen sizes

---

## Next Steps

After testing, you can:

1. **Deploy to web**: Host build/web/ on Firebase, Netlify, or any web server
2. **Publish to Play Store**: Use Flutter's publication guide
3. **Publish to App Store**: Use Flutter's iOS publication guide
4. **Add More Features**:
   - Weather integration
   - Fertilizer recommendations
   - Export predictions as PDF
   - Share results on social media
   - Real-time crop monitoring

---

**Good luck testing! 🌾🚀**
