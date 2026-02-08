# Admin Reviews Page Modification - TODO

## Completed Tasks
- [x] Update backend route to categorize reviews by type (doctor, hospital, both)
- [x] Add pagination for each review category
- [x] Calculate and pass statistics for each category
- [x] Update frontend component to accept new props
- [x] Add tab navigation for different review types
- [x] Conditionally display rating columns based on active tab
- [x] Update table headers and content dynamically
- [x] Add pagination controls for each tab
- [x] Update stats cards to show review counts by type

## Summary
The admin reviews page has been successfully modified to:
- Show reviews categorized by type (Doctor, Hospital)
- Hide Hospital Rating column for Doctor reviews
- Hide Doctor Rating column for Hospital reviews
- Include reviews with 'both' type in both Doctor and Hospital tabs separately
- Include proper pagination for each category
- Update statistics to reflect the new categorization
