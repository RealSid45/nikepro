import 'package:flutter/material.dart';

void showSortFilterBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => SortFilterBottomSheet(),
  );
}

class SortFilterBottomSheet extends StatefulWidget {
  const SortFilterBottomSheet({Key? key}) : super(key: key);

  @override
  State<SortFilterBottomSheet> createState() => _SortFilterBottomSheetState();
}

class _SortFilterBottomSheetState extends State<SortFilterBottomSheet> {
  String selectedSort = 'Featured';

  Set<String> selectedGender = {};

  Set<String> selectedKids = {};

  Set<String> selectedColors = {};

  Set<String> selectedBrands = {};

  Set<String> selectedSports = {};

  Set<String> selectedBestFor = {};

  Set<String> selectedTechnology = {};

  final List<Map<String, dynamic>> colors = [
    {'name': 'Purple', 'color': Color(0xFF6B46C1)},
    {'name': 'Black', 'color': Colors.black},
    {'name': 'Red', 'color': Colors.red},
    {'name': 'Blue', 'color': Colors.blue},
    {'name': 'White', 'color': Colors.white},
    {'name': 'Brown', 'color': Color(0xFF8B4513)},
    {'name': 'Green', 'color': Colors.green},
    {'name': 'Grey', 'color': Colors.grey},
    {'name': 'Pink', 'color': Colors.pink},
  ];

  void _clearAll() {
    setState(() {
      selectedSort = 'Featured';
      selectedGender.clear();
      selectedKids.clear();
      selectedColors.clear();
      selectedBrands.clear();
      selectedSports.clear();
      selectedBestFor.clear();
      selectedTechnology.clear();
    });
  }

  void _applyFilters() {
    Navigator.pop(context, {
      'sort': selectedSort,
      'gender': selectedGender,
      'kids': selectedKids,
      'colors': selectedColors,
      'brands': selectedBrands,
      'sports': selectedSports,
      'bestFor': selectedBestFor,
      'technology': selectedTechnology,
    });
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Sort & Filter",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close, size: 24),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: EdgeInsets.only(bottom: 100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSortBySection(),
                      Divider(height: 1),
                      _buildGenderSection(),
                      Divider(height: 1),
                      _buildKidsSection(),
                      Divider(height: 1),
                      _buildColorSection(),
                      Divider(height: 1),
                      _buildBrandSection(),
                      Divider(height: 1),
                      _buildSportsSection(),
                      Divider(height: 1),
                      _buildBestForSection(),
                      Divider(height: 1),
                      _buildTechnologySection(),
                    ],
                  ),
                ),
              ),

              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: Offset(0, -2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _clearAll,
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          side: BorderSide(color: Colors.black),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text(
                          "Clear All",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _applyFilters,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          padding: EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text(
                          "Apply",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSortBySection() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Sort By",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          _buildRadioOption('Featured'),
          _buildRadioOption('Newest'),
          _buildRadioOption('Price: Low-High'),
          _buildRadioOption('Price: High-Low'),
        ],
      ),
    );
  }

  Widget _buildRadioOption(String value) {
    return RadioListTile<String>(
      value: value,
      groupValue: selectedSort,
      onChanged: (val) => setState(() => selectedSort = val!),
      title: Text(value, style: TextStyle(fontSize: 15)),
      contentPadding: EdgeInsets.zero,
      activeColor: Colors.black,
    );
  }

  Widget _buildGenderSection() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Gender",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          _buildCheckbox('Men', selectedGender),
          _buildCheckbox('Women', selectedGender),
          _buildCheckbox('Unisex', selectedGender),
        ],
      ),
    );
  }

  Widget _buildKidsSection() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Kids",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          _buildCheckbox('Boys', selectedKids),
          _buildCheckbox('Girls', selectedKids),
        ],
      ),
    );
  }

  Widget _buildColorSection() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Colour",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: colors.map((colorData) {
              final isSelected = selectedColors.contains(colorData['name']);
              return GestureDetector(
                onTap: () {
                  setState(() {
                    if (isSelected) {
                      selectedColors.remove(colorData['name']);
                    } else {
                      selectedColors.add(colorData['name']);
                    }
                  });
                },
                child: Column(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: colorData['color'],
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected ? Colors.black : Colors.grey.shade300,
                          width: isSelected ? 3 : 1,
                        ),
                      ),
                      child: colorData['name'] == 'White'
                          ? Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                      )
                          : null,
                    ),
                    SizedBox(height: 4),
                    Text(
                      colorData['name'],
                      style: TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildBrandSection() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Brand",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          _buildCheckbox('Nike Sportswear', selectedBrands),
          _buildCheckbox('Jordan', selectedBrands),
          _buildCheckbox('NikeLab', selectedBrands),
          _buildCheckbox('ACG', selectedBrands),
          TextButton(
            onPressed: () {},
            child: Text("+ More", style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }

  Widget _buildSportsSection() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Sports",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          _buildCheckbox('Lifestyle', selectedSports),
          _buildCheckbox('Running', selectedSports),
          _buildCheckbox('Training & Gym', selectedSports),
          _buildCheckbox('Football', selectedSports),
          TextButton(
            onPressed: () {},
            child: Text("+ More", style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }

  Widget _buildBestForSection() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Best For",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          _buildCheckbox('Winter Wear', selectedBestFor),
        ],
      ),
    );
  }

  Widget _buildTechnologySection() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Technology",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          _buildCheckbox('Nike ReactX', selectedTechnology),
          _buildCheckbox('Nike Max Air', selectedTechnology),
          _buildCheckbox('Nike Air', selectedTechnology),
          _buildCheckbox('Nike React', selectedTechnology),
          TextButton(
            onPressed: () {},
            child: Text("+ More", style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckbox(String label, Set<String> selectedSet) {
    return CheckboxListTile(
      value: selectedSet.contains(label),
      onChanged: (val) {
        setState(() {
          if (val == true) {
            selectedSet.add(label);
          } else {
            selectedSet.remove(label);
          }
        });
      },
      title: Text(label, style: TextStyle(fontSize: 15)),
      contentPadding: EdgeInsets.zero,
      activeColor: Colors.black,
      controlAffinity: ListTileControlAffinity.leading,
    );
  }
}

