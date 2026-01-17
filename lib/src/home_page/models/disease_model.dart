import 'package:hive/hive.dart';

part 'disease_model.g.dart';

@HiveType(typeId: 0)
class Disease extends HiveObject {
  @HiveField(0)
  final String name;

  @HiveField(1)
  late String possibleCauses;

  @HiveField(2)
  late String possibleSolution;

  @HiveField(3)
  late String imagePath;

  @HiveField(4)
  late DateTime dateTime;

  Disease({required this.name, required this.imagePath}) {
    dateTime = DateTime.now();

    switch (name) {
      case "Pepper Bell Bacterial Spot":
        possibleCauses =
            "Caused by Xanthomonas bacteria, spread through splashing rain.";
        possibleSolution =
            "Spray early and often. Use copper and Mancozeb sprays.";
        break;

      case "Pepper Bell Healthy":
        possibleCauses = "Crops are okay.";
        possibleSolution = "N/A";
        break;

      case "Potato Early Blight":
        possibleCauses =
            "The fungus Alternaria solani, high humidity and long periods of leaf wetness.";
        possibleSolution =
            "Maintaining optimum growing conditions: proper fertilization, irrigation, and pests management.";
        break;

      case "Potato Healthy":
        possibleCauses = "Crops are okay.";
        possibleSolution = "N/A";
        break;

      case "Potato Late Blight":
        possibleCauses =
            "Occurs in humid regions with temperatures ranging between 4 and 29 °C.";
        possibleSolution =
            "Eliminating cull piles and volunteer potatoes, using proper harvesting and storage practices, and applying fungicides when necessary.";
        break;

      case "Tomato Bacterial Spot":
        possibleCauses =
            "Xanthomonas bacteria which can be introduced into a garden on contaminated seed and transplants, which may or may not show symptoms.";
        possibleSolution =
            "Remove symptomatic plants from the field or greenhouse to prevent the spread of bacteria to healthy plants.";
        break;

      case "Tomato Early Blight":
        possibleCauses =
            "The fungus Alternaria solani, high humidity and long periods of leaf wetness.";
        possibleSolution =
            "Maintaining optimum growing conditions: proper fertilization, irrigation, and pests management.";
        break;

      case "Tomato Healthy":
        possibleCauses = "Crops are okay.";
        possibleSolution = "N/A";
        break;

      case "Tomato Late Blight":
        possibleCauses = "Caused by the water mold Phytophthora infestans.";
        possibleSolution = "Timely application of fungicide";
        break;

      case "Tomato Leaf Mold":
        possibleCauses = "High relative humidity (greater than 85%).";
        possibleSolution =
            "Growing leaf mold resistant varieties, use drip irrigation to avoid watering foliage.";
        break;

      case "Tomato Septoria Leaf Spot":
        possibleCauses =
            "It is a fungus and spreads by spores most rapidly in wet or humid weather. Attacks plants in the nightshade family, and can be harbored on weeds within this family.";
        possibleSolution =
            "Remove infected leaves immediately, use organic fungicide options.";
        break;

      case "Tomato Spotted Spider Mites":
        possibleCauses =
            "Spider mite feeding on leaves during hot and dry conditions.";
        possibleSolution =
            "Aiming a hard stream of water at infested plants to knock spider mites off the plants. Also use of insecticidal soaps, horticultural oils.";
        break;

      case "Tomato Target Spot":
        possibleCauses =
            "The fungus Corynespora cassiicola which spreads to plants.";
        possibleSolution =
            "Planting resistant varieties, keeping farms free from weeds.";
        break;

      case "Tomato Mosaic Virus":
        possibleCauses =
            "Spread by aphids and other insects, mites, fungi, nematodes, and contact; pollen and seeds can carry the infection as well.";
        possibleSolution =
            "No cure for infected plants, remove all infected plants and destroy them.";
        break;

      case "Tomato Yellow Leaf Curl Virus":
        possibleCauses =
            "Physically spread plant-to-plant by the silverleaf whitefly.";
        possibleSolution =
            "Chemical control: Imidacloprid should be sprayed on the entire plant and below the leaves.";
        break;

      case "Healthy Leaf":
        possibleCauses = "Plant is healthy with no disease detected.";
        possibleSolution =
            "Continue regular maintenance: proper watering, fertilization, and sunlight exposure.";
        break;

      case "Leaf Spot (Brown Spot)":
        possibleCauses =
            "Caused by fungal pathogens (Alternaria, Bipolaris, or Septoria). Spreads through water splash, high humidity, and poor air circulation.";
        possibleSolution =
            "Remove infected leaves, improve air circulation, avoid overhead watering, apply fungicide (copper or sulfur-based), and maintain proper plant spacing.";
        break;

      case "Rust Disease (Yellow Rust)":
        possibleCauses =
            "Caused by rust fungi (Puccinia species). Thrives in cool, wet conditions with morning dew. Spreads through spores in the air.";
        possibleSolution =
            "Remove infected leaves, apply sulfur or phosphite fungicides, improve air circulation, avoid overhead watering, and plant resistant varieties.";
        break;

      case "Bacterial Leaf Blight":
        possibleCauses =
            "Caused by bacterial pathogens (Xanthomonas species). Spreads through water splash, contaminated tools, and infected seeds.";
        possibleSolution =
            "Remove infected plant parts, use copper bactericide, avoid overhead watering, sanitize tools, use disease-free seeds, and practice crop rotation.";
        break;

      case "Powdery Mildew":
        possibleCauses =
            "Caused by powdery mildew fungi (Erysiphe species). Favors warm days, cool nights, and high humidity. Can develop in dry conditions too.";
        possibleSolution =
            "Apply sulfur or potassium bicarbonate fungicides, improve air circulation, reduce humidity, remove infected leaves, and plant resistant varieties.";
        break;

      case "Mild Disease Infection":
        possibleCauses =
            "Early stage of fungal or bacterial infection with minimal visible symptoms.";
        possibleSolution =
            "Monitor closely, improve growing conditions, apply preventive fungicide, ensure good air circulation, and remove any visible infected leaves.";
        break;

      case "Moderate Disease":
        possibleCauses =
            "Progressive disease infection affecting multiple areas of the leaf.";
        possibleSolution =
            "Apply appropriate fungicide or bactericide based on disease type, prune infected leaves, improve plant nutrition, ensure proper drainage, and isolate from other plants.";
        break;

      case "Severe Disease":
        possibleCauses =
            "Advanced disease infection with extensive damage to leaf tissue.";
        possibleSolution =
            "Consider removing the entire plant to prevent spread to other plants, apply strong fungicide treatments, improve overall plant health, and ensure proper quarantine procedures.";
        break;

      case "Early Infection":
        possibleCauses = "Initial stages of disease development on the leaf.";
        possibleSolution =
            "Start preventive treatment immediately with appropriate fungicide, increase air circulation, reduce watering frequency, and monitor daily for disease progression.";
        break;

      case "Fungal Infection":
        possibleCauses =
            "Caused by various fungal species. Develops in humid conditions with poor air circulation.";
        possibleSolution =
            "Apply fungicide (copper, sulfur, or azoxystrobin), improve air circulation, reduce humidity, prune affected leaves, and avoid overhead watering.";
        break;

      // Apple diseases
      case "Apple Healthy":
        possibleCauses = "Crops are okay.";
        possibleSolution = "N/A";
        break;

      case "Apple Scab":
        possibleCauses =
            "Caused by Venturia inaequalis fungus. Thrives in cool, wet conditions during spring and early summer.";
        possibleSolution =
            "Use resistant varieties, apply sulfur or captan fungicides, remove fallen leaves, improve air circulation, and maintain proper tree spacing.";
        break;

      case "Apple Rust":
        possibleCauses =
            "Caused by Gymnosporangium species fungi. Requires alternate hosts (cedar or juniper trees) to complete lifecycle.";
        possibleSolution =
            "Remove alternate hosts when possible, apply sulfur fungicides, prune affected branches, improve air circulation, and use resistant varieties.";
        break;

      case "Apple Powdery Mildew":
        possibleCauses =
            "Caused by Podosphaera leucotricha. Favors warm days and cool nights with moderate humidity.";
        possibleSolution =
            "Apply sulfur, potassium bicarbonate, or myclobutanil, improve air circulation, remove infected leaves, and ensure adequate spacing between trees.";
        break;

      // Grape diseases
      case "Grape Healthy":
        possibleCauses = "Crops are okay.";
        possibleSolution = "N/A";
        break;

      case "Grape Powdery Mildew":
        possibleCauses =
            "Caused by Erysiphe necator fungus. Develops in warm, dry conditions and affects young leaves.";
        possibleSolution =
            "Apply sulfur or potassium bicarbonate fungicides, improve air circulation by pruning, avoid dense canopy, and apply preventive sprays early in season.";
        break;

      case "Grape Downy Mildew":
        possibleCauses =
            "Caused by Plasmopara viticola. Requires wet conditions and spreads through water splash.";
        possibleSolution =
            "Apply copper fungicides, improve drainage and air circulation, avoid overhead watering, remove affected leaves, and thin canopy for better air flow.";
        break;

      case "Grape Leaf Blight":
        possibleCauses =
            "Caused by fungal pathogens. Develops in humid conditions with poor air circulation.";
        possibleSolution =
            "Remove infected leaves immediately, apply fungicide (mancozeb or captan), improve air circulation, reduce humidity, and maintain proper vine spacing.";
        break;

      // Wheat diseases
      case "Wheat Healthy":
        possibleCauses = "Crops are okay.";
        possibleSolution = "N/A";
        break;

      case "Wheat Leaf Rust":
        possibleCauses =
            "Caused by Puccinia triticina fungus. Spreads rapidly in warm, wet conditions.";
        possibleSolution =
            "Use resistant varieties, apply propiconazole or azoxystrobin fungicides, spray early at first sign, proper crop rotation, and remove volunteer wheat.";
        break;

      case "Wheat Stem Rust":
        possibleCauses =
            "Caused by Puccinia graminis. Requires cool nights and warm days with moisture.";
        possibleSolution =
            "Plant resistant varieties, apply timely fungicide sprays, avoid susceptible cultivars, proper crop rotation, and eliminate alternate hosts (barberry).";
        break;

      case "Wheat Powdery Mildew":
        possibleCauses =
            "Caused by Blumeria graminis. Develops in crowded stands with poor air circulation.";
        possibleSolution =
            "Apply sulfur or triazole fungicides, increase plant spacing, avoid excess nitrogen, ensure proper drainage, and plant resistant varieties.";
        break;

      // Corn diseases
      case "Corn Healthy":
        possibleCauses = "Crops are okay.";
        possibleSolution = "N/A";
        break;

      case "Corn Common Rust":
        possibleCauses =
            "Caused by Puccinia sorghi fungus. Spreads by airborne spores in warm, humid conditions.";
        possibleSolution =
            "Plant resistant hybrids, apply azoxystrobin or propiconazole, adequate crop rotation, timely fungicide application, and remove infected residue.";
        break;

      case "Corn Southern Leaf Blight":
        possibleCauses =
            "Caused by Bipolaris maydis. Thrives in warm, humid conditions with susceptible corn varieties.";
        possibleSolution =
            "Use resistant varieties, apply mancozeb or pyraclostrobin fungicides, crop rotation, proper sanitation, and avoid continuous corn cultivation.";
        break;

      case "Corn Gray Leaf Spot":
        possibleCauses =
            "Caused by Cercospora zeae-maydis. Develops in warm, wet conditions and spreads through rainfall.";
        possibleSolution =
            "Apply azoxystrobin or pyraclostrobin fungicides, use resistant hybrids, proper field sanitation, crop rotation, and reduce plant density.";
        break;

      // Strawberry diseases
      case "Strawberry Healthy":
        possibleCauses = "Crops are okay.";
        possibleSolution = "N/A";
        break;

      case "Strawberry Leaf Scorch":
        possibleCauses =
            "Caused by Diplocarpon earlianum fungus. Develops in cool, wet spring conditions.";
        possibleSolution =
            "Remove infected leaves, apply fungicide (copper or sulfur), improve air circulation, avoid overhead watering, and plant resistant varieties.";
        break;

      case "Strawberry Angular Leaf Spot":
        possibleCauses =
            "Caused by Xanthomonas fragariae bacteria. Spreads through water splash and infected runners.";
        possibleSolution =
            "Remove infected plants, use disease-free runner plants, avoid overhead watering, apply copper fungicide, and maintain proper spacing for air flow.";
        break;

      // Watermelon diseases
      case "Watermelon Healthy":
        possibleCauses = "Crops are okay.";
        possibleSolution = "N/A";
        break;

      case "Watermelon Anthracnose":
        possibleCauses =
            "Caused by Colletotrichum species fungi. Develops in warm, humid conditions with fruit close to soil.";
        possibleSolution =
            "Apply mancozeb or azoxystrobin fungicides, improve drainage, reduce irrigation on foliage, proper plant spacing, and remove affected fruits.";
        break;

      case "Watermelon Gummy Stem Blight":
        possibleCauses =
            "Caused by Didymella bryoniae fungus. Thrives in cool, wet conditions and spreads through water splash.";
        possibleSolution =
            "Apply copper fungicide early, improve air circulation, avoid overhead irrigation, proper crop rotation, and use disease-free seeds.";
        break;

      // Cucumber diseases
      case "Cucumber Healthy":
        possibleCauses = "Crops are okay.";
        possibleSolution = "N/A";
        break;

      case "Cucumber Powdery Mildew":
        possibleCauses =
            "Caused by Podosphaera xanthii fungus. Develops in warm, dry conditions with moderate humidity.";
        possibleSolution =
            "Apply sulfur or potassium bicarbonate, improve air circulation, reduce humidity, apply preventive sprays, and use resistant varieties.";
        break;

      case "Cucumber Anthracnose":
        possibleCauses =
            "Caused by Colletotrichum orbiculare fungus. Spreads through water splash in warm, wet conditions.";
        possibleSolution =
            "Use disease-free seeds, apply mancozeb fungicide, avoid overhead watering, proper spacing, crop rotation, and remove infected fruits.";
        break;

      // Citrus diseases
      case "Citrus Healthy":
        possibleCauses = "Crops are okay.";
        possibleSolution = "N/A";
        break;

      case "Citrus Black Spot":
        possibleCauses =
            "Caused by Phyllosticta citricarpa fungus. Affects fruit during rainy season.";
        possibleSolution =
            "Apply copper fungicide, improve drainage and air circulation, remove infected fruit, proper sanitization, and use resistant rootstocks.";
        break;

      case "Citrus Canker":
        possibleCauses =
            "Caused by Xanthomonas citri bacteria. Spreads through water splash, insects, and contaminated tools.";
        possibleSolution =
            "Use disease-free nursery stock, remove infected branches, apply copper bactericide, avoid overhead irrigation, proper sanitation, and control insect vectors.";
        break;

      // Rice diseases
      case "Rice Healthy":
        possibleCauses = "Crops are okay.";
        possibleSolution = "N/A";
        break;

      case "Rice Blast":
        possibleCauses =
            "Caused by Magnaporthe oryzae fungus. Develops in cool, wet conditions with high nitrogen fertilization.";
        possibleSolution =
            "Use resistant varieties, apply azoxystrobin or triazole fungicides, reduce excess nitrogen, improve drainage, and maintain proper plant spacing.";
        break;

      case "Rice Brown Spot":
        possibleCauses =
            "Caused by Bipolaris oryzae fungus. Develops under stress conditions and poor crop management.";
        possibleSolution =
            "Improve field drainage, balance nitrogen fertilization, apply mancozeb fungicide, use resistant varieties, and proper crop rotation.";
        break;

      default:
        possibleCauses = "N/A";
        possibleSolution = "N/A";
        break;
    }
  }
}
