


let isDOMException = (value => value instanceof globalThis.DOMException);

function fromJsExn(e) {
  if (isDOMException(e)) {
    return e;
  }
}

let DOMException = {
  isDOMException: isDOMException,
  fromJsExn: fromJsExn
};

export {
  DOMException,
}
/* No side effect */
