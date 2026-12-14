import 'package:get/get.dart';
import 'package:drHeals/core/helper/loading_helper.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/core/widgets/address/card/addressCard.component.dart';
import 'package:drHeals/core/widgets/app_bar_widget.dart';
import 'package:drHeals/core/widgets/main_button.dart';
import 'package:drHeals/features/profile_section/my_addresses/controller/my_addresses.dart';
import 'package:flutter/material.dart';
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';

class MyAddressesView extends StatelessWidget {
  const MyAddressesView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MyAddressesController());
    final colors = context.colors;

    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: context.colors.surface,
        appBar: AppBarComponent().buildAppBar(title: "My Addresses"),
        body: Obx(() {
          final state = controller.state;
          return LazyLoadScrollView(
            onEndOfPage: () => controller.onScrollEnd(),
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              children: [
                MainButton(text: "+ Add New Address", onPressed: () => controller.addNewAddress(context), buttonColor: context.colors.primary,),
                const SizedBox(height: 15),
                if (state.addressesList.isEmpty && !state.isLoading)
                  Padding(
                    padding: const EdgeInsets.only(top: 50),
                    child: Column(
                      children: [
                        Icon(Icons.wrong_location_outlined, size: 80, color: colors.outline),
                        const SizedBox(height: 20),
                        Text(
                          "No addresses found.\nPlease add a new address.",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: colors.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                ListView.separated(
                  shrinkWrap: true,
                  primary: false,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: state.addressesList.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 5),
                  itemBuilder: (context, index) => AddressCard(addressData: state.addressesList[index]),
                ),
                state.isLoading ? Padding(padding: const EdgeInsets.symmetric(vertical: 20), child: LoadingPage.listLoading()) : const SizedBox.shrink(),
              ],
            ),
          );
        }),
      ),
    );
  }
}
