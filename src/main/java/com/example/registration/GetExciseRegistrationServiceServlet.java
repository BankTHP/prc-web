package com.example.registration;

import org.json.JSONArray;
import org.json.JSONObject;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDate;
import java.time.LocalDateTime;

public class GetExciseRegistrationServiceServlet extends HttpServlet {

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
            System.out.println("Request Body: " + requestBody);
            
            if (requestBody.length() == 0) {
                JSONObject errorRes = new JSONObject();
                errorRes.put("responseCode", "ERR");
                errorRes.put("responseMessage", "Request body is empty");
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print(errorRes.toString());
                return;
            }
            
            JSONObject reqJson = new JSONObject(requestBody);
            String systemId = reqJson.getString("systemId");
            JSONObject requestData = reqJson.getJSONObject("requestData");
            String referenceType = requestData.getString("referenceType");
            String referenceId = requestData.getString("referenceId");
            String branchNo = requestData.optString("branchNo", "000000");
            String asOfDate = requestData.optString("asOfDate", LocalDate.now().toString());
            String correlationId = requestData.optString("correlationId", "");
            
            JSONObject include = requestData.optJSONObject("include");
            boolean includeAddress = include != null && include.optBoolean("address");
            boolean includeFactory = include != null && include.optBoolean("factory");
            boolean includeLicenses = include != null && include.optBoolean("licenses");
            boolean includeStatus = include != null && include.optBoolean("status");
            
            JSONObject res = new JSONObject();
            res.put("responseCode", "OK");
            res.put("responseMessage", "SUCCESS");
            res.put("receivedBody", requestBody);
            
            JSONObject responseData = new JSONObject();
            responseData.put("status", "ACTIVE");
            
            JSONObject taxpayer = new JSONObject();
            taxpayer.put("registrationId", "01075530000851001");
            taxpayer.put("customerId", "12000485");
            taxpayer.put("tin", referenceId);
            taxpayer.put("pinOrJuristicId", "0000000000000");
            taxpayer.put("nameTh", "บริษัท ตัวอย่าง จำกัด");
            taxpayer.put("nameEn", "EXAMPLE CO., LTD.");
            taxpayer.put("taxpayerType", "JURISTIC");
            taxpayer.put("branchNo", branchNo);
            taxpayer.put("branchName", "สำนักงานใหญ่");
            responseData.put("taxpayer", taxpayer);
            
            if (includeAddress) {
                JSONObject address = new JSONObject();
                address.put("fullAddress", "123/1 ถ.พหลโยธิน แขวงจตุจักร เขตจตุจักร กรุงเทพมหานคร 10900");
                address.put("houseNo", "123/1");
                address.put("moo", JSONObject.NULL);
                address.put("soi", JSONObject.NULL);
                address.put("road", "พหลโยธิน");
                address.put("tambolCode", "100703");
                address.put("amphurCode", "100700");
                address.put("provinceCode", "100000");
                address.put("postCode", "10900");
                address.put("phone", JSONObject.NULL);
                address.put("email", JSONObject.NULL);
                responseData.put("address", address);
            }
            
            if (includeFactory) {
                JSONArray factoryList = new JSONArray();
                JSONObject factory = new JSONObject();
                factory.put("factoryId", "64F5049");
                factory.put("factoryName", "โรงงานตัวอย่าง");
                factory.put("factoryStatus", "ACTIVE");
                factory.put("factoryAddress", "เขตราษฎร์บูรณะ กรุงเทพมหานคร");
                factoryList.put(factory);
                responseData.put("factoryList", factoryList);
            }
            
            JSONObject effective = new JSONObject();
            effective.put("asOfDate", asOfDate);
            effective.put("lastUpdatedAt", LocalDateTime.now().toString());
            responseData.put("effective", effective);
            
            res.put("responseData", responseData);
            
            response.setStatus(HttpServletResponse.SC_OK);
            out.print(res.toString());
            
        } catch (Exception e) {
            JSONObject errorRes = new JSONObject();
            errorRes.put("responseCode", "ERR");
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
        info.put("service", "GetExciseRegistrationService");
        info.put("method", "POST");
        info.put("url", "/EDRestServices/registration/GetExciseRegistrationService");
        info.put("description", "บริการสอบถามข้อมูลผู้เสียภาษี/ผู้ประกอบการ");
        
        JSONObject sampleRequest = new JSONObject();
        sampleRequest.put("systemId", "PRC2");
        
        JSONObject requestData = new JSONObject();
        requestData.put("referenceType", "TIN");
        requestData.put("referenceId", "0992002060039");
        requestData.put("branchNo", "000000");
        
        JSONObject include = new JSONObject();
        include.put("address", true);
        include.put("factory", true);
        include.put("licenses", false);
        include.put("status", true);
        requestData.put("include", include);
        
        requestData.put("asOfDate", "2026-02-10");
        requestData.put("correlationId", "CORR-REG-20260210-0001");
        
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
}