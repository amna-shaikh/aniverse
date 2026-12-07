
const trendingQuery = r'''
query Trending($page: Int , $perPage: Int){
Page(page : $page , perPage : $perPage){
PageInfo {
currentPage
hasNextPage

}
media(type : ANIME, sort: TRENDING_DESC){
id,
title {english}
coverImage {extraLarge color}
averageScore
}
}
}
''';