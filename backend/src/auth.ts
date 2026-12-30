import bcrypt from 'bcryptjs';
import jwt from 'jsonwebtoken';
import type { FastifyReply, FastifyRequest } from 'fastify';

export function jwtSecret(): string {
  const secret = process.env.JWT_SECRET;
  if (!secret && process.env.NODE_ENV === 'production') {
    throw new Error('JWT_SECRET must be set in production');
  }
  return secret ?? 'dev-only-secret-change-me';
}

export function hashPassword(password: string): string {
  return bcrypt.hashSync(password, 10);
}

export function verifyPassword(password: string, hash: string): boolean {
  return bcrypt.compareSync(password, hash);
}

export function signToken(userId: number): string {
  return jwt.sign({ sub: userId }, jwtSecret(), { expiresIn: '30d' });
}

/** Returns the authenticated user id, or null (caller sends 401). */
export function authUserId(req: FastifyRequest): number | null {
  const header = req.headers.authorization ?? '';
  const [scheme, token] = header.split(' ');
  if (scheme !== 'Bearer' || !token) return null;
  try {
    const payload = jwt.verify(token, jwtSecret()) as { sub?: number };
    return typeof payload.sub === 'number' ? payload.sub : null;
  } catch {
    return null;
  }
}

export function requireAuth(req: FastifyRequest, reply: FastifyReply): number | null {
  const id = authUserId(req);
  if (id === null) {
    void reply.code(401).send({ error: 'Unauthorized' });
    return null;
  }
  return id;
}
