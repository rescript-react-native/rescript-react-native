type nativeElement

include NativeElement.Impl({type t = nativeElement})

type props = {
  ref?: ref,
  ...View.viewProps,
  colors?: array<Color.t>,
  enabled?: bool,
  onRefresh?: unit => unit,
  progressBackgroundColor?: Color.t,
  progressViewOffset?: float,
  refreshing: bool,
  size?: [#default | #large],
  tintColor?: Color.t,
  // `title?: string` (iOS) comes from `View.viewProps` (also the web `title` attribute)
  titleColor?: Color.t,
}

@module("react-native")
external make: React.component<props> = "RefreshControl"
