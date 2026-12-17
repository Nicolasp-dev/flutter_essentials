import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_essentials/config/helpers/picsum_images.dart';
import 'package:go_router/go_router.dart';

const int _loadScrollBoundary = 500;
const int _newPageEdge = 120;
const int _allowedBoundary = 150;
const int _pageLength = 5;
const double _imageHeight = 300;

List<int> _generateIds() => List.generate(_pageLength, (i) => i + 1);

class InfiniteScrollScreen extends StatefulWidget {
  const InfiniteScrollScreen({super.key});

  static const name = 'infinite_scroll_screen';

  @override
  State<InfiniteScrollScreen> createState() => _InfiniteScrollScreenState();
}

class _InfiniteScrollScreenState extends State<InfiniteScrollScreen> {
  final _scrollController = ScrollController();
  final List<int> _imagesIds = _generateIds();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      final bool isNearBottom =
          (_scrollController.position.pixels + _loadScrollBoundary) >=
          _scrollController.position.maxScrollExtent;

      if (isNearBottom) _loadNextPage();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadNextPage() async {
    if (_isLoading) return;

    setState(() => _isLoading = true);

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    setState(() {
      _addNextPage();
      _isLoading = false;
    });

    _displayNewPageEdge();
  }

  void _addNextPage() {
    final lastId = _imagesIds.last;
    _imagesIds.addAll(_generateIds().map((id) => lastId + id));
  }

  Future<void> _onRefresh() async {
    if (_isLoading) return;

    setState(() => _isLoading = true);

    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;

    setState(() {
      _isLoading = false;
      final lastId = _imagesIds.last;
      _imagesIds.clear();
      _imagesIds.add(lastId + 1);
      _addNextPage();
    });
  }

  void _displayNewPageEdge() {
    final bool canKeepScrolling =
        _scrollController.position.pixels + _allowedBoundary <=
        _scrollController.position.maxScrollExtent;

    if (canKeepScrolling) return;

    _scrollController.animateTo(
      _scrollController.position.pixels + _newPageEdge,
      duration: const Duration(milliseconds: 300),
      curve: Curves.fastOutSlowIn,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        removeBottom: true,
        child: RefreshIndicator(
          edgeOffset: 10,
          strokeWidth: 2,
          onRefresh: _onRefresh,
          child: ListView.builder(
            controller: _scrollController,
            itemCount: _imagesIds.length,
            itemBuilder: (context, i) {
              return _ImageTile(imageId: _imagesIds[i]);
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pop(),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: _isLoading
              ? const SpinPerfect(
                  key: ValueKey('loading'),
                  infinite: true,
                  child: Icon(Icons.refresh_rounded),
                )
              : const Icon(key: ValueKey('back'), Icons.chevron_left_outlined),
        ),
      ),
    );
  }
}

class _ImageTile extends StatelessWidget {
  const _ImageTile({required this._imageId});

  final int _imageId;

  @override
  Widget build(BuildContext context) {
    return FadeInImage(
      fit: BoxFit.cover,
      width: double.infinity,
      height: _imageHeight,
      placeholder: const AssetImage('assets/images/jar-loading.gif'),
      image: NetworkImage(PicsumImages.byId(_imageId, width: 500, height: 300)),
      imageErrorBuilder: (_, _, _) => const _ImageError(),
    );
  }
}

class _ImageError extends StatelessWidget {
  const _ImageError();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: _imageHeight,
      child: Center(
        child: Icon(Icons.broken_image_outlined, color: Colors.white, size: 48),
      ),
    );
  }
}
