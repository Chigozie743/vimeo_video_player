import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'all_videos_model.g.dart';

@JsonSerializable()
class AllVideosModel {
    @JsonKey(name: "total")
    int? total;
    @JsonKey(name: "page")
    int? page;
    @JsonKey(name: "per_page")
    int? perPage;
    @JsonKey(name: "paging")
    Paging? paging;
    @JsonKey(name: "data")
    List<AllVideosDatum>? data;

    AllVideosModel({
        this.total,
        this.page,
        this.perPage,
        this.paging,
        this.data,
    });

    factory AllVideosModel.fromJson(Map<String, dynamic> json) => _$AllVideosModelFromJson(json);

    Map<String, dynamic> toJson() => _$AllVideosModelToJson(this);
}

@JsonSerializable()
class AllVideosDatum {
    @JsonKey(name: "uri")
    String? uri;
    @JsonKey(name: "name")
    String? name;
    @JsonKey(name: "description")
    dynamic description;
    @JsonKey(name: "type")
    String? type;
    @JsonKey(name: "link")
    String? link;
    @JsonKey(name: "player_embed_url")
    String? playerEmbedUrl;
    @JsonKey(name: "duration")
    int? duration;
    @JsonKey(name: "width")
    int? width;
    @JsonKey(name: "language")
    dynamic language;
    @JsonKey(name: "height")
    int? height;
    @JsonKey(name: "embed")
    Embed? embed;
    @JsonKey(name: "created_time")
    DateTime? createdTime;
    @JsonKey(name: "modified_time")
    DateTime? modifiedTime;
    @JsonKey(name: "release_time")
    DateTime? releaseTime;
    @JsonKey(name: "content_rating")
    List<String>? contentRating;
    @JsonKey(name: "content_rating_class")
    String? contentRatingClass;
    @JsonKey(name: "rating_mod_locked")
    bool? ratingModLocked;
    @JsonKey(name: "license")
    dynamic license;
    @JsonKey(name: "privacy")
    Privacy? privacy;
    @JsonKey(name: "pictures")
    Pictures? pictures;
    @JsonKey(name: "tags")
    List<dynamic>? tags;
    @JsonKey(name: "stats")
    Stats? stats;
    @JsonKey(name: "categories")
    List<dynamic>? categories;
    @JsonKey(name: "uploader")
    Uploader? uploader;
    @JsonKey(name: "metadata")
    AllVideosDatumMetadata? metadata;
    @JsonKey(name: "user")
    User? user;
    @JsonKey(name: "app")
    App? app;
    @JsonKey(name: "play")
    Play? play;
    @JsonKey(name: "status")
    String? status;
    @JsonKey(name: "resource_key")
    String? resourceKey;
    @JsonKey(name: "upload")
    dynamic upload;
    @JsonKey(name: "transcode")
    dynamic transcode;
    @JsonKey(name: "is_playable")
    bool? isPlayable;
    @JsonKey(name: "has_audio")
    bool? hasAudio;

    AllVideosDatum({
        this.uri,
        this.name,
        this.description,
        this.type,
        this.link,
        this.playerEmbedUrl,
        this.duration,
        this.width,
        this.language,
        this.height,
        this.embed,
        this.createdTime,
        this.modifiedTime,
        this.releaseTime,
        this.contentRating,
        this.contentRatingClass,
        this.ratingModLocked,
        this.license,
        this.privacy,
        this.pictures,
        this.tags,
        this.stats,
        this.categories,
        this.uploader,
        this.metadata,
        this.user,
        this.app,
        this.play,
        this.status,
        this.resourceKey,
        this.upload,
        this.transcode,
        this.isPlayable,
        this.hasAudio,
    });

    factory AllVideosDatum.fromJson(Map<String, dynamic> json) => _$AllVideosDatumFromJson(json);

    Map<String, dynamic> toJson() => _$AllVideosDatumToJson(this);
}

