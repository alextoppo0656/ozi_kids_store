import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../providers/address_provider.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  String selectedDeliveryType = 'Standard';
  String? selectedTimeSlot;
  String? selectedCoupon;

  final List<String> timeSlots = [
    '4 AM - 6 AM',
    '6 AM - 8 AM',
    '8 AM - 10 AM',
    '10 AM - 12 PM',
    '12 PM - 2 PM',
    '2 PM - 4 PM',
    '4 PM - 6 PM',
    '6 PM - 8 PM',
    '8 PM - 10 PM',
    '10 PM - 12 AM',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          if (cart.items.isEmpty) {
            return _buildEmptyCart(context);
          }

          return Column(
            children: [
              _buildCustomAppBar(context),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildCouponSection(),
                      _buildDeliveryTypeSection(),
                      _buildDeliveryInfoHeader(cart),
                      _buildCartItems(cart),
                      SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
              _buildBottomTotalBar(cart),
            ],
          );
        },
      ),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Column(
      children: [
        _buildCustomAppBar(context),
        Expanded(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.shopping_cart_outlined, size: 100, color: Colors.grey[400]),
                SizedBox(height: 20),
                Text('Your cart is empty', style: TextStyle(fontSize: 20, color: Colors.grey[600])),
                SizedBox(height: 10),
                Text('Add items to get started!', style: TextStyle(fontSize: 14, color: Colors.grey[500])),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCustomAppBar(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top,
        left: 16,
        right: 16,
        bottom: 12,
      ),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
                padding: EdgeInsets.zero,
                constraints: BoxConstraints(),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Consumer<AddressProvider>(
                  builder: (context, addressProvider, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Delivering to', style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                        InkWell(
                          onTap: () => _showAddressBottomSheet(context),
                          child: Row(
                            children: [
                              Text(
                                addressProvider.selectedAddress.split(' - ')[0] + ': ',
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              Expanded(
                                child: Text(
                                  addressProvider.selectedAddress.split(' - ').length > 1
                                      ? addressProvider.selectedAddress.split(' - ')[1]
                                      : '',
                                  style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Icon(Icons.keyboard_arrow_down, size: 20),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              SizedBox(width: 8),
              IconButton(icon: Icon(Icons.search), onPressed: () {}),
              IconButton(icon: Icon(Icons.notifications_outlined), onPressed: () {}),
            ],
          ),
        ],
      ),
    );
  }

  void _showAddressBottomSheet(BuildContext context) {
    final addressProvider = Provider.of<AddressProvider>(context, listen: false);

    showModalBottomSheet(
      context: context,
      isDismissible: true,
      enableDrag: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return WillPopScope(
          onWillPop: () async => true,
          child: Container(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)),
                  ),
                ),
                SizedBox(height: 20),
                Text('Select Delivery Address', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                SizedBox(height: 16),
                ...addressProvider.addresses.map((address) {
                  bool isSelected = address == addressProvider.selectedAddress;
                  return InkWell(
                    onTap: () {
                      addressProvider.setAddress(address);
                      Navigator.pop(context);
                    },
                    child: Container(
                      padding: EdgeInsets.all(16),
                      margin: EdgeInsets.only(bottom: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? Color(0xFFFFE0F0) : Colors.grey[100],
                        border: Border.all(color: isSelected ? Color(0xFFE91E63) : Colors.transparent, width: 2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(isSelected ? Icons.check_circle : Icons.location_on_outlined, color: isSelected ? Color(0xFFE91E63) : Colors.grey),
                          SizedBox(width: 12),
                          Expanded(child: Text(address, style: TextStyle(fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal))),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCouponSection() {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.green[50], shape: BoxShape.circle),
                child: Icon(Icons.local_offer, color: Colors.green[700], size: 24),
              ),
              SizedBox(width: 12),
              Text('Coupon & Offers', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
          SizedBox(height: 16),
          _buildCouponOption('20% OFF', '20'),
          SizedBox(height: 8),
          _buildCouponOption('30% OFF', '30'),
          SizedBox(height: 12),
          InkWell(
            onTap: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('View all coupons and offers', style: TextStyle(color: Color(0xFFE91E63), fontWeight: FontWeight.w600)),
                Icon(Icons.chevron_right, color: Color(0xFFE91E63)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCouponOption(String title, String value) {
    bool isSelected = selectedCoupon == value;

    return InkWell(
      onTap: () {
        setState(() {
          selectedCoupon = isSelected ? null : value;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(color: isSelected ? Color(0xFFE91E63) : Colors.grey[300]!, width: isSelected ? 2 : 1),
          borderRadius: BorderRadius.circular(8),
          color: isSelected ? Color(0xFFFFE0F0) : Colors.white,
        ),
        child: Row(
          children: [
            Icon(isSelected ? Icons.check_circle : Icons.circle_outlined, color: isSelected ? Color(0xFFE91E63) : Colors.grey[400], size: 20),
            SizedBox(width: 8),
            Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: isSelected ? Color(0xFFE91E63) : Colors.black)),
          ],
        ),
      ),
    );
  }

  Widget _buildDeliveryTypeSection() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('DELIVERY TYPE', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
          SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildDeliveryTypeButton('Standard', Icons.access_time, selectedDeliveryType == 'Standard')),
              SizedBox(width: 12),
              Expanded(child: _buildDeliveryTypeButton('Schedule for later', Icons.calendar_today, selectedDeliveryType == 'Schedule')),
            ],
          ),
          if (selectedDeliveryType == 'Schedule') ...[
            SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: selectedTimeSlot,
              decoration: InputDecoration(
                labelText: 'Select Time Slot',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              ),
              hint: Text('Choose a time slot'),
              items: timeSlots.map((slot) => DropdownMenuItem(value: slot, child: Text(slot, style: TextStyle(fontSize: 14)))).toList(),
              onChanged: (value) {
                setState(() {
                  selectedTimeSlot = value;
                });
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDeliveryTypeButton(String title, IconData icon, bool isSelected) {
    return InkWell(
      onTap: () {
        setState(() {
          selectedDeliveryType = title == 'Standard' ? 'Standard' : 'Schedule';
          if (selectedDeliveryType == 'Standard') {
            selectedTimeSlot = null;
          }
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFF6B3E5E) : Colors.white,
          border: Border.all(color: isSelected ? Color(0xFF6B3E5E) : Colors.grey[300]!),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18, color: isSelected ? Colors.white : Colors.grey[700]),
            SizedBox(width: 6),
            Flexible(
              child: Text(
                title,
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: isSelected ? Colors.white : Colors.grey[700]),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDeliveryInfoHeader(CartProvider cart) {
    return Container(
      margin: EdgeInsets.only(top: 16, left: 16, right: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(12))),
      child: Row(
        children: [
          Icon(Icons.access_time, size: 20, color: Colors.grey[700]),
          SizedBox(width: 8),
          Text('DELIVERY IN 40 MINS', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          Spacer(),
          Text('${cart.items.length} Items', style: TextStyle(fontSize: 14, color: Colors.grey[600])),
          SizedBox(width: 8),
          InkWell(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text('Clear Cart?'),
                  content: Text('Are you sure you want to remove all items from your cart?'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
                    TextButton(
                      onPressed: () {
                        cart.clearCart();
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Cart cleared'), duration: Duration(seconds: 2), backgroundColor: Colors.red[700]),
                        );
                      },
                      child: Text('Clear', style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );
            },
            child: Icon(Icons.delete_outline, color: Colors.red[400], size: 22),
          ),
        ],
      ),
    );
  }

  Widget _buildCartItems(CartProvider cart) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(bottom: Radius.circular(12))),
      child: ListView.separated(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        padding: EdgeInsets.all(16),
        itemCount: cart.items.length,
        separatorBuilder: (context, index) => Divider(height: 24),
        itemBuilder: (context, index) {
          final cartItem = cart.items.values.toList()[index];
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(8)),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    cartItem.product.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(child: Icon(Icons.image_not_supported, size: 30, color: Colors.grey));
                    },
                  ),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(cartItem.product.name, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600), maxLines: 2, overflow: TextOverflow.ellipsis),
                    SizedBox(height: 6),
                    Row(
                      children: [
                        Text('₹${cartItem.product.price.toInt()}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(width: 6),
                        Text('₹${cartItem.product.originalPrice.toInt()}', style: TextStyle(fontSize: 13, decoration: TextDecoration.lineThrough, color: Colors.grey[500])),
                        SizedBox(width: 6),
                        Text(cartItem.product.discount, style: TextStyle(fontSize: 12, color: Colors.green[700], fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(20)),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => cart.decreaseQuantity(cartItem.product.id),
                      child: Container(padding: EdgeInsets.all(6), child: Icon(Icons.remove, size: 18, color: Color(0xFFE91E63))),
                    ),
                    Container(padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6), child: Text('${cartItem.quantity}', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold))),
                    InkWell(
                      onTap: () => cart.increaseQuantity(cartItem.product.id),
                      child: Container(padding: EdgeInsets.all(6), child: Icon(Icons.add, size: 18, color: Color(0xFFE91E63))),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBottomTotalBar(CartProvider cart) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: Offset(0, -2))],
      ),
      padding: EdgeInsets.all(16),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Total Amount', style: TextStyle(fontSize: 13, color: Colors.grey[600])),
                  SizedBox(height: 2),
                  Row(
                    children: [
                      Text('₹${cart.totalAmount.toInt()}', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      if (cart.totalSavings > 0) ...[
                        SizedBox(width: 8),
                        Text('₹${(cart.totalAmount + cart.totalSavings).toInt()}', style: TextStyle(fontSize: 14, decoration: TextDecoration.lineThrough, color: Colors.grey[500])),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('Checkout'),
                      content: Text('Total: ₹${cart.totalAmount.toInt()}\nCheckout functionality coming soon!'),
                      actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('OK'))],
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFE91E63),
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  elevation: 0,
                ),
                child: Text('PROCEED TO PAY', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}