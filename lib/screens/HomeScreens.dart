import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:statemanagment/providers.dart';
import 'package:statemanagment/providers/model/cartprovider.dart';
import 'package:statemanagment/providers/model/shopscreen.dart';
import 'package:statemanagment/providers/themeprovider/theme.dart';

class HomeScreeensss extends StatelessWidget {
  const HomeScreeensss ({super.key});

  get body => null;


  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final cart = context.watch<CartProvider>();
    final theme = context.watch<Themeprovider>();

    return Scaffold(
      appBar: AppBar(
        title: Text("Hello,${auth.displayName}"),
        backgroundColor: Theme
            .of(context)
            .colorScheme
            .inversePrimary,
        actions: [
          Stack(
            alignment: Alignment.center,
            children: <Widget>[
              IconButton(icon: Icon(Icons.shopping_cart), onPressed: () =>
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ShopsScreensss()),),),
              if (cart.itemCount > 0)
                Positioned(
                  top: 6,
                  right: 6,
                  child: CircleAvatar(
                    radius: 9,
                    backgroundColor: Colors.red,
                    child: Text("${cart.itemCount}",
                      style: TextStyle(fontSize: 12, color: Colors.white),),
                  ),
                ),
              body : padding

              IconButton(
    icon: Icon(theme.isDarkMode ? Icons.light_mode : Icons.dark_mode),
    onPressed: () {
    },
    ),

    body : padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  Children[
                    Card(
                      child : ListTile(
                        leading : CircleAvatar(
                          child:ListTile()
                        )
                            onTap : auth.IsloggedIn?()=>context.read<AuthProvider()>leading3
                      SizedBox()
                      )
                    ),
                  ];
                )
              )
            ],
          ),
        ],
      ),
    );
  }
}

