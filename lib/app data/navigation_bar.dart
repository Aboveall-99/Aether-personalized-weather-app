import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../utilities/customs.dart';



class BNavigationBar extends StatelessWidget {
  const BNavigationBar({
    super.key,
    required this.onTapHome,
    required this.onTapSignal,
    required this.onTapLove,
    required this.onTapPerson,
    required this.colorHome,
    required this.colorSignal,
    required this.colorLove,
    required this.colorPerson
  });

  final Function onTapHome;
  final Color colorHome;
  final Function onTapSignal;
  final Color colorSignal;
  final Function onTapLove;
  final Color colorLove;
  final Function onTapPerson;
  final Color colorPerson;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      radius: 25,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          NavigatorButton(
            onTap: (){
              onTapHome.call();
            },
            child: Icon(
                Icons.home_filled,
                color:colorHome
            ),
          ),
          NavigatorButton(
            onTap: (){
              onTapSignal.call();
            },
            child: Icon(
                Icons.signal_cellular_alt,
                color:colorSignal,
            ),
          ),
          NavigatorButton(
            onTap: (){
              onTapLove.call();
            },
            child: Icon(
                Icons.favorite_border,
                color:colorLove
            ),
          ),
          NavigatorButton(
              onTap: (){
                onTapPerson.call();
              },
              child: FaIcon(
                  FontAwesomeIcons.user,
                  color:colorPerson,
              )
          )
        ],
      ),
    );
  }
}