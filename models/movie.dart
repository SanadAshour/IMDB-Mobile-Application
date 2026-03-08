class Movie {
    Movie({
        required this.id,
        required this.type,
        required this.primaryTitle,
        required this.originalTitle,
        required this.primaryImage,
        required this.startYear,
        required this.runtimeSeconds,
        required this.genres,
        required this.rating,
        required this.plot,
    });

    final String? id;
    final String? type;
    final String? primaryTitle;
    final String? originalTitle;
    final PrimaryImage? primaryImage;
    final int? startYear;
    final int? runtimeSeconds;
    final List<String> genres;
    final Rating? rating;
    final String? plot;

    factory Movie.fromJson(Map<String, dynamic> json){ 
        return Movie(
            id: json["id"],
            type: json["type"],
            primaryTitle: json["primaryTitle"],
            originalTitle: json["originalTitle"],
            primaryImage: json["primaryImage"] == null ? null : PrimaryImage.fromJson(json["primaryImage"]),
            startYear: json["startYear"],
            runtimeSeconds: json["runtimeSeconds"],
            genres: json["genres"] == null ? [] : List<String>.from(json["genres"]!.map((x) => x)),
            rating: json["rating"] == null ? null : Rating.fromJson(json["rating"]),
            plot: json["plot"],
        );
    }

}

class PrimaryImage {
    PrimaryImage({
        required this.url,
        required this.width,
        required this.height,
    });

    final String? url;
    final int? width;
    final int? height;

    factory PrimaryImage.fromJson(Map<String, dynamic> json){ 
        return PrimaryImage(
            url: json["url"],
            width: json["width"],
            height: json["height"],
        );
    }

}

class Rating {
    Rating({
        required this.aggregateRating,
        required this.voteCount,
    });

    final double? aggregateRating;
    final int? voteCount;

    factory Rating.fromJson(Map<String, dynamic> json){ 
        return Rating(
            aggregateRating: double.tryParse('${json["aggregateRating"] ?? 0}'),
            voteCount: json["voteCount"],
        );
    }

}
