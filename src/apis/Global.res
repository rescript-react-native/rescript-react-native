@val external __DEV__: bool = "__DEV__"

@scope("global") @val
external hermesInternal: option<{..}> = "HermesInternal"

@notUndefined
type immediateId

@val external setImmediate: (unit => unit) => immediateId = "setImmediate"
@val external clearImmediate: immediateId => unit = "clearImmediate"

@val external queueMicrotask: (unit => unit) => unit = "queueMicrotask"

@notUndefined
type idleCallbackId

type idleDeadline = {
  didTimeout: bool,
  timeRemaining: unit => float,
}

type idleRequestOptions = {timeout?: float}

@val
external requestIdleCallback: (
  idleDeadline => unit,
  ~options: idleRequestOptions=?,
) => idleCallbackId = "requestIdleCallback"
@val external cancelIdleCallback: idleCallbackId => unit = "cancelIdleCallback"

@notUndefined
type animationFrameId

// the callback receives the current time in milliseconds
@val
external requestAnimationFrame: (float => unit) => animationFrameId = "requestAnimationFrame"
@val external cancelAnimationFrame: animationFrameId => unit = "cancelAnimationFrame"

// deep copy (Date, Map, Set, RegExp, ArrayBuffer, typed arrays, Error, circular references)
// throws a `DOMException` (`DataCloneError`) for values that cannot be cloned, such as functions
@val external structuredClone: 'a => 'a = "structuredClone"

module DOMException = {
  @notUndefined
  type t

  // through `globalThis`: the compiled module is also named `DOMException` and would shadow it
  @new @scope("globalThis")
  external make: (~message: string=?, ~name: string=?) => t = "DOMException"

  // e.g. "AbortError", "DataCloneError"
  @get external name: t => string = "name"
  @get external message: t => string = "message"
  @get external code: t => int = "code"

  let isDOMException: 'a => bool = %raw(`value => value instanceof globalThis.DOMException`)

  // to recognize a caught JS exception: `| JsExn(e) => switch DOMException.fromJsExn(e) {…}`
  let fromJsExn = (e: JsExn.t): option<t> => isDOMException(e) ? Some(Obj.magic(e)) : None

  // `throw(DOMException.make(~message="Aborted", ~name="AbortError"))`
  external throw: t => 'a = "%raise"
}
