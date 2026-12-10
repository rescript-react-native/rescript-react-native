// react-native-web
// declared before `checked` so that a bare `True` / `False` is still a `checked`
@unboxed
type ariaCurrent =
  | @as(false) False
  | @as(true) True
  | @as("page") Page
  | @as("step") Step
  | @as("location") Location
  | @as("date") Date
  | @as("time") Time

@unboxed
type ariaHaspopup =
  | @as(false) False
  | @as("dialog") Dialog
  | @as("grid") Grid
  | @as("listbox") Listbox
  | @as("menu") Menu
  | @as("tree") Tree

@unboxed
type checked =
  | @as(false) False
  | @as(true) True
  | @as("mixed") Mixed

type actionInfo = {
  name: string,
  label?: string,
}

type actionEvent = AccessibilityActionEvent.t

type state = {
  disabled?: bool,
  selected?: bool,
  checked?: checked,
  busy?: bool,
  expanded?: bool,
}

type value

@obj external textValue: (~text: string) => value = ""

@obj external intValue: (~min: int, ~max: int, ~now: int) => value = ""

type liveRegion = [#none | #polite | #assertive]

type ariaLive = [#polite | #assertive | #off]

// `accessibilityRole` communicates the purpose of a component to the user of an assistive technology.
// roles that are specific for react-native-web are also included:
// article, banner, complementary, contentinfo, form, list, listItem, main, navigation, region
type role = [
  | #adjustable
  | #alert
  | #article
  | #banner
  | #button
  | #checkbox
  | #combobox
  | #complementary
  | #contentinfo
  | #form
  | #header
  | #image
  | #imagebutton
  | #keyboardkey
  | #link
  | #list
  | #listitem
  | #main
  | #menu
  | #menubar
  | #menuitem
  | #navigation
  | #none
  | #progressbar
  | #radio
  | #radiogroup
  | #region
  | #scrollbar
  | #search
  | #spinbutton
  | #summary
  | #"switch"
  | #tab
  | #tabbar
  | #tablist
  | #text
  | #timer
  | #togglebutton
  | #toolbar
]

type importantForAccessibility = [
  | #auto
  | #yes
  | #no
  | #"no-hide-descendants"
]

type props = {
  accessible?: bool,
  accessibilityActions?: array<actionInfo>,
  accessibilityHint?: string,
  accessibilityLabel?: string,
  accessibilityRole?: role,
  // `role` has precedence over the accessibilityRole prop
  role?: Role.t,
  accessibilityState?: state,
  accessibilityValue?: value,
  onAccessibilityAction?: actionEvent => unit,
  // `aria-*` props have precedence over the matching `accessibility*` props
  @as("aria-busy") ariaBusy?: bool,
  @as("aria-checked") ariaChecked?: checked,
  @as("aria-disabled") ariaDisabled?: bool,
  @as("aria-expanded") ariaExpanded?: bool,
  @as("aria-hidden") ariaHidden?: bool,
  @as("aria-label") ariaLabel?: string,
  @as("aria-selected") ariaSelected?: bool,
  @as("aria-valuemax") ariaValuemax?: float,
  @as("aria-valuemin") ariaValuemin?: float,
  @as("aria-valuenow") ariaValuenow?: float,
  @as("aria-valuetext") ariaValuetext?: string,
}

type iosProps = {
  accessibilityElementsHidden?: bool,
  accessibilityIgnoresInvertColors?: bool,
  accessibilityLanguage?: string,
  accessibilityLargeContentTitle?: string,
  accessibilityShowsLargeContentViewer?: bool,
  accessibilityViewIsModal?: bool,
  @as("aria-modal") ariaModal?: bool,
  onAccessibilityEscape?: unit => unit,
  onAccessibilityTap?: unit => unit,
  onMagicTap?: unit => unit,
}

type androidProps = {
  accessibilityLabelledBy?: array<string>,
  accessibilityLiveRegion?: liveRegion,
  @as("aria-labelledby") ariaLabelledby?: string,
  @as("aria-live") ariaLive?: ariaLive,
  importantForAccessibility?: importantForAccessibility,
}

type ariaAutocomplete = [#none | #list | #inline | #both]

type ariaOrientation = [#horizontal | #vertical]

type ariaSort = [#ascending | #descending | #none | #other]

// react-native-web
type webProps = {
  @as("aria-activedescendant") ariaActivedescendant?: string,
  @as("aria-atomic") ariaAtomic?: bool,
  @as("aria-autocomplete") ariaAutocomplete?: ariaAutocomplete,
  @as("aria-colcount") ariaColcount?: int,
  @as("aria-colindex") ariaColindex?: int,
  @as("aria-colspan") ariaColspan?: int,
  @as("aria-controls") ariaControls?: string,
  @as("aria-current") ariaCurrent?: ariaCurrent,
  @as("aria-describedby") ariaDescribedby?: string,
  @as("aria-description") ariaDescription?: string,
  @as("aria-details") ariaDetails?: string,
  @as("aria-errormessage") ariaErrormessage?: string,
  @as("aria-flowto") ariaFlowto?: string,
  @as("aria-haspopup") ariaHaspopup?: ariaHaspopup,
  @as("aria-invalid") ariaInvalid?: bool,
  @as("aria-keyshortcuts") ariaKeyshortcuts?: string,
  @as("aria-level") ariaLevel?: int,
  @as("aria-multiline") ariaMultiline?: bool,
  @as("aria-multiselectable") ariaMultiselectable?: bool,
  @as("aria-orientation") ariaOrientation?: ariaOrientation,
  @as("aria-owns") ariaOwns?: string,
  @as("aria-placeholder") ariaPlaceholder?: string,
  @as("aria-posinset") ariaPosinset?: int,
  @as("aria-pressed") ariaPressed?: checked,
  @as("aria-readonly") ariaReadonly?: bool,
  @as("aria-required") ariaRequired?: bool,
  @as("aria-roledescription") ariaRoledescription?: string,
  @as("aria-rowcount") ariaRowcount?: int,
  @as("aria-rowindex") ariaRowindex?: int,
  @as("aria-rowspan") ariaRowspan?: int,
  @as("aria-setsize") ariaSetsize?: int,
  @as("aria-sort") ariaSort?: ariaSort,
  inert?: bool,
}

type viewProps = {
  ...props,
  ...iosProps,
  ...androidProps,
  ...webProps,
}
