import type { ProductContextItem } from './interfaces/ai.interfaces';

const STOP_WORDS = new Set(
  (
    'a about above add an and any anything are at below best between buy can cart compare difference do finish find ' +
    'for from gear get give good have help how i in is it item less like looking max maximum me min minimum more my ' +
    'need of on or over please product recommend search should show some something suggest tell than that the thing ' +
    'this to top under versus vs want what which with you your'
  ).split(' '),
);

const toWords = (text: string) =>
  (text.toLowerCase().match(/[a-z0-9]+/g) || []).map((w) =>
    w.length > 3 && w.endsWith('s') && !w.endsWith('ss') ? w.slice(0, -1) : w,
  );

/** Products that share keywords with the message, best match first. Without keywords, all of them. */
export function rankByKeywords(
  message: string,
  products: ProductContextItem[],
): ProductContextItem[] {
  const keywords = [...new Set(toWords(message))].filter(
    (w) => w.length > 1 && !/^\d+$/.test(w) && !STOP_WORDS.has(w),
  );
  if (!keywords.length) return products;

  // Short words must match whole, so "car" doesn't find "card". Longer ones may be part of a word ("watch", "smartwatch").
  const hits = (text: string) => {
    const words = toWords(text);
    return keywords.filter((k) =>
      words.some((w) => w === k || (k.length > 4 && w.includes(k))),
    ).length;
  };

  const scored = products
    .map((product) => ({
      product,
      score:
        2 * hits(product.name) +
        hits(
          [product.category?.name, product.brand?.name]
            .filter(Boolean)
            .join(' '),
        ),
    }))
    .filter(({ score }) => score > 0)
    .sort((a, b) => b.score - a.score);

  // Drop weak matches, so "yoga mat" doesn't also return floor mats.
  return scored
    .filter(({ score }) => score > scored[0].score / 2)
    .map(({ product }) => product);
}
