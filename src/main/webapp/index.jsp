<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Excise Department REST Services</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; background-color: #f5f5f5; }
        .container { max-width: 1000px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .header { text-align: center; margin-bottom: 30px; padding-bottom: 20px; border-bottom: 2px solid #007bff; }
        .service-info { background: #e9f4ff; padding: 15px; border-radius: 5px; margin-bottom: 20px; }
        .test-section { margin-top: 30px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; color: #333; }
        input, select { width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
        .checkbox-group { display: flex; gap: 15px; flex-wrap: wrap; }
        .checkbox-item { display: flex; align-items: center; gap: 5px; }
        .checkbox-item input { width: auto; }
        .btn { background-color: #007bff; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; margin: 5px; }
        .btn:hover { background-color: #0056b3; }
        .btn-success { background-color: #28a745; }
        .btn-success:hover { background-color: #218838; }
        .response { margin-top: 20px; padding: 15px; border: 1px solid #ddd; border-radius: 4px; background-color: #f9f9f9; }
        pre { white-space: pre-wrap; background: #f8f9fa; padding: 10px; border-radius: 4px; overflow-x: auto; }
        .quick-tests { display: flex; gap: 10px; flex-wrap: wrap; margin-bottom: 20px; }
        .tabs { display: flex; margin-bottom: 20px; }
        .tab { padding: 10px 20px; background: #f8f9fa; border: 1px solid #ddd; cursor: pointer; }
        .tab.active { background: #007bff; color: white; }
        .tab-content { display: none; }
        .tab-content.active { display: block; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>กรมสรรพสามิต - ระบบบริการเว็บเซอร์วิส</h1>
            <h2>Excise Department REST Services</h2>
        </div>
        
        <div class="service-info">
            <h3>Available Services</h3>
            <div style="display: flex; gap: 20px; margin-bottom: 20px;">
                <div style="flex: 1; padding: 15px; border: 1px solid #ddd; border-radius: 5px;">
                    <h4>GetExciseRegistrationService</h4>
                    <p><strong>URL:</strong> /EDRestServices/registration/GetExciseRegistrationService</p>
                    <p><strong>Description:</strong> บริการสอบถามข้อมูลผู้เสียภาษี/ผู้ประกอบการ</p>
                </div>
                <div style="flex: 1; padding: 15px; border: 1px solid #ddd; border-radius: 5px;">
                    <h4>CreateAuditLogService</h4>
                    <p><strong>URL:</strong> /EDRestServices/audit/CreateAuditLogService</p>
                    <p><strong>Description:</strong> บริการบันทึกประวัติการทำรายการ (Audit Log)</p>
                </div>
            </div>
            <p><strong>Method:</strong> POST | <strong>Content-Type:</strong> application/json</p>
        </div>
        
        <div class="tabs">
            <div class="tab active" onclick="showTab('registration')">Registration Service</div>
            <div class="tab" onclick="showTab('audit')">Audit Log Service</div>
        </div>
        
        <div id="registration" class="tab-content active">
            <h3>GetExciseRegistrationService Tests</h3>
            <div class="quick-tests">
                <button class="btn" onclick="testRegistrationBasic()">Basic Request</button>
                <button class="btn" onclick="testRegistrationWithAddress()">With Address</button>
                <button class="btn" onclick="testRegistrationWithFactory()">With Factory</button>
                <button class="btn btn-success" onclick="testRegistrationFull()">Full Request</button>
            </div>
            
            <h4>Custom Registration Test</h4>
            <form id="registrationForm">
                <div class="form-group">
                    <label for="systemId">System ID:</label>
                    <input type="text" id="systemId" name="systemId" value="PRC2" required>
                </div>
                
                <div class="form-group">
                    <label for="referenceType">Reference Type:</label>
                    <select id="referenceType" name="referenceType" required>
                        <option value="TIN">TIN</option>
                        <option value="REGISTRATION_ID">REGISTRATION_ID</option>
                        <option value="CUSTOMER_ID">CUSTOMER_ID</option>
                        <option value="PIN_OR_JURISTIC_ID">PIN_OR_JURISTIC_ID</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="referenceId">Reference ID:</label>
                    <input type="text" id="referenceId" name="referenceId" value="0992002060039" required>
                </div>
                
                <div class="form-group">
                    <label for="branchNo">Branch No (Optional):</label>
                    <input type="text" id="branchNo" name="branchNo" value="000000">
                </div>
                
                <div class="form-group">
                    <label>Include Options:</label>
                    <div class="checkbox-group">
                        <div class="checkbox-item">
                            <input type="checkbox" id="includeAddress" name="includeAddress" checked>
                            <label for="includeAddress">Address</label>
                        </div>
                        <div class="checkbox-item">
                            <input type="checkbox" id="includeFactory" name="includeFactory" checked>
                            <label for="includeFactory">Factory</label>
                        </div>
                        <div class="checkbox-item">
                            <input type="checkbox" id="includeLicenses" name="includeLicenses">
                            <label for="includeLicenses">Licenses</label>
                        </div>
                        <div class="checkbox-item">
                            <input type="checkbox" id="includeStatus" name="includeStatus" checked>
                            <label for="includeStatus">Status</label>
                        </div>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="asOfDate">As Of Date (Optional):</label>
                    <input type="date" id="asOfDate" name="asOfDate" value="2026-02-10">
                </div>
                
                <div class="form-group">
                    <label for="correlationId">Correlation ID (Optional):</label>
                    <input type="text" id="correlationId" name="correlationId" value="CORR-REG-20260210-0001">
                </div>
                
                <button type="submit" class="btn btn-success">Test Registration Service</button>
            </form>
        </div>
        
        <div id="audit" class="tab-content">
            <h3>CreateAuditLogService Tests</h3>
            <div class="quick-tests">
                <button class="btn" onclick="testAuditBasic()">Basic Audit</button>
                <button class="btn" onclick="testAuditApiCall()">API Call Log</button>
                <button class="btn" onclick="testAuditError()">Error Log</button>
                <button class="btn btn-success" onclick="testAuditFull()">Full Audit Log</button>
            </div>
            
            <h4>Custom Audit Test</h4>
            <form id="auditForm">
                <div class="form-group">
                    <label for="auditSystemId">System ID:</label>
                    <input type="text" id="auditSystemId" name="auditSystemId" value="PRC" required>
                </div>
                
                <div class="form-group">
                    <label for="eventType">Event Type:</label>
                    <select id="eventType" name="eventType" required>
                        <option value="API_CALL">API_CALL</option>
                        <option value="FORM_SUBMIT">FORM_SUBMIT</option>
                        <option value="STATUS_CHANGE">STATUS_CHANGE</option>
                        <option value="SYNC">SYNC</option>
                        <option value="ERROR">ERROR</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="action">Action:</label>
                    <select id="action" name="action" required>
                        <option value="CREATE">CREATE</option>
                        <option value="UPDATE">UPDATE</option>
                        <option value="DELETE">DELETE</option>
                        <option value="INQUIRY">INQUIRY</option>
                        <option value="SUBMIT">SUBMIT</option>
                        <option value="CANCEL">CANCEL</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="serviceName">Service Name:</label>
                    <input type="text" id="serviceName" name="serviceName" value="GetExciseRegistrationService" required>
                </div>
                
                <div class="form-group">
                    <label for="result">Result:</label>
                    <select id="result" name="result" required>
                        <option value="SUCCESS">SUCCESS</option>
                        <option value="FAIL">FAIL</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="auditCorrelationId">Correlation ID (Optional):</label>
                    <input type="text" id="auditCorrelationId" name="auditCorrelationId" value="CORR-AUDIT-20260210-0001">
                </div>
                
                <button type="submit" class="btn btn-success">Test Audit Service</button>
            </form>
        </div>
        
        <div id="response" class="response" style="display: none;">
            <h3>Response:</h3>
            <pre id="responseContent"></pre>
        </div>
    </div>

    <script>
        function showTab(tabName) {
            document.querySelectorAll('.tab').forEach(tab => tab.classList.remove('active'));
            document.querySelectorAll('.tab-content').forEach(content => content.classList.remove('active'));
            
            event.target.classList.add('active');
            document.getElementById(tabName).classList.add('active');
        }
        
        function sendRequest(url, data) {
            fetch(url, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(data)
            })
            .then(response => {
                if (!response.ok) {
                    throw new Error('HTTP ' + response.status + ': ' + response.statusText);
                }
                return response.text();
            })
            .then(text => {
                try {
                    const data = JSON.parse(text);
                    document.getElementById('responseContent').textContent = JSON.stringify(data, null, 2);
                } catch (e) {
                    document.getElementById('responseContent').textContent = 'Response is not JSON:\n' + text;
                }
                document.getElementById('response').style.display = 'block';
                document.getElementById('response').scrollIntoView({ behavior: 'smooth' });
            })
            .catch(error => {
                document.getElementById('responseContent').textContent = 'Error: ' + error.message;
                document.getElementById('response').style.display = 'block';
                document.getElementById('response').scrollIntoView({ behavior: 'smooth' });
            });
        }
        
        // Registration Service Tests
        function testRegistrationBasic() {
            sendRequest('/prc-jsp/EDRestServices/registration/GetExciseRegistrationService', {
                "systemId": "PRC2",
                "requestData": {
                    "referenceType": "TIN",
                    "referenceId": "0992002060039"
                }
            });
        }
        
        function testRegistrationWithAddress() {
            sendRequest('/prc-jsp/EDRestServices/registration/GetExciseRegistrationService', {
                "systemId": "PRC2",
                "requestData": {
                    "referenceType": "TIN",
                    "referenceId": "0992002060039",
                    "include": {
                        "address": true
                    }
                }
            });
        }
        
        function testRegistrationWithFactory() {
            sendRequest('/prc-jsp/EDRestServices/registration/GetExciseRegistrationService', {
                "systemId": "PRC2",
                "requestData": {
                    "referenceType": "TIN",
                    "referenceId": "0992002060039",
                    "include": {
                        "factory": true
                    }
                }
            });
        }
        
        function testRegistrationFull() {
            sendRequest('/prc-jsp/EDRestServices/registration/GetExciseRegistrationService', {
                "systemId": "PRC2",
                "requestData": {
                    "referenceType": "TIN",
                    "referenceId": "0992002060039",
                    "branchNo": "000000",
                    "include": {
                        "address": true,
                        "factory": true,
                        "licenses": false,
                        "status": true
                    },
                    "asOfDate": "2026-02-10",
                    "correlationId": "CORR-REG-20260210-0001"
                }
            });
        }
        
        // Audit Service Tests
        function testAuditBasic() {
            sendRequest('/prc-jsp/EDRestServices/audit/CreateAuditLogService', {
                "systemId": "PRC",
                "requestData": {
                    "eventTime": new Date().toISOString(),
                    "eventType": "API_CALL",
                    "action": "INQUIRY",
                    "serviceName": "GetExciseRegistrationService",
                    "result": "SUCCESS"
                }
            });
        }
        
        function testAuditApiCall() {
            sendRequest('/prc-jsp/EDRestServices/audit/CreateAuditLogService', {
                "systemId": "PRC",
                "requestData": {
                    "eventTime": new Date().toISOString(),
                    "eventType": "API_CALL",
                    "action": "SUBMIT",
                    "serviceName": "SubmitRetailPriceNSWService",
                    "operation": "SEND",
                    "result": "SUCCESS",
                    "resultCode": "OK",
                    "resultMessage": "SENT_TO_NSW",
                    "correlationId": "CORR-20260206-000123",
                    "transactionId": "TX-NSW-000999",
                    "channel": "API",
                    "actor": {
                        "actorType": "SYSTEM",
                        "actorId": "ESB"
                    },
                    "client": {
                        "ipAddress": "10.10.10.10",
                        "host": "PRC-app-01"
                    },
                    "subject": {
                        "domain": "NSW",
                        "refId": "PRCCTL0000000001",
                        "taxpayerId": "01075530000851001"
                    }
                }
            });
        }
        
        function testAuditError() {
            sendRequest('/prc-jsp/EDRestServices/audit/CreateAuditLogService', {
                "systemId": "PRC",
                "requestData": {
                    "eventTime": new Date().toISOString(),
                    "eventType": "ERROR",
                    "action": "INQUIRY",
                    "serviceName": "GetExciseRegistrationService",
                    "result": "FAIL",
                    "resultCode": "ERR_404",
                    "resultMessage": "Taxpayer not found",
                    "correlationId": "CORR-ERR-20260210-0001"
                }
            });
        }
        
        function testAuditFull() {
            sendRequest('/prc-jsp/EDRestServices/audit/CreateAuditLogService', {
                "systemId": "PRC",
                "requestData": {
                    "eventTime": new Date().toISOString(),
                    "eventType": "FORM_SUBMIT",
                    "action": "CREATE",
                    "serviceName": "CreatePriceControlService",
                    "operation": "VALIDATE_AND_SAVE",
                    "result": "SUCCESS",
                    "resultCode": "OK",
                    "resultMessage": "Price control created successfully",
                    "correlationId": "CORR-FULL-20260210-0001",
                    "transactionId": "TX-PRC-000123",
                    "channel": "WEB",
                    "actor": {
                        "actorType": "OFFICER",
                        "actorId": "OFF001",
                        "actorName": "นายทดสอบ ระบบ"
                    },
                    "client": {
                        "ipAddress": "192.168.1.100",
                        "userAgent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64)",
                        "host": "PRC-web-01"
                    },
                    "subject": {
                        "domain": "PRICE",
                        "refId": "PRCCTL0000000001",
                        "taxpayerId": "01075530000851001"
                    },
                    "payload": {
                        "formData": {
                            "productName": "น้ำมันดีเซล",
                            "priceType": "RETAIL",
                            "newPrice": 35.50
                        }
                    }
                }
            });
        }
        
        document.getElementById('registrationForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            const requestData = {
                systemId: document.getElementById('systemId').value,
                requestData: {
                    referenceType: document.getElementById('referenceType').value,
                    referenceId: document.getElementById('referenceId').value,
                    branchNo: document.getElementById('branchNo').value || null,
                    include: {
                        address: document.getElementById('includeAddress').checked,
                        factory: document.getElementById('includeFactory').checked,
                        licenses: document.getElementById('includeLicenses').checked,
                        status: document.getElementById('includeStatus').checked
                    },
                    asOfDate: document.getElementById('asOfDate').value || null,
                    correlationId: document.getElementById('correlationId').value || null
                }
            };
            
            sendRequest('/prc-jsp/EDRestServices/registration/GetExciseRegistrationService', requestData);
        });
        
        document.getElementById('auditForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            const requestData = {
                systemId: document.getElementById('auditSystemId').value,
                requestData: {
                    eventTime: new Date().toISOString(),
                    eventType: document.getElementById('eventType').value,
                    action: document.getElementById('action').value,
                    serviceName: document.getElementById('serviceName').value,
                    result: document.getElementById('result').value,
                    correlationId: document.getElementById('auditCorrelationId').value || null
                }
            };
            
            sendRequest('/prc-jsp/EDRestServices/audit/CreateAuditLogService', requestData);
        });
    </script>
</body>
</html>
