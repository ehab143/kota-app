// import 'package:flutter/material.dart';
// import 'package:popover/popover.dart';

// import 'custom_menu_view_item.dart';

// class ShowMenuSouces extends StatelessWidget {
//   const ShowMenuSouces({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//     //   width: 320,
//     //   height: 52,
//     //   decoration: BoxDecoration(color: Colors.black),

//     //   child: Padding(
//     //     padding: const EdgeInsets.only(left: 16, right: 5),
//     //     child: Row(
//     //       children: [
//     //         Text(
//     //           'Select Souce',
//     //           style: TextStyle(
//     //             fontSize: 15,
//     //             fontWeight: FontWeight.bold,
//     //             color: Colors.white,
//     //           ),
//     //         ),
//     //         Spacer(),
//     //         Container(
//     //           height: 40,
//     //           width: 40,
//     //           decoration: BoxDecoration(
//     //             borderRadius: BorderRadius.circular(5),
//     //             color: Colors.white,
//     //           ),
//     //           child: Image.asset('assets/images/souceImage.png'),
//     //         ),

//     //         IconButton(
//     //           onPressed: () {
//     //             showPopover(
//     //               direction: PopoverDirection.bottom,
//     //               context: context,
//     //               bodyBuilder: (context) => CustomMenuViewItem(),
//     //             );
//     //           },
//     //           icon: Icon(
//     //             Icons.keyboard_arrow_down,
//     //             color: Colors.white,
//     //             size: 40,
//     //           ),
//     //         ),
//     //       ],
//     //     ),
//     //   ),
//     );
//   }
// }
import 'package:flutter/material.dart';

import 'custom_navigation_buttons.dart';
import 'custom_price_widget.dart';

class SauceDrinkSelector extends StatefulWidget {
  const SauceDrinkSelector({Key? key}) : super(key: key);

  @override
  _SauceDrinkSelectorState createState() => _SauceDrinkSelectorState();
}

class _SauceDrinkSelectorState extends State<SauceDrinkSelector> {
  bool _sauceSelected = false;
  bool _isMenuOpen = false;
  String? _selectedSauce;

  bool _isSelectingDrink = false;
  String? _selectedDrink;

  final Map<String, String> _prices = {
    'Tomato Sauce': 'FREE',
    'BBQ Sauce': '+R4.00',
    'Chakalaka Sauce': '+R2.00',
  };

  final Map<String, double> _drinkPrices = {
    '330ml Coke buddy': 15.00,
    '330ml Sprite buddy': 12.00,
    '330ml cokac buddy': 13.00,
  };

  final Map<String, String> _drinkImages = {
    '330ml Coke buddy': 'assets/images/coka.png',
    '330ml Sprite buddy': 'assets/images/sprite.png',
    '330ml cokac buddy': 'assets/images/cokac.png',
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildSauceSection(context),
        const SizedBox(height: 16),
        _buildDrinkSection(),
        const SizedBox(height: 100),
        CustomPriceWidget(),
        SizedBox(height: 24),
        CustomNaviagationButtons(isDrinkSelected: _selectedDrink != null),
      ],
    );
  }

  Widget _buildSauceSection(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              setState(() {
                _isMenuOpen = !_isMenuOpen;
                _isSelectingDrink = false;
                if (_isMenuOpen) {
                  _sauceSelected = false;
                }
              });
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Select Souce',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Row(
                    children: [
                      if (_selectedSauce != null && !_isMenuOpen)
                        Text(
                          _selectedSauce!,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      const SizedBox(width: 8),
                      if (!_isMenuOpen && _sauceSelected)
                        Image.asset(
                          'assets/images/souceImage.png',
                          height: 24,
                          width: 24,
                        ),
                      const SizedBox(width: 8),
                      Icon(
                        _isMenuOpen
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: Colors.black54,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          if (_isMenuOpen) ...[
            const Divider(height: 1, color: Colors.grey),
            ..._prices.keys.map((sauce) {
              return InkWell(
                onTap: () {
                  setState(() {
                    _selectedSauce = sauce;
                    _isMenuOpen = false;
                    _sauceSelected = true;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(sauce),
                      Text(
                        _prices[sauce]!,
                        style: TextStyle(
                          color: sauce == 'Tomato Sauce'
                              ? Colors.green
                              : Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ],
        ],
      ),
    );
  }

  Widget _buildDrinkSection() {
    if (_isSelectingDrink) {
      return _buildDrinkSelectionInterface();
    }

    if (_sauceSelected && !_isMenuOpen) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                _selectedDrink != null
                    ? '$_selectedDrink (+R${_drinkPrices[_selectedDrink]!.toStringAsFixed(2)})'
                    : 'Do you want a drink ?',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ),

            TextButton(
              onPressed: () {
                setState(() {
                  if (_selectedDrink == null) {
                    _isSelectingDrink = true;
                  } else {
                    _selectedDrink = null;
                  }
                });
              },
              child: Container(
                width: 100,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    _selectedDrink == null ? 'Add' : 'Cancel',
                    style: TextStyle(
                      color: _selectedDrink == null ? Colors.blue : Colors.red,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildDrinkSelectionInterface() {
    final List<String> drinkOptions = _drinkPrices.keys.toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: drinkOptions.map((drink) {
              return InkWell(
                onTap: () {
                  setState(() {
                    _selectedDrink = drink;
                    _isSelectingDrink = false;
                  });
                },
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _selectedDrink == drink
                          ? Colors.orange
                          : Colors.transparent,
                      width: 2,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset(
                      _drinkImages[drink]!,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),

        const SizedBox(height: 16),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _selectedDrink ?? drinkOptions.first,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.normal,
                ),
              ),

              TextButton(
                onPressed: () {
                  setState(() {
                    _selectedDrink = null;
                    _isSelectingDrink = false;
                  });
                },
                child: const Text(
                  'Cancel',
                  style: TextStyle(color: Colors.red, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
