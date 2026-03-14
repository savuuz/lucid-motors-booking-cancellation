public class IntegrationController {
    
    @AuraEnabled
    public static Map<String, Object> cancelBookingAndRefund(
        String bookingId
    ) {
        
        Map<String, Object> finalResult = new Map<String, Object>();
        
        try {
            
            System.debug('🚀 STEP 1 — Cancellation Started');
            System.debug('📋 Booking ID: ' + bookingId);
            
            // ─────────────────────────────────
            // SYSTEM 1 — Payment/Refund API
            // ─────────────────────────────────
            System.debug('💳 STEP 2 — Calling Payment/Refund API...');
            
            HttpRequest req1 = new HttpRequest();
            req1.setEndpoint(
                'callout:JSONPlaceholder/posts/' + bookingId
            );
            req1.setMethod('GET');
            req1.setTimeout(10000);
            
            HttpResponse res1 = new Http().send(req1);
            
            System.debug('💳 Payment API Response Code: ' 
                + res1.getStatusCode());
            System.debug('💳 Payment API Response: ' 
                + res1.getBody());
            
            Map<String, Object> bookingData = 
                (Map<String, Object>) 
                JSON.deserializeUntyped(res1.getBody());
            
            System.debug('✅ Payment API Call Successful');
            
            // ─────────────────────────────────
            // SYSTEM 2 — Inventory API
            // ─────────────────────────────────
            System.debug('🚗 STEP 3 — Calling Inventory API...');
            
            HttpRequest req2 = new HttpRequest();
            req2.setEndpoint(
                'callout:JSONPlaceholder/users/' + bookingId
            );
            req2.setMethod('GET');
            req2.setTimeout(10000);
            
            HttpResponse res2 = new Http().send(req2);
            
            System.debug('🚗 Inventory API Response Code: ' 
                + res2.getStatusCode());
            System.debug('🚗 Inventory API Response: ' 
                + res2.getBody());
            
            Map<String, Object> vehicleData = 
                (Map<String, Object>) 
                JSON.deserializeUntyped(res2.getBody());
            
            System.debug('✅ Inventory API Call Successful');
            
            // ─────────────────────────────────
            // Process Refund
            // ─────────────────────────────────
            System.debug('💰 STEP 4 — Processing Refund...');
            
            Integer bookingAmount = 50000;
            String refundReference = 
                'REF-LCD-' + bookingId + '-2024';
            
            System.debug('💰 Refund Amount: SAR ' + bookingAmount);
            System.debug('💰 Refund Reference: ' + refundReference);
            
            // ─────────────────────────────────
            // Release Vehicle to Inventory
            // ─────────────────────────────────
            System.debug('🚗 STEP 5 — Releasing Vehicle to Inventory...');
            System.debug('🚗 Vehicle: Lucid Air Grand Touring');
            System.debug('🚗 VIN: LCD-VIN-' + bookingId + '-2024');
            System.debug('🚗 New Status: Available');

            // ─────────────────────────────────
            // Build Final Response
            // ─────────────────────────────────
            System.debug('📦 STEP 6 — Building Response for LWC...');

            // Customer Info
            finalResult.put('bookingId', bookingId);
            finalResult.put('customerName', vehicleData.get('name'));
            finalResult.put('customerEmail', vehicleData.get('email'));
            finalResult.put('bookingStatus', 'Cancelled ❌');

            // Refund Info
            finalResult.put('refundAmount', bookingAmount);
            finalResult.put('refundReference', refundReference);
            finalResult.put('refundStatus', 'Processed');

            // Vehicle Info
            finalResult.put('vehicleModel', 'Lucid Air Grand Touring');
            finalResult.put('vehicleStatus', 'Available');
            finalResult.put('vin', 'LCD-VIN-' + bookingId + '-2024');

            finalResult.put('success', true);
            
            System.debug('✅ STEP 7 — Response Ready');
            System.debug('📦 Final Result: ' + finalResult);
            
        } catch(Exception e) {
            System.debug('❌ ERROR: ' + e.getMessage());
            System.debug('❌ Stack Trace: ' + e.getStackTraceString());
            finalResult.put('success', false);
            finalResult.put('error', e.getMessage());
        }
        
        return finalResult;
    }
}