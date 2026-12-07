import { NextRequest, NextResponse } from "next/server";

export async function POST(req: NextRequest) {
  try {
    const { clientEmail, coupleName, studioName, greeting, code, eventDate, venue, packageName, totalContract } = await req.json();
    if (!clientEmail) {
      return NextResponse.json({ ok: true, skipped: true });
    }
    // Ready for Resend / Nodemailer / Gmail SMTP when RESEND_API_KEY is configured in Vercel
    return NextResponse.json({
      ok: true,
      to: clientEmail,
      subject: `Konfirmasi Booking ${code} — ${studioName}`,
      preview: { coupleName, greeting, eventDate, venue, packageName, totalContract }
    });
  } catch {
    return NextResponse.json({ ok: false }, { status: 400 });
  }
}
