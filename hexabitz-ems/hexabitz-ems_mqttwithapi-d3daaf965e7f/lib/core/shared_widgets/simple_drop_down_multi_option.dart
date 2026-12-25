import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:ems/core/design/ems_motion.dart';
import 'package:ems/core/design/ems_tokens.dart';
import 'package:ems/core/strings_manager/strings_manager.dart';
import 'package:material_ui/material_ui.dart';

/// Multi-select field: chosen items show as chips; tapping opens a small
/// searchable list that grows out of the field. Up to 4 items can be picked
/// (as before). Stream event 1 clears the choice, 3 reloads the items.
class SimpleDropDownMultiOption extends StatefulWidget {
  final List<String> itemsOptions;
  final String? selectedItem;
  final Function(List<String>) onSelected;
  final String defaultText;
  final StreamController<int>? stream;

  final bool isVertical;
  final String? label;
  final bool enable;

  const SimpleDropDownMultiOption(
      {Key? key,
      required this.itemsOptions,
      this.defaultText = '',
      this.selectedItem,
      this.isVertical = true,
      this.label,
      required this.onSelected,
      this.stream,
      this.enable = true})
      : super(key: key);

  @override
  State<SimpleDropDownMultiOption> createState() =>
      _SimpleDropDownMultiOptionState();
}

