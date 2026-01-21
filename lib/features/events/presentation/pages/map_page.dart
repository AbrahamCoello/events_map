import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'dart:math' as math;

import '../../data/venue_data.dart';
import '../../domain/entities/venue.dart';
import 'venue_detail_page.dart';
import '../../../../core/widgets/network_image_with_placeholder.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  List<Symbol> venueSymbols = [];
  MaplibreMapController? mapController;
  Venue? selectedVenue;
  Map<String, Venue> symbolToVenueMap = {};
  LatLng? currentLocation;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() {
          currentLocation = const LatLng(11.4045, -69.6734); // Fallback a Coro
        });
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() {
            currentLocation = const LatLng(11.4045, -69.6734); // Fallback a Coro
          });
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() {
          currentLocation = const LatLng(11.4045, -69.6734); // Fallback a Coro
        });
        return;
      }

      Position position = await Geolocator.getCurrentPosition();
      setState(() {
        currentLocation = LatLng(position.latitude, position.longitude);
      });
    } catch (e) {
      setState(() {
        currentLocation = const LatLng(11.4045, -69.6734); // Fallback a Coro
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF020617), Color(0xFF0F172A)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [Color(0xFF06B6D4), Color(0xFFA855F7)],
                      ).createShader(bounds),
                      child: Text(
                        'MAPA',
                        style: GoogleFonts.inter(
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Stack(
                  children: [
                    Container(
                      margin: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFF1E293B)),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: currentLocation != null
                            ? MaplibreMap(
                                styleString:
                                    'https://tiles.openfreemap.org/styles/liberty',
                                onMapCreated: _onMapCreated,
                                onStyleLoadedCallback: _onStyleLoaded,
                                onMapClick: _onMapClick,
                                initialCameraPosition: CameraPosition(
                                  target: currentLocation!,
                                  zoom: 13.0,
                                ),
                              )
                            : const Center(
                                child: CircularProgressIndicator(
                                  color: Color(0xFF6366F1),
                                ),
                              ),
                      ),
                    ),
                    // Indicador de ubicación
                    Positioned(
                      top: 32,
                      right: 32,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF6366F1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.map,
                              color: Colors.white,
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Coro, Venezuela',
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
                    // Tarjeta de venue seleccionado
                    if (selectedVenue != null)
                      Positioned(
                        bottom: 16,
                        left: 16,
                        right: 16,
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0F172A),
                            border: Border.all(
                              color: const Color(0xFF6366F1),
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.3),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: NetworkImageWithPlaceholder(
                                      imageUrl: selectedVenue!.image,
                                      width: 60,
                                      height: 60,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          selectedVenue!.name,
                                          style: GoogleFonts.inter(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          selectedVenue!.area,
                                          style: GoogleFonts.inter(
                                            fontSize: 12,
                                            color: const Color(0xFF94A3B8),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          selectedVenue!.address,
                                          style: GoogleFonts.inter(
                                            fontSize: 11,
                                            color: const Color(0xFF94A3B8),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          selectedVenue!.schedule,
                                          style: GoogleFonts.inter(
                                            fontSize: 11,
                                            color: const Color(0xFF94A3B8),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.star,
                                              color: Color(0xFFFBBF24),
                                              size: 16,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              selectedVenue!.rating.toString(),
                                              style: GoogleFonts.inter(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () =>
                                        setState(() => selectedVenue = null),
                                    icon: const Icon(
                                      Icons.close,
                                      color: Color(0xFF94A3B8),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                VenueDetailPage(
                                              venue: selectedVenue!,
                                            ),
                                          ),
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            const Color(0xFF6366F1),
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 12),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                      ),
                                      child: Text(
                                        'Ver Detalles',
                                        style: GoogleFonts.inter(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onMapCreated(MaplibreMapController controller) {
    mapController = controller;
    mapController!.onSymbolTapped.add(_onSymbolTapped);
  }

  void _onStyleLoaded() {
    print('Map style loaded, loading custom marker...');
    _loadCustomMarkerAndAddVenues();
  }

  void _loadCustomMarkerAndAddVenues() async {
    if (mapController == null) return;

    try {
      // Cargar imagen personalizada
      final ByteData bytes =
          await rootBundle.load('assets/symbols/custom-marker.png');
      final Uint8List imageData = bytes.buffer.asUint8List();
      await mapController!.addImage('custom-marker', imageData);
      print('Custom marker image loaded successfully');

      _addVenueMarkers();
    } catch (e) {
      print('Error loading custom marker: $e');
    }
  }

  void _addVenueMarkers() async {
    if (mapController == null) return;

    print('Adding ${VenueData.venues.length} venue markers...');

    for (int i = 0; i < VenueData.venues.length; i++) {
      final venue = VenueData.venues[i];
      print(
          'Adding marker for ${venue.name} at ${venue.latitude}, ${venue.longitude}');

      try {
        final symbol = await mapController!.addSymbol(
          SymbolOptions(
            geometry: LatLng(venue.latitude, venue.longitude),
            iconImage: 'custom-marker',
          ),
        );
        venueSymbols.add(symbol);
        symbolToVenueMap[symbol.id] = venue;
        print(
            'Marker added successfully for ${venue.name} with ID: ${symbol.id}');
      } catch (e) {
        print('Error adding marker for ${venue.name}: $e');
      }
    }
  }

  void _onMapClick(math.Point<double> point, LatLng coordinates) {
    // Buscar venue más cercano al click con tolerancia más amplia
    Venue? closestVenue;
    double minDistance = double.infinity;

    for (final venue in VenueData.venues) {
      final distance = _calculateDistance(
        coordinates.latitude,
        coordinates.longitude,
        venue.latitude,
        venue.longitude,
      );

      if (distance < minDistance && distance < 0.01) {
        // Tolerancia más amplia
        minDistance = distance;
        closestVenue = venue;
      }
    }

    if (closestVenue != null) {
      _selectVenue(closestVenue);
    } else {
      setState(() => selectedVenue = null);
    }
  }

  double _calculateDistance(
      double lat1, double lon1, double lat2, double lon2) {
    return ((lat1 - lat2).abs() + (lon1 - lon2).abs());
  }

  void _selectVenue(Venue venue) {
    setState(() {
      selectedVenue = venue;
    });
  }

  void _onSymbolTapped(Symbol symbol) {
    print('Symbol tapped with ID: ${symbol.id}');
    final venue = symbolToVenueMap[symbol.id];
    if (venue != null) {
      print('Found venue: ${venue.name}');
      _selectVenue(venue);
    } else {
      print('No venue found for symbol ID: ${symbol.id}');
    }
  }

  @override
  void dispose() {
    mapController?.onSymbolTapped.remove(_onSymbolTapped);
    super.dispose();
  }
}
