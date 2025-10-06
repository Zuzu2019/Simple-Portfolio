import 'package:portfolio/models/portafolio.dart';
import 'package:portfolio/models/stock.dart';

final portfolio = Portfolio(
  stocks: [
    Stock(
      ticker: "APPL",
      company: "APPLE",
      quantity: 30,
      actualPrice: 429.58,
      allocated: 20,
    ),
    Stock(
      ticker: "TSLA",
      company: "TESLA",
      quantity: 70,
      actualPrice: 546.5,
      allocated: 30,
    ),
    Stock(
      ticker: "NVDA",
      company: "NVIDIA",
      quantity: 150,
      actualPrice: 56.5,
      allocated: 20,
    ),
    Stock(
      ticker: "WMT",
      company: "WALLMART",
      quantity: 25,
      actualPrice: 2346,
      allocated: 30,
    ),
  ],
);
