import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:football/model/league.dart';
import 'package:football/model/table_item.dart';
import 'package:football/viewmodel/football_provider.dart';
import 'package:football/widgets/widget.dart';
import 'package:provider/provider.dart';

class TableScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final League league = ModalRoute.of(context)!.settings.arguments as League;
    final nameWidth = MediaQuery.of(context).size.width / 2.4;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverCustomAppBar(
              title: league.name ?? '',
              iconLeading: Icons.arrow_back_ios,
              onLeadingTap: () {
                Navigator.pop(context);
              }),
          Consumer<FootballProvider>(
            builder: (context, footballProvider, child ){
              final table  = footballProvider.table(league.id ?? 0);
              return SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final tableItem = table[index];
                  return _tableItem(tableItem, nameWidth, context);
                }, childCount: table.length),
              );
            },
          )
        ],
      ),
    );
  }

  Widget _tableItem(TableItem tableItem, double nameWidth, BuildContext context) {
    return Column(
      children: <Widget>[
        InkWell(
          onTap: () {
            // Navigate to team details
            Navigator.pushNamed(context, '/team-details', arguments: tableItem.id);
          },
          child: Row(
          children: <Widget>[
            Container(
              width: 40.0,
              padding:
                  const EdgeInsets.symmetric(vertical: 8.0, horizontal: 10.0),
              child: Text(
                tableItem.position.toString(),
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.0),
              ),
            ),
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: (tableItem.avatar != null && tableItem.avatar!.isNotEmpty)
                    ? CachedNetworkImage(
                        imageUrl: tableItem.avatar!,
                        width: 16.0,
                        height: 16.0,
                        placeholder: (context, url) => Icon(Icons.sports_soccer, size: 16),
                        errorWidget: (context, url, error) => Icon(Icons.sports_soccer, size: 16),
                      )
                    : Icon(Icons.sports_soccer, size: 16)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              width: nameWidth,
              child: Text(
                tableItem.name ?? '',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.0),
              ),
            ),
            Expanded(child: SizedBox()),
            Container(
              width: 50.0,
              padding:
                  const EdgeInsets.symmetric(vertical: 4.0, horizontal: 16.0),
              child: Text(
                tableItem.gamePlayed.toString(),
                textAlign: TextAlign.end,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.0),
              ),
            ),
            Container(
              width: 60.0,
              padding:
                  const EdgeInsets.symmetric(vertical: 4.0, horizontal: 16.0),
              child: Text(
                tableItem.goalDifference.toString(),
                textAlign: TextAlign.end,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.0),
              ),
            ),
            Container(
              width: 55.0,
              padding:
                  const EdgeInsets.symmetric(vertical: 4.0, horizontal: 16.0),
              child: Text(
                tableItem.point.toString(),
                textAlign: TextAlign.end,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.0),
              ),
            )
          ],
          ),
        ),
        Divider(thickness: 1.5, indent: 2, endIndent: 2)
      ],
    );
  }
}
