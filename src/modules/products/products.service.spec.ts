import { Prisma } from '@prisma/client';
import { PrismaService } from '../../prisma/prisma.service';
import { ProductsService } from './products.service';

describe('ProductsService.findAll', () => {
  const product = {
    findMany: jest.fn<Promise<unknown[]>, [Prisma.ProductFindManyArgs]>(),
    count: jest.fn(),
  };
  const service = new ProductsService({ product } as unknown as PrismaService);

  beforeEach(() => {
    product.findMany.mockReset().mockResolvedValue([]);
    product.count.mockReset().mockResolvedValue(0);
  });

  it('sort=featured puts featured products first without hiding the rest', async () => {
    await service.findAll({ sort: 'featured' });
    const { where, orderBy } = product.findMany.mock.calls[0][0];
    expect(where).not.toHaveProperty('isFeatured');
    expect(orderBy).toEqual([
      { isFeatured: 'desc' },
      { createdAt: 'desc' },
      { id: 'asc' },
    ]);
  });

  it('isFeatured=true still filters', async () => {
    await service.findAll({ isFeatured: true });
    expect(product.findMany.mock.calls[0][0].where).toMatchObject({
      isFeatured: true,
    });
  });

  it('filters by collection slug and by stock', async () => {
    await service.findAll({ collection: 'best-sellers', inStock: 'true' });
    expect(product.findMany.mock.calls[0][0].where).toMatchObject({
      collections: { some: { collection: { slug: 'best-sellers' } } },
      stock: { gt: 0 },
    });
  });

  it('inStock=false does not filter', async () => {
    await service.findAll({ inStock: 'false' });
    const { where } = product.findMany.mock.calls[0][0];
    expect(where).not.toHaveProperty('stock');
  });
});