class _SimpleDropDownMultiOptionState extends State<SimpleDropDownMultiOption>
    with SingleTickerProviderStateMixin {
  static const int _maxSelected = 4;

  late List<String> itemsOptions;
  final List<String> _selected = [];
  final OverlayPortalController _portal = OverlayPortalController();
  final LayerLink _link = LayerLink();
  late final AnimationController _anim =
      AnimationController(vsync: this, duration: EmsMotion.base);
  final TextEditingController _search = TextEditingController();
  StreamSubscription<int>? _sub;
  double _width = 260;

  @override
  void initState() {
    itemsOptions = widget.itemsOptions.toList();
    _sub = widget.stream?.stream.listen((event) {
      if (event == 1) {
        _clear();
      }
      if (event == 3) {
        itemsOptions = widget.itemsOptions.toList();
        _clear();
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    _sub?.cancel();
    _anim.dispose();
    _search.dispose();
    super.dispose();
  }

  void _clear() {
    if (!mounted) return;
    setState(() => _selected.clear());
    widget.onSelected(List<String>.from(_selected));
  }

  void _toggle(String item) {
    setState(() {
      if (_selected.contains(item)) {
        _selected.remove(item);
      } else if (_selected.length < _maxSelected) {
        _selected.add(item);
      }
    });
    widget.onSelected(List<String>.from(_selected));
  }

  void _open() {
    if (!widget.enable) return;
    _search.clear();
    _portal.show();
    _anim.forward(from: 0);
  }

  Future<void> _close() async {
    await _anim.reverse();
    if (mounted) _portal.hide();
  }

  @override
  Widget build(BuildContext context) {
    final hasLabel = widget.label?.isNotEmpty ?? false;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 8.0),
      child: Flex(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        direction: widget.isVertical ? Axis.vertical : Axis.horizontal,
        children: [
          if (hasLabel)
            Flexible(
              flex: 1,
              fit: FlexFit.loose,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 6, right: 6),
                child: Text(widget.label!,
                    style: Theme.of(context).textTheme.labelMedium),
              ),
            ),
          Flexible(
            flex: 1,
            fit: FlexFit.loose,
            child: LayoutBuilder(builder: (context, c) {
              if (c.maxWidth.isFinite) _width = c.maxWidth;
              return CompositedTransformTarget(
                link: _link,
                child: OverlayPortal(
                  controller: _portal,
                  overlayChildBuilder: _buildPopup,
                  child: _buildField(context),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildField(BuildContext context) {
    final enabled = widget.enable;
    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.forbidden,
      child: GestureDetector(
        onTap: _open,
        child: AnimatedContainer(
          duration: EmsMotion.base,
          curve: EmsMotion.settle,
          constraints: const BoxConstraints(minHeight: 44),
          padding: const EdgeInsetsDirectional.fromSTEB(10, 6, 6, 6),
          decoration: BoxDecoration(
            color: enabled ? EmsColors.surfaceSunk : EmsColors.canvas,
            borderRadius: EmsRadius.field,
            border: Border.all(
                color: _portal.isShowing ? EmsColors.brand : EmsColors.line,
                width: _portal.isShowing ? 1.6 : 1),
          ),
          child: Row(
            children: [
              Expanded(
                child: AnimatedSize(
                  duration: EmsMotion.base,
                  curve: EmsMotion.settle,
                  alignment: AlignmentDirectional.centerStart,
                  child: _selected.isEmpty
                      ? Text(
                          widget.defaultText,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: enabled ? EmsColors.faint : EmsColors.lineStrong),
                        )
                      : Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            for (final e in _selected)
                              EmsEntrance(
                                key: ValueKey(e),
                                scale: 0.8,
                                offset: Offset.zero,
                                duration: EmsMotion.base,
                                child: _Chip(
                                  label: e,
                                  onRemove: enabled ? () => _toggle(e) : null,
                                ),
                              ),
                          ],
                        ),
                ),
              ),
              if (_selected.isNotEmpty && enabled)
                IconButton(
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(Icons.close_rounded, size: 18),
                  onPressed: _clear,
                ),
              AnimatedRotation(
                turns: _portal.isShowing ? 0.5 : 0,
                duration: EmsMotion.base,
                curve: EmsMotion.settle,
                child: Icon(Icons.keyboard_arrow_down_rounded,
                    color: enabled ? EmsColors.muted : EmsColors.lineStrong),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPopup(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _close,
          ),
        ),
        CompositedTransformFollower(
          link: _link,
          targetAnchor: Alignment.bottomLeft,
          followerAnchor: Alignment.topLeft,
          offset: const Offset(0, 6),
          child: Align(
            alignment: Alignment.topLeft,
            child: AnimatedBuilder(
              animation: _anim,
              builder: (context, child) {
                final t = EmsMotion.settle.transform(_anim.value);
                return Opacity(
                  opacity: Curves.easeOut.transform(_anim.value),
                  child: Transform.translate(
                    offset: Offset(0, -8 * (1 - t)),
                    child: Transform.scale(
                      alignment: Alignment.topCenter,
                      scale: 0.96 + 0.04 * t,
                      child: child,
                    ),
                  ),
                );
              },
              child: _PopupList(
                width: _width.clamp(220, 420),
                items: itemsOptions,
                selected: _selected,
                max: _maxSelected,
                search: _search,
                onToggle: (e) {
                  _toggle(e);
                  (context as Element).markNeedsBuild();
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, this.onRemove});
  final String label;
  final VoidCallback? onRemove;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(10, 3, 4, 3),
      decoration: BoxDecoration(
        color: EmsColors.brandSoft,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 140),
            child: Text(label,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context)
                    .textTheme
                    .labelMedium
                    ?.copyWith(color: EmsColors.brandDeep)),
          ),
          if (onRemove != null)
            InkResponse(
              radius: 14,
              onTap: onRemove,
              child: const Padding(
                padding: EdgeInsets.all(2),
                child: Icon(Icons.close_rounded, size: 14, color: EmsColors.brandDeep),
              ),
            ),
        ],
      ),
    );
  }
}

class _PopupList extends StatefulWidget {
  const _PopupList({
    required this.width,
    required this.items,
    required this.selected,
    required this.max,
    required this.search,
    required this.onToggle,
  });
  final double width;
  final List<String> items;
  final List<String> selected;
  final int max;
  final TextEditingController search;
  final ValueChanged<String> onToggle;

  @override
  State<_PopupList> createState() => _PopupListState();
}

class _PopupListState extends State<_PopupList> {
  @override
  Widget build(BuildContext context) {
    final q = widget.search.text.toLowerCase();
    final shown =
        widget.items.where((e) => e.toLowerCase().contains(q)).toList();
    final full = widget.selected.length >= widget.max;
    return Material(
      color: EmsColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(EmsRadius.md),
        side: const BorderSide(color: EmsColors.line),
      ),
      shadowColor: Colors.transparent,
      child: Container(
        width: widget.width,
        constraints: const BoxConstraints(maxHeight: 320),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(EmsRadius.md),
          boxShadow: EmsShadows.lifted,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: TextField(
                controller: widget.search,
                autofocus: true,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: StringsManager.search.tr(),
                  prefixIcon: const Icon(Icons.search_rounded, size: 18),
                ),
              ),
            ),
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.only(bottom: 6),
                itemCount: shown.length,
                itemBuilder: (context, i) {
                  final e = shown[i];
                  final on = widget.selected.contains(e);
                  final disabled = full && !on;
                  return EmsEntrance(
                    index: i,
                    offset: const Offset(0, 6),
                    scale: 1,
                    duration: EmsMotion.base,
                    child: CheckboxListTile(
                      dense: true,
                      value: on,
                      enabled: !disabled,
                      controlAffinity: ListTileControlAffinity.leading,
                      title: Text(e,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: disabled ? EmsColors.faint : EmsColors.ink)),
                      onChanged: (_) {
                        widget.onToggle(e);
                        setState(() {});
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
