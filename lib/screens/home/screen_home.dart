import 'package:awesome_extensions/awesome_extensions.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spbos/common/constants.dart';
import 'package:spbos/common/utils.dart';
import 'package:spbos/common/widgets/common_bottom_sheet.dart';
import 'package:spbos/common/widgets/common_home_item.dart';
import 'package:spbos/screens/businesses/screen_businesses.dart';
import 'package:spbos/screens/businesses/viewmodel_businesses.dart';
import 'package:spbos/screens/handler/screen_handler.dart';
import 'package:spbos/screens/handler/viewmodel_handler.dart';
import 'package:spbos/screens/home/sub_menu/screen_sub_menu.dart';
import 'package:spbos/screens/settings/screen_settings.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Consumer<HandlerViewModel>(
      builder: (context, handler, child) {
        if (handler.getUser() != null) {
          return Scaffold(
            appBar: const HomeAppBar(),
            body: RawScrollbar(
              controller: _scrollController,
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: Constants.maxWidth,
                  ),
                  child: ScrollConfiguration(
                    behavior: ScrollConfiguration.of(context).copyWith(
                      scrollbars: false,
                    ),
                    child: GridView(
                      controller: _scrollController,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 20,
                            mainAxisSpacing: 40,
                          ),
                      padding: EdgeInsets.symmetric(
                        vertical: 40,
                        horizontal: size.width * 0.05,
                      ),
                      children: [
                        CommonHomeItem(
                          section: HomeMenuSection.sellingSection,
                          onTap: () => _initSubMenu(
                            context,
                            HomeMenuSection.sellingSection,
                          ),
                        ),
                        CommonHomeItem(
                          section: HomeMenuSection.providersProducts,
                          onTap: () => _initSubMenu(
                            context,
                            HomeMenuSection.providersProducts,
                          ),
                        ),
                        CommonHomeItem(
                          section: HomeMenuSection.movementRegister,
                          onTap: () => _initSubMenu(
                            context,
                            HomeMenuSection.movementRegister,
                          ),
                        ),
                        CommonHomeItem(
                          section: HomeMenuSection.stock,
                          onTap: () => _initSubMenu(
                            context,
                            HomeMenuSection.stock,
                          ),
                        ),
                        CommonHomeItem(
                          section: HomeMenuSection.dataDownload,
                          onTap: () {},
                        ),
                        CommonHomeItem(
                          section: HomeMenuSection.dataUpload,
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        } else {
          return const Material(
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
      },
    );
  }

  Future<void> _initSubMenu(BuildContext context, HomeSection section) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) {
          return SubMenuScreen(section: section);
        },
      ),
    );
  }
}

class HomeActionItem extends StatelessWidget {
  const HomeActionItem({required this.icon, required this.onTap, super.key});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: onTap, icon: Icon(icon));
  }
}

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HandlerViewModel>(
      builder: (context, handler, child) {
        return AppBar(
          title: Text(handler.getUser()!.businessName ?? 'Welcome'),
          actions: [
            HomeActionItem(
              icon: Icons.menu,
              onTap: () => _showMenu(
                context,
                handler.getUser()!.businessName,
                handler,
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showMenu(
    BuildContext context,
    String? businessName,
    HandlerViewModel handler,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        return CommonBottomSheet(
          actions: [
            CommonSheetItem(
              title: 'Selección de Negocios',
              icon: Icons.business_rounded,
              onTap: () => _businessSelection(context, handler),
            ),
            CommonSheetItem(
              title: 'Configuraciones',
              icon: Icons.settings_rounded,
              onTap: () => _goToSettings(context),
            ),
            CommonSheetItem(
              title: 'Ayuda',
              icon: Icons.help_outline_rounded,
              onTap: () {},
            ),
            const SizedBox(height: 30),
            CommonSheetItem(
              title: 'Logout',
              icon: Icons.logout_rounded,
              onTap: () => _logoutUser(context, handler),
            ),
            const SizedBox(height: 20),
          ],
          title: 'Menu',
        );
      },
      useSafeArea: true,
    );
  }

  Future<void> _businessSelection(
    BuildContext context,
    HandlerViewModel handler,
  ) async {
    Navigator.of(context).pop();
    final result = await handler.clearBusiness();
    if (result && context.mounted) {
      await context.pushReplacement(
        ChangeNotifierProvider<BusinessesViewModel>(
          create: (context) => BusinessesViewModel(),
          builder: (context, child) => const BusinessesScreen(),
        ),
      );
    }
  }

  Future<void> _goToSettings(BuildContext context) async {
    Navigator.of(context).pop();
    await Navigator.of(context).push(SettingsScreen.route());
  }

  Future<void> _logoutUser(
    BuildContext context,
    HandlerViewModel handler,
  ) async {
    Navigator.of(context).pop();
    final result = await handler.logout();
    if (result && context.mounted) {
      await context.pushReplacement(const HandlerScreen());
    }
  }

  @override
  Size get preferredSize => Size.fromHeight(AppBar().preferredSize.height);
}
