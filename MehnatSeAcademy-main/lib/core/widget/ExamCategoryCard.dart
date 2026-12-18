import 'package:flutter/material.dart';
import 'package:mehnatse_product/models/ExamCategory.dart';


class ExamCategoryCard extends StatelessWidget {
  final ExamCategory category;

  const ExamCategoryCard({
    super.key,
    required this.category,
  });

  Color getCardColor() {
    return Color(
      int.parse('FF${category.backgroundColor}', radix: 16),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Stack(
          children: [
            // Background circle
            Positioned(
              right: -70,
              top: -20,
              child: Container(
                width: 180,
                height: 280,
                decoration: BoxDecoration(
                  color: getCardColor(),
                  borderRadius: BorderRadius.circular(150),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  // LEFT CONTENT
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(
                          category.title,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 18),

                        if (category.tags.isNotEmpty)
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: category.tags.map(
                                  (tag) {
                                return Container(
                                  padding:
                                  const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                    BorderRadius.circular(25),
                                    border: Border.all(
                                      color:
                                      Colors.grey.shade300,
                                    ),
                                  ),
                                  child: Text(
                                    tag,
                                    style: const TextStyle(
                                      fontSize: 13,
                                    ),
                                  ),
                                );
                              },
                            ).toList(),
                          ),

                        const SizedBox(height: 20),

                        Row(
                          children: [
                            const Text(
                              'Explore Category',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                            const SizedBox(width: 12),

                            Container(
                              width: 45,
                              height: 34,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius:
                                BorderRadius.circular(20),
                              ),
                              child: const Icon(
                                Icons.arrow_forward,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // RIGHT ICON
                  SizedBox(
                    width: 90,
                    child: Center(
                      child: Text(
                        category.icon,
                        style: const TextStyle(
                          fontSize: 48,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}