class Cuboid{
  double _lenght;
  double _width;
  double _hieght;

  Cuboid(this._hieght,this._lenght,this._width);

  double get surfaceAria{
    return _lenght * _width;
  }

  double get volume{
    return _hieght*_width*_lenght;
  }

  void printCuboid() => print({_hieght, _lenght, _width});
}