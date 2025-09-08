public class GuestReviewProcessor {

    @InvocableMethod(label='Process Guest Reviews' description='Creates Guest_Review__c records from Flow input')
    public static List<GuestReviewResponse> processReviews(List<GuestReviewRequest> requests) {
        List<GuestReviewResponse> responses = new List<GuestReviewResponse>();
        List<Guest_Review__c> reviewsToInsert = new List<Guest_Review__c>();
        for (GuestReviewRequest req : requests) {
            Contact contact=requests[0].contact;
            Experience__c experience=requests[0].experience;
            string rating=requests[0].rating;
            string review=requests[0].review;
            Guest_Review__c guestReview= new Guest_Review__c(contact__c=contact.Id, experience__c=experience.Id, rating__c=rating, comments__c=review);
            reviewsToInsert.add(guestReview); 
        }

        // insert with partial-success support
        Database.SaveResult[] results = Database.insert(reviewsToInsert, false);

        // create one response per request (results are in same order)
        for (Integer i = 0; i < results.size(); i++) {
            GuestReviewResponse resp = new GuestReviewResponse();
            if (results[i].isSuccess()) {
                resp.message = 'Success: Guest Review created with Id ' + results[i].getId();
            } else {
                // concat errors
                String msgs = '';
                for (Database.Error err : results[i].getErrors()) {
                    msgs += err.getMessage() + ' ';
                }
                resp.message = 'Failed to create Guest Review: ' + msgs.trim();
            }
            responses.add(resp); //responses is a list of type GuestReviewResponse
        }
        return responses;
    }

    // Input class
    public class GuestReviewRequest {
        @InvocableVariable(required=true label='Contact Information' description='Includes the details of the contact submitting the review')
        public Contact contact;

        @InvocableVariable(required=true label='Experience Details' description='Description of the guest\'s experience,including details about their stay')
        public Experience__c experience;
        
        @InvocableVariable(required=true label='Review Comments' description='Detailed feedback and comments provided by the guest in their review')
        public string review;
        
        @InvocableVariable(required=true label='Rating Score' description='Numerical rating given by the guest,typically on a scale of 1 to 5')
        public string rating;
}

    // Output class
    public class GuestReviewResponse {
        @InvocableVariable(label='status' description='Status message per request')
        public String message;
    }
    
}