import 'package:fahader1/common/widgets/custom_network_image.dart';
import 'package:fahader1/util/app_constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../controller/check_out_controller.dart';


class SelectChildDialog extends StatelessWidget {
  final CheckOutController controller;
  final String lineId;

  const SelectChildDialog({super.key, required this.controller, required this.lineId});

  @override
  Widget build(BuildContext context) {
    final children = controller.cartChildModel?.children ?? [];

    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Select A Child?".tr,
              style: AppTextStyle.mediumBlack12().copyWith(fontSize: 16.sp),
            ),
            SizedBox(height: 12.h),
            Divider(),
            SizedBox(
              height: 300.h,
              child: ListView.builder(
                itemCount: children.length,
                itemBuilder: (context, index) {
                  final child = children[index];

                  return InkWell(
                    onTap: () async {

                      bool success = await controller.tagChildInfo(
                          lineId: lineId.toString(), childId: child.id.toString() );

                      if(success) {
                        controller.getAllCartData();
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Something went wrong")));
                      }

                      Navigator.pop(context);
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      child: Row(
                        children: [
                          ClipOval(
                            child: CustomNetworkImage(
                              imageUrl:
                              "${AppConstants.imageBase}${child.image ?? ""}",
                              height: 32,
                              width: 32,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Text(
                              child.name ?? "",
                              style: AppTextStyle.regularBlack12()
                                  .copyWith(fontSize: 14.sp),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
