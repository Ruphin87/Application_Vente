import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class CreateAnnouncementScreen extends StatefulWidget {
  const CreateAnnouncementScreen({super.key});

  @override
  State<CreateAnnouncementScreen> createState() =>
      _CreateAnnouncementScreenState();
}

class _CreateAnnouncementScreenState extends State<CreateAnnouncementScreen> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();
  final _quantityController = TextEditingController();
  String _selectedCategory = 'Epices & Aromates';
  String _selectedRegion = 'SAVA';
  String _selectedUnit = 'kg';
  bool _isLoading = false;
  int _currentStep = 0;

  final List<String> _categories = [
    'Epices & Aromates',
    'Fruits Tropicaux',
    'Légumes',
    'Café & Thé',
    'Céréales',
    'Produits Bio',
  ];

  final List<String> _regions = [
    'SAVA', 'Analamanga', 'Atsinanana', 'Boeny',
    'Diana', 'Fitovinany', 'Ihorombe', 'Itasy',
  ];

  final List<String> _units = ['kg', 'tonne', 'carton', 'lot', 'unité'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Créer une annonce',
          style: GoogleFonts.poppins(
              fontSize: 16, fontWeight: FontWeight.w600),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              'Brouillon',
              style: GoogleFonts.poppins(
                  fontSize: 13, color: AppColors.textMedium),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Step indicator
          _buildStepIndicator(),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Description box
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline_rounded,
                            color: AppColors.primary, size: 18),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Partagez vos produits, acceptez les cookies pour une meilleure communauté d\'acheteurs.',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Image upload
                  _buildImageUpload(),

                  const SizedBox(height: 20),

                  // Product name
                  _buildLabel('Nom du produit'),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _titleController,
                    style: GoogleFonts.poppins(
                        fontSize: 13, color: AppColors.textDark),
                    decoration: const InputDecoration(
                      hintText: 'Ex: Vanille Bourbon Grade A',
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Category
                  _buildLabel('Catégorie'),
                  const SizedBox(height: 8),
                  _buildDropdown(
                    value: _selectedCategory,
                    items: _categories,
                    onChanged: (v) =>
                        setState(() => _selectedCategory = v!),
                    icon: Icons.category_outlined,
                  ),

                  const SizedBox(height: 16),

                  // Region
                  _buildLabel('Région'),
                  const SizedBox(height: 8),
                  _buildDropdown(
                    value: _selectedRegion,
                    items: _regions,
                    onChanged: (v) =>
                        setState(() => _selectedRegion = v!),
                    icon: Icons.location_on_outlined,
                  ),

                  const SizedBox(height: 16),

                  // Price & Quantity row
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel('Prix (Ar)'),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _priceController,
                              keyboardType: TextInputType.number,
                              style: GoogleFonts.poppins(
                                  fontSize: 13, color: AppColors.textDark),
                              decoration: const InputDecoration(
                                hintText: '0',
                                prefixText: 'Ar ',
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel('Unité'),
                            const SizedBox(height: 8),
                            _buildDropdown(
                              value: _selectedUnit,
                              items: _units,
                              onChanged: (v) =>
                                  setState(() => _selectedUnit = v!),
                              icon: Icons.straighten_outlined,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Quantity
                  _buildLabel('Quantité disponible'),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _quantityController,
                    keyboardType: TextInputType.number,
                    style: GoogleFonts.poppins(
                        fontSize: 13, color: AppColors.textDark),
                    decoration: InputDecoration(
                      hintText: 'Ex: 100',
                      suffixText: _selectedUnit,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Description
                  _buildLabel('Description du produit'),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _descController,
                    maxLines: 4,
                    style: GoogleFonts.poppins(
                        fontSize: 13, color: AppColors.textDark),
                    decoration: const InputDecoration(
                      hintText:
                          'Décrivez la qualité, la récolte, les certifications...',
                      alignLabelWithHint: true,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Publish button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: _isLoading ? null : _publish,
                      icon: _isLoading
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: Colors.white),
                            )
                          : const Icon(Icons.publish_rounded, size: 20),
                      label: Text(
                        _isLoading
                            ? 'Publication...'
                            : 'Publier maintenant',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 60),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _publish() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Annonce publiée avec succès !',
            style: GoogleFonts.poppins(fontSize: 13),
          ),
          backgroundColor: AppColors.primary,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      Navigator.pop(context);
    }
  }

  Widget _buildStepIndicator() {
    final steps = ['Infos', 'Photos', 'Prix', 'Publier'];
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: List.generate(steps.length, (i) {
          final active = i <= _currentStep;
          return Expanded(
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => setState(() => _currentStep = i),
                  child: Column(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: active ? AppColors.primary : AppColors.divider,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            '${i + 1}',
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color:
                                  active ? Colors.white : AppColors.textLight,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        steps[i],
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: active
                              ? AppColors.primary
                              : AppColors.textLight,
                          fontWeight: active
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                if (i < steps.length - 1)
                  Expanded(
                    child: Container(
                      height: 2,
                      margin: const EdgeInsets.only(bottom: 16),
                      color: i < _currentStep
                          ? AppColors.primary
                          : AppColors.divider,
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildImageUpload() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: AppColors.primary.withOpacity(0.3),
              style: BorderStyle.solid,
              width: 1.5),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add_photo_alternate_outlined,
                    color: AppColors.primary, size: 28),
              ),
              const SizedBox(height: 8),
              Text(
                'Ajouter des photos',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primary,
                ),
              ),
              Text(
                'JPG, PNG — max 5MB',
                style: GoogleFonts.poppins(
                    fontSize: 11, color: AppColors.textLight),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: AppColors.textDark,
      ),
    );
  }

  Widget _buildDropdown({
    required String value,
    required List<String> items,
    required void Function(String?) onChanged,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(12),
        border: const Border.fromBorderSide(BorderSide(color: AppColors.divider)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(Icons.expand_more_rounded,
              color: AppColors.textLight, size: 20),
          style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textDark),
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
