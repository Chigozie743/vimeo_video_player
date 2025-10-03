// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'all_videos_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AllVideosModel _$AllVideosModelFromJson(Map<String, dynamic> json) =>
    AllVideosModel(
      total: (json['total'] as num?)?.toInt(),
      page: (json['page'] as num?)?.toInt(),
      perPage: (json['per_page'] as num?)?.toInt(),
      paging: json['paging'] == null
          ? null
          : Paging.fromJson(json['paging'] as Map<String, dynamic>),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => AllVideosDatum.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AllVideosModelToJson(AllVideosModel instance) =>
    <String, dynamic>{
      'total': instance.total,
      'page': instance.page,
      'per_page': instance.perPage,
      'paging': instance.paging,
      'data': instance.data,
    };

AllVideosDatum _$AllVideosDatumFromJson(Map<String, dynamic> json) =>
    AllVideosDatum(
      uri: json['uri'] as String?,
      name: json['name'] as String?,
      description: json['description'],
      type: json['type'] as String?,
      link: json['link'] as String?,
      playerEmbedUrl: json['player_embed_url'] as String?,
      duration: (json['duration'] as num?)?.toInt(),
      width: (json['width'] as num?)?.toInt(),
      language: json['language'],
      height: (json['height'] as num?)?.toInt(),
      embed: json['embed'] == null
          ? null
          : Embed.fromJson(json['embed'] as Map<String, dynamic>),
      createdTime: json['created_time'] == null
          ? null
          : DateTime.parse(json['created_time'] as String),
      modifiedTime: json['modified_time'] == null
          ? null
          : DateTime.parse(json['modified_time'] as String),
      releaseTime: json['release_time'] == null
          ? null
          : DateTime.parse(json['release_time'] as String),
      contentRating: (json['content_rating'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      contentRatingClass: json['content_rating_class'] as String?,
      ratingModLocked: json['rating_mod_locked'] as bool?,
      license: json['license'],
      privacy: json['privacy'] == null
          ? null
          : Privacy.fromJson(json['privacy'] as Map<String, dynamic>),
      pictures: json['pictures'] == null
          ? null
          : Pictures.fromJson(json['pictures'] as Map<String, dynamic>),
      tags: json['tags'] as List<dynamic>?,
      stats: json['stats'] == null
          ? null
          : Stats.fromJson(json['stats'] as Map<String, dynamic>),
      categories: json['categories'] as List<dynamic>?,
      uploader: json['uploader'] == null
          ? null
          : Uploader.fromJson(json['uploader'] as Map<String, dynamic>),
      metadata: json['metadata'] == null
          ? null
          : AllVideosDatumMetadata.fromJson(
              json['metadata'] as Map<String, dynamic>),
      user: json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
      app: json['app'] == null
          ? null
          : App.fromJson(json['app'] as Map<String, dynamic>),
      play: json['play'] == null
          ? null
          : Play.fromJson(json['play'] as Map<String, dynamic>),
      status: json['status'] as String?,
      resourceKey: json['resource_key'] as String?,
      upload: json['upload'],
      transcode: json['transcode'],
      isPlayable: json['is_playable'] as bool?,
      hasAudio: json['has_audio'] as bool?,
    );

Map<String, dynamic> _$AllVideosDatumToJson(AllVideosDatum instance) =>
    <String, dynamic>{
      'uri': instance.uri,
      'name': instance.name,
      'description': instance.description,
      'type': instance.type,
      'link': instance.link,
      'player_embed_url': instance.playerEmbedUrl,
      'duration': instance.duration,
      'width': instance.width,
      'language': instance.language,
      'height': instance.height,
      'embed': instance.embed,
      'created_time': instance.createdTime?.toIso8601String(),
      'modified_time': instance.modifiedTime?.toIso8601String(),
      'release_time': instance.releaseTime?.toIso8601String(),
      'content_rating': instance.contentRating,
      'content_rating_class': instance.contentRatingClass,
      'rating_mod_locked': instance.ratingModLocked,
      'license': instance.license,
      'privacy': instance.privacy,
      'pictures': instance.pictures,
      'tags': instance.tags,
      'stats': instance.stats,
      'categories': instance.categories,
      'uploader': instance.uploader,
      'metadata': instance.metadata,
      'user': instance.user,
      'app': instance.app,
      'play': instance.play,
      'status': instance.status,
      'resource_key': instance.resourceKey,
      'upload': instance.upload,
      'transcode': instance.transcode,
      'is_playable': instance.isPlayable,
      'has_audio': instance.hasAudio,
    };

App _$AppFromJson(Map<String, dynamic> json) => App(
      name: json['name'] as String?,
      uri: json['uri'] as String?,
    );

Map<String, dynamic> _$AppToJson(App instance) => <String, dynamic>{
      'name': instance.name,
      'uri': instance.uri,
    };

Embed _$EmbedFromJson(Map<String, dynamic> json) => Embed(
      html: json['html'] as String?,
      badges: json['badges'] == null
          ? null
          : Badges.fromJson(json['badges'] as Map<String, dynamic>),
      interactive: json['interactive'] as bool?,
    );

Map<String, dynamic> _$EmbedToJson(Embed instance) => <String, dynamic>{
      'html': instance.html,
      'badges': instance.badges,
      'interactive': instance.interactive,
    };

Badges _$BadgesFromJson(Map<String, dynamic> json) => Badges(
      hdr: json['hdr'] as bool?,
      live: json['live'] == null
          ? null
          : Live.fromJson(json['live'] as Map<String, dynamic>),
      staffPick: json['staff_pick'] == null
          ? null
          : StaffPick.fromJson(json['staff_pick'] as Map<String, dynamic>),
      vod: json['vod'] as bool?,
      weekendChallenge: json['weekend_challenge'] as bool?,
    );

Map<String, dynamic> _$BadgesToJson(Badges instance) => <String, dynamic>{
      'hdr': instance.hdr,
      'live': instance.live,
      'staff_pick': instance.staffPick,
      'vod': instance.vod,
      'weekend_challenge': instance.weekendChallenge,
    };

Live _$LiveFromJson(Map<String, dynamic> json) => Live(
      streaming: json['streaming'] as bool?,
      archived: json['archived'] as bool?,
    );

Map<String, dynamic> _$LiveToJson(Live instance) => <String, dynamic>{
      'streaming': instance.streaming,
      'archived': instance.archived,
    };

StaffPick _$StaffPickFromJson(Map<String, dynamic> json) => StaffPick(
      normal: json['normal'] as bool?,
      bestOfTheMonth: json['best_of_the_month'] as bool?,
      bestOfTheYear: json['best_of_the_year'] as bool?,
      premiere: json['premiere'] as bool?,
    );

Map<String, dynamic> _$StaffPickToJson(StaffPick instance) => <String, dynamic>{
      'normal': instance.normal,
      'best_of_the_month': instance.bestOfTheMonth,
      'best_of_the_year': instance.bestOfTheYear,
      'premiere': instance.premiere,
    };

AllVideosDatumMetadata _$AllVideosDatumMetadataFromJson(
        Map<String, dynamic> json) =>
    AllVideosDatumMetadata(
      connections: json['connections'] == null
          ? null
          : PurpleConnections.fromJson(
              json['connections'] as Map<String, dynamic>),
      interactions: json['interactions'] == null
          ? null
          : Interactions.fromJson(json['interactions'] as Map<String, dynamic>),
      isVimeoCreate: json['is_vimeo_create'] as bool?,
      isScreenRecord: json['is_screen_record'] as bool?,
    );

Map<String, dynamic> _$AllVideosDatumMetadataToJson(
        AllVideosDatumMetadata instance) =>
    <String, dynamic>{
      'connections': instance.connections,
      'interactions': instance.interactions,
      'is_vimeo_create': instance.isVimeoCreate,
      'is_screen_record': instance.isScreenRecord,
    };

PurpleConnections _$PurpleConnectionsFromJson(Map<String, dynamic> json) =>
    PurpleConnections(
      comments: json['comments'] == null
          ? null
          : Comments.fromJson(json['comments'] as Map<String, dynamic>),
      credits: json['credits'] == null
          ? null
          : Comments.fromJson(json['credits'] as Map<String, dynamic>),
      likes: json['likes'] == null
          ? null
          : Comments.fromJson(json['likes'] as Map<String, dynamic>),
      pictures: json['pictures'] == null
          ? null
          : Comments.fromJson(json['pictures'] as Map<String, dynamic>),
      texttracks: json['texttracks'] == null
          ? null
          : Comments.fromJson(json['texttracks'] as Map<String, dynamic>),
      related: json['related'] == null
          ? null
          : Related.fromJson(json['related'] as Map<String, dynamic>),
      recommendations: json['recommendations'] == null
          ? null
          : Recommendations.fromJson(
              json['recommendations'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PurpleConnectionsToJson(PurpleConnections instance) =>
    <String, dynamic>{
      'comments': instance.comments,
      'credits': instance.credits,
      'likes': instance.likes,
      'pictures': instance.pictures,
      'texttracks': instance.texttracks,
      'related': instance.related,
      'recommendations': instance.recommendations,
    };

Comments _$CommentsFromJson(Map<String, dynamic> json) => Comments(
      uri: json['uri'] as String?,
      options:
          (json['options'] as List<dynamic>?)?.map((e) => e as String).toList(),
      total: (json['total'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CommentsToJson(Comments instance) => <String, dynamic>{
      'uri': instance.uri,
      'options': instance.options,
      'total': instance.total,
    };

Recommendations _$RecommendationsFromJson(Map<String, dynamic> json) =>
    Recommendations(
      uri: json['uri'] as String?,
      options:
          (json['options'] as List<dynamic>?)?.map((e) => e as String).toList(),
      resourceSignature: json['resource_signature'] as String?,
    );

Map<String, dynamic> _$RecommendationsToJson(Recommendations instance) =>
    <String, dynamic>{
      'uri': instance.uri,
      'options': instance.options,
      'resource_signature': instance.resourceSignature,
    };

Related _$RelatedFromJson(Map<String, dynamic> json) => Related(
      uri: json['uri'] as String?,
      options:
          (json['options'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$RelatedToJson(Related instance) => <String, dynamic>{
      'uri': instance.uri,
      'options': instance.options,
    };

Interactions _$InteractionsFromJson(Map<String, dynamic> json) => Interactions(
      report: json['report'] == null
          ? null
          : Report.fromJson(json['report'] as Map<String, dynamic>),
      canUpdatePrivacyToPublic: json['can_update_privacy_to_public'] == null
          ? null
          : Related.fromJson(
              json['can_update_privacy_to_public'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$InteractionsToJson(Interactions instance) =>
    <String, dynamic>{
      'report': instance.report,
      'can_update_privacy_to_public': instance.canUpdatePrivacyToPublic,
    };

Report _$ReportFromJson(Map<String, dynamic> json) => Report(
      uri: json['uri'] as String?,
      options:
          (json['options'] as List<dynamic>?)?.map((e) => e as String).toList(),
      reason:
          (json['reason'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$ReportToJson(Report instance) => <String, dynamic>{
      'uri': instance.uri,
      'options': instance.options,
      'reason': instance.reason,
    };

Pictures _$PicturesFromJson(Map<String, dynamic> json) => Pictures(
      uri: json['uri'] as String?,
      active: json['active'] as bool?,
      type: json['type'] as String?,
      baseLink: json['base_link'] as String?,
      sizes: (json['sizes'] as List<dynamic>?)
          ?.map((e) => Size.fromJson(e as Map<String, dynamic>))
          .toList(),
      resourceKey: json['resource_key'] as String?,
      defaultPicture: json['default_picture'] as bool?,
    );

Map<String, dynamic> _$PicturesToJson(Pictures instance) => <String, dynamic>{
      'uri': instance.uri,
      'active': instance.active,
      'type': instance.type,
      'base_link': instance.baseLink,
      'sizes': instance.sizes,
      'resource_key': instance.resourceKey,
      'default_picture': instance.defaultPicture,
    };

Size _$SizeFromJson(Map<String, dynamic> json) => Size(
      width: (json['width'] as num?)?.toInt(),
      height: (json['height'] as num?)?.toInt(),
      link: json['link'] as String?,
      linkWithPlayButton: json['link_with_play_button'] as String?,
    );

Map<String, dynamic> _$SizeToJson(Size instance) => <String, dynamic>{
      'width': instance.width,
      'height': instance.height,
      'link': instance.link,
      'link_with_play_button': instance.linkWithPlayButton,
    };

Play _$PlayFromJson(Map<String, dynamic> json) => Play(
      status: json['status'] as String?,
    );

Map<String, dynamic> _$PlayToJson(Play instance) => <String, dynamic>{
      'status': instance.status,
    };

Privacy _$PrivacyFromJson(Map<String, dynamic> json) => Privacy(
      view: json['view'] as String?,
      embed: json['embed'] as String?,
      download: json['download'] as bool?,
      add: json['add'] as bool?,
      comments: json['comments'] as String?,
    );

Map<String, dynamic> _$PrivacyToJson(Privacy instance) => <String, dynamic>{
      'view': instance.view,
      'embed': instance.embed,
      'download': instance.download,
      'add': instance.add,
      'comments': instance.comments,
    };

Stats _$StatsFromJson(Map<String, dynamic> json) => Stats(
      plays: json['plays'],
    );

Map<String, dynamic> _$StatsToJson(Stats instance) => <String, dynamic>{
      'plays': instance.plays,
    };

Uploader _$UploaderFromJson(Map<String, dynamic> json) => Uploader(
      pictures: json['pictures'] == null
          ? null
          : Pictures.fromJson(json['pictures'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UploaderToJson(Uploader instance) => <String, dynamic>{
      'pictures': instance.pictures,
    };

User _$UserFromJson(Map<String, dynamic> json) => User(
      uri: json['uri'] as String?,
      name: json['name'] as String?,
      link: json['link'] as String?,
      capabilities: json['capabilities'] == null
          ? null
          : Capabilities.fromJson(json['capabilities'] as Map<String, dynamic>),
      location: json['location'] as String?,
      gender: json['gender'] as String?,
      bio: json['bio'],
      shortBio: json['short_bio'],
      createdTime: json['created_time'] == null
          ? null
          : DateTime.parse(json['created_time'] as String),
      pictures: json['pictures'] == null
          ? null
          : Pictures.fromJson(json['pictures'] as Map<String, dynamic>),
      websites: json['websites'] as List<dynamic>?,
      metadata: json['metadata'] == null
          ? null
          : UserMetadata.fromJson(json['metadata'] as Map<String, dynamic>),
      locationDetails: json['location_details'] == null
          ? null
          : LocationDetails.fromJson(
              json['location_details'] as Map<String, dynamic>),
      skills: json['skills'] as List<dynamic>?,
      availableForHire: json['available_for_hire'] as bool?,
      canWorkRemotely: json['can_work_remotely'] as bool?,
      resourceKey: json['resource_key'] as String?,
      account: json['account'] as String?,
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'uri': instance.uri,
      'name': instance.name,
      'link': instance.link,
      'capabilities': instance.capabilities,
      'location': instance.location,
      'gender': instance.gender,
      'bio': instance.bio,
      'short_bio': instance.shortBio,
      'created_time': instance.createdTime?.toIso8601String(),
      'pictures': instance.pictures,
      'websites': instance.websites,
      'metadata': instance.metadata,
      'location_details': instance.locationDetails,
      'skills': instance.skills,
      'available_for_hire': instance.availableForHire,
      'can_work_remotely': instance.canWorkRemotely,
      'resource_key': instance.resourceKey,
      'account': instance.account,
    };

Capabilities _$CapabilitiesFromJson(Map<String, dynamic> json) => Capabilities(
      hasLiveSubscription: json['hasLiveSubscription'] as bool?,
      hasEnterpriseLihp: json['hasEnterpriseLihp'] as bool?,
      hasSvvTimecodedComments: json['hasSvvTimecodedComments'] as bool?,
      hasSimplifiedEnterpriseAccount:
          json['hasSimplifiedEnterpriseAccount'] as bool?,
    );

Map<String, dynamic> _$CapabilitiesToJson(Capabilities instance) =>
    <String, dynamic>{
      'hasLiveSubscription': instance.hasLiveSubscription,
      'hasEnterpriseLihp': instance.hasEnterpriseLihp,
      'hasSvvTimecodedComments': instance.hasSvvTimecodedComments,
      'hasSimplifiedEnterpriseAccount': instance.hasSimplifiedEnterpriseAccount,
    };

LocationDetails _$LocationDetailsFromJson(Map<String, dynamic> json) =>
    LocationDetails(
      formattedAddress: json['formatted_address'] as String?,
      latitude: json['latitude'],
      longitude: json['longitude'],
      city: json['city'],
      state: json['state'],
      neighborhood: json['neighborhood'],
      subLocality: json['sub_locality'],
      stateIsoCode: json['state_iso_code'],
      country: json['country'],
      countryIsoCode: json['country_iso_code'],
    );

Map<String, dynamic> _$LocationDetailsToJson(LocationDetails instance) =>
    <String, dynamic>{
      'formatted_address': instance.formattedAddress,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'city': instance.city,
      'state': instance.state,
      'neighborhood': instance.neighborhood,
      'sub_locality': instance.subLocality,
      'state_iso_code': instance.stateIsoCode,
      'country': instance.country,
      'country_iso_code': instance.countryIsoCode,
    };

UserMetadata _$UserMetadataFromJson(Map<String, dynamic> json) => UserMetadata(
      connections: json['connections'] == null
          ? null
          : FluffyConnections.fromJson(
              json['connections'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserMetadataToJson(UserMetadata instance) =>
    <String, dynamic>{
      'connections': instance.connections,
    };

FluffyConnections _$FluffyConnectionsFromJson(Map<String, dynamic> json) =>
    FluffyConnections(
      albums: json['albums'] == null
          ? null
          : Comments.fromJson(json['albums'] as Map<String, dynamic>),
      appearances: json['appearances'] == null
          ? null
          : Comments.fromJson(json['appearances'] as Map<String, dynamic>),
      channels: json['channels'] == null
          ? null
          : Comments.fromJson(json['channels'] as Map<String, dynamic>),
      feed: json['feed'] == null
          ? null
          : Related.fromJson(json['feed'] as Map<String, dynamic>),
      followers: json['followers'] == null
          ? null
          : Comments.fromJson(json['followers'] as Map<String, dynamic>),
      following: json['following'] == null
          ? null
          : Comments.fromJson(json['following'] as Map<String, dynamic>),
      groups: json['groups'] == null
          ? null
          : Comments.fromJson(json['groups'] as Map<String, dynamic>),
      likes: json['likes'] == null
          ? null
          : Comments.fromJson(json['likes'] as Map<String, dynamic>),
      membership: json['membership'] == null
          ? null
          : Related.fromJson(json['membership'] as Map<String, dynamic>),
      moderatedChannels: json['moderated_channels'] == null
          ? null
          : Comments.fromJson(
              json['moderated_channels'] as Map<String, dynamic>),
      portfolios: json['portfolios'] == null
          ? null
          : Comments.fromJson(json['portfolios'] as Map<String, dynamic>),
      videos: json['videos'] == null
          ? null
          : Comments.fromJson(json['videos'] as Map<String, dynamic>),
      shared: json['shared'] == null
          ? null
          : Comments.fromJson(json['shared'] as Map<String, dynamic>),
      pictures: json['pictures'] == null
          ? null
          : Comments.fromJson(json['pictures'] as Map<String, dynamic>),
      foldersRoot: json['folders_root'] == null
          ? null
          : Related.fromJson(json['folders_root'] as Map<String, dynamic>),
      teams: json['teams'] == null
          ? null
          : Comments.fromJson(json['teams'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FluffyConnectionsToJson(FluffyConnections instance) =>
    <String, dynamic>{
      'albums': instance.albums,
      'appearances': instance.appearances,
      'channels': instance.channels,
      'feed': instance.feed,
      'followers': instance.followers,
      'following': instance.following,
      'groups': instance.groups,
      'likes': instance.likes,
      'membership': instance.membership,
      'moderated_channels': instance.moderatedChannels,
      'portfolios': instance.portfolios,
      'videos': instance.videos,
      'shared': instance.shared,
      'pictures': instance.pictures,
      'folders_root': instance.foldersRoot,
      'teams': instance.teams,
    };

Paging _$PagingFromJson(Map<String, dynamic> json) => Paging(
      next: json['next'],
      previous: json['previous'],
      first: json['first'] as String?,
      last: json['last'] as String?,
    );

Map<String, dynamic> _$PagingToJson(Paging instance) => <String, dynamic>{
      'next': instance.next,
      'previous': instance.previous,
      'first': instance.first,
      'last': instance.last,
    };
