import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../widgets/responsive_scaffold.dart';

/// Page affichant une liste d'événements liés aux oiseaux.
///
/// Les événements incluent des activités comme des conférences, des ateliers,
/// des sorties d'observation et bien plus. Chaque événement est présenté sous
/// forme de carte grâce à la classe [EventCard].
class EventsPage extends StatefulWidget {
  /// Constructeur par défaut de [EventsPage].
  const EventsPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _EventsPageState createState() => _EventsPageState();
}

/// État associé à [EventsPage].
///
/// Cet état gère l'affichage des événements dans une grille responsive.
/// Les événements sont définis localement sous forme de liste statique.
class _EventsPageState extends State<EventsPage> {
  /// Liste des événements avec leurs titres, descriptions et images.
  final List<Map<String, String>> events = [
    {
      "title": "Conférence sur la préservation des oiseaux",
      "description":
          "Venez assister à une conférence unique sur la préservation des oiseaux dans nos régions. Des experts partageront leurs connaissances.",
      "image": "assets/images/rouge gorge.jpg",
    },
    {
      "title": "Sortie d'observation",
      "description":
          "Participez à une sortie nature pour observer les oiseaux migrateurs. Préparez vos jumelles!",
      "image": "assets/images/corneille.jpg",
    },
    {
      "title": "Atelier photographie",
      "description":
          "Apprenez les techniques de photographie d'oiseaux avec un professionnel. Améliorez votre approche et immortalisez la beauté des oiseaux.",
      "image": "assets/images/milan noir.jpg",
    },
    {
      "title": "Exposition d'oiseaux rares",
      "description":
          "Une exposition d'oiseaux rares vous attend. Ne manquez pas cette occasion de découvrir des espèces étonnantes.",
      "image": "assets/images/cygne 2.jpg",
    },
    {
      "title": "Randonnée ornithologique en forêt",
      "description":
          "Accompagné d'un guide, partez à la découverte des oiseaux forestiers. Une randonnée éducative qui vous fera découvrir les chants et les comportements de nombreuses espèces que l'on rencontre rarement. La sortie sera suivie d'un petit déjeuner en plein air.",
      "image": "assets/images/étourneau sansonnet 5.jpg",
    },
    {
      "title": "Rencontre avec un ornithologue",
      "description":
          "Rencontrez un ornithologue local qui partagera ses expériences fascinantes sur les oiseaux et la biodiversité de notre région.",
      "image": "assets/images/buse variable.jpg",
    },
    {
      "title": "Projection de film : 'Les Ailes de la Liberté'",
      "description":
          "Assistez à la projection de 'Les Ailes de la Liberté', un documentaire émouvant sur les oiseaux migrateurs et les défis qu'ils doivent relever dans leur voyage autour du monde. Le film sera suivi d'une discussion animée par des experts de la conservation des oiseaux.",
      "image": "assets/images/pinson des arbres (2).jpg",
    },
    {
      "title": "Journée portes ouvertes au refuge des oiseaux",
      "description":
          "Visitez notre refuge des oiseaux lors de cette journée portes ouvertes. Découvrez nos actions de sauvetage et de réhabilitation des oiseaux blessés.",
      "image": "assets/images/milan royal.jpg",
    },
    {
      "title": "Soirée contes et légendes sur les oiseaux",
      "description":
          "Venez écouter les contes et légendes inspirés par les oiseaux. Une soirée magique en plein air sous les étoiles, avec des histoires captivantes racontées par des conteurs expérimentés.",
      "image": "assets/images/sittelle torchepot.jpg",
    },
    {
      "title": "Concours de dessin pour enfants",
      "description":
          "Organisé pour les enfants, un concours de dessin pour illustrer leurs oiseaux préférés. Des prix seront offerts aux meilleurs artistes en herbe !",
      "image": "assets/images/pic épeiche.jpg",
    },
    {
      "title": "Découverte des rapaces nocturnes",
      "description":
          "Partez à la découverte des rapaces nocturnes. Apprenez-en davantage sur leurs habitudes et comment ils chassent dans l'obscurité. Une expérience inoubliable à ne pas manquer.",
      "image": "assets/images/IMG_6396.jpg",
    },
    {
      "title": "Nuit des chauves-souris et oiseaux",
      "description":
          "Rejoignez-nous pour une aventure nocturne où nous observerons non seulement des oiseaux, mais aussi les chauves-souris dans leur habitat naturel. Nous écouterons leurs sons uniques et explorerons leurs comportements nocturnes.",
      "image": "assets/images/mésange à longue queue.jpg",
    },
    {
      "title": "Atelier de fabrication de nichoirs",
      "description":
          "Participez à un atelier pratique pour apprendre à fabriquer des nichoirs. Repartez avec un nichoir que vous pourrez installer dans votre jardin et contribuez à la protection de nos amis ailés.",
      "image": "assets/images/moineau.jpg",
    },
    {
      "title": "Petit-déjeuner avec les oiseaux",
      "description":
          "Participez à un petit-déjeuner champêtre où vous pourrez observer les oiseaux tout en dégustant des spécialités locales.",
      "image": "assets/images/pigeon ramier.jpg",
    },
    {
      "title": "Marche solidaire pour la préservation des oiseaux",
      "description":
          "Participez à une marche solidaire à travers la réserve naturelle, dont les bénéfices seront utilisés pour la protection et la préservation des oiseaux migrateurs.",
      "image": "assets/images/canard.jpg",
    },
    {
      "title": "Journée scientifique",
      "description":
          "Une journée entièrement dédiée à la science, où les participants pourront en apprendre plus sur les recherches en cours concernant les oiseaux et leur environnement. Cette journée inclura des présentations de scientifiques de renom, des démonstrations, et des activités interactives pour les visiteurs de tout âge. Idéale pour les passionnés d'ornithologie et ceux qui s'intéressent à la protection de la faune.",
      "image": "assets/images/héron cendré 3.jpg",
    },
  ];

  /// Détermine le nombre de colonnes à afficher dans la grille d'événements.
  ///
  /// Le nombre de colonnes est ajusté dynamiquement en fonction de la largeur
  /// de l'écran :
  /// - 1 colonne pour les petits écrans (< 600 px),
  /// - 2 colonnes pour les écrans moyens (< 900 px),
  /// - 3 colonnes pour les grands écrans (>= 900 px).
  int determineCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) {
      return 1;
    } else if (width < 900) {
      return 2;
    } else {
      return 3;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveScaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: StaggeredGrid.count(
            crossAxisCount: determineCrossAxisCount(context),
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            children: events.map((event) {
              return EventCard(
                title: event["title"]!,
                description: event["description"]!,
                imageUrl: event["image"]!,
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

/// Widget représentant une carte d'événement.
///
/// Chaque carte affiche une image, un titre et une description
/// pour un événement donné.
class EventCard extends StatelessWidget {
  /// Titre de l'événement.
  final String title;

  /// Description de l'événement.
  final String description;

  /// Chemin local de l'image associée à l'événement.
  final String imageUrl;

  /// Constructeur de [EventCard].
  const EventCard({
    super.key,
    required this.title,
    required this.description,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16.0),
              topRight: Radius.circular(16.0),
            ),
            child: Image.asset(
              imageUrl,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Icon(Icons.image_not_supported, size: 50),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
