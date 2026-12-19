import type { ProductContextItem } from './interfaces/ai.interfaces';
import { rankByKeywords } from './rank-by-keywords';

const product = (name: string, category: string) =>
  ({ name, category: { name: category } }) as ProductContextItem;

const catalog = [
  product('Steering Wheel Cover Leather', 'Automotive'),
  product('Card Game Family Edition', 'Toys & Games'),
  product('Car Phone Mount Magnetic', 'Automotive'),
  product('Premium Floor Mat Set', 'Automotive'),
  product('Yoga Mat Extra Thick', 'Sports & Outdoors'),
  product('Trail Running Shoes', 'Sports & Outdoors'),
  product('Canvas Sneakers Classic', 'Fashion'),
  product('Smartwatch Pro Series', 'Electronics'),
  product('Wireless Noise-Cancelling Headphones', 'Electronics'),
];
const names = (message: string) =>
  rankByKeywords(message, catalog).map((p) => p.name);

describe('rankByKeywords', () => {
  it.each([
    [
      'I need wireless headphones under $300',
      ['Wireless Noise-Cancelling Headphones'],
    ],
    ['headphone', ['Wireless Noise-Cancelling Headphones']],
    ['show me a yoga mat', ['Yoga Mat Extra Thick']],
    ['something for my car', ['Car Phone Mount Magnetic']],
    ['a watch', ['Smartwatch Pro Series']],
    [
      'Compare the Trail Running Shoes and the Canvas Sneakers',
      ['Trail Running Shoes', 'Canvas Sneakers Classic'],
    ],
    ['refrigerator', []],
  ])('%s', (message, expected) => {
    expect(names(message)).toEqual(expected);
  });

  it('keeps every product when only a price is given', () => {
    expect(names('anything under $50')).toHaveLength(catalog.length);
  });
});
