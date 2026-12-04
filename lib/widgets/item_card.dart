import 'package:flutter/material.dart';
import 'package:wisata_candi/models/candi.dart';
import 'package:wisata_candi/screens/detail_screen.dart';

class ItemCard extends StatelessWidget {
  
  //TODO: 1. Variable Declaration
  final Candi candi;
  final VoidCallback? onReturn;
  const ItemCard({super.key, required this.candi, this.onReturn});
  @override
  Widget build(BuildContext context) {
    //TODO: Routing to DetailScreen
    return Material(
      child: InkWell(
        onTap: () async { 
          await Navigator.push(
            context, 
            MaterialPageRoute(
              builder: (context) => DetailScreen(candi: candi),
            ),
          );
          onReturn?.call();
        },
      child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(15),
          ),
          margin: EdgeInsets.all(4),
          elevation: 1,
          child: Column(
            children: [
              Expanded(
                //TODO: Hero Animation
                child: Hero(
                  tag: candi.imageAsset,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset(
                      candi.imageAsset,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 16, top: 8),
                child: Text(
                  candi.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 16, bottom: 8),
                child: Text(
                  candi.type,
                  style: TextStyle(
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}