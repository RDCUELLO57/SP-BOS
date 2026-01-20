import 'dart:io';

import 'package:awesome_extensions/awesome_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:spbos/common/constants.dart';
import 'package:spbos/common/utils.dart';
import 'package:spbos/common/widgets/common_home_item.dart';
import 'package:spbos/common/widgets/common_space.dart';
import 'package:spbos/screens/home/sub_menu/selling_point/screen_selling_point.dart';

class SubMenuScreen extends StatefulWidget {
  SubMenuScreen({required this.section, super.key});

  final HomeSection section;

  @override
  State<SubMenuScreen> createState() => _SubMenuScreenState();
}

class _SubMenuScreenState extends State<SubMenuScreen> {
  final _scrollController = ScrollController();

  String? contenido = null;

  @override
  void initState() {
    super.initState();
    llamadaAlaAPI();
  }

  Future<void> llamadaAlaAPI() async {
    final llamada = Future.delayed(Duration(seconds: 1), () {
      setState(() {
        contenido = "HOLA!";
      });
    });
    await llamada;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.section.title,
          textAlign: (Platform.isIOS || Platform.isMacOS)
              ? TextAlign.center
              : TextAlign.start,
          style: const TextStyle(fontSize: 18),
        ),
      ),
      body: contenido == null
          ? Center(
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  Text('Estamos cargando datos',
                  style: TextStyle(
                    fontSize: 20,
                  ),),
                  VSpace(space: 60),
                  CircularProgressIndicator(),
                ],
              ),
            )
          : RawScrollbar(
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
                    child: SingleChildScrollView(
                      controller: _scrollController,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 25,
                          vertical: 40,
                        ),
                        child: StaggeredGrid.count(
                          crossAxisCount: 4,
                          mainAxisSpacing: 25,
                          crossAxisSpacing: 25,
                          children: _selectSubMenu(context),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }

  List<Widget> _selectSubMenu(BuildContext context) {
    if (widget.section == HomeMenuSection.movementRegister) {
      return [
        StaggeredGridTile.count(
          crossAxisCellCount: 2,
          mainAxisCellCount: 2,
          child: CommonHomeItem(
            section: HomeRegisterSection.uploadRegister,
            onTap: () {},
          ),
        ),
        StaggeredGridTile.count(
          crossAxisCellCount: 2,
          mainAxisCellCount: 2,
          child: CommonHomeItem(
            section: HomeRegisterSection.withdrawRegister,
            onTap: () {},
          ),
        ),
        StaggeredGridTile.count(
          crossAxisCellCount: 2,
          mainAxisCellCount: 2,
          child: CommonHomeItem(
            section: HomeRegisterSection.paymentProviders,
            onTap: () {},
          ),
        ),
        StaggeredGridTile.count(
          crossAxisCellCount: 2,
          mainAxisCellCount: 2,
          child: CommonHomeItem(
            section: HomeRegisterSection.controlRegister,
            onTap: () {},
          ),
        ),
      ];
    } else if (widget.section == HomeMenuSection.sellingSection) {
      return [
        StaggeredGridTile.count(
          crossAxisCellCount: 2,
          mainAxisCellCount: 2,
          child: CommonHomeItem(
            section: HomeSellSection.openRegister,
            onTap: () => context.push(SellingPointScreen.route()),
          ),
        ),
        StaggeredGridTile.count(
          crossAxisCellCount: 2,
          mainAxisCellCount: 2,
          child: CommonHomeItem(
            section: HomeSellSection.closingRegister,
            onTap: () => context.push(SellingPointScreen.route()),
          ),
        ),
        const StaggeredGridTile.count(
          crossAxisCellCount: 4,
          mainAxisCellCount: 2,
          child: CommonHomeItem(
            section: HomeSellSection.sellingPoint,
            onTap: null,
          ),
        ),
      ];
    } else if (widget.section == HomeMenuSection.providersProducts) {
      return [
        StaggeredGridTile.count(
          crossAxisCellCount: 2,
          mainAxisCellCount: 2,
          child: CommonHomeItem(
            section: HomeProvidersSection.inReceipt,
            onTap: () {},
          ),
        ),
        StaggeredGridTile.count(
          crossAxisCellCount: 2,
          mainAxisCellCount: 2,
          child: CommonHomeItem(
            section: HomeProvidersSection.inArticles,
            onTap: () {},
          ),
        ),
      ];
    } else if (widget.section == HomeMenuSection.stock) {
      return [
        StaggeredGridTile.count(
          crossAxisCellCount: 2,
          mainAxisCellCount: 2,
          child: CommonHomeItem(
            section: HomeStockSection.stockControl,
            onTap: () {},
          ),
        ),
        StaggeredGridTile.count(
          crossAxisCellCount: 2,
          mainAxisCellCount: 2,
          child: CommonHomeItem(
            section: HomeStockSection.outArticle,
            onTap: () {},
          ),
        ),
        StaggeredGridTile.count(
          crossAxisCellCount: 4,
          mainAxisCellCount: 2,
          child: CommonHomeItem(
            section: HomeStockSection.inArticle,
            onTap: () {},
          ),
        ),
      ];
    }
    return [];
  }
}