@JsonSerializable()
class App {
    @JsonKey(name: "name")
    String? name;
    @JsonKey(name: "uri")
    String? uri;

    App({
        this.name,
        this.uri,
    });

    factory App.fromJson(Map<String, dynamic> json) => _$AppFromJson(json);

    Map<String, dynamic> toJson() => _$AppToJson(this);
}

@JsonSerializable()
class Embed {
    @JsonKey(name: "html")
    String? html;
    @JsonKey(name: "badges")
    Badges? badges;
    @JsonKey(name: "interactive")
    bool? interactive;

    Embed({
        this.html,
        this.badges,
        this.interactive,
    });

    factory Embed.fromJson(Map<String, dynamic> json) => _$EmbedFromJson(json);

    Map<String, dynamic> toJson() => _$EmbedToJson(this);
}

@JsonSerializable()
class Badges {
    @JsonKey(name: "hdr")
    bool? hdr;
    @JsonKey(name: "live")
    Live? live;
    @JsonKey(name: "staff_pick")
    StaffPick? staffPick;
    @JsonKey(name: "vod")
    bool? vod;
    @JsonKey(name: "weekend_challenge")
    bool? weekendChallenge;

    Badges({
        this.hdr,
        this.live,
        this.staffPick,
        this.vod,
        this.weekendChallenge,
    });

    factory Badges.fromJson(Map<String, dynamic> json) => _$BadgesFromJson(json);

    Map<String, dynamic> toJson() => _$BadgesToJson(this);
}

@JsonSerializable()
class Live {
    @JsonKey(name: "streaming")
    bool? streaming;
    @JsonKey(name: "archived")
    bool? archived;

    Live({
        this.streaming,
        this.archived,
    });

    factory Live.fromJson(Map<String, dynamic> json) => _$LiveFromJson(json);

    Map<String, dynamic> toJson() => _$LiveToJson(this);
}

@JsonSerializable()
class StaffPick {
    @JsonKey(name: "normal")
    bool? normal;
    @JsonKey(name: "best_of_the_month")
    bool? bestOfTheMonth;
    @JsonKey(name: "best_of_the_year")
    bool? bestOfTheYear;
    @JsonKey(name: "premiere")
    bool? premiere;

    StaffPick({
        this.normal,
        this.bestOfTheMonth,
        this.bestOfTheYear,
        this.premiere,
    });

    factory StaffPick.fromJson(Map<String, dynamic> json) => _$StaffPickFromJson(json);

    Map<String, dynamic> toJson() => _$StaffPickToJson(this);
}

@JsonSerializable()
class AllVideosDatumMetadata {
    @JsonKey(name: "connections")
    PurpleConnections? connections;
    @JsonKey(name: "interactions")
    Interactions? interactions;
    @JsonKey(name: "is_vimeo_create")
    bool? isVimeoCreate;
    @JsonKey(name: "is_screen_record")
    bool? isScreenRecord;

    AllVideosDatumMetadata({
        this.connections,
        this.interactions,
        this.isVimeoCreate,
        this.isScreenRecord,
    });

    factory AllVideosDatumMetadata.fromJson(Map<String, dynamic> json) => _$AllVideosDatumMetadataFromJson(json);

    Map<String, dynamic> toJson() => _$AllVideosDatumMetadataToJson(this);
}

@JsonSerializable()
class PurpleConnections {
    @JsonKey(name: "comments")
    Comments? comments;
    @JsonKey(name: "credits")
    Comments? credits;
    @JsonKey(name: "likes")
    Comments? likes;
    @JsonKey(name: "pictures")
    Comments? pictures;
    @JsonKey(name: "texttracks")
    Comments? texttracks;
    @JsonKey(name: "related")
    Related? related;
    @JsonKey(name: "recommendations")
    Recommendations? recommendations;

    PurpleConnections({
        this.comments,
        this.credits,
        this.likes,
        this.pictures,
        this.texttracks,
        this.related,
        this.recommendations,
    });

