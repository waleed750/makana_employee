part of 'order_widgets_imports.dart';

class DownloadInvoiceWidget extends StatelessWidget {
  const DownloadInvoiceWidget(this.invoice, {super.key});

  final String invoice;

  Future<OpenResult> openFile(String path) async {
    return await OpenFilex.open(path, type: 'application/pdf', uti: 'com.adobe.pdf');
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GenericBloc<DownloadProgress?>, GenericState<DownloadProgress?>>(
      bloc: FlutterDownloaderHelper.instance.progressCubit,
      listener: (context, state) async {
        if (state.data?.status == DownloadTaskStatus.complete) {
          showSnackBar(
            "invoice_downloaded".tr(),
            actionText: 'open_invoice'.tr(),
            showAction: true,
            onActionPressed: () async => await openFile(state.data!.path),
          );
        }
      },
      builder: (context, state) {
        if (state.data?.status == DownloadTaskStatus.running || state.data?.status == DownloadTaskStatus.enqueued) {
          return Padding(
            padding: EdgeInsets.all(AppPadding.pW16).copyWith(
              bottom: context.viewPadding.bottom + AppPadding.pH10,
            ),
            child: SizedBox(
              height: 30.w,
              child: Row(
                children: [
                  Expanded(
                    child: LinearProgressIndicator(
                      value: state.data?.progress.toDouble() ?? 0,
                      color: ColorManager.lightGrey2,
                      valueColor: AlwaysStoppedAnimation(ColorManager.secondary),
                    ),
                  ),
                  SizedBox(width: AppPadding.pW10),
                  Text(
                    "${state.data?.progress.toInt() ?? 0}%",
                    style: TextStyleManager.labelFieldStyle.copyWith(
                      fontSize: FontSize.s14,
                      color: ColorManager.secondary,
                    ),
                  ),
                ],
              ),
            ),
          );
        }
        if (state.data?.status == DownloadTaskStatus.failed) {
          return Padding(
            padding: EdgeInsets.all(20.r).copyWith(
              bottom: context.viewPadding.bottom + AppPadding.pH10,
            ),
            child: Text(
              "download_error".tr(),
              textAlign: TextAlign.center,
              style: TextStyleManager.labelFieldStyle.copyWith(
                fontSize: FontSize.s12,
                fontWeight: FontWeight.w400,
                color: ColorManager.error,
              ),
            ),
          );
        }
        return BottomNavBarAlternative(
          padding: EdgeInsets.all(AppPadding.pW16),
          child: CustomElevatedButton(
            backgroundColor: ColorManager.white,
            borderColor: ColorManager.secondary,
            onPressed: () => FlutterDownloaderHelper.instance.enqueueDownload(invoice),
            title: 'print_invoice'.tr(),
          ),
        );
      },
    );
  }
}
