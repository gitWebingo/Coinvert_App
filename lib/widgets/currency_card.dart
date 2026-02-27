import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/currency.dart';

class CurrencyCard extends StatelessWidget {
  final Currency currency;
  final double amount;
  final VoidCallback onTap;
  final bool isBase;

  const CurrencyCard({
    Key? key,
    required this.currency,
    required this.amount,
    required this.onTap,
    this.isBase = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final numberFormat = NumberFormat("#,##0.00", "en_US");

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          // Premium Gradient for Base, Solid for others
          gradient:
              isBase
                  ? LinearGradient(
                    colors: [
                      colorScheme.primary.withOpacity(0.2),
                      colorScheme.secondary.withOpacity(0.1),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                  : null,
          color: isBase ? null : theme.cardColor,
          borderRadius: BorderRadius.circular(20),
          border:
              isBase
                  ? Border.all(
                    color: colorScheme.primary.withOpacity(0.5),
                    width: 1.5,
                  )
                  : Border.all(color: Colors.white.withOpacity(0.05)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Symbol Circle
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color:
                    isBase
                        ? colorScheme.primary
                        : colorScheme.surfaceContainerHighest,
                shape: BoxShape.circle,
                boxShadow: [
                  if (isBase)
                    BoxShadow(
                      color: colorScheme.primary.withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                ],
              ),
              child: Center(
                child: Text(
                  currency.symbol,
                  style: TextStyle(
                    color:
                        isBase ? colorScheme.onPrimary : colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Code and Name
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    currency.code,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.textTheme.titleMedium?.color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    currency.name,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.textTheme.bodySmall?.color?.withOpacity(0.7),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            // Amount
            Text(
              numberFormat.format(amount),
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color:
                    isBase
                        ? colorScheme.primary
                        : theme.textTheme.headlineSmall?.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