    factory PurpleConnections.fromJson(Map<String, dynamic> json) => _$PurpleConnectionsFromJson(json);

    Map<String, dynamic> toJson() => _$PurpleConnectionsToJson(this);
}

@JsonSerializable()
class Comments {
    @JsonKey(name: "uri")
    String? uri;
    @JsonKey(name: "options")
    List<String>? options;
    @JsonKey(name: "total")
    int? total;

    Comments({
        this.uri,
        this.options,
        this.total,
    });

    factory Comments.fromJson(Map<String, dynamic> json) => _$CommentsFromJson(json);

    Map<String, dynamic> toJson() => _$CommentsToJson(this);
}

@JsonSerializable()
class Recommendations {
    @JsonKey(name: "uri")
    String? uri;
    @JsonKey(name: "options")
    List<String>? options;
    @JsonKey(name: "resource_signature")
    String? resourceSignature;

    Recommendations({
        this.uri,
        this.options,
        this.resourceSignature,
    });

    factory Recommendations.fromJson(Map<String, dynamic> json) => _$RecommendationsFromJson(json);

    Map<String, dynamic> toJson() => _$RecommendationsToJson(this);
}

@JsonSerializable()
class Related {
    @JsonKey(name: "uri")
    String? uri;
    @JsonKey(name: "options")
    List<String>? options;

    Related({
        this.uri,
        this.options,
    });

    factory Related.fromJson(Map<String, dynamic> json) => _$RelatedFromJson(json);

    Map<String, dynamic> toJson() => _$RelatedToJson(this);
}

@JsonSerializable()
class Interactions {
    @JsonKey(name: "report")
    Report? report;
    @JsonKey(name: "can_update_privacy_to_public")
    Related? canUpdatePrivacyToPublic;

    Interactions({
        this.report,
        this.canUpdatePrivacyToPublic,
    });

    factory Interactions.fromJson(Map<String, dynamic> json) => _$InteractionsFromJson(json);

    Map<String, dynamic> toJson() => _$InteractionsToJson(this);
}

@JsonSerializable()
class Report {
    @JsonKey(name: "uri")
    String? uri;
    @JsonKey(name: "options")
    List<String>? options;
    @JsonKey(name: "reason")
    List<String>? reason;

    Report({
        this.uri,
        this.options,
        this.reason,
    });

    factory Report.fromJson(Map<String, dynamic> json) => _$ReportFromJson(json);

    Map<String, dynamic> toJson() => _$ReportToJson(this);
}

@JsonSerializable()
class Pictures {
    @JsonKey(name: "uri")
    String? uri;
    @JsonKey(name: "active")
    bool? active;
    @JsonKey(name: "type")
    String? type;
    @JsonKey(name: "base_link")
    String? baseLink;
    @JsonKey(name: "sizes")
    List<Size>? sizes;
    @JsonKey(name: "resource_key")
    String? resourceKey;
    @JsonKey(name: "default_picture")
    bool? defaultPicture;

    Pictures({
        this.uri,
        this.active,
        this.type,
        this.baseLink,
        this.sizes,
        this.resourceKey,
        this.defaultPicture,
    });

    factory Pictures.fromJson(Map<String, dynamic> json) => _$PicturesFromJson(json);

    Map<String, dynamic> toJson() => _$PicturesToJson(this);
}

@JsonSerializable()
class Size {
    @JsonKey(name: "width")
    int? width;
    @JsonKey(name: "height")
    int? height;
    @JsonKey(name: "link")
    String? link;
    @JsonKey(name: "link_with_play_button")
    String? linkWithPlayButton;

    Size({
        this.width,
        this.height,
        this.link,
        this.linkWithPlayButton,
    });

    factory Size.fromJson(Map<String, dynamic> json) => _$SizeFromJson(json);

    Map<String, dynamic> toJson() => _$SizeToJson(this);
}

