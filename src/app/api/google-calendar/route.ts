import { NextRequest, NextResponse } from "next/server";

export async function POST(req: NextRequest) {
  try {
    const body = await req.json();
    const { title, date, startTime = "08:00", endTime = "16:00", location = "", description = "" } = body;

    const cleanDate = String(date || "").replace(/-/g, "");
    const start = String(startTime).replace(":", "") + "00";
    const end = String(endTime).replace(":", "") + "00";

    const googleCalendarUrl = `https://calendar.google.com/calendar/render?action=TEMPLATE&text=${encodeURIComponent(
      title || "Wedding Content Creator"
    )}&dates=${cleanDate}T${start}/${cleanDate}T${end}&details=${encodeURIComponent(
      description
    )}&location=${encodeURIComponent(location)}&ctz=Asia/Jakarta`;

    return NextResponse.json({
      ok: true,
      googleCalendarUrl,
      oauthConfigured: Boolean(process.env.GOOGLE_CLIENT_ID && process.env.GOOGLE_CLIENT_SECRET)
    });
  } catch (error) {
    return NextResponse.json({ ok: false, error: "Invalid request payload" }, { status: 400 });
  }
}
