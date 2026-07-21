/**
 * Deduplicates search results by grouping duplicate items into a nested array 
 * within each corresponding object.
 */

function groupBy(array) {

    if (!array || array.length === 0) {
        return;
    }

    // first we need to sort the array, otherwise the iteration
    //  will not  be performed correclty: we need the array to be 
    // in alphabetical order to prevent any object is left out 
    // while grouping them
    const sortedArray = [...array].sort((a, b) => a.slug.localeCompare(b.slug));

    // an empty array, in which grouped rows will be pushed
    // - to be returned when function is invoked
    const resultArray = [];

    let lastEl = null; // to memo last element seen in cycle
    let groups = []; // to create unique product rows

    // iterate sorted Array
    for (let i = 0; i < sortedArray.length; i++) {
        const currentEl = sortedArray[i];

        if (i === 0) {
            lastEl = currentEl;
            groups = [lastEl];
        } else {
            if (currentEl.slug === lastEl.slug) {
                groups.push(currentEl); // add duplicate rows into the groups array
            } else { // if we have a different slug, IT'S TIME TO PACK GROUP 0!
                // and send it to the resultArray :D
                // Step A: grab the very first item from the accumulated
                // group (firstGroup) to use as the base object template
                // (since all items in this group share the same details like
                // title, slug, description, etc.).
                const firstGroup = groups[0];
                // Step B: It loops through all the duplicates in groups and extracts 
                // only their .category values, creating a clean array of category 
                // strings
                const categories = groups.map(row => {
                    return row.category_slug;
                });
                // let's pack the object now!
                const finalObject = {
                    ...firstGroup,
                    categories
                };
                // and delete the extra field 
                delete finalObject.category_slug;
                // and push it!
                resultArray.push(finalObject);
                // set conditions to keep the loop going
                lastEl = currentEl;
                groups = [lastEl]; 

            }
        }

    }

    /**
     * EDGE CASE HANDLING: The "Last Group" / "Single-Category" Cleanup
     * 
     * Why is this block necessary after the main loop finishes?
     * 
     * 1. The Loop's Trigger Mechanism:
     *    Our main loop only processes and pushes a grouped product to `resultArray` 
     *    when it detects a *change* in the slug (the `else` block). 
     * 
     * 2. The Leftover Problem:
     *    - If a product is the very last item in the list, there is no "next" item 
     *      with a different slug to trigger that `else` block.
     *    - Similarly, if a product only has one category, it gets pushed into `groups` 
     *      but never hits a slug change to trigger its packaging.
     * 
     * Without this post-loop cleanup, the very last product processed (or any 
     * trailing single-category product) would remain trapped in the temporary 
     * `groups` buffer and completely disappear from your final search results.
     * 
     * This block safely flushes out and packages whatever is left in `groups`.
     * 
     * By adding this check after the loop is completely done, you guarantee
     * that whatever product was being processed last—whether it had 1 category
     * or 10 categories—is successfully built, cleaned up, and pushed into the 
     * final results before the function returns.
     */

        if (groups.length > 0) {
        const firstGroup = groups[0];
        const categories = groups.map(row => {
            return row.category_slug;
        });

        const finalObj = {
            ...firstGroup,
            categories
        };

        delete finalObj.category_slug;

        resultArray.push(finalObj);
    }

    return resultArray;


};

export default groupBy;