@JsonSerializable()
class Play {
    @JsonKey(name: "status")
    String? status;

    Play({
        this.status,
    });

    factory Play.fromJson(Map<String, dynamic> json) => _$PlayFromJson(json);

    Map<String, dynamic> toJson() => _$PlayToJson(this);
}

@JsonSerializable()
class Privacy {
    @JsonKey(name: "view")
    String? view;
    @JsonKey(name: "embed")
    String? embed;
    @JsonKey(name: "download")
    bool? download;
    @JsonKey(name: "add")
    bool? add;
    @JsonKey(name: "comments")
    String? comments;

    Privacy({
        this.view,
        this.embed,
        this.download,
        this.add,
        this.comments,
    });

    factory Privacy.fromJson(Map<String, dynamic> json) => _$PrivacyFromJson(json);

    Map<String, dynamic> toJson() => _$PrivacyToJson(this);
}

@JsonSerializable()
class Stats {
    @JsonKey(name: "plays")
    dynamic plays;

    Stats({
        this.plays,
    });

    factory Stats.fromJson(Map<String, dynamic> json) => _$StatsFromJson(json);

    Map<String, dynamic> toJson() => _$StatsToJson(this);
}

@JsonSerializable()
class Uploader {
    @JsonKey(name: "pictures")
    Pictures? pictures;

    Uploader({
        this.pictures,
    });

    factory Uploader.fromJson(Map<String, dynamic> json) => _$UploaderFromJson(json);

    Map<String, dynamic> toJson() => _$UploaderToJson(this);
}

@JsonSerializable()
class User {
    @JsonKey(name: "uri")
    String? uri;
    @JsonKey(name: "name")
    String? name;
    @JsonKey(name: "link")
    String? link;
    @JsonKey(name: "capabilities")
    Capabilities? capabilities;
    @JsonKey(name: "location")
    String? location;
    @JsonKey(name: "gender")
    String? gender;
    @JsonKey(name: "bio")
    dynamic bio;
    @JsonKey(name: "short_bio")
    dynamic shortBio;
    @JsonKey(name: "created_time")
    DateTime? createdTime;
    @JsonKey(name: "pictures")
    Pictures? pictures;
    @JsonKey(name: "websites")
    List<dynamic>? websites;
    @JsonKey(name: "metadata")
    UserMetadata? metadata;
    @JsonKey(name: "location_details")
    LocationDetails? locationDetails;
    @JsonKey(name: "skills")
    List<dynamic>? skills;
    @JsonKey(name: "available_for_hire")
    bool? availableForHire;
    @JsonKey(name: "can_work_remotely")
    bool? canWorkRemotely;
    @JsonKey(name: "resource_key")
    String? resourceKey;
    @JsonKey(name: "account")
    String? account;

    User({
        this.uri,
        this.name,
        this.link,
        this.capabilities,
        this.location,
        this.gender,
        this.bio,
        this.shortBio,
        this.createdTime,
        this.pictures,
        this.websites,
        this.metadata,
        this.locationDetails,
        this.skills,
        this.availableForHire,
        this.canWorkRemotely,
        this.resourceKey,
        this.account,
    });

    factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

    Map<String, dynamic> toJson() => _$UserToJson(this);
}

@JsonSerializable()
class Capabilities {
    @JsonKey(name: "hasLiveSubscription")
    bool? hasLiveSubscription;
    @JsonKey(name: "hasEnterpriseLihp")
    bool? hasEnterpriseLihp;
    @JsonKey(name: "hasSvvTimecodedComments")
    bool? hasSvvTimecodedComments;
    @JsonKey(name: "hasSimplifiedEnterpriseAccount")
    bool? hasSimplifiedEnterpriseAccount;

    Capabilities({
        this.hasLiveSubscription,
        this.hasEnterpriseLihp,
        this.hasSvvTimecodedComments,
        this.hasSimplifiedEnterpriseAccount,
    });

