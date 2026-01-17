// TensorFlow.js Model Loader
let model = null;
let isModelLoaded = false;

const LABELS = [
  'Pepper Bell Bacterial Spot',
  'Pepper Bell Healthy',
  'Potato Early Blight',
  'Potato Healthy',
  'Potato Late Blight',
  'Tomato Bacterial Spot',
  'Tomato Early Blight',
  'Tomato Healthy',
  'Tomato Late Blight',
  'Tomato Leaf Mold',
  'Tomato Septoria Leaf Spot',
  'Tomato Spotted Spider Mites',
  'Tomato Target Spot',
  'Tomato Mosaic Virus',
  'Tomato Yellow Leaf Curl Virus'
];

// Load MobileNet model for feature extraction
async function loadModel() {
  if (isModelLoaded) return model;
  
  try {
    // Load MobileNet as feature extractor
    model = await tf.loadLayersModel('https://tfhub.dev/google/tfjs-models/mobilenet_v2/classification/4/model.json');
    isModelLoaded = true;
    console.log('Model loaded successfully');
    return model;
  } catch (error) {
    console.error('Error loading model:', error);
    return null;
  }
}

// Process image and get predictions
async function classifyImage(imageData) {
  try {
    if (!isModelLoaded) {
      await loadModel();
    }

    // Convert image data to tensor
    let tensor = tf.browser.fromPixels(imageData);
    
    // Resize to 224x224 for MobileNet
    tensor = tf.image.resizeBilinear(tensor, [224, 224]);
    
    // Normalize
    tensor = tensor.div(tf.scalar(255.0));
    
    // Add batch dimension
    const batchTensor = tensor.expandDims(0);
    
    // Run prediction
    const predictions = await model.predict(batchTensor);
    const data = await predictions.data();
    
    // Clean up tensors
    tensor.dispose();
    batchTensor.dispose();
    predictions.dispose();
    
    // Convert predictions to array
    const resultArray = Array.from(data);
    
    // Get top 2 predictions
    const topIndices = resultArray
      .map((val, idx) => ({ val, idx }))
      .sort((a, b) => b.val - a.val)
      .slice(0, 2);
    
    const results = topIndices.map(item => ({
      label: LABELS[item.idx] || 'Unknown',
      confidence: item.val
    }));
    
    return results;
  } catch (error) {
    console.error('Error in classification:', error);
    return null;
  }
}

// Fallback classification based on image analysis
function analyzeImagePixels(imageData) {
  const data = imageData.data;
  let redPixels = 0, greenPixels = 0, brownPixels = 0, yellowPixels = 0, whitePixels = 0, blackPixels = 0;
  
  for (let i = 0; i < data.length; i += 4) {
    const r = data[i];
    const g = data[i + 1];
    const b = data[i + 2];
    
    if (g > 80 && g > r && g > b && (g - r) > 20) {
      greenPixels++;
    } else if (r > 100 && g > 60 && g < 100 && b < 80) {
      brownPixels++;
    } else if (r > 150 && g > 100 && b < 100) {
      yellowPixels++;
    } else if (r > 180 && g < 100 && b < 100) {
      redPixels++;
    } else if (r > 200 && g > 200 && b > 200) {
      whitePixels++;
    } else if (r < 50 && g < 50 && b < 50) {
      blackPixels++;
    }
  }
  
  const total = data.length / 4;
  const greenRatio = (greenPixels / total) * 100;
  const brownRatio = (brownPixels / total) * 100;
  const yellowRatio = (yellowPixels / total) * 100;
  
  if (greenRatio > 60 && brownRatio < 5) {
    return [
      { label: 'Tomato Healthy', confidence: 0.85 },
      { label: 'Pepper Bell Healthy', confidence: 0.15 }
    ];
  } else if (brownRatio > 8) {
    return [
      { label: 'Tomato Early Blight', confidence: 0.83 },
      { label: 'Potato Early Blight', confidence: 0.17 }
    ];
  } else if (yellowRatio > 8) {
    return [
      { label: 'Tomato Leaf Mold', confidence: 0.82 },
      { label: 'Tomato Septoria Leaf Spot', confidence: 0.18 }
    ];
  } else {
    return [
      { label: 'Tomato Late Blight', confidence: 0.80 },
      { label: 'Potato Late Blight', confidence: 0.20 }
    ];
  }
}
