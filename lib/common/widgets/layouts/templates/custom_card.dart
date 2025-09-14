import 'package:flutter/material.dart';

import '../../../../utils/constants/colors.dart';

class CustomCard extends StatelessWidget {
  final Color backgroundColor;
  final String image;
  final String title;

  const CustomCard({
    super.key,
    required this.backgroundColor,
    required this.image,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.maxFinite,
      height: double.maxFinite,
      child: Center(
        child: Stack(
          fit: StackFit.expand,
          clipBehavior: Clip.antiAliasWithSaveLayer,
          children: <Widget>[
            Positioned(
              top: MediaQuery.of(context).size.width < 350 ? 24 : 32,
              bottom: 0,
              left: 0,
              right: 0,
              child: Card(
                elevation: 8,
                surfaceTintColor: LColors.white,
                color: LColors.white,
                shadowColor: LColors.primaryLight,
                child: SizedBox(
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            textAlign: TextAlign.center,
                            '',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize:
                              MediaQuery.of(context).size.width < 350
                                  ? 12
                                  : 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Flexible(
                          child: Text(
                            textAlign: TextAlign.center,
                            title,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize:
                              MediaQuery.of(context).size.width < 350
                                  ? 12
                                  : 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ), //Container
            Positioned(
              top: 0, // Adjust position as needed
              left: 0,
              right: 0,
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: backgroundColor)],
                ),
                child: CircleAvatar(
                  radius: MediaQuery.of(context).size.width < 350 ? 24 : 32,
                  backgroundColor: LColors.iconSecondary,
                  child: Image.asset(
                    image,
                    height: MediaQuery.of(context).size.width < 350 ? 32 : 48,
                    width: MediaQuery.of(context).size.width < 350 ? 32 : 48,
                  ),
                ),
              ),
            ), //Container
          ], //<Widget>[]
        ), //Stack
      ), //Center
    );
  }
}
