class HalnagatProtibedonListData {

  HalnagatProtibedonListData({
    this.imagePath = '',
    this.titleTxt = '',
    this.startColor = '',
    this.endColor = '',
    this.meals,
    this.numbers = '',
  });

  String imagePath;
  String titleTxt;
  String startColor;
  String endColor;
  List<String>? meals;
  String numbers;

  static List<HalnagatProtibedonListData> getGenderCardDataList(int male, int female, int thirdGender){

    return <HalnagatProtibedonListData>[
      HalnagatProtibedonListData(
        imagePath: 'assets/fitness_app/man.png',
        titleTxt: 'মোট প্রতিবন্ধী',
        numbers: '${male + female + thirdGender}',
        meals: <String>[''],
        startColor: '#FA7D82',
        endColor: '#FFB295',
      ),
      HalnagatProtibedonListData(
        imagePath: 'assets/fitness_app/man.png',
        titleTxt: 'পুরুষ\n',
        numbers: '$male',
        meals: <String>[''],
        startColor: '#738AE6',
        endColor: '#5C5EDD',
      ),
      HalnagatProtibedonListData(
        imagePath: 'assets/fitness_app/man.png',
        titleTxt: 'মহিলা\n',
        numbers: '$female',
        meals: <String>[''],
        startColor: '#FE95B6',
        endColor: '#FF5287',
      ),
      HalnagatProtibedonListData(
        imagePath: 'assets/fitness_app/man.png',
        titleTxt: 'হিজড়া\n',
        numbers: '$thirdGender',
        meals: <String>[''],
        startColor: '#6F72CA',
        endColor: '#1E1466',
      ),
    ];
  }

}
