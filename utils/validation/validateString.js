export function validateString(myString) {
    if (typeof myString !== "string") {
        return null;
    }
    const realString = myString.trim();

    if (realString.length === 0 ) {
        return null;
    }

    return realString;
};