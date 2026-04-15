import 'package:flutter/material.dart';
import '../../design_system.dart';
import '../widgets/detail_scaffold.dart';

class CatalogInputsScreen extends StatelessWidget {
  const CatalogInputsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CatalogDetailScaffold(
      title:      'Inputs',
      searchHint: 'Search input type...',
      entries: [
        CatalogEntry(
          name:        'Basic Input',
          description: 'Default text field with label and hint',
          tags:        ['input', 'text', 'basic', 'field'],
          builder: (_) => const DSInput(label: 'Full name', hint: 'Enter your name'),
        ),
        CatalogEntry(
          name:        'With Leading Icon',
          description: 'leadingIcon adds an icon on the left',
          tags:        ['input', 'icon', 'leading'],
          builder: (_) => const DSInput(
            label:       'Email',
            hint:        'your@email.com',
            leadingIcon: Icons.email_outlined,
          ),
        ),
        CatalogEntry(
          name:        'With Trailing Icon',
          description: 'trailingIcon + onTrailingTap for clear / actions',
          tags:        ['input', 'icon', 'trailing', 'clear'],
          builder: (_) => const DSInput(
            label:        'Search',
            hint:         'Type to search...',
            leadingIcon:  Icons.search,
            trailingIcon: Icons.clear,
          ),
        ),
        CatalogEntry(
          name:        'With Helper Text',
          description: 'helper provides additional context below the field',
          tags:        ['input', 'helper', 'description'],
          builder: (_) => const DSInput(
            label:  'Username',
            hint:   'Choose a username',
            helper: 'Only letters, numbers, and underscores. Min 3 characters.',
          ),
        ),
        CatalogEntry(
          name:        'Password',
          description: 'DSPasswordInput — built-in show/hide toggle',
          tags:        ['password', 'secure', 'toggle', 'show hide'],
          builder: (_) => const DSPasswordInput(),
        ),
        CatalogEntry(
          name:        'Textarea / Multiline',
          description: 'maxLines > 1 turns input into a textarea',
          tags:        ['textarea', 'multiline', 'description', 'notes'],
          builder: (_) => const DSInput(
            label:    'Description',
            hint:     'Write something...',
            maxLines: 4,
            minLines: 3,
          ),
        ),
        CatalogEntry(
          name:        'Number Input',
          description: 'keyboardType: TextInputType.number',
          tags:        ['number', 'numeric', 'keyboard'],
          builder: (_) => const DSInput(
            label:       'Phone number',
            hint:        '0901 234 567',
            leadingIcon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
          ),
        ),
        CatalogEntry(
          name:        'Read Only',
          description: 'readOnly: true — display only, no editing',
          tags:        ['readonly', 'display', 'disabled edit'],
          builder: (_) => DSInput(
            label:       'User ID',
            controller:  TextEditingController(text: 'usr_a1b2c3d4'),
            readOnly:    true,
            trailingIcon: Icons.copy,
          ),
        ),
        CatalogEntry(
          name:        'Disabled',
          description: 'enabled: false — grayed out, no interaction',
          tags:        ['disabled', 'inactive'],
          builder: (_) => const DSInput(
            label:   'Account type',
            hint:    'Free plan',
            enabled: false,
          ),
        ),
        CatalogEntry(
          name:        'With Prefix / Suffix Text',
          description: 'prefixText / suffixText for units or symbols',
          tags:        ['prefix', 'suffix', 'unit', 'currency'],
          builder: (_) => Column(
            children: [
              DSInput(label: 'Price', hint: '0', prefixText: '\$ ', keyboardType: TextInputType.number),
              SizedBox(height: DSSpacing.s5),
              DSInput(label: 'Weight', hint: '0.0', suffixText: ' kg', keyboardType: TextInputType.number),
            ],
          ),
        ),
      ],
    );
  }
}
