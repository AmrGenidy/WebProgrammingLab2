package com.amr.weblab2.tags;

import com.google.gson.Gson;
import com.google.gson.JsonObject;
import jakarta.servlet.jsp.JspException;
import jakarta.servlet.jsp.JspWriter;
import jakarta.servlet.jsp.tagext.BodyTagSupport;

import java.io.IOException;
import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;

public class TranslationTag extends BodyTagSupport {
    private String fromLanguage;
    private String toLanguage;

    public void setFromLanguage(String fromLanguage) {
        this.fromLanguage = fromLanguage;
    }

    public void setToLanguage(String toLanguage) {
        this.toLanguage = toLanguage;
    }

    @Override
    public int doAfterBody() throws JspException {
        JspWriter out = bodyContent.getEnclosingWriter();
        String textToTranslate = bodyContent.getString().trim();

        try {
            if (fromLanguage.equals(toLanguage)) {
                out.print(textToTranslate);
            } else {
                String translatedText = callTranslationApi(textToTranslate, fromLanguage, toLanguage);
                out.print(translatedText);
            }
        } catch (IOException | InterruptedException e) {
            throw new JspException("Error during translation tag processing", e);
        }
        return SKIP_BODY;
    }

    private String callTranslationApi(String text, String from, String to) throws IOException, InterruptedException {
        String encodedText = URLEncoder.encode(text, StandardCharsets.UTF_8);
        String langPair = from + "|" + to;

        String encodedLangPair = URLEncoder.encode(langPair, StandardCharsets.UTF_8);

        String apiUrl = String.format("https://api.mymemory.translated.net/get?q=%s&langpair=%s", encodedText, encodedLangPair);

        HttpClient client = HttpClient.newHttpClient();
        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(apiUrl))
                .build();

        HttpResponse<String> response = client.send(request, HttpResponse.BodyHandlers.ofString());

        if (response.statusCode() == 200) {
            Gson gson = new Gson();
            JsonObject jsonObject = gson.fromJson(response.body(), JsonObject.class);
            return jsonObject.getAsJsonObject("responseData").get("translatedText").getAsString();
        } else {
            return "Error: Translation failed with status " + response.statusCode();
        }
    }
}