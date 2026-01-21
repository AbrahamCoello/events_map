import 'package:equatable/equatable.dart';

class Venue extends Equatable {
  final int id;
  final String name;
  final String type;
  final String area;
  final String mood;
  final String description;
  final double rating;
  final VenueFeatures features;
  final String image;
  final List<String>? gallery; // Nueva propiedad para galería
  final List<String> tags;
  final double latitude;
  final double longitude;
  final String address;
  final String schedule;
  final VenueContact? contact;

  const Venue({
    required this.id,
    required this.name,
    required this.type,
    required this.area,
    required this.mood,
    required this.description,
    required this.rating,
    required this.features,
    required this.image,
    this.gallery, // Opcional
    required this.tags,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.schedule,
    this.contact,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        type,
        area,
        mood,
        description,
        rating,
        features,
        image,
        gallery,
        tags,
        latitude,
        longitude,
        address,
        schedule,
        contact,
      ];
}

class VenueContact extends Equatable {
  final String? phone;
  final String? whatsapp;
  final String? instagram;
  final String? facebook;
  final String? email;
  final String? website;

  const VenueContact({
    this.phone,
    this.whatsapp,
    this.instagram,
    this.facebook,
    this.email,
    this.website,
  });

  @override
  List<Object?> get props => [phone, whatsapp, instagram, facebook, email, website];
}

class VenueFeatures extends Equatable {
  final bool planta;
  final bool ac;
  final bool puntoVenta; // Reemplaza zelle
  final bool efectivo;
  final bool pagoMovil;
  final bool parking;

  const VenueFeatures({
    required this.planta,
    required this.ac,
    required this.puntoVenta,
    required this.efectivo,
    required this.pagoMovil,
    required this.parking,
  });

  @override
  List<Object?> get props => [planta, ac, puntoVenta, efectivo, pagoMovil, parking];
}