export async function POST(req: Request) {
  try {
    const body = await req.json();

    const prompt = body.prompt || body.pergunta || body.message || body.mensagem || "";
    const contexto = body.contexto
      ? `\n\nContexto do usuário:\n${JSON.stringify(body.contexto, null, 2)}`
      : "";

    if (!prompt) {
      return Response.json(
        { error: "Nenhuma pergunta foi enviada para a IA." },
        { status: 400 }
      );
    }

    const apiKey = process.env.GEMINI_API_KEY;

    if (!apiKey) {
      return Response.json(
        { error: "GEMINI_API_KEY não configurada na Vercel." },
        { status: 500 }
      );
    }

    const geminiResponse = await fetch(
      `https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=${apiKey}`,
      {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          contents: [
            {
              parts: [
                {
                  text: `${prompt}${contexto}`,
                },
              ],
            },
          ],
        }),
      }
    );

    const data = await geminiResponse.json();

    if (!geminiResponse.ok) {
      return Response.json(
        {
          error:
            data?.error?.message ||
            "Erro ao chamar Gemini. Verifique sua chave GEMINI_API_KEY.",
        },
        { status: 500 }
      );
    }

    const texto =
      data?.candidates?.[0]?.content?.parts?.[0]?.text ||
      "A IA não retornou resposta.";

    return Response.json({
      response: texto,
      resposta: texto,
    });
  } catch (error: any) {
    return Response.json(
      { error: error?.message || "Erro interno na rota da IA." },
      { status: 500 }
    );
  }
}
