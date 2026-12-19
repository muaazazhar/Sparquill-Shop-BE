import { ForbiddenException } from '@nestjs/common';
import { UsersService } from './users.service';

// Regression: SUPER_ADMIN bypasses every permission check, so only a
// SUPER_ADMIN may grant that role. An ADMIN has users:update and could
// otherwise promote itself.
describe('UsersService.assertCanAssignRole', () => {
  const make = (actorRoleName?: string) => {
    const prisma = {
      user: {
        findUnique: jest.fn().mockResolvedValue(
          actorRoleName ? { id: 'a', role: { name: actorRoleName } } : null,
        ),
      },
    };
    const service = new UsersService(prisma as any, {} as any);
    // private method, reached directly to keep the test focused
    const assign = (service as any).assertCanAssignRole.bind(service);
    return { assign };
  };

  it('blocks a non-super-admin from assigning SUPER_ADMIN', async () => {
    const { assign } = make('ADMIN');
    await expect(assign('a', { name: 'SUPER_ADMIN' })).rejects.toBeInstanceOf(
      ForbiddenException,
    );
  });

  it('allows a super admin to assign SUPER_ADMIN', async () => {
    const { assign } = make('SUPER_ADMIN');
    await expect(assign('a', { name: 'SUPER_ADMIN' })).resolves.toBeUndefined();
  });

  it('does not restrict assigning a non-super-admin role', async () => {
    const { assign } = make('ADMIN');
    await expect(assign('a', { name: 'MANAGER' })).resolves.toBeUndefined();
  });
});
