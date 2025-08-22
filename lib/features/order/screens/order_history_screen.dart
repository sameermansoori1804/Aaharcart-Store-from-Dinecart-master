import 'package:sixam_mart_store/features/order/controllers/order_controller.dart';
import 'package:sixam_mart_store/features/profile/controllers/profile_controller.dart';
import 'package:sixam_mart_store/helper/price_converter_helper.dart';
import 'package:sixam_mart_store/util/dimensions.dart';
import 'package:sixam_mart_store/util/images.dart';
import 'package:sixam_mart_store/util/styles.dart';
import 'package:sixam_mart_store/common/widgets/custom_app_bar_widget.dart';
import 'package:sixam_mart_store/features/home/widgets/order_button_widget.dart';
import 'package:sixam_mart_store/features/order/widgets/count_widget.dart';
import 'package:sixam_mart_store/features/order/widgets/order_view_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.find<OrderController>().getPaginatedOrders(1, true);

    return Scaffold(
      appBar: CustomAppBarWidget(
          title: 'order_history'.tr, isBackButtonExist: false),
      body: GetBuilder<ProfileController>(builder: (profileController) {
        return GetBuilder<OrderController>(builder: (orderController) {
          return Get.find<ProfileController>().modulePermission!.order!
              ? Padding(
            padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
            child: Column(children: [
              const SizedBox(height: Dimensions.paddingSizeDefault),
              profileController.modulePermission != null &&
                  profileController.modulePermission!.wallet!
                  ? Row(children: [
                Expanded(
                  child: Container(
                    height: 200,
                    padding: const EdgeInsets.all(
                        Dimensions.paddingSizeDefault),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                          Dimensions.radiusDefault),
                      color: Theme.of(context).primaryColor,
                    ),
                    child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Image.asset(Images.wallet,
                              width: 70, height: 70),
                          const Spacer(),
                          Text(
                            'today'.tr,
                            style: robotoRegular.copyWith(
                                color: Theme.of(context)
                                    .cardColor
                                    .withOpacity(0.7)),
                          ),
                          const SizedBox(
                              height: Dimensions.paddingSizeSmall),
                          Text(
                            profileController.profileModel != null
                                ? PriceConverterHelper.convertPrice(
                                profileController.profileModel!
                                    .todaysEarning)
                                : '0',
                            style: robotoBold.copyWith(
                                fontSize: 24,
                                color: Theme.of(context).cardColor),
                          ),
                        ]),
                  ),
                ),
                const SizedBox(width: Dimensions.paddingSizeSmall),
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 95,
                        padding: const EdgeInsets.symmetric(
                            horizontal:
                            Dimensions.paddingSizeDefault,
                            vertical: Dimensions.paddingSizeLarge),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              Dimensions.radiusDefault),
                          color: Theme.of(context)
                              .primaryColor
                              .withOpacity(0.8),
                        ),
                        child: Column(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                'this_week'.tr,
                                style: robotoRegular.copyWith(
                                    color: Theme.of(context)
                                        .cardColor
                                        .withOpacity(0.7)),
                              ),
                              const SizedBox(
                                  height: Dimensions
                                      .paddingSizeExtraSmall),
                              Text(
                                profileController.profileModel !=
                                    null
                                    ? PriceConverterHelper
                                    .convertPrice(
                                    profileController
                                        .profileModel!
                                        .thisWeekEarning)
                                    : '0',
                                style: robotoBold.copyWith(
                                    fontSize: Dimensions
                                        .fontSizeExtraLarge,
                                    color: Theme.of(context)
                                        .cardColor),
                              ),
                            ]),
                      ),
                      const SizedBox(
                          height: Dimensions.paddingSizeSmall),
                      Container(
                        width: double.infinity,
                        height: 95,
                        padding: const EdgeInsets.symmetric(
                            horizontal:
                            Dimensions.paddingSizeDefault,
                            vertical: Dimensions.paddingSizeLarge),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              Dimensions.radiusDefault),
                          color: Theme.of(context).primaryColor,
                        ),
                        child: Column(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                'this_month'.tr,
                                style: robotoRegular.copyWith(
                                    color: Theme.of(context)
                                        .cardColor
                                        .withOpacity(0.7)),
                              ),
                              const SizedBox(
                                  height: Dimensions
                                      .paddingSizeExtraSmall),
                              Text(
                                profileController.profileModel !=
                                    null
                                    ? PriceConverterHelper
                                    .convertPrice(
                                    profileController
                                        .profileModel!
                                        .thisMonthEarning)
                                    : '0',
                                style: robotoBold.copyWith(
                                    fontSize: Dimensions
                                        .fontSizeExtraLarge,
                                    color: Theme.of(context)
                                        .cardColor),
                              ),
                            ]),
                      ),
                    ],
                  ),
                ),
              ])
                  : const SizedBox(),
              const SizedBox(height: Dimensions.paddingSizeDefault),
              GetBuilder<ProfileController>(builder: (profileController) {
                return profileController.profileModel != null
                    ? Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.circular(
                        Dimensions.radiusSmall),
                  ),
                  child: Row(children: [
                    CountWidget(
                        title: 'today'.tr,
                        count: profileController
                            .profileModel!.todaysOrderCount),
                    CountWidget(
                        title: 'this_week'.tr,
                        count: profileController
                            .profileModel!.thisWeekOrderCount),
                    CountWidget(
                        title: 'this_month'.tr,
                        count: profileController
                            .profileModel!.thisMonthOrderCount),
                  ]),
                )
                    : const SizedBox();
              }),
              const SizedBox(height: Dimensions.paddingSizeLarge),
              Container(
                height: 40,
                decoration: BoxDecoration(
                  border: Border.all(
                      color: Theme.of(context).disabledColor, width: 1),
                  borderRadius:
                  BorderRadius.circular(Dimensions.radiusSmall),
                ),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: orderController.statusList.length,
                  itemBuilder: (context, index) {
                    return OrderButtonWidget(
                      title: orderController.statusList[index].tr,
                      index: index,
                      orderController: orderController,
                      fromHistory: true,
                    );
                  },
                ),
              ),
              SizedBox(
                  height: orderController.historyOrderList != null
                      ? Dimensions.paddingSizeSmall
                      : 0),
              Expanded(
                child: orderController.historyOrderList != null
                    ? orderController.historyOrderList!.isNotEmpty
                    ? const OrderViewWidget()
                    : Center(child: Text('no_order_found'.tr))
                    : const Center(child: CircularProgressIndicator()),
              ),
            ]),
          )
              : Center(
              child: Text(
                  'you_have_no_permission_to_access_this_feature'.tr,
                  style: robotoMedium));
        });
      }),
    );
  }
}