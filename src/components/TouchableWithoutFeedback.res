type nativeElement

include NativeElement.Impl({type t = nativeElement})

type coreProps = {
  ...Accessibility.viewProps,
  delayLongPress?: int,
  delayPressIn?: int,
  delayPressOut?: int,
  disabled?: bool,
  hitSlop?: Rect.t,
  onBlur?: Event.targetEvent => unit,
  onFocus?: Event.targetEvent => unit,
  onLayout?: Event.layoutEvent => unit,
  onLongPress?: Event.pressEvent => unit,
  onPress?: Event.pressEvent => unit,
  onPressIn?: Event.pressEvent => unit,
  onPressOut?: Event.pressEvent => unit,
  pressRetentionOffset?: Rect.t,
  rejectResponderTermination?: bool,
  testID?: string,
  touchSoundDisabled?: bool,
  children?: React.element,
  // react-native-web
  title?: string,
  @as("type") type_?: Web.buttonType,
}

type props = {
  ref?: ref,
  ...coreProps,
}

@module("react-native")
external make: React.component<props> = "TouchableWithoutFeedback"
