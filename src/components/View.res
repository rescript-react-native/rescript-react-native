type nativeElement

include NativeElement.Impl({type t = nativeElement})

type importantForAccessibility = Accessibility.importantForAccessibility

type pointerEvents = [
  | #auto
  | #none
  | #"box-none"
  | #"box-only"
]

type gestureResponderHandlersProps = {
  onMoveShouldSetResponder?: Event.pressEvent => bool,
  onMoveShouldSetResponderCapture?: Event.pressEvent => bool,
  onResponderEnd?: Event.pressEvent => unit,
  onResponderGrant?: Event.pressEvent => unit,
  onResponderMove?: Event.pressEvent => unit,
  onResponderReject?: Event.pressEvent => unit,
  onResponderRelease?: Event.pressEvent => unit,
  onResponderStart?: Event.pressEvent => unit,
  onResponderTerminate?: Event.pressEvent => unit,
  onResponderTerminationRequest?: Event.pressEvent => bool,
  onStartShouldSetResponder?: Event.pressEvent => bool,
  onStartShouldSetResponderCapture?: Event.pressEvent => bool,
}

type touchEventProps = {
  onTouchCancel?: Event.pressEvent => unit,
  onTouchCancelCapture?: Event.pressEvent => unit,
  onTouchEnd?: Event.pressEvent => unit,
  onTouchEndCapture?: Event.pressEvent => unit,
  onTouchMove?: Event.pressEvent => unit,
  onTouchMoveCapture?: Event.pressEvent => unit,
  onTouchStart?: Event.pressEvent => unit,
  onTouchStartCapture?: Event.pressEvent => unit,
}

// W3C pointer handlers (excludes onClick — covered by webClickProps).
type pointerEventProps = {
  onGotPointerCapture?: Event.pointerEvent => unit,
  onGotPointerCaptureCapture?: Event.pointerEvent => unit,
  onLostPointerCapture?: Event.pointerEvent => unit,
  onLostPointerCaptureCapture?: Event.pointerEvent => unit,
  onPointerCancel?: Event.pointerEvent => unit,
  onPointerCancelCapture?: Event.pointerEvent => unit,
  onPointerDown?: Event.pointerEvent => unit,
  onPointerDownCapture?: Event.pointerEvent => unit,
  onPointerEnter?: Event.pointerEvent => unit,
  onPointerEnterCapture?: Event.pointerEvent => unit,
  onPointerLeave?: Event.pointerEvent => unit,
  onPointerLeaveCapture?: Event.pointerEvent => unit,
  onPointerMove?: Event.pointerEvent => unit,
  onPointerMoveCapture?: Event.pointerEvent => unit,
  onPointerOut?: Event.pointerEvent => unit,
  onPointerOutCapture?: Event.pointerEvent => unit,
  onPointerOver?: Event.pointerEvent => unit,
  onPointerOverCapture?: Event.pointerEvent => unit,
  onPointerUp?: Event.pointerEvent => unit,
  onPointerUpCapture?: Event.pointerEvent => unit,
}

type accessibilityProps = Accessibility.viewProps

type iosProps = {
  shouldRasterizeIOS?: bool,
  // nativeID values of descendants, in accessibility focus order
  experimental_accessibilityOrder?: array<string>,
}

@unboxed
type tabIndex = | @as(0) Focusable | @as(-1) NotFocusable

type androidProps = {
  renderToHardwareTextureAndroid?: bool,
  // native ripple / selectable background, see `TouchableNativeFeedback.Background`
  nativeBackgroundAndroid?: TouchableNativeFeedback.Background.t,
  nativeForegroundAndroid?: TouchableNativeFeedback.Background.t,
  focusable?: bool,
  tabIndex?: tabIndex,
  // native view tags (see `NativeMethods`) of the next view to focus
  nextFocusDown?: int,
  nextFocusForward?: int,
  nextFocusLeft?: int,
  nextFocusRight?: int,
  nextFocusUp?: int,
}

type webLinkProps = {
  href?: string,
  hrefAttrs?: Web.hrefAttrs,
}

type webClickProps = {
  onClick?: ReactEvent.Mouse.t => unit,
  onClickCapture?: ReactEvent.Mouse.t => unit,
  onContextMenu?: ReactEvent.Mouse.t => unit,
}

type webFocusProps = {
  onFocus?: ReactEvent.Focus.t => unit,
  onFocusCapture?: ReactEvent.Focus.t => unit,
  onBlur?: ReactEvent.Focus.t => unit,
  onBlurCapture?: ReactEvent.Focus.t => unit,
}

type webKeyboardProps = {
  onKeyDown?: ReactEvent.Keyboard.t => unit,
  onKeyDownCapture?: ReactEvent.Keyboard.t => unit,
  onKeyUp?: ReactEvent.Keyboard.t => unit,
  onKeyUpCapture?: ReactEvent.Keyboard.t => unit,
}

type webMouseForwardedProps = {
  onMouseDown?: ReactEvent.Mouse.t => unit,
  onMouseEnter?: ReactEvent.Mouse.t => unit,
  onMouseLeave?: ReactEvent.Mouse.t => unit,
  onMouseMove?: ReactEvent.Mouse.t => unit,
  onMouseOut?: ReactEvent.Mouse.t => unit,
  onMouseOver?: ReactEvent.Mouse.t => unit,
  onMouseUp?: ReactEvent.Mouse.t => unit,
}

// react-native-web, also on `Text`, `TextInput` and `Pressable`
type webSharedProps = {
  title?: string,
  // `data-*` attributes
  dataSet?: dict<string>,
  lang?: string,
  onAuxClick?: ReactEvent.Mouse.t => unit,
  onWheel?: ReactEvent.Wheel.t => unit,
}

// react-native-web (`Text` and `TextInput` also accept `#auto`)
type webDirProps = {dir?: [#ltr | #rtl]}

// Typed for react-native-web: these handlers receive React DOM events (`ReactEvent.*`)
type webProps = {
  ...webSharedProps,
  ...webLinkProps,
  ...webClickProps,
  ...webFocusProps,
  ...webKeyboardProps,
  ...webMouseForwardedProps,
}

type corePropsWithoutChildren = {
  hitSlop?: Rect.t,
  nativeID?: string,
  id?: string,
  needsOffscreenAlphaCompositing?: bool,
  experimental_onSafeAreaInsetsChange?: Event.safeAreaInsetsChangeEvent => unit,
  onLayout?: Event.layoutEvent => unit,
  pointerEvents?: pointerEvents,
  removeClippedSubviews?: bool,
  collapsable?: bool,
  collapsableChildren?: bool,
  style?: Style.t,
  testID?: string,
}

type coreProps = {
  ...corePropsWithoutChildren,
  children?: React.element,
}

type viewPropsWithoutChildren = {
  ...gestureResponderHandlersProps,
  ...touchEventProps,
  ...pointerEventProps,
  ...accessibilityProps,
  ...iosProps,
  ...androidProps,
  ...webProps,
  ...webDirProps,
  ...corePropsWithoutChildren,
}

type viewProps = {
  ...viewPropsWithoutChildren,
  children?: React.element,
}

type props = {
  ref?: ref,
  ...viewProps,
}

@module("react-native")
external make: React.component<props> = "View"
