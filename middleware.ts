import { NextResponse } from 'next/server';
import type { NextRequest } from 'next/server';

export function middleware(request: NextRequest) {
  // Check if we are on the selection page or lms pages
  const path = request.nextUrl.pathname;
  
  // Public paths that don't need auth
  const isPublicPath = path === '/login';

  // In a real implementation with Supabase Auth, we would check the session cookie
  // For now, we check a mock session to demonstrate the logic
  const session = request.cookies.get('orbitx_session')?.value;
  const hasTransferAccess = request.cookies.get('orbitx_transfer_access')?.value === '1';

  if (!isPublicPath && !session) {
    return NextResponse.redirect(new URL('/login', request.url));
  }

  if (isPublicPath && session) {
    return NextResponse.redirect(new URL(hasTransferAccess ? '/' : '/lms', request.url));
  }

  if (path === '/' && session && !hasTransferAccess) {
    return NextResponse.redirect(new URL('/lms', request.url));
  }

  if (path === '/transfer.html' && session && !hasTransferAccess) {
    return NextResponse.redirect(new URL('/lms', request.url));
  }

  return NextResponse.next();
}

export const config = {
  matcher: [
    '/',
    '/lms/:path*',
    '/login',
    '/transfer.html',
  ],
};
