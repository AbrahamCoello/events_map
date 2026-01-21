import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../domain/entities/venue.dart';
import '../../../../core/services/favorites_service.dart';
import '../../../../core/services/rating_service.dart';
import '../../../../core/widgets/network_image_with_placeholder.dart';
import '../../../../core/widgets/rating_widgets.dart';

class VenueDetailPage extends StatefulWidget {
  final Venue venue;

  const VenueDetailPage({super.key, required this.venue});

  @override
  State<VenueDetailPage> createState() => _VenueDetailPageState();
}

class _VenueDetailPageState extends State<VenueDetailPage> {
  bool isFavorite = false;
  double? userRating;

  @override
  void initState() {
    super.initState();
    _checkFavoriteStatus();
    _loadUserRating();
  }

  @override
  void didUpdateWidget(VenueDetailPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.venue.id != widget.venue.id) {
      _loadUserRating();
    }
  }

  Future<void> _checkFavoriteStatus() async {
    final favorite = await FavoritesService.isFavorite(widget.venue.id);
    setState(() {
      isFavorite = favorite;
    });
  }

  Future<void> _loadUserRating() async {
    final rating = await RatingService.getUserRating(widget.venue.id);
    setState(() {
      userRating = rating;
    });
  }

  Future<void> _toggleFavorite() async {
    await FavoritesService.toggleFavorite(widget.venue.id);
    setState(() {
      isFavorite = !isFavorite;
    });
  }

  Future<void> _updateUserRating(double rating) async {
    await RatingService.setUserRating(widget.venue.id, rating);
    setState(() {
      userRating = rating;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(children: [
      _buildHeader(context),
      Expanded(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.venue.name,
                    style: GoogleFonts.inter(
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${widget.venue.type} • ${widget.venue.area}',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          color: const Color(0xFF6366F1),
                        ),
                      ),
                      GestureDetector(
                        onTap: _toggleFavorite,
                        child: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite
                              ? const Color(0xFFEF4444)
                              : const Color(0xFF64748B),
                          size: 28,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 16,
                        color: const Color(0xFF64748B),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          widget.venue.address,
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Botón "Cómo llegar"
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _showNavigationOptions,
                      icon: const Icon(Icons.navigation_rounded, size: 20),
                      label: Text(
                        'Cómo llegar',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF10B981),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 16,
                        color: const Color(0xFF64748B),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        widget.venue.schedule,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.venue.description,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: const Color(0xFF64748B),
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'INFRAESTRUCTURA',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF64748B),
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 12),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isTablet = constraints.maxWidth > 600;
                      if (isTablet) {
                        return Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: _FeatureCard(
                                    icon: Icons.flash_on,
                                    label: 'Planta',
                                    isAvailable: widget.venue.features.planta,
                                    color: const Color(0xFF10B981),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _FeatureCard(
                                    icon: Icons.ac_unit,
                                    label: 'Aire Acond.',
                                    isAvailable: widget.venue.features.ac,
                                    color: const Color(0xFF06B6D4),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _FeatureCard(
                                    icon: Icons.credit_card,
                                    label: 'Punto Venta',
                                    isAvailable:
                                        widget.venue.features.puntoVenta,
                                    color: const Color(0xFFA855F7),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: _FeatureCard(
                                    icon: Icons.attach_money,
                                    label: 'Efectivo',
                                    isAvailable: widget.venue.features.efectivo,
                                    color: const Color(0xFF10B981),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _FeatureCard(
                                    icon: Icons.smartphone,
                                    label: 'Pago Móvil',
                                    isAvailable:
                                        widget.venue.features.pagoMovil,
                                    color: const Color(0xFF06B6D4),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _FeatureCard(
                                    icon: Icons.local_parking,
                                    label: 'Estacionamiento',
                                    isAvailable: widget.venue.features.parking,
                                    color: const Color(0xFFF59E0B),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      } else {
                        return Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: _FeatureCard(
                                    icon: Icons.flash_on,
                                    label: 'Planta',
                                    isAvailable: widget.venue.features.planta,
                                    color: const Color(0xFF10B981),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _FeatureCard(
                                    icon: Icons.ac_unit,
                                    label: 'Aire Acond.',
                                    isAvailable: widget.venue.features.ac,
                                    color: const Color(0xFF06B6D4),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: _FeatureCard(
                                    icon: Icons.credit_card,
                                    label: 'Punto Venta',
                                    isAvailable:
                                        widget.venue.features.puntoVenta,
                                    color: const Color(0xFFA855F7),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _FeatureCard(
                                    icon: Icons.attach_money,
                                    label: 'Efectivo',
                                    isAvailable: widget.venue.features.efectivo,
                                    color: const Color(0xFF10B981),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: _FeatureCard(
                                    icon: Icons.smartphone,
                                    label: 'Pago Móvil',
                                    isAvailable:
                                        widget.venue.features.pagoMovil,
                                    color: const Color(0xFF06B6D4),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _FeatureCard(
                                    icon: Icons.local_parking,
                                    label: 'Estacionamiento',
                                    isAvailable: widget.venue.features.parking,
                                    color: const Color(0xFFF59E0B),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'CARACTERÍSTICAS',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF64748B),
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: widget.venue.tags.map((tag) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E293B),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          tag,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'CALIFICACIÓN',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF64748B),
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFF334155)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RatingDisplay(
                          generalRating: widget.venue.rating,
                          userRating: userRating,
                          size: 18,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Tu calificación:',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        InteractiveStarRating(
                          initialRating: userRating ?? 0,
                          onRatingChanged: _updateUserRating,
                          size: 28,
                        ),
                        if (userRating != null) ...[
                          const SizedBox(height: 8),
                          GestureDetector(
                            onTap: () async {
                              await RatingService.removeUserRating(
                                  widget.venue.id);
                              setState(() {
                                userRating = null;
                              });
                            },
                            child: Text(
                              'Eliminar mi calificación',
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                color: const Color(0xFFEF4444),
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (widget.venue.gallery != null &&
                      widget.venue.gallery!.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    Text(
                      'GALERÍA',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF64748B),
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildGallery(),
                  ],
                  if (widget.venue.contact != null) ...[
                    const SizedBox(height: 24),
                    Text(
                      'CONTACTO',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF64748B),
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildContactSection(),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    ]));
  }

  Widget _buildHeader(BuildContext context) {
    return Stack(
      children: [
        NetworkImageWithPlaceholder(
          imageUrl: widget.venue.image,
          height: 280,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        Container(
          height: 280,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                const Color(0xFF020617).withOpacity(0.8),
              ],
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: RatingDisplay(
                    generalRating: widget.venue.rating,
                    userRating: userRating,
                    size: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContactSection() {
    final contact = widget.venue.contact!;
    final contactItems = <Widget>[];

    if (contact.phone != null) {
      contactItems.add(_ContactItem(
        icon: Icons.phone,
        label: 'Teléfono',
        value: contact.phone!,
        onTap: () => _makePhoneCall(contact.phone!),
      ));
    }

    if (contact.whatsapp != null) {
      contactItems.add(_ContactItem(
        icon: Icons.chat,
        label: 'WhatsApp',
        value: contact.whatsapp!,
        onTap: () => _launchUrl(
            'https://wa.me/${contact.whatsapp!.replaceAll('+', '')}'),
      ));
    }

    if (contact.instagram != null) {
      contactItems.add(_ContactItem(
        icon: Icons.camera_alt,
        label: 'Instagram',
        value: contact.instagram!,
        onTap: () => _launchUrl(
            'https://instagram.com/${contact.instagram!.replaceAll('@', '')}'),
      ));
    }

    if (contact.facebook != null) {
      contactItems.add(_ContactItem(
        icon: Icons.facebook,
        label: 'Facebook',
        value: contact.facebook!,
        onTap: () => _launchUrl('https://facebook.com/${contact.facebook}'),
      ));
    }

    if (contact.email != null) {
      contactItems.add(_ContactItem(
        icon: Icons.email,
        label: 'Email',
        value: contact.email!,
        onTap: () => _launchUrl('mailto:${contact.email}'),
      ));
    }

    return Column(
      children: contactItems,
    );
  }

  Widget _buildGallery() {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: widget.venue.gallery!.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => _showImageViewer(index),
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              width: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFF334155)),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: NetworkImageWithPlaceholder(
                  imageUrl: widget.venue.gallery![index],
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _showImageViewer(int initialIndex) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => _ImageViewer(
          images: widget.venue.gallery!,
          initialIndex: initialIndex,
        ),
      ),
    );
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      // Si no puede hacer la llamada, copiar al portapapeles
      await Clipboard.setData(ClipboardData(text: phoneNumber));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Número copiado: $phoneNumber'),
            backgroundColor: Colors.green,
          ),
        );
      }
    }
  }

  Future<void> _launchUrl(String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.platformDefault);
      } else {
        print('Cannot launch $url - no app available');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('No se puede abrir $url'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      print('Error launching $url: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error al abrir el enlace'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // Mostrar opciones de navegación
  void _showNavigationOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '¿Cómo quieres llegar?',
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.venue.name,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: const Color(0xFF64748B),
              ),
            ),
            const SizedBox(height: 24),
            _NavigationOption(
              icon: Icons.map,
              title: 'Google Maps',
              subtitle: 'Navegación con Google Maps',
              color: const Color(0xFF4285F4),
              onTap: () {
                Navigator.pop(context);
                _launchGoogleMaps();
              },
            ),
            const SizedBox(height: 12),
            _NavigationOption(
              icon: Icons.navigation,
              title: 'Waze',
              subtitle: 'Navegación con Waze',
              color: const Color(0xFF33CCFF),
              onTap: () {
                Navigator.pop(context);
                _launchWaze();
              },
            ),
          ],
        ),
      ),
    );
  }

  // Abrir Google Maps
  Future<void> _launchGoogleMaps() async {
    final lat = widget.venue.latitude;
    final lng = widget.venue.longitude;

    // Intentar abrir app de Google Maps
    final googleMapsUrl = Uri.parse('google.navigation:q=$lat,$lng&mode=d');

    if (await canLaunchUrl(googleMapsUrl)) {
      await launchUrl(googleMapsUrl);
    } else {
      // Fallback a Google Maps web
      final webUrl = Uri.parse(
          'https://www.google.com/maps/dir/?api=1&destination=$lat,$lng&travelmode=driving');
      if (await canLaunchUrl(webUrl)) {
        await launchUrl(webUrl, mode: LaunchMode.externalApplication);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('No se puede abrir Google Maps'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  // Abrir Waze
  Future<void> _launchWaze() async {
    final lat = widget.venue.latitude;
    final lng = widget.venue.longitude;

    final wazeUrl = Uri.parse('waze://?ll=$lat,$lng&navigate=yes');

    if (await canLaunchUrl(wazeUrl)) {
      await launchUrl(wazeUrl);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Waze no está instalado'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    }
  }
}

class _ContactItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  const _ContactItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFF334155)),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 16,
              color: const Color(0xFF06B6D4),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    color: const Color(0xFF64748B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  value,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const Spacer(),
            const Icon(
              Icons.open_in_new,
              size: 14,
              color: Color(0xFF64748B),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isAvailable;
  final Color color;

  const _FeatureCard({
    required this.icon,
    required this.label,
    required this.isAvailable,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isAvailable ? color.withOpacity(0.1) : const Color(0xFF1E293B),
        border: Border.all(
          color: isAvailable ? color.withOpacity(0.3) : const Color(0xFF1E293B),
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 16,
            color: isAvailable ? color : const Color(0xFF64748B),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: isAvailable ? color : const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImageViewer extends StatefulWidget {
  final List<String> images;
  final int initialIndex;

  const _ImageViewer({
    required this.images,
    required this.initialIndex,
  });

  @override
  State<_ImageViewer> createState() => _ImageViewerState();
}

class _NavigationOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _NavigationOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFF334155)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: color,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Color(0xFF64748B),
            ),
          ],
        ),
      ),
    );
  }
}

class _ImageViewerState extends State<_ImageViewer> {
  late PageController _pageController;
  late int currentIndex;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          '${currentIndex + 1} de ${widget.images.length}',
          style: GoogleFonts.inter(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: PageView.builder(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        itemCount: widget.images.length,
        itemBuilder: (context, index) {
          return Center(
            child: InteractiveViewer(
              child: NetworkImageWithPlaceholder(
                imageUrl: widget.images[index],
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.contain,
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