    factory Capabilities.fromJson(Map<String, dynamic> json) => _$CapabilitiesFromJson(json);

    Map<String, dynamic> toJson() => _$CapabilitiesToJson(this);
}

@JsonSerializable()
class LocationDetails {
    @JsonKey(name: "formatted_address")
    String? formattedAddress;
    @JsonKey(name: "latitude")
    dynamic latitude;
    @JsonKey(name: "longitude")
    dynamic longitude;
    @JsonKey(name: "city")
    dynamic city;
    @JsonKey(name: "state")
    dynamic state;
    @JsonKey(name: "neighborhood")
    dynamic neighborhood;
    @JsonKey(name: "sub_locality")
    dynamic subLocality;
    @JsonKey(name: "state_iso_code")
    dynamic stateIsoCode;
    @JsonKey(name: "country")
    dynamic country;
    @JsonKey(name: "country_iso_code")
    dynamic countryIsoCode;

    LocationDetails({
        this.formattedAddress,
        this.latitude,
        this.longitude,
        this.city,
        this.state,
        this.neighborhood,
        this.subLocality,
        this.stateIsoCode,
        this.country,
        this.countryIsoCode,
    });

    factory LocationDetails.fromJson(Map<String, dynamic> json) => _$LocationDetailsFromJson(json);

    Map<String, dynamic> toJson() => _$LocationDetailsToJson(this);
}

@JsonSerializable()
class UserMetadata {
    @JsonKey(name: "connections")
    FluffyConnections? connections;

    UserMetadata({
        this.connections,
    });

    factory UserMetadata.fromJson(Map<String, dynamic> json) => _$UserMetadataFromJson(json);

    Map<String, dynamic> toJson() => _$UserMetadataToJson(this);
}

@JsonSerializable()
class FluffyConnections {
    @JsonKey(name: "albums")
    Comments? albums;
    @JsonKey(name: "appearances")
    Comments? appearances;
    @JsonKey(name: "channels")
    Comments? channels;
    @JsonKey(name: "feed")
    Related? feed;
    @JsonKey(name: "followers")
    Comments? followers;
    @JsonKey(name: "following")
    Comments? following;
    @JsonKey(name: "groups")
    Comments? groups;
    @JsonKey(name: "likes")
    Comments? likes;
    @JsonKey(name: "membership")
    Related? membership;
    @JsonKey(name: "moderated_channels")
    Comments? moderatedChannels;
    @JsonKey(name: "portfolios")
    Comments? portfolios;
    @JsonKey(name: "videos")
    Comments? videos;
    @JsonKey(name: "shared")
    Comments? shared;
    @JsonKey(name: "pictures")
    Comments? pictures;
    @JsonKey(name: "folders_root")
    Related? foldersRoot;
    @JsonKey(name: "teams")
    Comments? teams;

    FluffyConnections({
        this.albums,
        this.appearances,
        this.channels,
        this.feed,
        this.followers,
        this.following,
        this.groups,
        this.likes,
        this.membership,
        this.moderatedChannels,
        this.portfolios,
        this.videos,
        this.shared,
        this.pictures,
        this.foldersRoot,
        this.teams,
    });

    factory FluffyConnections.fromJson(Map<String, dynamic> json) => _$FluffyConnectionsFromJson(json);

    Map<String, dynamic> toJson() => _$FluffyConnectionsToJson(this);
}

@JsonSerializable()
class Paging {
    @JsonKey(name: "next")
    dynamic next;
    @JsonKey(name: "previous")
    dynamic previous;
    @JsonKey(name: "first")
    String? first;
    @JsonKey(name: "last")
    String? last;

    Paging({
        this.next,
        this.previous,
        this.first,
        this.last,
    });

    factory Paging.fromJson(Map<String, dynamic> json) => _$PagingFromJson(json);

    Map<String, dynamic> toJson() => _$PagingToJson(this);
}
