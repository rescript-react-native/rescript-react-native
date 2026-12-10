type nativeElement

include NativeElement.Impl({type t = nativeElement})

type android_hyphenationFrequency = [
  | #normal
  | #none
  | #full
]
type dataDetectorType = [
  | #phoneNumber
  | #link
  | #email
  | #none
  | #all
]

type ellipsizeMode = [#clip | #head | #middle | #tail]

type dynamicTypeRamp = [
  | #caption2
  | #caption1
  | #footnote
  | #subheadline
  | #callout
  | #body
  | #headline
  | #title3
  | #title2
  | #title1
  | #largeTitle
]

type textBreakStrategy = [#simple | #highQuality | #balanced]

// CSS `line-break` (Android 13+)
type lineBreak = [#auto | #loose | #normal | #strict]

// CSS `word-break` (Android 13+)
type wordBreak = [#normal | #"auto-phrase"]

type lineBreakStrategyIOS = [
  | #none
  | #standard
  | #"hangul-word"
  | #"push-out"
]

type props = {
  ref?: ref,
  ...Accessibility.viewProps,
  ...View.gestureResponderHandlersProps,
  ...View.pointerEventProps,
  ...View.webProps,
  // view props
  nativeID?: string,
  onLayout?: Event.layoutEvent => unit,
  pointerEvents?: View.pointerEvents,
  style?: Style.t,
  testID?: string,
  children?: React.element,
  // text props
  adjustsFontSizeToFit?: bool,
  allowFontScaling?: bool,
  android_hyphenationFrequency?: android_hyphenationFrequency,
  dataDetectorType?: dataDetectorType,
  disabled?: bool,
  dynamicTypeRamp?: dynamicTypeRamp,
  ellipsizeMode?: ellipsizeMode,
  lineBreak?: lineBreak,
  lineBreakStrategyIOS?: lineBreakStrategyIOS,
  maxFontSizeMultiplier?: int,
  minimumFontScale?: float,
  numberOfLines?: int,
  onLongPress?: Event.pressEvent => unit,
  onPress?: Event.pressEvent => unit,
  onPressIn?: Event.pressEvent => unit,
  onPressOut?: Event.pressEvent => unit,
  onTextLayout?: Event.textLayoutEvent => unit,
  pressRetentionOffset?: Rect.t,
  selectable?: bool,
  selectionColor?: Color.t,
  suppressHighlighting?: bool,
  textBreakStrategy?: textBreakStrategy,
  // react-native-web
  dir?: Web.dir,
  wordBreak?: wordBreak,
}

@module("react-native")
external make: React.component<props> = "Text"
