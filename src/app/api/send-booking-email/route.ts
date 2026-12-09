import { NextRequest, NextResponse } from "next/server";

export async function POST(req: NextRequest) {
  try {
    const { clientEmail, coupleName, studioName, greeting, code, eventDate, venue, packageName, totalContract } = await req.json();
    if (!clientEmail) {
      return NextResponse.json({ ok: true, skipped: true });
    }
    // Endpoint ini belum terhubung ke provider email. Jangan mengembalikan
    // sukses palsu karena UI dapat menganggap email sudah terkirim.
    return NextResponse.json({
      ok: false,
      configured: false,
      error: "Email provider belum dikonfigurasi",
      to: clientEmail,
      subject: `Konfirmasi Booking ${code} — ${studioName}`,
      preview: { coupleName, greeting, eventDate, venue, packageName, totalContract }
    }, { status: 501 });
  } catch {
    return NextResponse.json({ ok: false }, { status: 400 });
  }
}
