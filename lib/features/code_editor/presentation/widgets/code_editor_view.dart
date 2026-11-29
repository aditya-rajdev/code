import 'package:flutter/material.dart';
import 'package:flutter_code_editor/flutter_code_editor.dart';
import 'package:flutter_highlight/themes/atom-one-dark.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../app/theme/app_colors.dart';
import '../../domain/editor_language.dart';

class CodeEditorView extends StatefulWidget {
  final String initialCode;
  final EditorLanguage language;
  final ValueChanged<String>? onCodeChanged;
  final bool readOnly;

  const CodeEditorView({
    super.key,
    required this.initialCode,
    required this.language,
    this.onCodeChanged,
    this.readOnly = false,
  });

  @override
  State<CodeEditorView> createState() => _CodeEditorViewState();
}

class _CodeEditorViewState extends State<CodeEditorView> {
  late CodeController _codeController;

  @override
  void initState() {
    super.initState();
    _codeController = CodeController(
      text: widget.initialCode,
      language: widget.language.mode,
    );
    _codeController.addListener(_handleCodeChange);
  }

  @override
  void didUpdateWidget(covariant CodeEditorView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.language.id != widget.language.id) {
      _codeController.language = widget.language.mode;
    }
    if (oldWidget.initialCode != widget.initialCode &&
        _codeController.text != widget.initialCode) {
      _codeController.text = widget.initialCode;
    }
  }

  void _handleCodeChange() {
    widget.onCodeChanged?.call(_codeController.text);
  }

  @override
  void dispose() {
    _codeController.removeListener(_handleCodeChange);
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.codeEditorBg,
      child: CodeTheme(
        data: CodeThemeData(styles: atomOneDarkTheme),
        child: SingleChildScrollView(
          child: CodeField(
            controller: _codeController,
            textStyle: GoogleFonts.jetBrainsMono(
              fontSize: 13.5,
              height: 1.5,
              color: const Color(0xFFE6E6E6),
            ),
            gutterStyle: GutterStyle(
              width: 48,
              textAlign: TextAlign.right,
              margin: 14,
              textStyle: GoogleFonts.jetBrainsMono(
                fontSize: 12.5,
                color: const Color(0xFF5C6370),
              ),
              background: AppColors.codeEditorLineNumberBg,
            ),
            background: AppColors.codeEditorBg,
            readOnly: widget.readOnly,
          ),
        ),
      ),
    );
  }
}
