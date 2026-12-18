import 'package:flutter/material.dart';
import 'package:mehnatse_product/core/AppColors.dart';
import 'package:mehnatse_product/core/menu_data.dart';
import 'package:mehnatse_product/core/widget/app_logo.dart';

class DrawerMenu extends StatelessWidget {
  const DrawerMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // Responsive drawer width
    double drawerWidth;

    if (screenWidth < 600) {
      // Mobile
      drawerWidth = screenWidth * 0.85;
    } else if (screenWidth < 1024) {
      // Tablet
      drawerWidth = 300;
    } else {
      // Desktop
      drawerWidth = 310;
    }

    // Prevent drawer from becoming wider than available screen
    drawerWidth = drawerWidth.clamp(260.0, screenWidth);

    return Drawer(
      width: drawerWidth,

      child: SafeArea(
        child: Column(
          children: [

            // =========================
            // LOGO HEADER
            // =========================
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth < 600 ? 18 : 25,
                vertical: 20,
              ),
              child: Row(
                children: [

                  const AppLogo(
                    width: 80,
                  ),

                  const SizedBox(width: 12),

                  // Academy Name
                  const Expanded(
                    child: Text(
                      'MehnatSe Academy',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.dark,
                      ),
                    ),
                  ),

                ],
              ),
            ),

            const Divider(
              height: 1,
            ),

            // =========================
            // MENU
            // =========================
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(
                  top: 8,
                  bottom: 10,
                ),

                children: MenuData.items.map((item) {

                  // =========================
                  // EXPANSION MENU
                  // =========================
                  if (item.hasChildren) {
                    return ExpansionTile(
                      tilePadding: EdgeInsets.symmetric(
                        horizontal:
                        screenWidth < 600 ? 18 : 25,
                      ),

                      childrenPadding: EdgeInsets.zero,

                      leading: Icon(
                        item.icon,
                        color: AppColors.primary,
                        size: 22,
                      ),

                      title: Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      children: item.children.map((child) {

                        return ListTile(
                          contentPadding: EdgeInsets.only(
                            left: screenWidth < 600 ? 55 : 70,
                            right: 15,
                          ),

                          title: Text(
                            child,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                            ),
                          ),

                          onTap: () {
                            Navigator.pop(context);
                          },
                        );

                      }).toList(),
                    );
                  }

                  // =========================
                  // NORMAL MENU
                  // =========================
                  return ListTile(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal:
                      screenWidth < 600 ? 18 : 25,
                    ),

                    leading: Icon(
                      item.icon,
                      color: AppColors.primary,
                      size: 22,
                    ),
                    title: Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  );

                }).toList(),
              ),
            ),

            // =========================
            // CONTACT BUTTON
            // =========================
            Padding(
              padding: EdgeInsets.all(
                screenWidth < 600 ? 15 : 20,
              ),

              child: SizedBox(
                width: double.infinity,
                height: 50,

                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondary,
                    foregroundColor: Colors.black,
                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  child: const Row(
                    mainAxisAlignment:
                    MainAxisAlignment.center,

                    children: [
                      Flexible(
                        child: Text(
                          'Contact Us',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),

                      SizedBox(width: 10),

                      Icon(
                        Icons.arrow_forward,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}