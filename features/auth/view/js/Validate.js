function validateString(string, regExp) {
    if (string.length === 0) return false;
    return regExp.test(string);
}

function name(name) {
    return validateString(name, /^[a-zA-Zа-яёА-ЯЁ0-9_]{2,24}$/); // /^[a-zA-Zа-яёА-ЯЁ0-9_]{2,24}$/
}

function username(username) {
    return validateString(username, /^[0-9A-Za-z_]{4,24}$/); // /^[0-9A-Za-z_]{4,24}$/
}

function password(password) {
    return validateString(password, /^.{8,32}$/);
}
