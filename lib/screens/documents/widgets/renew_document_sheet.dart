import 'package:flutter/material.dart';

import '../models/document_model.dart';
import 'add_document_sheet.dart';
import 'document_renewal_dialog.dart';

class RenewDocumentSheet extends StatelessWidget {
  const RenewDocumentSheet({
    super.key,
    required this.document,
    required this.action,
  }) : assert(action != DocumentRenewalAction.cancel);

  final Document document;
  final DocumentRenewalAction action;

  @override
  Widget build(BuildContext context) {
    return AddDocumentSheet(renewalDocument: document, renewalAction: action);
  }
}
