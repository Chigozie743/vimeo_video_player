class GetAllVideosParams {
  int id;
  String search;
  String sort;
  int perPage;
  String page;

  GetAllVideosParams(
      {this.page = '1',
      this.perPage = 10,
      this.search = '',
      this.id = 181173766,
      this.sort = ''});
}