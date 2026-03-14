import { LightningElement, track } from 'lwc';
import cancelBookingAndRefund from '@salesforce/apex/IntegrationController.cancelBookingAndRefund';

export default class IntegrationDemo extends LightningElement {

    @track bookingId = '';
    @track isLoading = false;
    @track errorMessage = null;
    @track showResults = false;

    // Customer
    @track customerName;
    @track customerEmail;
    @track bookingStatus;
    @track cancellationTime;

    // Refund
    @track refundStatus;
    @track refundAmount;
    @track refundReference;

    // Vehicle
    @track vehicleModel;
    @track vin;
    @track vehicleStatus;

    // Formatted amount getter
    get formattedRefundAmount() {
    return this.refundAmount
        ? Number(this.refundAmount).toLocaleString('en-US')
        : '';
    }

    handleBookingIdChange(event) {
        this.bookingId = event.target.value;
        this.showResults = false;
        this.errorMessage = null;
        console.log('📋 Booking ID entered:', this.bookingId);
    }

    async handleCancelBooking() {

        // Validate
        if (!this.bookingId) {
            this.errorMessage = 'Please enter a Booking ID';
            return;
        }

        // Reset
        this.isLoading = true;
        this.errorMessage = null;
        this.showResults = false;

        console.log('─────────────────────────────────────');
        console.log('🚀 STEP 1 — Cancellation Initiated');
        console.log('📋 Booking ID:', this.bookingId);
        console.log('─────────────────────────────────────');

        try {

            console.log('📡 STEP 2 — Calling Apex Controller (async/await)');
            console.log('💳 System 1: Payment/Refund API being called...');
            console.log('🚗 System 2: Inventory API being called...');
            console.log('⏳ Awaiting response from both systems...');

            // AWAIT Apex — calls Payment API + Inventory API
            const result = await cancelBookingAndRefund({
                bookingId: this.bookingId
            });

            console.log('─────────────────────────────────────');
            console.log('✅ STEP 3 — Response Received From Apex');
            console.log('📦 Full Result:', JSON.stringify(result));
            console.log('─────────────────────────────────────');

            if (result.success) {

                console.log('💳 STEP 4 — Extracting Refund Details...');
                console.log('Refund Status:', result.refundStatus);
                console.log('Refund Amount: SAR', result.refundAmount);
                console.log('Reference:', result.refundReference);

                // Customer
                this.customerName = result.customerName;
                this.customerEmail = result.customerEmail;
                this.bookingStatus = result.bookingStatus;

                // Refund
                this.refundStatus = result.refundStatus;
                this.refundAmount = result.refundAmount;
                this.refundReference = result.refundReference;

                console.log('─────────────────────────────────────');
                console.log('🚗 STEP 5 — Updating Vehicle Inventory...');
                console.log('Vehicle Model:', result.vehicleModel);
                console.log('VIN:', result.vin);
                console.log('New Inventory Status:', result.vehicleStatus);

                // Vehicle
                this.vehicleModel = result.vehicleModel;
                this.vin = result.vin;
                this.vehicleStatus = result.vehicleStatus;

                // Timestamp
                const now = new Date();
                this.cancellationTime = now.toLocaleString('en-US', {
                    day: '2-digit',
                    month: 'short',
                    year: 'numeric',
                    hour: '2-digit',
                    minute: '2-digit'
                });

                this.showResults = true;

                console.log('─────────────────────────────────────');
                console.log('🎉 STEP 6 — LWC Updated Successfully');
                console.log('✅ Booking Status: Cancelled');
                console.log('✅ Refund: Processed — SAR', result.refundAmount);
                console.log('✅ Vehicle:', result.vin, '→ Available');
                console.log('✅ Customer:', result.customerName, 'notified');
                console.log('─────────────────────────────────────');

            } else {
                this.errorMessage = result.error;
                console.error('❌ Business Error:', result.error);
            }

        } catch (error) {
            this.errorMessage = error.body?.message
                || 'Unexpected error occurred';
            console.error('❌ Unexpected Error:', error);

        } finally {
            this.isLoading = false;
            console.log('🏁 Process Complete');
        }
    }
}