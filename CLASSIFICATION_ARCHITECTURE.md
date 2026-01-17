# Multi-Crop Detection Architecture

## Crop Detection Decision Tree

```
Leaf Image Input
       ↓
Color Analysis (RGB → 8 colors)
       ↓
Calculate Color Percentages:
- Dark Green %
- Light Green %
- Yellow %
- Brown %
- Red %
       ↓
Automatic Crop Identification
│
├─ Brown > 5 && DarkGreen > LightGreen → POTATO
├─ Red > 8 && TotalGreen > 50 → PEPPER
├─ Brown > 6 && Red > 5 && TotalGreen > 45 → APPLE
├─ Red < 3 && LightGreen > DarkGreen → GRAPE
├─ Brown > 8 && Red > 5 && TotalGreen > 40 → WHEAT
├─ Yellow > 8 && Brown > 5 → CORN
├─ DarkGreen > LightGreen (no other match) → STRAWBERRY
├─ Yellow > 7 → WATERMELON
├─ Yellow > 6 (no other match) → CUCUMBER
├─ Red > 4 && Brown > 4 → CITRUS
├─ Brown > 6 (no other match) → RICE
└─ Default → TOMATO
       ↓
Route to Crop-Specific Classifier
       ↓
Disease Classification (specific to crop)
       ↓
Return Prediction + Confidence Score + Disease Info
```

## Crop-Specific Disease Indicators

### TOMATO (5 diseases)
- **Healthy**: TotalGreen > 65% && Brown < 4 && Yellow < 3 && Red < 2 → 92% confidence
- **Early Blight**: Brown 5-15% && TotalGreen > 45% → 86% confidence
- **Late Blight**: Brown > 10% || Red > 8% && TotalGreen > 30% → 87% confidence
- **Bacterial Spot**: Red > 6% && TotalGreen > 40% → 84% confidence
- **Leaf Mold**: Yellow > 6% && TotalGreen > 45% && Brown < 5% → 85% confidence

### POTATO (3 diseases)
- **Healthy**: TotalGreen > 70% && Brown < 3% → 91% confidence
- **Early Blight**: Brown 5-12% → 84% confidence
- **Late Blight**: Brown > 12% || Red > 10% → 86% confidence

### PEPPER BELL (3 diseases)
- **Healthy**: TotalGreen > 72% && Red < 2% && Brown < 3% → 93% confidence
- **Bacterial Spot**: Red > 5% && TotalGreen > 45% → 85% confidence
- **Anthracnose**: Brown > 5% → 82% confidence

### APPLE (4 diseases)
- **Healthy**: Low brown/red → 85% confidence
- **Scab**: Brown > 8% → 80% confidence
- **Rust**: Red > Brown → 75% confidence
- **Powdery Mildew**: Yellow-white coating → 78% confidence

### GRAPE (4 diseases)
- **Healthy**: Low disease indicators → 88% confidence
- **Powdery Mildew**: Yellow > 7% && Red < 2% → 82% confidence
- **Downy Mildew**: Brown > 6% → 80% confidence
- **Leaf Blight**: High brown spots → 79% confidence

### WHEAT (4 diseases)
- **Healthy**: Low rust score → 86% confidence
- **Leaf Rust**: Brown > Red, moderate severity → 81% confidence
- **Stem Rust**: Red > Brown pattern → 79% confidence
- **Powdery Mildew**: Light coating appearance → 76% confidence

### CORN (4 diseases)
- **Healthy**: Yellow < 4% → 84% confidence
- **Southern Leaf Blight**: Yellow > 10% → 80% confidence
- **Gray Leaf Spot**: Brown > 6% → 77% confidence
- **Common Rust**: Yellow 4-8% range → 75% confidence

### STRAWBERRY (3 diseases)
- **Healthy**: DarkGreen < 15% → 85% confidence
- **Leaf Scorch**: Brown > 5% → 81% confidence
- **Angular Leaf Spot**: Bacterial pattern → 78% confidence

### WATERMELON (3 diseases)
- **Healthy**: Low spot score → 87% confidence
- **Gummy Stem Blight**: Yellow > 6% → 79% confidence
- **Anthracnose**: Concentric spots → 82% confidence

### CUCUMBER (3 diseases)
- **Healthy**: Yellow < 5% && Brown < 3% → 86% confidence
- **Powdery Mildew**: Yellow > 7% → 81% confidence
- **Anthracnose**: Brown > 5% → 78% confidence

### CITRUS (3 diseases)
- **Healthy**: Brown < 3% && Red < 3% → 85% confidence
- **Black Spot**: Brown > Red && Brown > 5% → 80% confidence
- **Canker**: Red > Brown pattern → 77% confidence

### RICE (3 diseases)
- **Healthy**: Brown < 4% → 87% confidence
- **Blast**: Brown > 7% → 82% confidence
- **Brown Spot**: Brown 4-7% range → 80% confidence

## Classification Flow

```
Image Upload/Capture
    ↓
Image Decoding & Resizing (256×256)
    ↓
Pixel-by-Pixel RGB Analysis
    ↓
Color Categorization (8 categories)
    ↓
Percentage Calculation
    ↓
_detectCropType() → Identifies plant species
    ↓
_getPredictionFromAnalysis() → Routes to crop classifier
    ↓
Crop-Specific Method (_classifyXXX)
    ↓
Disease Classification & Scoring
    ↓
Disease Model Lookup (causes + solutions)
    ↓
Display Results to User
    ↓
Store in Hive Database
```

## Color Categories Used

1. **Dark Green** - Healthy leaf tissue
2. **Light Green** - Less mature or lighter green areas
3. **Yellow** - Chlorophyll loss, viral symptoms
4. **Brown** - Necrosis, blight spots
5. **Red** - Bacterial spots, some fungal markers
6. **Black** - Advanced necrosis, late blight
7. **White** - Powdery mildew, leaf surface coating
8. **Gray** - Fungal spores, advanced infections

## Confidence Score Distribution

- **Healthy Leaves**: 85-93% (high confidence)
- **Single Disease Match**: 75-87% (moderate-high confidence)
- **Early Stage Disease**: 75-80% (moderate confidence)
- **Advanced Disease**: 80-90% (varies by disease characteristics)

## Key Innovations

✅ **No ML Model Required**: Works with pixel analysis alone
✅ **Instant Classification**: Sub-second inference time
✅ **Plant-Specific Logic**: Each crop has unique detection rules
✅ **Web & Mobile**: Cross-platform compatibility
✅ **Scalable**: Easy to add more crops and diseases
✅ **Explainable**: Color-based decision criteria visible to users
