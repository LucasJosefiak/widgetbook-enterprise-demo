import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:widgetbook/widgetbook.dart';

/// Custom docs builder that provides a modern documentation layout for
/// every component in the design system Widgetbook.
///
/// Layout:
///   1. Component name (title)
///   2. Description (from dart doc comments)
///   3. Usage section with copyable code snippet
///   4. Preview of the primary story
///   5. All stories with their args tables
List<DocBlock> customDocsBuilder() {
  return [
    const _ComponentHeaderBlock(),
    const _DescriptionBlock(),
    const _UsageCodeBlock(),
    const _PreviewBlock(),
    const _AllStoriesBlock(),
  ];
}

// ---------------------------------------------------------------------------
// Component Header
// ---------------------------------------------------------------------------

class _ComponentHeaderBlock extends DocBlock {
  const _ComponentHeaderBlock();

  @override
  Widget build(BuildContext context) {
    final state = WidgetbookState.of(context);
    final component = state.component!;
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Breadcrumb path
        if (component.path.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              component.path.replaceAll('/', ' / ').toUpperCase(),
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.2,
              ),
            ),
          ),
        // Component name
        Text(
          component.name,
          style: theme.textTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        // Story count badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest.withAlpha(80),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            '${component.stories.length} ${component.stories.length == 1 ? 'story' : 'stories'}',
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurface.withAlpha(160),
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Description
// ---------------------------------------------------------------------------

class _DescriptionBlock extends DocBlock {
  const _DescriptionBlock();

  @override
  Widget build(BuildContext context) {
    final state = WidgetbookState.of(context);
    final component = state.component!;
    final theme = Theme.of(context);
    final docComment = component.docComment;

    if (docComment == null || docComment.isEmpty) {
      return const SizedBox.shrink();
    }

    // Parse the doc comment into sections
    final sections = _parseDocComment(docComment);

    return _DocSection(
      icon: Icons.description_outlined,
      title: 'Description',
      theme: theme,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Main description (first paragraph)
          if (sections.description.isNotEmpty)
            Text(
              sections.description,
              style: theme.textTheme.bodyMedium?.copyWith(
                height: 1.6,
                color: theme.colorScheme.onSurface.withAlpha(200),
              ),
            ),
          // Key features
          if (sections.features.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              'Key Features',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            ...sections.features.map(
              (feature) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.check_circle,
                      size: 14,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        feature,
                        style: theme.textTheme.bodySmall?.copyWith(
                          height: 1.4,
                          color: theme.colorScheme.onSurface.withAlpha(180),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Usage / Code Snippet
// ---------------------------------------------------------------------------

class _UsageCodeBlock extends DocBlock {
  const _UsageCodeBlock();

  @override
  Widget build(BuildContext context) {
    final state = WidgetbookState.of(context);
    final component = state.component!;
    final theme = Theme.of(context);
    final docComment = component.docComment ?? '';

    // Extract code example from doc comment if present
    final codeExample = _extractCodeExample(docComment);
    // Build a basic usage snippet if no example found
    final code = codeExample ?? _buildDefaultUsage(component);

    final fullCode =
        "import 'package:shadcn_flutter/shadcn_flutter.dart';\n\n$code";

    return _DocSection(
      icon: Icons.code,
      title: 'Usage',
      theme: theme,
      child: _CodeSnippet(
        code: fullCode,
        theme: theme,
        label: 'Dart',
      ),
    );
  }
}

class _CodeSnippet extends StatefulWidget {
  const _CodeSnippet({
    required this.code,
    required this.theme,
    required this.label,
  });

  final String code;
  final ThemeData theme;
  final String label;

  @override
  State<_CodeSnippet> createState() => _CodeSnippetState();
}

class _CodeSnippetState extends State<_CodeSnippet> {
  bool _copied = false;

  void _copyToClipboard() {
    Clipboard.setData(ClipboardData(text: widget.code));
    setState(() => _copied = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = widget.theme.colorScheme;
    final isDark = widget.theme.brightness == Brightness.dark;
    final bgColor = isDark
        ? colorScheme.surfaceContainerHighest
        : const Color(0xFF1E1E2E);
    final textColor = isDark
        ? colorScheme.onSurface
        : const Color(0xFFCDD6F4);
    final labelColor = isDark
        ? colorScheme.onSurface.withAlpha(100)
        : const Color(0xFF6C7086);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header bar with label and copy button
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: labelColor.withAlpha(30),
                ),
              ),
            ),
            child: Row(
              children: [
                Text(
                  widget.label,
                  style: widget.theme.textTheme.labelSmall?.copyWith(
                    color: labelColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: _copyToClipboard,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _copied ? Icons.check : Icons.copy_outlined,
                          size: 14,
                          color: _copied
                              ? const Color(0xFFA6E3A1)
                              : labelColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _copied ? 'Copied!' : 'Copy',
                          style: widget.theme.textTheme.labelSmall?.copyWith(
                            color: _copied
                                ? const Color(0xFFA6E3A1)
                                : labelColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Code content
          Padding(
            padding: const EdgeInsets.all(16),
            child: SelectableText(
              widget.code,
              style: TextStyle(
                fontFamily: 'GeistMono',
                fontSize: 13,
                height: 1.6,
                color: textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Preview
// ---------------------------------------------------------------------------

class _PreviewBlock extends DocBlock {
  const _PreviewBlock();

  @override
  Widget build(BuildContext context) {
    final state = WidgetbookState.of(context);
    final component = state.component!;
    final theme = Theme.of(context);
    final primaryStory = component.stories.first;

    return _DocSection(
      icon: Icons.visibility_outlined,
      title: 'Preview',
      theme: theme,
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 120),
        decoration: BoxDecoration(
          border: Border.all(color: theme.colorScheme.outlineVariant),
          borderRadius: BorderRadius.circular(10),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(9),
          child: Container(
            color: theme.colorScheme.surface,
            padding: const EdgeInsets.all(24),
            child: Center(
              child: primaryStory.buildWithConfig(context, state.config),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// All Stories
// ---------------------------------------------------------------------------

class _AllStoriesBlock extends DocBlock {
  const _AllStoriesBlock();

  @override
  Widget build(BuildContext context) {
    final state = WidgetbookState.of(context);
    final component = state.component!;
    final theme = Theme.of(context);

    return _DocSection(
      icon: Icons.auto_stories_outlined,
      title: 'Stories',
      theme: theme,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (int i = 0; i < component.stories.length; i++) ...[
            if (i > 0) const SizedBox(height: 24),
            _StoryCard(story: component.stories[i], theme: theme),
          ],
        ],
      ),
    );
  }
}

class _StoryCard extends StatelessWidget {
  const _StoryCard({required this.story, required this.theme});

  final Story story;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final state = WidgetbookState.of(context);
    final args = story.args.safeList;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Story header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest.withAlpha(40),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(9),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.play_circle_outline,
                  size: 16,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  story.name,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () => state.goToStory(story),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withAlpha(20),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'Open',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Story preview
          Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 80),
            padding: const EdgeInsets.all(20),
            child: Center(
              child: story.buildWithConfig(context, state.config),
            ),
          ),
          // Args table
          if (args.isNotEmpty) ...[
            Divider(
              height: 1,
              color: theme.colorScheme.outlineVariant,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Args',
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.onSurface.withAlpha(160),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _ArgsTable(args: args, theme: theme),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ArgsTable extends StatelessWidget {
  const _ArgsTable({required this.args, required this.theme});

  final List<Arg<dynamic>> args;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Table(
      border: TableBorder.all(
        color: theme.colorScheme.outlineVariant.withAlpha(120),
        borderRadius: BorderRadius.circular(6),
      ),
      columnWidths: const {
        0: FlexColumnWidth(2),
        1: FlexColumnWidth(3),
      },
      children: [
        // Header
        TableRow(
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest.withAlpha(60),
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(6),
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                'Name',
                style: theme.textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.onSurface.withAlpha(160),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                'Value',
                style: theme.textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.onSurface.withAlpha(160),
                ),
              ),
            ),
          ],
        ),
        // Rows
        for (final arg in args)
          TableRow(
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: Text(
                  arg.name,
                  style: TextStyle(
                    fontFamily: 'GeistMono',
                    fontSize: 12,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Text(
                  arg.value.toString(),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withAlpha(180),
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Shared: Section wrapper
// ---------------------------------------------------------------------------

class _DocSection extends StatelessWidget {
  const _DocSection({
    required this.icon,
    required this.title,
    required this.theme,
    required this.child,
  });

  final IconData icon;
  final String title;
  final ThemeData theme;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: theme.colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        child,
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

class _ParsedDocComment {
  const _ParsedDocComment({
    required this.description,
    required this.features,
    required this.codeExample,
  });

  final String description;
  final List<String> features;
  final String? codeExample;
}

_ParsedDocComment _parseDocComment(String docComment) {
  final lines = docComment.split('\n');
  final descriptionLines = <String>[];
  final features = <String>[];
  String? codeExample;
  var inCodeBlock = false;
  final codeLines = <String>[];
  var inFeatures = false;

  for (final line in lines) {
    final trimmed = line.trim();

    if (trimmed.startsWith('```')) {
      if (inCodeBlock) {
        codeExample = codeLines.join('\n');
        inCodeBlock = false;
      } else {
        inCodeBlock = true;
        codeLines.clear();
      }
      continue;
    }

    if (inCodeBlock) {
      codeLines.add(line);
      continue;
    }

    // Detect feature lists (lines starting with - **)
    if (trimmed.startsWith('- **') || trimmed.startsWith('* **')) {
      inFeatures = true;
      // Extract text: "- **Bold**: description" → "Bold: description"
      final cleaned = trimmed
          .replaceFirst(RegExp(r'^[-*]\s*'), '')
          .replaceAll('**', '');
      features.add(cleaned);
      continue;
    }

    if (inFeatures && (trimmed.startsWith('- ') || trimmed.startsWith('* '))) {
      features.add(trimmed.replaceFirst(RegExp(r'^[-*]\s*'), ''));
      continue;
    }

    // Skip section headers like "## Key Features"
    if (trimmed.startsWith('#')) {
      inFeatures = false;
      continue;
    }

    // Skip empty lines in features
    if (inFeatures && trimmed.isEmpty) {
      inFeatures = false;
      continue;
    }

    // Everything else before features is description
    if (!inFeatures && features.isEmpty) {
      descriptionLines.add(trimmed);
    }
  }

  // Clean description: join, collapse whitespace, trim
  final description = descriptionLines
      .join(' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .replaceAll(RegExp(r'\[(\w+)\]'), r'$1') // Remove markdown links
      .trim();

  return _ParsedDocComment(
    description: description,
    features: features,
    codeExample: codeExample,
  );
}

String? _extractCodeExample(String docComment) {
  final parsed = _parseDocComment(docComment);
  return parsed.codeExample;
}

String _buildDefaultUsage(Component component) {
  final name = component.name;
  final stories = component.stories;
  final args = stories.isNotEmpty ? stories.first.args.safeList : <Arg>[];

  if (args.isEmpty) {
    return '$name()';
  }

  final buffer = StringBuffer('$name(\n');
  for (final arg in args) {
    final value = arg.value;
    final valueStr = value is String ? "'$value'" : value.toString();
    buffer.writeln('  ${arg.name}: $valueStr,');
  }
  buffer.write(')');
  return buffer.toString();
}
