import 'package:flutter/material.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:google_fonts/google_fonts.dart';

// The main function is the entry point of the Flutter application.
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pumpkin Info App',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
      home: const PumpkinInfoPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PumpkinInfoPage extends StatefulWidget {
  const PumpkinInfoPage({super.key});

  static const String routeName = '/PumpkinInfoPage';

  @override
  State<PumpkinInfoPage> createState() => _PumpkinInfoPageState();
}

class _PumpkinInfoPageState extends State<PumpkinInfoPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 12, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              expandedHeight: 220,
              floating: false,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  '',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.5,
                    shadows: [
                      Shadow(
                        blurRadius: 10.0,
                        color: Colors.black.withOpacity(0.5),
                        offset: const Offset(2.0, 2.0),
                      ),
                    ],
                  ),
                ),
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.orange[900]!,
                        Colors.deepOrange[700]!,
                        Colors.orange[500]!,
                      ],
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        top: 0,
                        right: 0,
                        child: Opacity(
                          opacity: 0.1,
                          child: Icon(Icons.local_florist, size: 200, color: Colors.white),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        child: Opacity(
                          opacity: 0.1,
                          child: Icon(Icons.agriculture, size: 150, color: Colors.white),
                        ),
                      ),
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildConditionalImage(
                              'assets/pumpkin.png',
                              width: 150,
                              height: 100,
                              fallback: Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.local_florist,
                                  size: 60,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 25),
                            Text(
                              'Cucurbita pepo || Pumpkin',
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            // The padding has been added here
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              bottom: TabBar(
                controller: _tabController,
                isScrollable: true,
                labelStyle: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
                unselectedLabelStyle: GoogleFonts.poppins(fontSize: 13),
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white.withOpacity(0.3),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white.withOpacity(0.8),
                tabs: const [
                  Tab(icon: Icon(Icons.info, size: 20), text: 'Overview'),
                  Tab(icon: Icon(Icons.nature, size: 20), text: 'Botany'),
                  Tab(icon: Icon(Icons.agriculture, size: 20), text: 'Varieties'),
                  Tab(icon: Icon(Icons.psychology, size: 20), text: 'Cultivation'),
                  Tab(icon: Icon(Icons.eco, size: 20), text: 'Propagation'),
                  Tab(icon: Icon(Icons.shopping_basket, size: 20), text: 'Harvesting'),
                  Tab(icon: Icon(Icons.restaurant, size: 20), text: 'Nutrition'),
                  Tab(icon: Icon(Icons.favorite, size: 20), text: 'Health'),
                  Tab(icon: Icon(Icons.menu_book, size: 20), text: 'Recipes'),
                  Tab(icon: Icon(Icons.health_and_safety, size: 20), text: 'Diseases'),
                  Tab(icon: Icon(Icons.bug_report, size: 20), text: 'Pests'),
                  Tab(icon: Icon(Icons.history, size: 20), text: 'History'),
                ],
              ),
            ),
          ];
        },
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.orange[50]!,
                Colors.orange[100]!,
              ],
            ),
          ),
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildOverviewTab(),
              _buildBotanyTab(),
              _buildVarietiesTab(),
              _buildCultivationTab(),
              _buildPropagationTab(),
              _buildHarvestingTab(),
              _buildNutritionTab(),
              _buildHealthTab(),
              _buildRecipesTab(),
              _buildDiseasesTab(),
              _buildPestsTab(),
              _buildHistoryTab(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildConditionalImage(String imagePath, {
    double width = double.infinity,
    double height = 200,
    Widget? fallback,
  }) {
    // This is a placeholder for asset images. In a real app, you would have these in your assets folder.
    // For this example, we'll return the fallback if a specific image isn't available.
    return fallback ?? const SizedBox.shrink();
  }

  Widget _buildContentCard(String title, String content, String imagePath, {IconData? icon, Color? accentColor}) {
    return Card(
      margin: const EdgeInsets.all(20),
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white,
              (accentColor ?? Colors.orange[100])!.withOpacity(0.3),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: accentColor ?? Colors.orange[600],
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      icon ?? Icons.local_florist,
                      size: 22,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.orange[900],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              Container(
                height: 3,
                width: 60,
                decoration: BoxDecoration(
                  color: accentColor ?? Colors.orange[400],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              
              _buildConditionalImage(
                imagePath,
                height: 200,
              ),
              
              const SizedBox(height: 20),
              SelectableText(
                content,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  height: 1.7,
                  color: Colors.grey[800],
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // TAB 1: OVERVIEW
  Widget _buildOverviewTab() {
    return SingleChildScrollView(
      child: _buildContentCard(
        '🎃 Complete Pumpkin Overview',
        '''
The pumpkin is a cultivar of a squash plant that is most commonly round, with smooth, slightly ribbed skin, and is most often deep yellow to orange in color. The name pumpkin originates from the Greek word "pepon," meaning "large melon."

🌟 Global Significance:
• Symbol of autumn and harvest festivals
• Grown on every continent except Antarctica
• Annual production exceeds 27 million metric tons
• China and India lead global production

💼 Economic Importance:
• Multi-billion dollar global industry
• Widely used in food, from savory to sweet dishes
• Significant processing industry for canned pumpkin and seeds
• A staple for decorative and festive purposes

This versatile gourd is celebrated in cultures worldwide, a testament to its enduring appeal and economic value.
''',
        'assets/pumpkin_plant.jpg',
        icon: Icons.public,
        accentColor: Colors.deepOrange[600],
      ),
    );
  }

  // TAB 2: BOTANY
  Widget _buildBotanyTab() {
    return SingleChildScrollView(
      child: _buildContentCard(
        '🔬 Botanical Characteristics',
        '''
Pumpkins belong to the genus Cucurbita, and their botanical features are distinct and fascinating:

📊 Taxonomic Classification:
Kingdom: Plantae | Order: Cucurbitales
Family: Cucurbitaceae | Genus: Cucurbita
Species: C. pepo (most common), C. maxima, C. moschata

🌿 Plant Morphology:
• Root System: Extensive but shallow, fibrous roots
• Stem: Trailing vines with tendrils
• Leaves: Large, lobed leaves with coarse, hairy texture
• Petioles: Long, hairy, with a distinctive hollow center

🌸 Floral Biology:
• Flower Type: Monoecious with separate male and female flowers on the same plant
• Male Flowers: Appear first, with a slender stem
• Female Flowers: Solitary, with a small, immature pumpkin at the base
• Pollination: Entomophilous (insect-pollinated), primarily by squash bees

Understanding these botanical characteristics is key to successful pumpkin cultivation.
''',
        'assets/pumpkin_flower.jpg',
        icon: Icons.science,
        accentColor: Colors.brown[600],
      ),
    );
  }

  // TAB 3: VARIETIES
  Widget _buildVarietiesTab() {
    return SingleChildScrollView(
      child: _buildContentCard(
        '🌱 Pumpkin Varieties and Types',
        '''
Pumpkins come in a wide range of shapes, sizes, and colors, each suited for a specific purpose:

🥧 Pie/Sugar Pumpkins:
• Small, dense, and sweet flesh
• Ideal for baking and cooking
• Examples: Sugar Pie, Baby Bear, New England Pie

🎨 Ornamental Pumpkins:
• Unique shapes, colors, and textures
• Used for decoration and carving
• Examples: Jack-O'-Lantern, Lumina (white), Cinderella (red/orange)

🥣 Soup/Culinary Pumpkins:
• Large, sweet, and stringy flesh
• Great for soups, stews, and roasted dishes
• Examples: Connecticut Field, Autumn Gold

The diversity in pumpkin varieties makes them suitable for a multitude of culinary and decorative uses.
''',
        'assets/pumpkin_varieties.jpg',
        icon: Icons.agriculture,
        accentColor: Colors.orange[600],
      ),
    );
  }

  // TAB 4: CULTIVATION
  Widget _buildCultivationTab() {
    return SingleChildScrollView(
      child: _buildContentCard(
        '🌾 Advanced Cultivation Techniques',
        '''
Modern pumpkin cultivation has adopted advanced techniques to maximize yield and fruit quality:

🌱 Soil Management:
• Well-drained, fertile soil with a pH of 6.0-6.8
• Raised beds for improved drainage and warmth
• Soil amendments with compost or well-rotted manure

💧 Water Management:
• Consistent watering, especially during flowering and fruiting
• Drip irrigation to prevent foliar diseases
• Mulching to retain soil moisture and suppress weeds

🌿 Training Systems:
• Trellising for small vining varieties to save space
• Pruning to manage vine growth and concentrate energy on fruit
• Proper spacing to ensure air circulation

These techniques help growers produce high-quality pumpkins efficiently and sustainably.
''',

        'assets/pumpkin_cultivation.jpg',
        icon: Icons.engineering,
        accentColor: Colors.deepOrange[800],
      ),
    );
  }

  // TAB 5: PROPAGATION
  Widget _buildPropagationTab() {
    return SingleChildScrollView(
      child: _buildContentCard(
        '🌱 Propagation Methods and Techniques',
        '''
Pumpkin propagation is primarily done through seeds, with careful management to ensure a high success rate:

🌱 Seed Propagation:
• Direct sowing after the last frost date
• Seed viability: 4-6 years in cool, dry conditions
• Germination temperature: 21-32°C (70-90°F)
• Plant seeds 1 inch deep in hills or rows

🏡 Nursery Management:
• Starting seeds indoors 3-4 weeks before transplanting
• Using peat pots or soil blocks to minimize root disturbance
• Hardening off seedlings before transplanting outdoors

Advanced propagation techniques lead to healthy and vigorous pumpkin plants.
''',
        'assets/pumpkin_seedlings.jpg',
        icon: Icons.eco,
        accentColor: Colors.orange[400],
      ),
    );
  }

  // TAB 6: HARVESTING
  Widget _buildHarvestingTab() {
    return SingleChildScrollView(
      child: _buildContentCard(
        '📦 Harvesting and Post-Harvest Management',
        '''
Proper harvesting and handling are essential for extending pumpkin shelf life and quality:

🎯 Harvesting Indicators:
• Color: Deep, uniform orange color for most varieties
• Rind: Hard and firm to the touch
• Stem: Dry, woody, and starting to shrivel
• Sound: A hollow sound when tapped gently

⚡ Harvesting Techniques:
• Cut the stem with a sharp knife, leaving a few inches attached
• Do not carry pumpkins by the stem, as it can break
• Handle with care to avoid bruising and blemishes

📦 Post-Harvest Handling:
• Cure pumpkins in the sun for 10-14 days at 27-32°C (80-90°F)
• This hardens the skin and improves storage life
• Store in a cool, dry place with good air circulation

Proper post-harvest management ensures pumpkins are ready for use, decoration, or sale.
''',
        'assets/pumpkin_harvest.jpg',
        icon: Icons.shopping_basket,
        accentColor: Colors.yellow[600],
      ),
    );
  }

  // TAB 7: NUTRITION
  Widget _buildNutritionTab() {
    return SingleChildScrollView(
      child: _buildContentCard(
        '🍎 Nutritional Composition and Value',
        '''
Pumpkins are low in calories but rich in vitamins, minerals, and antioxidants:

📊 Macronutrient Profile (per 100g cooked, boiled, drained, without salt):
• Water Content: 94.6g
• Energy: 20 kcal
• Protein: 0.72g
• Carbohydrate: 4.9g
• Fiber: 1.1g
• Sugars: 2.0g

💊 Vitamin Content:
• Vitamin A: 8,513 IU (170% RDI)
• Vitamin C: 5.7mg (9% RDI)
• Vitamin E: 1.06mg (5% RDI)

⚡ Mineral Content:
• Potassium: 290mg (8% RDI)
• Iron: 0.7mg (4% RDI)
• Magnesium: 9mg (2% RDI)

🌟 Nutritional Benefits:
• Excellent source of beta-carotene, which the body converts to vitamin A
• Supports eye health, immune function, and skin health
• High fiber content aids digestion
• Low glycemic index, suitable for many diets

Pumpkins are a nutrient-dense food that can be a healthy addition to any meal plan.
''',
        'assets/pumpkin_nutrition.jpg',
        icon: Icons.restaurant,
        accentColor: Colors.red[600],
      ),
    );
  }

  // TAB 8: HEALTH
  Widget _buildHealthTab() {
    return SingleChildScrollView(
      child: _buildContentCard(
        '❤️ Health Benefits and Medicinal Uses',
        '''
Pumpkins offer numerous health benefits, supported by their rich nutrient and antioxidant profile:

👀 Eye Health:
• Rich in beta-carotene, lutein, and zeaxanthin
• Protects against age-related macular degeneration and cataracts

🛡️ Immune System Support:
• High levels of Vitamin A and C
• Antioxidants fight free radicals and support immune cell function

❤️ Cardiovascular Health:
• Potassium helps regulate blood pressure
• Fiber content lowers cholesterol levels
• Low sodium content benefits heart health

🎗️ Cancer Prevention:
• Beta-carotene and other antioxidants may reduce risk of certain cancers
• Fights oxidative stress and inflammation

Pumpkins are a powerful superfood that can contribute to overall well-being.
''',
        'assets/pumpkin_health.jpg',
        icon: Icons.favorite,
        accentColor: Colors.pink[600],
      ),
    );
  }

  // TAB 9: RECIPES
  Widget _buildRecipesTab() {
    return SingleChildScrollView(
      child: _buildContentCard(
        '🍽️ Culinary Uses and Recipes',
        '''
Pumpkins are incredibly versatile in the kitchen, from sweet to savory dishes:

🥧 Baked Goods:
• Pumpkin pie, bread, muffins, and cookies
• Pumpkin spice lattes and other beverages

🥣 Savory Dishes:
• Pumpkin soup, chili, and risotto
• Roasted pumpkin with herbs and spices
• Curry with pumpkin and coconut milk

🌍 International Cuisine:
• Italy: Gnocchi di zucca (pumpkin gnocchi)
• India: Kaddu ki sabzi (pumpkin curry)
• Middle East: Kebbet laban (yogurt stew with pumpkin)

The seeds (pepitas) are also edible and nutritious, perfect for roasting and snacking.
''',
        'assets/pumpkin_recipes.jpg',
        icon: Icons.menu_book,
        accentColor: Colors.brown[600],
      ),
    );
  }

  // TAB 10: DISEASES
  Widget _buildDiseasesTab() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(20),
            elevation: 5,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white,
                    Colors.red[100]!,
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.red[600],
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.health_and_safety, size: 24, color: Colors.white),
                        ),
                        const SizedBox(width: 15),
                        Text(
                          '🛡️ Comprehensive Disease Management',
                          style: GoogleFonts.poppins(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: Colors.red[900],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    
                    _buildConditionalImage(
                      'assets/pumpkin_diseases.jpg',
                      height: 200,
                    ),
                    
                    const SizedBox(height: 20),
                    
                    _buildDiseaseCategory(
                      '🍄 Fungal Diseases',
                      [
                        _buildDiseaseItem('Powdery Mildew', 'White, powdery spots on leaves', 'Fungicide sprays, proper spacing'),
                        _buildDiseaseItem('Fusarium Crown Rot', 'Wilting, yellowing, cankers on stem', 'Crop rotation, well-drained soil'),
                      ],
                      Colors.orange[100]!,
                    ),

                    _buildDiseaseCategory(
                      '🦠 Viral Diseases',
                      [
                        _buildDiseaseItem('Mosaic Viruses', 'Mottled, distorted leaves, stunted growth', 'Aphid control, resistant varieties'),
                        _buildDiseaseItem('Squash Leaf Curl Virus', 'Leaf curling, yellowing', 'Whitefly control'),
                      ],
                      Colors.blue[100]!,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiseaseCategory(String title, List<Widget> diseases, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.grey[800],
            ),
          ),
          const SizedBox(height: 12),
          ...diseases,
        ],
      ),
    );
  }

  Widget _buildDiseaseItem(String name, String symptoms, String management) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.red[700],
            ),
          ),
          const SizedBox(height: 6),
          Text('🩺 Symptoms: $symptoms', 
            style: GoogleFonts.poppins(fontSize: 16, height: 1.4)),
          const SizedBox(height: 4),
          Text('🛠️ Management: $management', 
            style: GoogleFonts.poppins(fontSize: 16, height: 1.4)),
        ],
      ),
    );
  }

  // TAB 11: PESTS
  Widget _buildPestsTab() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(20),
            elevation: 5,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white,
                    Colors.yellow[50]!,
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.yellow[600],
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.bug_report, size: 24, color: Colors.white),
                        ),
                        const SizedBox(width: 15),
                        Text(
                          '🐛 Integrated Pest Management',
                          style: GoogleFonts.poppins(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: Colors.yellow[900],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    
                    _buildConditionalImage(
                      'assets/pumpkin_pests.jpg',
                      height: 200,
                    ),
                    
                    const SizedBox(height: 20),
                    
                    _buildPestCategory('🦟 Insects', [
                      _buildPestItem('Squash Vine Borer', 'Wilting vines, sawdust-like frass', 'Remove borers, crop rotation, trap crops'),
                      _buildPestItem('Squash Bugs', 'Yellowing leaves, egg clusters on underside', 'Hand-pick bugs, remove plant debris'),
                      _buildPestItem('Aphids', 'Sap-sucking, distorted leaves, sticky honeydew', 'Neem oil, beneficial insects like ladybugs'),
                    ]),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPestCategory(String title, List<Widget> pests) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 12),
          ...pests,
        ],
      ),
    );
  }

  Widget _buildPestItem(String name, String damage, String control) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.yellow[50],
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.yellow[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.orange[700],
            ),
          ),
          const SizedBox(height: 6),
          Text('💥 Damage: $damage', 
            style: GoogleFonts.poppins(fontSize: 16, height: 1.4)),
          const SizedBox(height: 4),
          Text('🛡️ Control: $control', 
            style: GoogleFonts.poppins(fontSize: 16, height: 1.4)),
        ],
      ),
    );
  }

  // TAB 12: HISTORY
  Widget _buildHistoryTab() {
    return SingleChildScrollView(
      child: _buildContentCard(
        '📜 Historical Development and Evolution',
        '''
Pumpkins have a long and storied history, deeply intertwined with human civilization and agriculture:

🏺 Ancient Origins:
• Originates in North America, with the oldest seeds found in Mexico dating back to 7000 BCE.
• Native American tribes cultivated pumpkins for food, medicine, and fiber.
• Mentioned in early colonial writings, becoming a key food source for settlers.

🏛️ European Adoption:
• Explorers brought pumpkins back to Europe from the New World in the 16th century.
• Initially viewed with suspicion, they were eventually embraced for their versatility.
• Their use in pies and other dishes became a Thanksgiving tradition.

🚀 Modern Era:
• Scientific breeding programs in the 20th century developed new varieties.
• Cultivation techniques have been modernized to meet global demand for both food and ornamental purposes.

The pumpkin's journey from a wild squash to a global culinary and cultural icon is a remarkable story of adaptation and appreciation.
''',
        'assets/pumpkin_history.jpg',
        icon: Icons.history,
        accentColor: Colors.deepPurple[600],
      ),
    );
  }
}
