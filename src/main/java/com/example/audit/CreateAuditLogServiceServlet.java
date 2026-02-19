package com.example.audit;

import org.json.JSONObject;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class CreateAuditLogServiceServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("application/json;charset=UTF-8");
        response.setHeader("Access-Control-Allow-Origin", "*");
        response.setHeader("Access-Control-Allow-Methods", "POST");
        response.setHeader("Access-Control-Allow-Headers", "Content-Type");
        
        PrintWriter out = response.getWriter();
        
        try {
            StringBuilder sb = new StringBuilder();
            BufferedReader reader = request.getReader();
            String line;
            while ((line = reader.readLine()) != null) {
                sb.append(line);
            }
            
            String requestBody = sb.toString();
            System.out.println("Audit Request Body: " + requestBody);
            
            if (requestBody.length() == 0) {
                JSONObject errorRes = new JSONObject();
                errorRes.put("responseCode", "ERROR");
                errorRes.put("responseMessage", "Request body is empty");
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print(errorRes.toString());
                return;
            }
            
            JSONObject reqJson = new JSONObject(requestBody);
            String systemId = reqJson.getString("systemId");
            JSONObject requestData = reqJson.getJSONObject("requestData");
            
            String eventTime = requestData.getString("eventTime");
            String eventType = requestData.getString("eventType");
            String action = requestData.getString("action");
            String serviceName = requestData.getString("serviceName");
            String operation = requestData.optString("operation", "");
            String result = requestData.getString("result");
            String resultCode = requestData.optString("resultCode", "");
            String resultMessage = requestData.optString("resultMessage", "");
            String correlationId = requestData.optString("correlationId", "");
            String transactionId = requestData.optString("transactionId", "");
            String channel = requestData.optString("channel", "");
            
            JSONObject actor = requestData.optJSONObject("actor");
            JSONObject client = requestData.optJSONObject("client");
            JSONObject subject = requestData.optJSONObject("subject");
            JSONObject payload = requestData.optJSONObject("payload");
            
            String auditId = generateAuditId();
            LocalDateTime savedTime = LocalDateTime.now();
            
            JSONObject res = new JSONObject();
            res.put("responseCode", "OK");
            res.put("responseMessage", "SUCCESS");
            res.put("receivedBody", requestBody);
            
            JSONObject responseData = new JSONObject();
            responseData.put("auditId", auditId);
            responseData.put("savedTime", savedTime.format(DateTimeFormatter.ISO_LOCAL_DATE_TIME));
            responseData.put("status", "SAVED");
            
            res.put("responseData", responseData);
            
            response.setStatus(HttpServletResponse.SC_OK);
            out.print(res.toString());
            
        } catch (Exception e) {
            JSONObject errorRes = new JSONObject();
            errorRes.put("responseCode", "ERROR");
            errorRes.put("responseMessage", "Internal server error: " + e.getMessage());
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print(errorRes.toString());
        } finally {
            out.flush();
            out.close();
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json;charset=UTF-8");
        
        PrintWriter out = response.getWriter();
        JSONObject info = new JSONObject();
        info.put("service", "CreateAuditLogService");
        info.put("method", "POST");
        info.put("url", "/EDRestServices/audit/CreateAuditLogService");
        info.put("description", "บริการบันทึกประวัติการทำรายการ (Audit Log)");
        
        JSONObject sampleRequest = new JSONObject();
        sampleRequest.put("systemId", "PRC");
        
        JSONObject requestData = new JSONObject();
        requestData.put("eventTime", "2026-02-06T10:25:30");
        requestData.put("eventType", "API_CALL");
        requestData.put("action", "SUBMIT");
        requestData.put("serviceName", "SubmitRetailPriceNSWService");
        requestData.put("operation", "SEND");
        requestData.put("result", "SUCCESS");
        requestData.put("resultCode", "OK");
        requestData.put("resultMessage", "SENT_TO_NSW");
        requestData.put("correlationId", "CORR-20260206-000123");
        requestData.put("transactionId", "TX-NSW-000999");
        requestData.put("channel", "API");
        
        JSONObject actor = new JSONObject();
        actor.put("actorType", "SYSTEM");
        actor.put("actorId", "ESB");
        requestData.put("actor", actor);
        
        JSONObject client = new JSONObject();
        client.put("ipAddress", "10.10.10.10");
        client.put("host", "PRC-app-01");
        requestData.put("client", client);
        
        JSONObject subject = new JSONObject();
        subject.put("domain", "NSW");
        subject.put("refId", "PRCCTL0000000001");
        subject.put("taxpayerId", "01075530000851001");
        requestData.put("subject", subject);
        
        sampleRequest.put("requestData", requestData);
        
        info.put("sampleRequest", sampleRequest);
        
        out.print(info.toString(2));
        out.flush();
        out.close();
    }
    
    @Override
    protected void doOptions(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setHeader("Access-Control-Allow-Origin", "*");
        response.setHeader("Access-Control-Allow-Methods", "POST");
        response.setHeader("Access-Control-Allow-Headers", "Content-Type");
        response.setStatus(HttpServletResponse.SC_OK);
    }
    
    private String generateAuditId() {
        LocalDateTime now = LocalDateTime.now();
        String timestamp = now.format(DateTimeFormatter.ofPattern("yyyyMMdd"));
        long sequence = System.currentTimeMillis() % 1000000;
        return String.format("AUD-%s-%06d", timestamp, sequence);
    }
}