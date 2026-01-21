import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/venue_data.dart';
import '../../domain/entities/venue.dart';
import 'venue_detail_page.dart';
import 'onboarding_page.dart';
import '../../../../core/services/favorites_service.dart';
import '../../../../core/services/rating_service.dart';
import '../../../../core/widgets/network_image_with_placeholder.dart';
import '../../../../core/widgets/rating_widgets.dart';

class HomePage extends StatefulWidget {
  final String? selectedMood;

  const HomePage({super.key, this.selectedMood});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: HomePageContent(selectedMood: widget.selectedMood),
    );
  }
}

class HomePageContent extends StatefulWidget {
  final String? selectedMood;

  const HomePageContent({super.key, this.selectedMood});

  @override
  State<HomePageContent> createState() => _HomePageContentState();
}

class _HomePageContentState extends State<HomePageContent> {
  Map<String, bool> filters = {};

  List<int> favoriteIds = [];
  String searchQuery = '';
  String selectedType = 'Todos';
  String selectedTag = 'Todos';
  int _refreshKey = 0;

  List<Venue> get filteredVenues {
    return VenueData.venues.where((venue) {
      if (widget.selectedMood != null && venue.mood != widget.selectedMood) {
        return false;
      }
      if (searchQuery.isNotEmpty &&
          !venue.name.toLowerCase().contains(searchQuery.toLowerCase())) {
        return false;
      }
      if (selectedType != 'Todos' && venue.type != selectedType) {
        return false;
      }
      if (selectedTag != 'Todos' && !venue.tags.contains(selectedTag)) {
        return false;
      }
      return true;
    }).toList();
  }

  List<String> get availableTypes {
    final moodFilteredVenues = widget.selectedMood != null
        ? VenueData.venues.where((v) => v.mood == widget.selectedMood).toList()
        : VenueData.venues;
    final types = moodFilteredVenues.map((v) => v.type).toSet().toList();
    types.insert(0, 'Todos');
    return types;
  }

  List<String> get availableTags {
    final moodFilteredVenues = widget.selectedMood != null
        ? VenueData.venues.where((v) => v.mood == widget.selectedMood).toList()
        : VenueData.venues;
    final tags = moodFilteredVenues.expand((v) => v.tags).toSet().toList();
    tags.insert(0, 'Todos');
    return tags;
  }

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final favorites = await FavoritesService.getFavorites();
    setState(() {
      favoriteIds = favorites;
      _refreshKey++; // Incrementar para forzar recreación de widgets
    });
  }

  IconData _getMoodIcon(String mood) {
    switch (mood) {
      case 'chill':
        return Icons.nightlight_round;
      case 'rumba':
        return Icons.flash_on;
      case 'cultural':
        return Icons.music_note;
      case 'gastro':
        return Icons.local_cafe;
      default:
        return Icons.mood;
    }
  }

  Color _getMoodColor(String mood) {
    switch (mood) {
      case 'chill':
        return const Color(0xFF6366F1);
      case 'rumba':
        return const Color(0xFFEF4444);
      case 'cultural':
        return const Color(0xFF10B981);
      case 'gastro':
        return const Color(0xFFF59E0B);
      default:
        return const Color(0xFF64748B);
    }
  }

  String _getMoodLabel(String mood) {
    switch (mood) {
      case 'chill':
        return 'Chill';
      case 'rumba':
        return 'Rumba';
      case 'cultural':
        return 'Cultura';
      case 'gastro':
        return 'Gastro';
      default:
        return mood;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildHeader(),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isTablet = constraints.maxWidth > 600;
              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isTablet ? 2 : 1,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: isTablet ? 1.05 : 0.75,
                ),
                itemCount: filteredVenues.length,
                itemBuilder: (context, index) {
                  final venue = filteredVenues[index];
                  return _VenueCard(
                    key: ValueKey('${venue.id}_$_refreshKey'),
                    venue: venue,
                    isFavorite: favoriteIds.contains(venue.id),
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => VenueDetailPage(venue: venue),
                        ),
                      );
                      await _loadFavorites();
                    },
                    onFavoriteToggle: () async {
                      await FavoritesService.toggleFavorite(venue.id);
                      await _loadFavorites();
                    },
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF020617).withOpacity(0.8),
        border: const Border(
          bottom: BorderSide(color: Color(0xFF0F172A)),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [Color(0xFF06B6D4), Color(0xFFA855F7)],
                        ).createShader(bounds),
                        child: Text(
                          'EXPLORAR',
                          style: GoogleFonts.inter(
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      if (widget.selectedMood != null) ...[
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              _getMoodIcon(widget.selectedMood!),
                              color: _getMoodColor(widget.selectedMood!),
                              size: 14,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Mood: ${_getMoodLabel(widget.selectedMood!)}',
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                color: const Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OnboardingPage(),
                        ),
                        (route) => false,
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF4F46E5),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFF6366F1)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.mood,
                            color: Colors.white,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Cambiar',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Barra de búsqueda
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF0F172A),
                  border: Border.all(color: const Color(0xFF1E293B)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                  style: GoogleFonts.inter(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Buscar venues...',
                    hintStyle:
                        GoogleFonts.inter(color: const Color(0xFF64748B)),
                    prefixIcon:
                        const Icon(Icons.search, color: Color(0xFF64748B)),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(16),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              // Filtros por tipo
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: availableTypes.map((type) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: _FilterChip(
                        label: type,
                        icon: Icons.category,
                        isSelected: selectedType == type,
                        onTap: () {
                          setState(() {
                            selectedType = type;
                          });
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 8),
              // Filtros por tags
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: availableTags.map((tag) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: _FilterChip(
                        label: tag,
                        icon: Icons.tag,
                        isSelected: selectedTag == tag,
                        onTap: () {
                          setState(() {
                            selectedTag = tag;
                          });
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF4F46E5) : const Color(0xFF0F172A),
          border: Border.all(
            color:
                isSelected ? const Color(0xFF6366F1) : const Color(0xFF1E293B),
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 12,
              color: Colors.white,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VenueCard extends StatefulWidget {
  final Venue venue;
  final VoidCallback onTap;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;

  const _VenueCard({
    super.key,
    required this.venue,
    required this.onTap,
    required this.isFavorite,
    required this.onFavoriteToggle,
  });

  @override
  State<_VenueCard> createState() => _VenueCardState();
}

class _VenueCardState extends State<_VenueCard> {
  double? userRating;

  @override
  void initState() {
    super.initState();
    _loadUserRating();
  }

  @override
  void didUpdateWidget(_VenueCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.venue.id != widget.venue.id) {
      _loadUserRating();
    }
  }

  Future<void> _loadUserRating() async {
    final rating = await RatingService.getUserRating(widget.venue.id);
    if (mounted) {
      setState(() {
        userRating = rating;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF0F172A),
          border: Border.all(color: const Color(0xFF1E293B)),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                NetworkImageWithPlaceholder(
                  imageUrl: widget.venue.image,
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: widget.onFavoriteToggle,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.6),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(
                            widget.isFavorite
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: widget.isFavorite
                                ? const Color(0xFFEF4444)
                                : Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: RatingDisplay(
                          generalRating: widget.venue.rating,
                          userRating: userRating,
                          size: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.venue.name,
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.venue.type.toUpperCase(),
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF6366F1),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 12,
                        color: const Color(0xFF64748B),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        widget.venue.address,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 12,
                        color: const Color(0xFF64748B),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        widget.venue.schedule,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: widget.venue.tags.take(2).map((tag) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E293B),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          tag,
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                      );
                    }).toList(),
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
