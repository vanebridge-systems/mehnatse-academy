import 'package:flutter/material.dart';
import 'package:mehnatse_product/core/widget/ExamCategoryCard.dart';
import 'package:mehnatse_product/models/ExamCategory.dart';


class ExamCategoriesSection extends StatelessWidget {
  const ExamCategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {

    final List<ExamCategory> examCategories = [
      ExamCategory(
        title: 'NEET',
        tags: ['Class 11', 'Class 12', 'Dropper'],
        icon: '🩺',
        backgroundColor: 'FFF3F3',
      ),

      ExamCategory(
        title: 'IIT JEE',
        tags: ['Class 11', 'Class 12', 'Dropper'],
        icon: '⚛️',
        backgroundColor: 'FFF5E3',
      ),

      ExamCategory(
        title: 'Pre Foundation',
        tags: [],
        icon: '🎒',
        backgroundColor: 'FFFCE5',
      ),

      ExamCategory(
        title: 'School Boards',
        tags: ['CBSE', 'ICSE', 'UP Board'],
        icon: '🎒',
        backgroundColor: 'F5F5FF',
      ),

      ExamCategory(
        title: 'UPSC',
        tags: [],
        icon: '🤝',
        backgroundColor: 'F0FAFF',
      ),

      ExamCategory(
        title: 'Govt Job Exams',
        tags: ['SSC', 'Banking', 'Teaching', 'Judiciary'],
        icon: '🏛️',
        backgroundColor: 'F5F5F5',
      ),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        int columns;

        if (constraints.maxWidth >= 1200) {
          columns = 3;
        } else if (constraints.maxWidth >= 700) {
          columns = 2;
        } else {
          columns = 1;
        }

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 1200,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: examCategories.length,
                gridDelegate:
                SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,

                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,

                  childAspectRatio:
                  columns == 1 ? 1.6 : 1.45,
                ),
                itemBuilder: (context, index) {
                  return ExamCategoryCard(
                    category: examCategories[index],
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}